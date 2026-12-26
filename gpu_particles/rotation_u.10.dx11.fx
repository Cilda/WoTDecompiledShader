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
    float g_minimalSpeedSq < bool exposed = true; string name = "Speed threshold (squared)"; string groupName = "Rotation"; > = -1.0;
    float4 g_rotationParams1 < bool exposed = true; string groupName = "Rotation"; string xyName = "Angular velocity (from / to)"; > = float4(5.0, 5.0, 0.0, 0.0);
    bool g_useRotationTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for angular velocity"; string desc = "Available when particle lifetime is used as rotation progress timeline"; string control = "CheckBox"; >;
    float g_rotationOverLifetime < string groupName = "Curves & gradients"; string name = "Angular velocity over lifetime"; bool curveSlice = true; string curveSwitch = "g_useRotationTimeline"; >;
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
selection int g_velocityCurveOp < bool exposed = true; string groupName = "Curves & gradients"; string name = "How to apply curve"; string control = "ComboBox"; string values = "
('Multiply initial angular velocity', 0);
('Replace initial angular velocity', 1);
"; > = 0 : [0, 1];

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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int VelocityCurveOp)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = ((uint4)((asuint((4u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u))) | ((asuint(asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).yyyy)) << (asuint((5u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((27u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((27u).xxxx), 32u) != 0u))) << (asuint((5u).xxxx) & 31u)))));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_counters.Load4(asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x)).xxxx));
    r0.x = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x)))) ? 0xffffffffu : 0u)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        return;
    }
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_lastAliveList[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = (((uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x) * asuint(float4(asfloat(g_particleStride), asfloat(g_systemGpuId), asfloat(g_particleBufferCapacity), asfloat((g_physicalBaseEffect) ? 0xffffffffu : 0u)).xxxx)) + asuint(float4(asfloat(g_fieldOffsets[0][0]), asfloat(g_fieldOffsets[0][1]), asfloat(g_fieldOffsets[0][2]), asfloat(g_fieldOffsets[0][3])).zzwy)));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(g_particles.Load4(asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x)).xyzx));
    r0.x = fxo_tmp_ssa_s3.x;
    r0.yzw = fxo_tmp_ssa_s4.yzw;
    r1.xyz = fxo_tmp_ssa_s5.xyz;
    r0.y = (asint((r0.zzzz + (4u).xxxx))).y;
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_particles.Load4(asuint(r0.yyyy).x)).xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_particles.Load4(asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x)).xxxx));
    float4 fxo_tmp_expr_s8 = asfloat(r1.xyzx);
    float4 fxo_tmp_expr_s9 = dot(fxo_tmp_expr_s8.xyz, fxo_tmp_expr_s8.xyz).xxxx;
    uint4 fxo_tmp_ssa_s10 = asuint((asfloat(((float4(g_minimalSpeedSq, 0.0f, 0.0f, 0.0f).xxxx < asfloat(uint4(asuint(fxo_tmp_expr_s9).x, asuint(fxo_tmp_expr_s9).x, asuint(fxo_tmp_expr_s9).x, asuint(fxo_tmp_expr_s9).x)))) ? 0xffffffffu : 0u)));
    r0.z = fxo_tmp_ssa_s6.z;
    r0.w = fxo_tmp_ssa_s7.w;
    r1.x = fxo_tmp_ssa_s10.x;
    if (asuint((r1.xxxx).x) != 0u) {
        if (VelocityCurveOp == 0) {
            r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
            r1.x = (r0.xxxx >> ((28u).xxxx & 31u)).x;
            r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
            r1.x = (r0.xxxx >> (r1.xxxx & 31u)).x;
            r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.xxxx)))).x;
            r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
            r1.x = (r0.xxxx >> ((22u).xxxx & 31u)).x;
            r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.xxxx)))).x;
            r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
            r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
            precise float4 fxo_tmp_precise_s11 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
            uint4 fxo_tmp_ssa_s12 = asuint((fxo_tmp_precise_s11));
            r0.x = fxo_tmp_ssa_s12.x;
            precise float4 fxo_tmp_expr_s13 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
            precise float4 fxo_tmp_precise_s14 = ((-fxo_tmp_expr_s13.xxxx) + fxo_tmp_expr_s13.yyyy);
            uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
            r1.x = fxo_tmp_ssa_s15.x;
            precise float4 fxo_tmp_precise_s16 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
            uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
            r0.x = fxo_tmp_ssa_s17.x;
            if (asuint((asuint(float4(asfloat((g_useRotationTimeline) ? 0xffffffffu : 0u), g_rotationOverLifetime, 0.0f, 0.0f).xxxx)).x) != 0u) {
                r1.x = ((r0.wwww & (1048575u).xxxx)).x;
                r1.x = asuint((float4(r1.xxxx))).x;
                precise float4 fxo_tmp_precise_s28 = (asfloat(r1.xxxx) * (9.5367526e-05f).xxxx);
                uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
                r1.x = fxo_tmp_ssa_s29.x;
                r0.w = (r0.wwww >> ((20u).xxxx & 31u)).w;
                r0.w = asuint((float4(r0.wwww))).w;
                precise float4 fxo_tmp_precise_s30 = (asfloat(r0.wwww) * (0.024420027f).xxxx);
                uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
                r0.w = fxo_tmp_ssa_s31.w;
                r0.w = asuint(((1.0f / asfloat(r0.wwww)))).w;
                precise float4 fxo_tmp_precise_s32 = saturate((asfloat(r0.wwww) * asfloat(r1.xxxx)));
                uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
                r0.w = fxo_tmp_ssa_s33.w;
                precise float4 fxo_tmp_precise_s34 = ((-asfloat(r0.wwww)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
                r0.w = fxo_tmp_ssa_s35.w;
                precise float4 fxo_tmp_precise_s36 = mad(asfloat(r0.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
                r1.x = fxo_tmp_ssa_s37.x;
                r1.y = asuint(((0.5f).xxxx)).y;
                r1.z = asuint((float4(asfloat((g_useRotationTimeline) ? 0xffffffffu : 0u), g_rotationOverLifetime, 0.0f, 0.0f).yyyy)).z;
                r0.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
                precise float4 fxo_tmp_precise_s38 = (asfloat(r0.wwww) * asfloat(r0.xxxx));
                uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
                r0.x = fxo_tmp_ssa_s39.x;
            }
            r0.w = asuint((asfloat((((0.0f).xxxx < asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).w;
            r1.x = asuint((asfloat(((asfloat(r0.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.w = (asint(((0u - r0.wwww) + r1.xxxx))).w;
            r0.w = asuint((float4(asint(r0.wwww)))).w;
            r1.x = asuint((asfloat((((1e-04f).xxxx < abs(asfloat(r0.xxxx)))) ? 0xffffffffu : 0u))).x;
        }
        else {
            if (asuint((asuint(float4(asfloat((g_useRotationTimeline) ? 0xffffffffu : 0u), g_rotationOverLifetime, 0.0f, 0.0f).xxxx)).x) != 0u) {
                r1.x = ((r0.wwww & (1048575u).xxxx)).x;
                r1.x = asuint((float4(r1.xxxx))).x;
                precise float4 fxo_tmp_precise_s44 = (asfloat(r1.xxxx) * (9.5367526e-05f).xxxx);
                uint4 fxo_tmp_ssa_s45 = asuint((fxo_tmp_precise_s44));
                r1.x = fxo_tmp_ssa_s45.x;
                r0.w = (r0.wwww >> ((20u).xxxx & 31u)).w;
                r0.w = asuint((float4(r0.wwww))).w;
                precise float4 fxo_tmp_precise_s46 = (asfloat(r0.wwww) * (0.024420027f).xxxx);
                uint4 fxo_tmp_ssa_s47 = asuint((fxo_tmp_precise_s46));
                r0.w = fxo_tmp_ssa_s47.w;
                r0.w = asuint(((1.0f / asfloat(r0.wwww)))).w;
                precise float4 fxo_tmp_precise_s48 = saturate((asfloat(r0.wwww) * asfloat(r1.xxxx)));
                uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
                r0.w = fxo_tmp_ssa_s49.w;
                precise float4 fxo_tmp_precise_s50 = ((-asfloat(r0.wwww)) + (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
                r0.w = fxo_tmp_ssa_s51.w;
                precise float4 fxo_tmp_precise_s52 = mad(asfloat(r0.wwww), (0.984375f).xxxx, (0.0078125f).xxxx);
                uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
                r1.x = fxo_tmp_ssa_s53.x;
                r1.y = asuint(((0.5f).xxxx)).y;
                r1.z = asuint((float4(asfloat((g_useRotationTimeline) ? 0xffffffffu : 0u), g_rotationOverLifetime, 0.0f, 0.0f).yyyy)).z;
                r0.w = asuint((g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, asfloat(r1.xyzx).xyz, (0.0f).xxxx.x).yzwx)).w;
            }
            else {
                r0.x = (((r0.xxxx * (747796405u).xxxx) + (2891336453u).xxxx)).x;
                r1.x = (r0.xxxx >> ((28u).xxxx & 31u)).x;
                r1.x = (asint((r1.xxxx + (4u).xxxx))).x;
                r1.x = (r0.xxxx >> (r1.xxxx & 31u)).x;
                r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.xxxx)))).x;
                r0.x = ((r0.xxxx * asuint((5.638329e-29f).xxxx))).x;
                r1.x = (r0.xxxx >> ((22u).xxxx & 31u)).x;
                r0.x = ((uint4)((asuint(r0.xxxx) ^ asuint(r1.xxxx)))).x;
                r0.x = (r0.xxxx >> ((9u).xxxx & 31u)).x;
                r0.x = (asint((r0.xxxx + (1065353216u).xxxx))).x;
                precise float4 fxo_tmp_precise_s54 = (asfloat(r0.xxxx) + (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s55 = asuint((fxo_tmp_precise_s54));
                r0.x = fxo_tmp_ssa_s55.x;
                precise float4 fxo_tmp_expr_s56 = float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w);
                precise float4 fxo_tmp_precise_s57 = ((-fxo_tmp_expr_s56.xxxx) + fxo_tmp_expr_s56.yyyy);
                uint4 fxo_tmp_ssa_s58 = asuint((fxo_tmp_precise_s57));
                r1.x = fxo_tmp_ssa_s58.x;
                precise float4 fxo_tmp_precise_s59 = mad(asfloat(r0.xxxx), asfloat(r1.xxxx), float4(g_rotationParams1.x, g_rotationParams1.y, g_rotationParams1.z, g_rotationParams1.w).xxxx);
                uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
                r0.w = fxo_tmp_ssa_s60.w;
            }
            r0.x = asuint((asfloat((((0.0f).xxxx < asfloat(r0.wwww))) ? 0xffffffffu : 0u))).x;
            r1.x = asuint((asfloat(((asfloat(r0.wwww) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
            r0.x = (asint(((0u - r0.xxxx) + r1.xxxx))).x;
            r0.x = asuint((float4(asint(r0.xxxx)))).x;
            r1.x = asuint((asfloat((((1e-04f).xxxx < abs(asfloat(r0.wwww)))) ? 0xffffffffu : 0u))).x;
        }
        r1.y = asuint((asfloat((((1e-04f).xxxx < float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).xxxx)) ? 0xffffffffu : 0u))).y;
        r1.x = ((r1.yyyy & r1.xxxx)).x;
        if (VelocityCurveOp == 0) {
            precise float4 fxo_tmp_precise_s18 = (abs(asfloat(r0.xxxx)) * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz);
            uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
            r0.x = fxo_tmp_ssa_s19.x;
            r0.x = asuint((max(asfloat(r0.xxxx), (1e-04f).xxxx))).x;
            precise float4 fxo_tmp_precise_s20 = (asfloat(r0.xxxx) * asfloat(r0.wwww));
            uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
            r0.x = fxo_tmp_ssa_s21.x;
        }
        else {
            precise float4 fxo_tmp_precise_s40 = (abs(asfloat(r0.wwww)) * float4(g_particleSpeedFactor, g_particleTime, g_particleDeltaTime, asfloat(g_physicsSimulationCount)).zzzz);
            uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
            r0.w = fxo_tmp_ssa_s41.w;
            r0.w = asuint((max(asfloat(r0.wwww), (1e-04f).xxxx))).w;
            precise float4 fxo_tmp_precise_s42 = (asfloat(r0.wwww) * asfloat(r0.xxxx));
            uint4 fxo_tmp_ssa_s43 = asuint((fxo_tmp_precise_s42));
            r0.x = fxo_tmp_ssa_s43.x;
        }
        r0.x = ((r0.xxxx & r1.xxxx)).x;
        precise float4 fxo_tmp_precise_s22 = mad(asfloat(r0.zzzz), (6.2831855f).xxxx, asfloat(r0.xxxx));
        uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
        r0.x = fxo_tmp_ssa_s23.x;
        precise float4 fxo_tmp_precise_s24 = (asfloat(r0.xxxx) + (6.2831855f).xxxx);
        uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
        r0.x = fxo_tmp_ssa_s25.x;
        precise float4 fxo_tmp_precise_s26 = (asfloat(r0.xxxx) * (0.15915494f).xxxx);
        uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
        r0.x = fxo_tmp_ssa_s27.x;
        r0.w = asuint((asfloat(((asfloat(r0.xxxx) >= (-asfloat(r0.xxxx)))) ? 0xffffffffu : 0u))).w;
        r0.x = asuint((frac(abs(asfloat(r0.xxxx))))).x;
        r0.z = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r0.xxxx) : (-asfloat(r0.xxxx)))).z;
    }
    g_particles.Store(asuint(r0.yyyy).x + 0u, asuint(r0.zzzz).x);
    return;
}

technique PARTICLE_KERNEL < int fieldsMask = 15; int externalAttributes = 0; int dispatchOrderAttribute = 4; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_velocityCurveOp);
    }
}

