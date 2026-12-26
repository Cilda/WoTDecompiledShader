// Decompiled by fxopack.

struct fxo_shared_0_0_element { uint words[2]; };
groupshared fxo_shared_0_0_element fxo_shared_0_0[64];
groupshared uint fxo_shared_0_1[1];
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

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
uint2 g_lds[64];
uint g_overlayDecalsCount;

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
struct fxo_structured_element_20 { uint words[5]; };
StructuredBuffer<fxo_structured_element_20> g_gpuDecalsGeneralBuffer;
StructuredBuffer<uint> g_gpuDecalsClustersSortingBuffer;
RWStructuredBuffer<uint> g_gpuDecalsClusters;
RWStructuredBuffer<uint> g_gpuDecalsClustersCounters;


[numthreads(32, 1, 1)]
void fxo_entry0(uint groupIndex : SV_GroupIndex, uint3 groupID : SV_GroupID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    if (asuint((groupIndex.xxxx).x) == 0u) {
        fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_gpuDecalsClustersSortingBuffer[asuint(asuint(uint4(groupID, 0u).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = ((uint4)(min(asuint(uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)), asuint((64u).xxxx))));
    r0.x = fxo_tmp_ssa_s1.x;
    r0.y = fxo_tmp_ssa_s3.y;
    r0.z = (r0.xxxx << ((6u).xxxx & 31u)).z;
    r0.z = (r0.zzzz >> ((1u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s4 = asint((r0.zzzz + groupIndex.xxxx));
    r0.z = asuint(fxo_tmp_ssa_s4).z;
    r0.w = (groupIndex.xxxx << ((1u).xxxx & 31u)).w;
    r1.x = asuint(asfloat(((asuint(r0.wwww) < asuint(r0.yyyy))) ? 0xffffffffu : 0u)).x;
    if (asuint((r1.xxxx).x) != 0u) {
        r1.x = asuint((asfloat(g_gpuDecalsClusters[asuint(r0.zzzz).x]).xxxx.xxxx)).x;
        r1.y = ((r1.xxxx & (65535u).xxxx)).y;
        r1.zw = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u])))).zw;
        r1.z = ((r1.zzzz & (65536u).xxxx)).z;
        if (asuint((r1.zzzz).x) != 0u) {
            InterlockedAdd(fxo_shared_0_1[asuint((0u).xxxx).x >> 2u], asuint((1u).xxxx).x);
            r1.x = ((uint4)((asuint(r1.wwww) | asuint((2147483648u).xxxx)))).x;
        }
        else {
            r1.x = r1.wwww.x;
        }
    }
    else {
        r1.xy = asuint((float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f))).xy;
    }
    fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
    fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    uint4 fxo_tmp_ssa_s5 = ((uint4)((asuint(uint4(1u, 32u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 5u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 5u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 5u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 5u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u)))));
    uint4 fxo_tmp_ssa_s6 = asuint(asfloat(((asuint(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)) < asuint(r0.yyyy))) ? 0xffffffffu : 0u));
    r0.y = fxo_tmp_ssa_s6.y;
    r1.xy = fxo_tmp_ssa_s5.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        r0.y = asuint((asfloat(g_gpuDecalsClusters[asuint(r0.zzzz).x]).xxxx.xxxx)).y;
        r2.y = (r0.yyyy >> ((16u).xxxx & 31u)).y;
        r1.zw = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u])))).zw;
        r0.y = ((r1.zzzz & (65536u).xxxx)).y;
        if (asuint((r0.yyyy).x) != 0u) {
            InterlockedAdd(fxo_shared_0_1[asuint((0u).xxxx).x >> 2u], asuint((1u).xxxx).x);
            r2.x = ((uint4)((asuint(r1.wwww) | asuint((2147483648u).xxxx)))).x;
        }
        else {
            r2.x = r1.wwww.x;
        }
    }
    else {
        r2.xy = asuint((float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f))).xy;
    }
    fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
    fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r1.x, r1.x, r1.x, r1.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r1.x, r1.x, r1.x, r1.x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r1.x, r1.x, r1.x, r1.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r1.x, r1.x, r1.x, r1.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4((asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z, (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x)) < asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s10 = (asuint(r1.xxxy) ^ asuint(uint4(0u, 0u, 1u, 63u)));
    r0.y = fxo_tmp_ssa_s9.y;
    r1.zw = fxo_tmp_ssa_s10.zw;
    r2.xy = fxo_tmp_ssa_s7.xy;
    r2.zw = fxo_tmp_ssa_s8.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.zwzz).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.zwzz).y;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyzw = ((r0.wwww & uint4(60u, 56u, 48u, 32u))).xyzw;
    uint4 fxo_tmp_ssa_s11 = ((uint4)((asuint(r2) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r2.xyzw = fxo_tmp_ssa_s11.xyzw;
    r2.xyzw = (asint((r2 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_405_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s13 = asuint((asfloat(uint4(fxo_shared_0_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_423_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x)) < asuint(uint4(fxo_tmp_ssa_s13.z, fxo_tmp_ssa_s13.z, fxo_tmp_ssa_s13.z, fxo_tmp_ssa_s13.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_423_0.y;
    r3.xyzw = (asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r4.xy = fxo_ssa_405_0.xy;
    r4.zw = fxo_tmp_ssa_s13.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_453_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s16 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_471_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_453_0.x, fxo_ssa_453_0.x, fxo_ssa_453_0.x, fxo_ssa_453_0.x)) < asuint(uint4(fxo_tmp_ssa_s16.z, fxo_tmp_ssa_s16.z, fxo_tmp_ssa_s16.z, fxo_tmp_ssa_s16.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_471_0.y;
    r4.xy = fxo_ssa_453_0.xy;
    r4.zw = fxo_tmp_ssa_s16.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_501_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_519_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_501_0.x, fxo_ssa_501_0.x, fxo_ssa_501_0.x, fxo_ssa_501_0.x)) < asuint(uint4(fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s19.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_519_0.y;
    r4.xy = fxo_ssa_501_0.xy;
    r4.zw = fxo_tmp_ssa_s19.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_0_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_549_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_558_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_567_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_549_0.x, fxo_ssa_549_0.x, fxo_ssa_549_0.x, fxo_ssa_549_0.x)) < asuint(uint4(fxo_ssa_558_0.x, fxo_ssa_558_0.x, fxo_ssa_558_0.x, fxo_ssa_558_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_567_0.y;
    r3.xy = fxo_ssa_549_0.xy;
    r4.xy = fxo_ssa_558_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_597_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_606_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_615_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_597_0.x, fxo_ssa_597_0.x, fxo_ssa_597_0.x, fxo_ssa_597_0.x)) < asuint(uint4(fxo_ssa_606_0.x, fxo_ssa_606_0.x, fxo_ssa_606_0.x, fxo_ssa_606_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_615_0.y;
    r3.xy = fxo_ssa_597_0.xy;
    r4.xy = fxo_ssa_606_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_645_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s26 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_663_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_645_0.x, fxo_ssa_645_0.x, fxo_ssa_645_0.x, fxo_ssa_645_0.x)) < asuint(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_663_0.y;
    r3.xy = fxo_ssa_645_0.xy;
    r4.xy = fxo_tmp_ssa_s26.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_703_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s28 = asuint((asfloat(uint4(fxo_shared_0_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_721_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x)) < asuint(uint4(fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_721_0.y;
    r3.xy = fxo_ssa_703_0.xy;
    r4.xyzw = (asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r5.xy = fxo_tmp_ssa_s28.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_751_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_760_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_769_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x)) < asuint(uint4(fxo_ssa_760_0.x, fxo_ssa_760_0.x, fxo_ssa_760_0.x, fxo_ssa_760_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_769_0.y;
    r3.xy = fxo_ssa_751_0.xy;
    r5.xy = fxo_ssa_760_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_799_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_808_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_817_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x)) < asuint(uint4(fxo_ssa_808_0.x, fxo_ssa_808_0.x, fxo_ssa_808_0.x, fxo_ssa_808_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_817_0.y;
    r3.xy = fxo_ssa_799_0.xy;
    r5.xy = fxo_ssa_808_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s31 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s32 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)) < asuint(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s32.y;
    r3.xy = fxo_tmp_ssa_s30.xy;
    r5.xy = fxo_tmp_ssa_s31.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_895_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_904_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_913_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_895_0.x, fxo_ssa_895_0.x, fxo_ssa_895_0.x, fxo_ssa_895_0.x)) < asuint(uint4(fxo_ssa_904_0.x, fxo_ssa_904_0.x, fxo_ssa_904_0.x, fxo_ssa_904_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_913_0.y;
    r3.xy = fxo_ssa_895_0.xy;
    r5.xy = fxo_ssa_904_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_943_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s35 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_961_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_943_0.x, fxo_ssa_943_0.x, fxo_ssa_943_0.x, fxo_ssa_943_0.x)) < asuint(uint4(fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_961_0.y;
    r3.xy = fxo_ssa_943_0.xy;
    r5.xy = fxo_tmp_ssa_s35.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_991_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1000_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1009_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_991_0.x, fxo_ssa_991_0.x, fxo_ssa_991_0.x, fxo_ssa_991_0.x)) < asuint(uint4(fxo_ssa_1000_0.x, fxo_ssa_1000_0.x, fxo_ssa_1000_0.x, fxo_ssa_1000_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1009_0.y;
    r3.xy = fxo_ssa_991_0.xy;
    r5.xy = fxo_ssa_1000_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1039_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1048_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1057_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1039_0.x, fxo_ssa_1039_0.x, fxo_ssa_1039_0.x, fxo_ssa_1039_0.x)) < asuint(uint4(fxo_ssa_1048_0.x, fxo_ssa_1048_0.x, fxo_ssa_1048_0.x, fxo_ssa_1048_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1057_0.y;
    r3.xy = fxo_ssa_1039_0.xy;
    r5.xy = fxo_ssa_1048_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s37 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s38 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s39 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x, fxo_tmp_ssa_s37.x)) < asuint(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s39.y;
    r3.xy = fxo_tmp_ssa_s37.xy;
    r5.xy = fxo_tmp_ssa_s38.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s40 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s41 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s42 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s40.y)) < asuint(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s42.y;
    r1.y = fxo_tmp_ssa_s40.y;
    r1.w = fxo_tmp_ssa_s40.w;
    r3.xy = fxo_tmp_ssa_s41.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_0_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_0_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1192_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1201_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.y)) < asuint(uint4(fxo_ssa_1192_0.x, fxo_ssa_1192_0.x, fxo_ssa_1192_0.x, fxo_ssa_1192_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1201_0.y;
    r1.y = fxo_tmp_ssa_s43.y;
    r1.w = fxo_tmp_ssa_s43.w;
    r3.xy = fxo_ssa_1192_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_0_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_0_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s45 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s46 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s47 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s45.y, fxo_tmp_ssa_s45.y)) < asuint(uint4(fxo_tmp_ssa_s46.z, fxo_tmp_ssa_s46.z, fxo_tmp_ssa_s46.z, fxo_tmp_ssa_s46.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s47.y;
    r1.y = fxo_tmp_ssa_s45.y;
    r1.w = fxo_tmp_ssa_s45.w;
    r2.zw = fxo_tmp_ssa_s46.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.zwzz).x;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.zwzz).y;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s48 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s49 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s50 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s48.y, fxo_tmp_ssa_s48.y, fxo_tmp_ssa_s48.y, fxo_tmp_ssa_s48.y)) < asuint(uint4(fxo_tmp_ssa_s49.y, fxo_tmp_ssa_s49.y, fxo_tmp_ssa_s49.y, fxo_tmp_ssa_s49.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s50.y;
    r1.y = fxo_tmp_ssa_s48.y;
    r1.w = fxo_tmp_ssa_s48.w;
    r2.yz = fxo_tmp_ssa_s49.yz;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s51 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r1.z, r1.z, r1.z, r1.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r1.z, r1.z, r1.z, r1.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r1.z, r1.z, r1.z, r1.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r1.z, r1.z, r1.z, r1.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s53 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.y, fxo_tmp_ssa_s51.y)) < asuint(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s53.y;
    r1.y = fxo_tmp_ssa_s51.y;
    r1.w = fxo_tmp_ssa_s51.w;
    r2.xy = fxo_tmp_ssa_s52.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(4u >> 2u) + 0u] = asuint(r2.yyyy).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(4u >> 2u) + 0u] = asuint(r1.wwww).x;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s54 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((4u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s55 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((4u).xxxx).x >> 2) + 0u]))));
    r0.y = fxo_tmp_ssa_s54.y;
    r0.w = fxo_tmp_ssa_s55.w;
    r0.w = (r0.wwww << ((16u).xxxx & 31u)).w;
    g_gpuDecalsClusters[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x] = asuint(uint4((asuint(r0.wwww) | asuint(r0.yyyy)).y, (asuint(r0.wwww) | asuint(r0.yyyy)).y, (asuint(r0.wwww) | asuint(r0.yyyy)).y, (asuint(r0.wwww) | asuint(r0.yyyy)).y)).x;
    uint4 fxo_tmp_ssa_s56 = (asuint(r0.wwww) | asuint(r0.yyyy));
    r0.y = fxo_tmp_ssa_s56.y;
    if (asuint((groupIndex.xxxx).x) == 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).y;
        r0.z = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(r0.xxxx).x]).xxxx.xxxx)).z;
        r0.y = (r0.yyyy << ((16u).xxxx & 31u)).y;
        r0.y = ((uint4)((asuint(r0.zzzz) | asuint(r0.yyyy)))).y;
        g_gpuDecalsClustersCounters[asuint(r0.xxxx).x] = asuint(r0.yyyy).x;
    }
    return;
}

technique Sort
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

