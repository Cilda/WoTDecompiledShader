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

ubuffer GPUParticlesPerInstance
{
    float4 g_parameters < bool exposed = true; string xyzGroupName = "Kill particle"; string xName = "Max camera distance"; string yName = "Max speed"; string zName = "Min speed"; > = float4(100.0, 100.0, 0.0, 0.0);
    bool g_killByDistance < bool exposed = true; string groupName = "Kill particle"; string name = "Kill by distance"; string control = "CheckBox"; >;
    bool g_killByMaxSpeed < bool exposed = true; string groupName = "Kill particle"; string name = "Kill by max speed"; string control = "CheckBox"; >;
    bool g_killByMinSpeed < bool exposed = true; string groupName = "Kill particle"; string name = "Kill by min speed"; string control = "CheckBox"; >;
    bool g_killByXZDistance < bool exposed = true; string groupName = "Kill particle"; string name = "Kill by .xz distance"; string control = "CheckBox"; >;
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
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).xzyx)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)).x)).xyzx));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyxz));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)).x)).xxxx));
    r0.xy = fxo_tmp_ssa_s6.xy;
    r0.z = fxo_tmp_ssa_s4.z;
    r0.w = fxo_tmp_ssa_s6.w;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r1.w = fxo_tmp_ssa_s7.w;
    r2.x = ((r1.wwww & (1048575u).xxxx)).x;
    uint4 fxo_tmp_ssa_s8 = asuint((float4(r2.xxxx)));
    precise float4 fxo_tmp_precise_s9 = (float4(g_parameters.x, g_parameters.y, g_parameters.z, g_parameters.w).yyzy + float4(0.0f, -1e-04f, 1e-04f, 0.0f));
    uint4 fxo_tmp_ssa_s10 = asuint((fxo_tmp_precise_s9));
    float4 fxo_expr_0 = asfloat(r0.xywx);
    float4 fxo_expr_1 = dot(fxo_expr_0.xyz, fxo_expr_0.xyz).xxxx;
    float4 fxo_expr_2 = asfloat(r0.xywx);
    float4 fxo_expr_3 = dot(fxo_expr_2.xyz, fxo_expr_2.xyz).xxxx;
    uint4 fxo_ssa_150_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_3).x, asuint(fxo_expr_3).x, asuint(fxo_expr_3).x, asuint(fxo_expr_3).x)))));
    uint4 fxo_expr_4 = asuint(fxo_expr_1);
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    bool4 fxo_expr_6 = (asfloat(fxo_expr_5) < (1e-07f).xxxx);
    float4 fxo_expr_7 = asfloat((fxo_expr_6) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_155_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_7).y, asuint(fxo_expr_7).y, asuint(fxo_expr_7).y, asuint(fxo_expr_7).y))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_ssa_150_0.x, fxo_ssa_150_0.x, fxo_ssa_150_0.x, fxo_ssa_150_0.x))));
    precise float4 fxo_tmp_precise_s19 = (asfloat(r1.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    uint4 fxo_tmp_ssa_s21 = asuint((asfloat(((asint(asuint(float4(asfloat((g_killByDistance) ? 0xffffffffu : 0u), asfloat((g_killByMaxSpeed) ? 0xffffffffu : 0u), asfloat((g_killByMinSpeed) ? 0xffffffffu : 0u), asfloat((g_killByXZDistance) ? 0xffffffffu : 0u)).xwyz)) != asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_8 = asuint(fxo_tmp_ssa_s20);
    uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.y, fxo_expr_8.z, fxo_expr_8.x);
    float4 fxo_expr_10 = asfloat(fxo_expr_9);
    float4 fxo_expr_11 = dot(fxo_expr_10.xyz, fxo_expr_10.xyz).xxxx;
    float4 fxo_expr_12 = asfloat(fxo_expr_9);
    float4 fxo_expr_13 = dot(fxo_expr_12.xyz, fxo_expr_12.xyz).xxxx;
    uint4 fxo_ssa_198_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_13).y, asuint(fxo_expr_13).y, asuint(fxo_expr_13).y, asuint(fxo_expr_13).y)))));
    uint4 fxo_expr_14 = asuint(fxo_expr_11);
    uint4 fxo_expr_15 = uint4(fxo_expr_14.y, fxo_expr_14.y, fxo_expr_14.y, fxo_expr_14.y);
    bool4 fxo_expr_16 = (asfloat(fxo_expr_15) < (1e-07f).xxxx);
    float4 fxo_expr_17 = asfloat((fxo_expr_16) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_203_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_17).w, asuint(fxo_expr_17).w, asuint(fxo_expr_17).w, asuint(fxo_expr_17).w))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_ssa_198_0.y, fxo_ssa_198_0.y, fxo_ssa_198_0.y, fxo_ssa_198_0.y))));
    uint4 fxo_ssa_212_0 = asuint((asfloat(((float4(g_parameters.x, g_parameters.y, g_parameters.z, g_parameters.w).xxxx < asfloat(uint4(fxo_ssa_203_0.y, fxo_ssa_203_0.y, fxo_ssa_203_0.y, fxo_ssa_203_0.y)))) ? 0xffffffffu : 0u)));
    uint4 fxo_expr_18 = asuint(fxo_tmp_ssa_s20);
    uint4 fxo_expr_19 = uint4(fxo_expr_18.x, fxo_expr_18.z, fxo_expr_18.x, fxo_expr_18.x);
    float4 fxo_expr_20 = asfloat(fxo_expr_19);
    float4 fxo_expr_21 = dot(fxo_expr_20.xy, fxo_expr_20.xy).xxxx;
    float4 fxo_expr_22 = asfloat(fxo_expr_19);
    float4 fxo_expr_23 = dot(fxo_expr_22.xy, fxo_expr_22.xy).xxxx;
    uint4 fxo_ssa_234_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_23).w, asuint(fxo_expr_23).w, asuint(fxo_expr_23).w, asuint(fxo_expr_23).w)))));
    uint4 fxo_expr_24 = asuint(fxo_expr_21);
    uint4 fxo_expr_25 = uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w);
    bool4 fxo_expr_26 = (asfloat(fxo_expr_25) == (0.0f).xxxx);
    float4 fxo_expr_27 = asfloat((fxo_expr_26) ? 0xffffffffu : 0u);
    uint4 fxo_ssa_239_0 = asuint((asuint(asfloat(uint4(asuint(fxo_expr_27).x, asuint(fxo_expr_27).x, asuint(fxo_expr_27).x, asuint(fxo_expr_27).x))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_ssa_234_0.w, fxo_ssa_234_0.w, fxo_ssa_234_0.w, fxo_ssa_234_0.w))));
    uint4 fxo_ssa_248_0 = asuint((asfloat(((float4(g_parameters.x, g_parameters.y, g_parameters.z, g_parameters.w).xxxx < asfloat(uint4(fxo_ssa_239_0.w, fxo_ssa_239_0.w, fxo_ssa_239_0.w, fxo_ssa_239_0.w)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_ssa_155_0.x;
    r0.y = fxo_ssa_212_0.y;
    r0.w = fxo_ssa_248_0.w;
    r1.x = asuint(asfloat(((asfloat(uint4(asuint(fxo_expr_21).w, asuint(fxo_expr_21).w, asuint(fxo_expr_21).w, asuint(fxo_expr_21).w)) == (0.0f).xxxx)) ? 0xffffffffu : 0u)).x;
    r1.yz = asuint(fxo_tmp_ssa_s20).yz;
    r2.x = fxo_tmp_ssa_s8.x;
    r2.yz = asuint(fxo_tmp_ssa_s10).yz;
    r3.xyzw = fxo_tmp_ssa_s21.xyzw;
    r0.yw = ((r0.yyyw & r3.xxxy)).yw;
    uint4 fxo_ssa_0 = (asuint(r0.wwww) | asuint(r0.yyyy));
    uint4 fxo_tmp_ssa_s44 = asuint(asfloat(((asfloat(r2.yyyy) < asfloat(uint4(r0.x, r0.x, r0.x, r0.x)))) ? 0xffffffffu : 0u));
    r0.y = fxo_ssa_0.y;
    r0.w = fxo_tmp_ssa_s44.w;
    r0.w = ((r0.wwww & r3.zzzz)).w;
    uint4 fxo_tmp_ssa_s45 = asuint(asfloat(((asfloat(uint4(r0.x, r0.x, r0.x, r0.x)) < asfloat(r2.zzzz))) ? 0xffffffffu : 0u));
    uint4 fxo_ssa_3 = (asuint(r0.wwww) | asuint(r0.yyyy));
    r0.x = fxo_tmp_ssa_s45.x;
    r0.y = fxo_ssa_3.y;
    r0.x = ((r0.xxxx & r3.wwww)).x;
    precise float4 fxo_tmp_precise_s46 = (asfloat(r2.xxxx) * (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
    uint4 fxo_tmp_ssa_s48 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).y, asuint(fxo_tmp_ssa_s47).y))))));
    uint4 fxo_tmp_expr_s49 = (asuint(r0.xxxx) | asuint(r0.yyyy));
    uint4 fxo_tmp_ssa_s50 = asuint((asuint(asfloat(uint4(fxo_tmp_expr_s49.x, fxo_tmp_expr_s49.x, fxo_tmp_expr_s49.x, fxo_tmp_expr_s49.x))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_ssa_s48.y, fxo_tmp_ssa_s48.y, fxo_tmp_ssa_s48.y, fxo_tmp_ssa_s48.y))));
    uint4 fxo_tmp_ssa_s51 = ((uint4)((asuint(r1.wwww) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    g_particles.Store(asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x + 0u, asuint(uint4(fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x)).x);
    r0.x = fxo_tmp_ssa_s51.x;
    r0.y = fxo_tmp_ssa_s48.y;
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 0; int dispatchOrderAttribute = 4; >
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
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

