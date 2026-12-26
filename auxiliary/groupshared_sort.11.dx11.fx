// Decompiled by fxopack.

struct fxo_shared_0_0_element { uint words[2]; };
groupshared fxo_shared_0_0_element fxo_shared_0_0[128];
struct fxo_shared_1_0_element { uint words[2]; };
groupshared fxo_shared_1_0_element fxo_shared_1_0[256];
struct fxo_shared_2_0_element { uint words[2]; };
groupshared fxo_shared_2_0_element fxo_shared_2_0[512];
struct fxo_shared_3_0_element { uint words[2]; };
groupshared fxo_shared_3_0_element fxo_shared_3_0[1024];
struct fxo_shared_4_0_element { uint words[2]; };
groupshared fxo_shared_4_0_element fxo_shared_4_0[2048];
struct fxo_shared_5_0_element { uint words[2]; };
groupshared fxo_shared_5_0_element fxo_shared_5_0[4096];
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
uint g_keysCount;
uint2 g_lds128[128];
uint2 g_lds256[256];
uint2 g_lds512[512];
uint2 g_lds1024[1024];
uint2 g_lds2048[2048];
uint2 g_lds4096[4096];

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
RWStructuredBuffer<uint> g_keys;
RWStructuredBuffer<uint> g_values;


[numthreads(1024, 1, 1)]
void fxo_entry0(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    r0.x = (((uint4(groupID, 0u).xxxx * (1024u).xxxx) + groupIndex.xxxx)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(r0.xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x)) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f)));
    fxo_shared_3_0[(groupID.x * 1024u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x;
    fxo_shared_3_0[(groupID.x * 1024u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.yz = fxo_tmp_ssa_s4.yz;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    int4 fxo_tmp_expr_s5 = (groupIndex.xxxx * (2u).xxxx);
    int4 fxo_tmp_expr_s6 = (fxo_tmp_expr_s5 + (1u).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x)) < asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)))) ? 0xffffffffu : 0u)));
    r0.z = asuint(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx)).z;
    r0.w = (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w;
    r1.xy = fxo_tmp_ssa_s7.xy;
    r1.zw = fxo_tmp_ssa_s8.zw;
    r2.x = fxo_tmp_ssa_s9.x;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = ((r0.yyyy & uint4(2044u, 2040u, 2032u, 2016u))).xyzw;
    uint4 fxo_tmp_ssa_s10 = ((uint4)((asuint(r1) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r1.xyzw = fxo_tmp_ssa_s10.xyzw;
    r1.xyzw = (asint((r1 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_204_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(fxo_shared_3_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_222_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x)) < asuint(uint4(fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z)))) ? 0xffffffffu : 0u)));
    r2.xyzw = (asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r3.xy = fxo_ssa_204_0.xy;
    r3.zw = fxo_tmp_ssa_s12.zw;
    r4.x = fxo_ssa_222_0.x;
    if (asuint((r4.xxxx).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_3_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_3_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_252_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_261_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_270_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x)) < asuint(uint4(fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_270_0.x;
    r3.xy = fxo_ssa_252_0.xy;
    r3.zw = fxo_ssa_261_0.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_300_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_318_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x)) < asuint(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_318_0.x;
    r3.xy = fxo_ssa_300_0.xy;
    r3.zw = fxo_tmp_ssa_s18.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_3_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_3_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_348_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_357_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_366_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x)) < asuint(uint4(fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_348_0.xy;
    r3.xy = fxo_ssa_357_0.xy;
    r3.z = fxo_ssa_366_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_396_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_405_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_414_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x)) < asuint(uint4(fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_396_0.xy;
    r3.xy = fxo_ssa_405_0.xy;
    r3.z = fxo_ssa_414_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_444_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s25 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_462_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x)) < asuint(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_444_0.xy;
    r3.xy = fxo_tmp_ssa_s25.xy;
    r3.z = fxo_ssa_462_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_3_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_502_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(fxo_shared_3_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_520_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x)) < asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_502_0.xy;
    r2.w = fxo_ssa_520_0.w;
    r3.xyzw = (asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r4.xy = fxo_tmp_ssa_s27.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_550_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_559_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_568_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x)) < asuint(uint4(fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_550_0.xy;
    r2.w = fxo_ssa_568_0.w;
    r4.xy = fxo_ssa_559_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_598_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_607_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_616_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x)) < asuint(uint4(fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_598_0.xy;
    r2.w = fxo_ssa_616_0.w;
    r4.xy = fxo_ssa_607_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_646_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_664_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x)) < asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_646_0.xy;
    r2.w = fxo_ssa_664_0.w;
    r4.xy = fxo_tmp_ssa_s30.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_694_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_703_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_712_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x)) < asuint(uint4(fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_694_0.xy;
    r2.w = fxo_ssa_712_0.w;
    r4.xy = fxo_ssa_703_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_742_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_751_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_760_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x)) < asuint(uint4(fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_742_0.xy;
    r2.w = fxo_ssa_760_0.w;
    r4.xy = fxo_ssa_751_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_790_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_799_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_808_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x)) < asuint(uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_790_0.xy;
    r2.w = fxo_ssa_808_0.w;
    r4.xy = fxo_ssa_799_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_838_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_847_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_856_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x)) < asuint(uint4(fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_838_0.xy;
    r2.w = fxo_ssa_856_0.w;
    r4.xy = fxo_ssa_847_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = ((r0.yyyy & uint4(1984u, 1920u, 1792u, 1536u))).xyzw;
    uint4 fxo_tmp_ssa_s36 = ((uint4)((asuint(r4) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r4.xyzw = fxo_tmp_ssa_s36.xyzw;
    r4.xyzw = (asint((r4 + uint4(32u, 64u, 128u, 256u)))).xyzw;
    uint4 fxo_ssa_932_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s38 = asuint((asfloat(uint4(fxo_shared_3_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_950_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x)) < asuint(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_932_0.xy;
    r2.w = fxo_ssa_950_0.w;
    r5.xyzw = (asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw;
    r6.xy = fxo_tmp_ssa_s38.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_980_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_989_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_998_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_980_0.x, fxo_ssa_980_0.x, fxo_ssa_980_0.x, fxo_ssa_980_0.x)) < asuint(uint4(fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_980_0.xy;
    r2.w = fxo_ssa_998_0.w;
    r6.xy = fxo_ssa_989_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1028_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1037_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1046_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1028_0.x, fxo_ssa_1028_0.x, fxo_ssa_1028_0.x, fxo_ssa_1028_0.x)) < asuint(uint4(fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1028_0.xy;
    r2.w = fxo_ssa_1046_0.w;
    r6.xy = fxo_ssa_1037_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1076_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1085_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1094_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x)) < asuint(uint4(fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1076_0.xy;
    r2.w = fxo_ssa_1094_0.w;
    r6.xy = fxo_ssa_1085_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1124_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1133_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1142_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1124_0.x, fxo_ssa_1124_0.x, fxo_ssa_1124_0.x, fxo_ssa_1124_0.x)) < asuint(uint4(fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1124_0.xy;
    r2.w = fxo_ssa_1142_0.w;
    r6.xy = fxo_ssa_1133_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1172_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1181_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1190_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1172_0.x, fxo_ssa_1172_0.x, fxo_ssa_1172_0.x, fxo_ssa_1172_0.x)) < asuint(uint4(fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1172_0.xy;
    r2.w = fxo_ssa_1190_0.w;
    r6.xy = fxo_ssa_1181_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1220_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1238_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x)) < asuint(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1220_0.xy;
    r2.w = fxo_ssa_1238_0.w;
    r6.xy = fxo_tmp_ssa_s43.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_3_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1268_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1277_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1286_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x)) < asuint(uint4(fxo_ssa_1277_0.x, fxo_ssa_1277_0.x, fxo_ssa_1277_0.x, fxo_ssa_1277_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1268_0.xy;
    r2.w = fxo_ssa_1286_0.w;
    r5.xy = fxo_ssa_1277_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1316_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1325_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1334_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x)) < asuint(uint4(fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1316_0.xy;
    r2.w = fxo_ssa_1334_0.w;
    r5.xy = fxo_ssa_1325_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1364_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1373_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1382_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x)) < asuint(uint4(fxo_ssa_1373_0.x, fxo_ssa_1373_0.x, fxo_ssa_1373_0.x, fxo_ssa_1373_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1364_0.xy;
    r2.w = fxo_ssa_1382_0.w;
    r5.xy = fxo_ssa_1373_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1412_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1421_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1430_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1412_0.x, fxo_ssa_1412_0.x, fxo_ssa_1412_0.x, fxo_ssa_1412_0.x)) < asuint(uint4(fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1412_0.xy;
    r2.w = fxo_ssa_1430_0.w;
    r5.xy = fxo_ssa_1421_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1460_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1469_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1478_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1460_0.x, fxo_ssa_1460_0.x, fxo_ssa_1460_0.x, fxo_ssa_1460_0.x)) < asuint(uint4(fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1460_0.xy;
    r2.w = fxo_ssa_1478_0.w;
    r5.xy = fxo_ssa_1469_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1508_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1517_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1526_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x)) < asuint(uint4(fxo_ssa_1517_0.x, fxo_ssa_1517_0.x, fxo_ssa_1517_0.x, fxo_ssa_1517_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1508_0.xy;
    r2.w = fxo_ssa_1526_0.w;
    r5.xy = fxo_ssa_1517_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1556_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s48 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1574_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1556_0.x, fxo_ssa_1556_0.x, fxo_ssa_1556_0.x, fxo_ssa_1556_0.x)) < asuint(uint4(fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1556_0.xy;
    r2.w = fxo_ssa_1574_0.w;
    r5.xy = fxo_tmp_ssa_s48.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1614_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s50 = asuint((asfloat(uint4(fxo_shared_3_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1632_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1614_0.x, fxo_ssa_1614_0.x, fxo_ssa_1614_0.x, fxo_ssa_1614_0.x)) < asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1614_0.xy;
    r2.w = fxo_ssa_1632_0.w;
    r5.xy = fxo_tmp_ssa_s50.xy;
    r6.xyzw = (asuint(r4.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1662_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1671_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1680_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1662_0.x, fxo_ssa_1662_0.x, fxo_ssa_1662_0.x, fxo_ssa_1662_0.x)) < asuint(uint4(fxo_ssa_1671_0.x, fxo_ssa_1671_0.x, fxo_ssa_1671_0.x, fxo_ssa_1671_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1662_0.xy;
    r2.w = fxo_ssa_1680_0.w;
    r5.xy = fxo_ssa_1671_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1710_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1719_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1728_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1710_0.x, fxo_ssa_1710_0.x, fxo_ssa_1710_0.x, fxo_ssa_1710_0.x)) < asuint(uint4(fxo_ssa_1719_0.x, fxo_ssa_1719_0.x, fxo_ssa_1719_0.x, fxo_ssa_1719_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1710_0.xy;
    r2.w = fxo_ssa_1728_0.w;
    r5.xy = fxo_ssa_1719_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1758_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1767_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1776_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1758_0.x, fxo_ssa_1758_0.x, fxo_ssa_1758_0.x, fxo_ssa_1758_0.x)) < asuint(uint4(fxo_ssa_1767_0.x, fxo_ssa_1767_0.x, fxo_ssa_1767_0.x, fxo_ssa_1767_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1758_0.xy;
    r2.w = fxo_ssa_1776_0.w;
    r5.xy = fxo_ssa_1767_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1806_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1815_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1824_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1806_0.x, fxo_ssa_1806_0.x, fxo_ssa_1806_0.x, fxo_ssa_1806_0.x)) < asuint(uint4(fxo_ssa_1815_0.x, fxo_ssa_1815_0.x, fxo_ssa_1815_0.x, fxo_ssa_1815_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1806_0.xy;
    r2.w = fxo_ssa_1824_0.w;
    r5.xy = fxo_ssa_1815_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1854_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1863_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1872_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1854_0.x, fxo_ssa_1854_0.x, fxo_ssa_1854_0.x, fxo_ssa_1854_0.x)) < asuint(uint4(fxo_ssa_1863_0.x, fxo_ssa_1863_0.x, fxo_ssa_1863_0.x, fxo_ssa_1863_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1854_0.xy;
    r2.w = fxo_ssa_1872_0.w;
    r5.xy = fxo_ssa_1863_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1902_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1911_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1920_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1902_0.x, fxo_ssa_1902_0.x, fxo_ssa_1902_0.x, fxo_ssa_1902_0.x)) < asuint(uint4(fxo_ssa_1911_0.x, fxo_ssa_1911_0.x, fxo_ssa_1911_0.x, fxo_ssa_1911_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1902_0.xy;
    r2.w = fxo_ssa_1920_0.w;
    r5.xy = fxo_ssa_1911_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1950_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s53 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1968_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1950_0.x, fxo_ssa_1950_0.x, fxo_ssa_1950_0.x, fxo_ssa_1950_0.x)) < asuint(uint4(fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1950_0.xy;
    r2.w = fxo_ssa_1968_0.w;
    r5.xy = fxo_tmp_ssa_s53.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r6.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1998_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2007_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2016_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1998_0.x, fxo_ssa_1998_0.x, fxo_ssa_1998_0.x, fxo_ssa_1998_0.x)) < asuint(uint4(fxo_ssa_2007_0.x, fxo_ssa_2007_0.x, fxo_ssa_2007_0.x, fxo_ssa_2007_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_1998_0.xy;
    r2.w = fxo_ssa_2016_0.w;
    r5.xy = fxo_ssa_2007_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2046_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s57 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2064_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2046_0.x, fxo_ssa_2046_0.x, fxo_ssa_2046_0.x, fxo_ssa_2046_0.x)) < asuint(uint4(fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2046_0.xy;
    r2.w = fxo_ssa_2064_0.w;
    r5.xy = fxo_tmp_ssa_s57.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2094_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2103_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2112_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2094_0.x, fxo_ssa_2094_0.x, fxo_ssa_2094_0.x, fxo_ssa_2094_0.x)) < asuint(uint4(fxo_ssa_2103_0.x, fxo_ssa_2103_0.x, fxo_ssa_2103_0.x, fxo_ssa_2103_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2094_0.xy;
    r2.w = fxo_ssa_2112_0.w;
    r5.xy = fxo_ssa_2103_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2142_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2151_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2160_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2142_0.x, fxo_ssa_2142_0.x, fxo_ssa_2142_0.x, fxo_ssa_2142_0.x)) < asuint(uint4(fxo_ssa_2151_0.x, fxo_ssa_2151_0.x, fxo_ssa_2151_0.x, fxo_ssa_2151_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2142_0.xy;
    r2.w = fxo_ssa_2160_0.w;
    r5.xy = fxo_ssa_2151_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2190_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2199_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2208_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2190_0.x, fxo_ssa_2190_0.x, fxo_ssa_2190_0.x, fxo_ssa_2190_0.x)) < asuint(uint4(fxo_ssa_2199_0.x, fxo_ssa_2199_0.x, fxo_ssa_2199_0.x, fxo_ssa_2199_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2190_0.xy;
    r2.w = fxo_ssa_2208_0.w;
    r5.xy = fxo_ssa_2199_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2238_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2247_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2256_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2238_0.x, fxo_ssa_2238_0.x, fxo_ssa_2238_0.x, fxo_ssa_2238_0.x)) < asuint(uint4(fxo_ssa_2247_0.x, fxo_ssa_2247_0.x, fxo_ssa_2247_0.x, fxo_ssa_2247_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2238_0.xy;
    r2.w = fxo_ssa_2256_0.w;
    r5.xy = fxo_ssa_2247_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2286_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2295_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2304_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2286_0.x, fxo_ssa_2286_0.x, fxo_ssa_2286_0.x, fxo_ssa_2286_0.x)) < asuint(uint4(fxo_ssa_2295_0.x, fxo_ssa_2295_0.x, fxo_ssa_2295_0.x, fxo_ssa_2295_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2286_0.xy;
    r2.w = fxo_ssa_2304_0.w;
    r5.xy = fxo_ssa_2295_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2334_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2343_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2352_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2334_0.x, fxo_ssa_2334_0.x, fxo_ssa_2334_0.x, fxo_ssa_2334_0.x)) < asuint(uint4(fxo_ssa_2343_0.x, fxo_ssa_2343_0.x, fxo_ssa_2343_0.x, fxo_ssa_2343_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_2334_0.xy;
    r2.w = fxo_ssa_2352_0.w;
    r5.xy = fxo_ssa_2343_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.y = ((r0.yyyy & (1024u).xxxx)).y;
    uint4 fxo_tmp_ssa_s59 = ((uint4)((asuint(r0.yyyy) & ~(((0xffffffffu >> ((32u - min(asuint((9u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((9u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((9u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((9u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    r0.y = fxo_tmp_ssa_s59.y;
    r0.y = (asint((r0.yyyy + (512u).xxxx))).y;
    uint4 fxo_tmp_ssa_s60 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s61 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(uint4((asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4((asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(uint4((asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(uint4((asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x, (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s62 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y)) < asuint(uint4(fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x)))) ? 0xffffffffu : 0u)));
    r2.x = (asuint(r0.yyyy) ^ asuint((1023u).xxxx)).x;
    r2.y = fxo_tmp_ssa_s60.y;
    r2.w = fxo_tmp_ssa_s60.w;
    r3.y = fxo_tmp_ssa_s62.y;
    r5.xy = fxo_tmp_ssa_s61.xy;
    if (asuint((r3.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r0.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r0.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.ywyy).x;
        fxo_shared_3_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2461_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s63 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2479_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2461_0.x, fxo_ssa_2461_0.x, fxo_ssa_2461_0.x, fxo_ssa_2461_0.x)) < asuint(uint4(fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2479_0.y;
    r2.xy = fxo_ssa_2461_0.xy;
    r5.xy = fxo_tmp_ssa_s63.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2509_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2518_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2527_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2509_0.x, fxo_ssa_2509_0.x, fxo_ssa_2509_0.x, fxo_ssa_2509_0.x)) < asuint(uint4(fxo_ssa_2518_0.x, fxo_ssa_2518_0.x, fxo_ssa_2518_0.x, fxo_ssa_2518_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2527_0.y;
    r2.xy = fxo_ssa_2509_0.xy;
    r5.xy = fxo_ssa_2518_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_3_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_3_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2557_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s65 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2575_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2557_0.x, fxo_ssa_2557_0.x, fxo_ssa_2557_0.x, fxo_ssa_2557_0.x)) < asuint(uint4(fxo_tmp_ssa_s65.z, fxo_tmp_ssa_s65.z, fxo_tmp_ssa_s65.z, fxo_tmp_ssa_s65.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2575_0.y;
    r2.xy = fxo_ssa_2557_0.xy;
    r4.zw = fxo_tmp_ssa_s65.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_3_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_3_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2605_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s67 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2623_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2605_0.x, fxo_ssa_2605_0.x, fxo_ssa_2605_0.x, fxo_ssa_2605_0.x)) < asuint(uint4(fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.y, fxo_tmp_ssa_s67.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2623_0.y;
    r2.xy = fxo_ssa_2605_0.xy;
    r4.yz = fxo_tmp_ssa_s67.yz;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.yzyy).x;
        fxo_shared_3_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.yzyy).y;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2653_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2662_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2671_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2653_0.x, fxo_ssa_2653_0.x, fxo_ssa_2653_0.x, fxo_ssa_2653_0.x)) < asuint(uint4(fxo_ssa_2662_0.x, fxo_ssa_2662_0.x, fxo_ssa_2662_0.x, fxo_ssa_2662_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2671_0.y;
    r2.xy = fxo_ssa_2653_0.xy;
    r4.xy = fxo_ssa_2662_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_3_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2701_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s69 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2719_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2701_0.x, fxo_ssa_2701_0.x, fxo_ssa_2701_0.x, fxo_ssa_2701_0.x)) < asuint(uint4(fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.y, fxo_tmp_ssa_s69.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2719_0.y;
    r2.xy = fxo_ssa_2701_0.xy;
    r3.y = fxo_tmp_ssa_s69.y;
    r3.w = fxo_tmp_ssa_s69.w;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.ywyy).x;
        fxo_shared_3_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.ywyy).y;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s71 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2758_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2767_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s71.z, fxo_tmp_ssa_s71.z, fxo_tmp_ssa_s71.z, fxo_tmp_ssa_s71.z)) < asuint(uint4(fxo_ssa_2758_0.x, fxo_ssa_2758_0.x, fxo_ssa_2758_0.x, fxo_ssa_2758_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2767_0.y;
    r1.zw = fxo_tmp_ssa_s71.zw;
    r2.xy = fxo_ssa_2758_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_3_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s73 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s74 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s75 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s73.y, fxo_tmp_ssa_s73.y, fxo_tmp_ssa_s73.y, fxo_tmp_ssa_s73.y)) < asuint(uint4(fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x, fxo_tmp_ssa_s74.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s75.y;
    r1.yz = fxo_tmp_ssa_s73.yz;
    r2.xy = fxo_tmp_ssa_s74.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_3_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.yzyy).x;
        fxo_shared_3_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.yzyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2845_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2854_0 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2863_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2845_0.x, fxo_ssa_2845_0.x, fxo_ssa_2845_0.x, fxo_ssa_2845_0.x)) < asuint(uint4(fxo_ssa_2854_0.z, fxo_ssa_2854_0.z, fxo_ssa_2854_0.z, fxo_ssa_2854_0.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2863_0.y;
    r1.xy = fxo_ssa_2845_0.xy;
    r1.zw = fxo_ssa_2854_0.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_3_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_3_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s76 = asuint((asfloat(uint4(fxo_shared_3_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s76.y)).x;
    g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s76.z)).x;
    r0.yz = fxo_tmp_ssa_s76.yz;
    return;
}


[numthreads(128, 1, 1)]
void fxo_entry1(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    r0.x = (((uint4(groupID, 0u).xxxx * (128u).xxxx) + groupIndex.xxxx)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(r0.xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x)) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f)));
    fxo_shared_0_0[(groupID.x * 128u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x;
    fxo_shared_0_0[(groupID.x * 128u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.yz = fxo_tmp_ssa_s4.yz;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    int4 fxo_tmp_expr_s5 = (groupIndex.xxxx * (2u).xxxx);
    int4 fxo_tmp_expr_s6 = (fxo_tmp_expr_s5 + (1u).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x)) < asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)))) ? 0xffffffffu : 0u)));
    r0.z = asuint(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx)).z;
    r0.w = (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w;
    r1.xy = fxo_tmp_ssa_s7.xy;
    r1.zw = fxo_tmp_ssa_s8.zw;
    r2.x = fxo_tmp_ssa_s9.x;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = ((r0.yyyy & uint4(252u, 248u, 240u, 224u))).xyzw;
    uint4 fxo_tmp_ssa_s10 = ((uint4)((asuint(r1) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r1.xyzw = fxo_tmp_ssa_s10.xyzw;
    r1.xyzw = (asint((r1 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_204_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(fxo_shared_0_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_222_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x)) < asuint(uint4(fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z)))) ? 0xffffffffu : 0u)));
    r2.xyzw = (asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r3.xy = fxo_ssa_204_0.xy;
    r3.zw = fxo_tmp_ssa_s12.zw;
    r4.x = fxo_ssa_222_0.x;
    if (asuint((r4.xxxx).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_252_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_261_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_270_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x)) < asuint(uint4(fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_270_0.x;
    r3.xy = fxo_ssa_252_0.xy;
    r3.zw = fxo_ssa_261_0.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_300_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_309_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_318_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x)) < asuint(uint4(fxo_ssa_309_0.z, fxo_ssa_309_0.z, fxo_ssa_309_0.z, fxo_ssa_309_0.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_318_0.x;
    r3.xy = fxo_ssa_300_0.xy;
    r3.zw = fxo_ssa_309_0.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_348_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_357_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_366_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x)) < asuint(uint4(fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_348_0.xy;
    r3.xy = fxo_ssa_357_0.xy;
    r3.z = fxo_ssa_366_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_396_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_405_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_414_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x)) < asuint(uint4(fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_396_0.xy;
    r3.xy = fxo_ssa_405_0.xy;
    r3.z = fxo_ssa_414_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_444_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s25 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_462_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x)) < asuint(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_444_0.xy;
    r3.xy = fxo_tmp_ssa_s25.xy;
    r3.z = fxo_ssa_462_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_502_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(fxo_shared_0_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_520_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x)) < asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_502_0.xy;
    r2.w = fxo_ssa_520_0.w;
    r3.xyzw = (asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r4.xy = fxo_tmp_ssa_s27.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_550_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_559_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_568_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x)) < asuint(uint4(fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_550_0.xy;
    r2.w = fxo_ssa_568_0.w;
    r4.xy = fxo_ssa_559_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_598_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_607_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_616_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x)) < asuint(uint4(fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_598_0.xy;
    r2.w = fxo_ssa_616_0.w;
    r4.xy = fxo_ssa_607_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_646_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_664_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x)) < asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_646_0.xy;
    r2.w = fxo_ssa_664_0.w;
    r4.xy = fxo_tmp_ssa_s30.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_694_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_703_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_712_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x)) < asuint(uint4(fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_694_0.xy;
    r2.w = fxo_ssa_712_0.w;
    r4.xy = fxo_ssa_703_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_742_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_751_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_760_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x)) < asuint(uint4(fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_742_0.xy;
    r2.w = fxo_ssa_760_0.w;
    r4.xy = fxo_ssa_751_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_790_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_799_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_808_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x)) < asuint(uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_790_0.xy;
    r2.w = fxo_ssa_808_0.w;
    r4.xy = fxo_ssa_799_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_838_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_847_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_856_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x)) < asuint(uint4(fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_838_0.xy;
    r2.w = fxo_ssa_856_0.w;
    r4.xy = fxo_ssa_847_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyw = ((r0.yyyy & uint4(192u, 128u, 0u, 192u))).xyw;
    uint4 fxo_tmp_ssa_s36 = ((uint4)((asuint(r2.xyxw) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 0u, 5u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 0u, 5u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 0u, 5u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 0u, 5u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r2.xy = fxo_tmp_ssa_s36.xy;
    r2.w = fxo_tmp_ssa_s36.w;
    r2.xyw = (asint((r2.xyxw + uint4(32u, 64u, 0u, 32u)))).xyw;
    uint4 fxo_ssa_932_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s38 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4((asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4((asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x, (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_950_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x)) < asuint(uint4(fxo_tmp_ssa_s38.z, fxo_tmp_ssa_s38.z, fxo_tmp_ssa_s38.z, fxo_tmp_ssa_s38.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_950_0.y;
    r4.xyz = (asuint(r2.xywx) ^ asuint(uint4(63u, 127u, 32u, 0u))).xyz;
    r5.xy = fxo_ssa_932_0.xy;
    r5.zw = fxo_tmp_ssa_s38.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.zwzz).x;
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.zwzz).y;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s40 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_989_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_998_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s40.x)) < asuint(uint4(fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_998_0.y;
    r4.x = fxo_tmp_ssa_s40.x;
    r4.w = fxo_tmp_ssa_s40.w;
    r5.xy = fxo_ssa_989_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_0_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1037_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1046_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)) < asuint(uint4(fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1046_0.y;
    r4.x = fxo_tmp_ssa_s43.x;
    r4.w = fxo_tmp_ssa_s43.w;
    r5.xy = fxo_ssa_1037_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1076_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1085_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1094_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x)) < asuint(uint4(fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1094_0.y;
    r4.x = fxo_ssa_1076_0.x;
    r4.w = fxo_ssa_1076_0.w;
    r5.xy = fxo_ssa_1085_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s47 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1133_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1142_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x)) < asuint(uint4(fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1142_0.y;
    r4.x = fxo_tmp_ssa_s47.x;
    r4.w = fxo_tmp_ssa_s47.w;
    r5.xy = fxo_ssa_1133_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s50 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1181_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1190_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)) < asuint(uint4(fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1190_0.y;
    r4.x = fxo_tmp_ssa_s50.x;
    r4.w = fxo_tmp_ssa_s50.w;
    r5.xy = fxo_ssa_1181_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1220_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(uint4(r4.y, r4.y, r4.y, r4.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r4.y, r4.y, r4.y, r4.y)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(uint4(r4.y, r4.y, r4.y, r4.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(uint4(r4.y, r4.y, r4.y, r4.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1238_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x)) < asuint(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1238_0.y;
    r4.x = fxo_ssa_1220_0.x;
    r4.w = fxo_ssa_1220_0.w;
    r5.xy = fxo_tmp_ssa_s52.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_0_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_0_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_0_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1268_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s54 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1286_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x)) < asuint(uint4(fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x, fxo_tmp_ssa_s54.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1286_0.y;
    r2.xy = fxo_ssa_1268_0.xy;
    r4.xy = fxo_tmp_ssa_s54.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1316_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1325_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1334_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x)) < asuint(uint4(fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1334_0.y;
    r2.xy = fxo_ssa_1316_0.xy;
    r4.xy = fxo_ssa_1325_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_0_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_0_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1364_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s57 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1382_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x)) < asuint(uint4(fxo_tmp_ssa_s57.y, fxo_tmp_ssa_s57.y, fxo_tmp_ssa_s57.y, fxo_tmp_ssa_s57.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1382_0.y;
    r2.xy = fxo_ssa_1364_0.xy;
    r3.y = fxo_tmp_ssa_s57.y;
    r3.w = fxo_tmp_ssa_s57.w;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.ywyy).x;
        fxo_shared_0_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.ywyy).y;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1412_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1421_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1430_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1412_0.z, fxo_ssa_1412_0.z, fxo_ssa_1412_0.z, fxo_ssa_1412_0.z)) < asuint(uint4(fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1430_0.y;
    r1.zw = fxo_ssa_1412_0.zw;
    r2.xy = fxo_ssa_1421_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_0_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s60 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1469_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1478_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y)) < asuint(uint4(fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1478_0.y;
    r1.yz = fxo_tmp_ssa_s60.yz;
    r2.xy = fxo_ssa_1469_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_0_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.yzyy).x;
        fxo_shared_0_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.yzyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1508_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1517_0 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1526_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x)) < asuint(uint4(fxo_ssa_1517_0.z, fxo_ssa_1517_0.z, fxo_ssa_1517_0.z, fxo_ssa_1517_0.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1526_0.y;
    r1.xy = fxo_ssa_1508_0.xy;
    r1.zw = fxo_ssa_1517_0.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_0_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_0_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s62 = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y, fxo_tmp_ssa_s62.y)).x;
    g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s62.z, fxo_tmp_ssa_s62.z, fxo_tmp_ssa_s62.z, fxo_tmp_ssa_s62.z)).x;
    r0.yz = fxo_tmp_ssa_s62.yz;
    return;
}


[numthreads(1024, 1, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    r0.x = (((uint4(groupID, 0u).xxxx * (2048u).xxxx) + groupIndex.xxxx)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(r0.xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x)) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f)));
    fxo_shared_4_0[(groupID.x * 2048u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x;
    fxo_shared_4_0[(groupID.x * 2048u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).y;
    r0.yz = fxo_tmp_ssa_s4.yz;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r0.y = (asint((r0.xxxx + (1024u).xxxx))).y;
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(((asuint(r0.yyyy) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_keys[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_values[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s8 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s7.y)) : float4(0.0f, 0.0f, asfloat(4294967295u), asfloat(4294967295u))));
    fxo_shared_4_0[((groupID.x * 2048u + groupIndex) + 1024u)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)).x;
    fxo_shared_4_0[((groupID.x * 2048u + groupIndex) + 1024u)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.zw = fxo_tmp_ssa_s8.zw;
    r1.x = fxo_tmp_ssa_s6.x;
    r1.y = fxo_tmp_ssa_s7.y;
    r0.z = (groupIndex.xxxx << ((1u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s9 = ((uint4)((asuint(uint4(1u, 1024u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 10u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 10u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 10u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 10u, 0u, 0u)), 32u) != 0u))) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u)))));
    uint4 fxo_tmp_ssa_s10 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s11 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4((asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4((asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4((asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4((asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z, (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x)) < asuint(uint4(fxo_tmp_ssa_s11.z, fxo_tmp_ssa_s11.z, fxo_tmp_ssa_s11.z, fxo_tmp_ssa_s11.z)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_tmp_ssa_s12.w;
    r1.xy = fxo_tmp_ssa_s9.xy;
    r1.zw = (asuint(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.y)) ^ asuint(uint4(0u, 0u, 1u, 2047u))).zw;
    r2.xy = fxo_tmp_ssa_s10.xy;
    r2.zw = fxo_tmp_ssa_s11.zw;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.zwzz).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.zwzz).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyzw = ((r0.zzzz & uint4(2044u, 2040u, 2032u, 2016u))).xyzw;
    uint4 fxo_tmp_ssa_s13 = ((uint4)((asuint(r2) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r2.xyzw = fxo_tmp_ssa_s13.xyzw;
    r2.xyzw = (asint((r2 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_276_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s15 = asuint((asfloat(uint4(fxo_shared_4_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_294_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.x)) < asuint(uint4(fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s15.z)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_294_0.w;
    r3.xyzw = (asuint(r2.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r4.xy = fxo_ssa_276_0.xy;
    r4.zw = fxo_tmp_ssa_s15.zw;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_4_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_4_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_324_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_333_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_342_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_324_0.x, fxo_ssa_324_0.x, fxo_ssa_324_0.x, fxo_ssa_324_0.x)) < asuint(uint4(fxo_ssa_333_0.z, fxo_ssa_333_0.z, fxo_ssa_333_0.z, fxo_ssa_333_0.z)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_342_0.w;
    r4.xy = fxo_ssa_324_0.xy;
    r4.zw = fxo_ssa_333_0.zw;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_372_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_381_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_390_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_372_0.x, fxo_ssa_372_0.x, fxo_ssa_372_0.x, fxo_ssa_372_0.x)) < asuint(uint4(fxo_ssa_381_0.z, fxo_ssa_381_0.z, fxo_ssa_381_0.z, fxo_ssa_381_0.z)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_390_0.w;
    r4.xy = fxo_ssa_372_0.xy;
    r4.zw = fxo_ssa_381_0.zw;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_4_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_4_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_420_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_429_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_438_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_420_0.x, fxo_ssa_420_0.x, fxo_ssa_420_0.x, fxo_ssa_420_0.x)) < asuint(uint4(fxo_ssa_429_0.x, fxo_ssa_429_0.x, fxo_ssa_429_0.x, fxo_ssa_429_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_438_0.w;
    r3.xy = fxo_ssa_420_0.xy;
    r4.xy = fxo_ssa_429_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_468_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_477_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_486_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_468_0.x, fxo_ssa_468_0.x, fxo_ssa_468_0.x, fxo_ssa_468_0.x)) < asuint(uint4(fxo_ssa_477_0.x, fxo_ssa_477_0.x, fxo_ssa_477_0.x, fxo_ssa_477_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_486_0.w;
    r3.xy = fxo_ssa_468_0.xy;
    r4.xy = fxo_ssa_477_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_516_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s28 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.w, r3.w, r3.w, r3.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_534_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_516_0.x, fxo_ssa_516_0.x, fxo_ssa_516_0.x, fxo_ssa_516_0.x)) < asuint(uint4(fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_534_0.w;
    r3.xy = fxo_ssa_516_0.xy;
    r4.xy = fxo_tmp_ssa_s28.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_4_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_574_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_4_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_592_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_574_0.x, fxo_ssa_574_0.x, fxo_ssa_574_0.x, fxo_ssa_574_0.x)) < asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_592_0.w;
    r3.xy = fxo_ssa_574_0.xy;
    r4.xyzw = (asuint(r2.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r5.xy = fxo_tmp_ssa_s30.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_622_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_631_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_640_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_622_0.x, fxo_ssa_622_0.x, fxo_ssa_622_0.x, fxo_ssa_622_0.x)) < asuint(uint4(fxo_ssa_631_0.x, fxo_ssa_631_0.x, fxo_ssa_631_0.x, fxo_ssa_631_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_640_0.w;
    r3.xy = fxo_ssa_622_0.xy;
    r5.xy = fxo_ssa_631_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_670_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_679_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_688_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_670_0.x, fxo_ssa_670_0.x, fxo_ssa_670_0.x, fxo_ssa_670_0.x)) < asuint(uint4(fxo_ssa_679_0.x, fxo_ssa_679_0.x, fxo_ssa_679_0.x, fxo_ssa_679_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_688_0.w;
    r3.xy = fxo_ssa_670_0.xy;
    r5.xy = fxo_ssa_679_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_718_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s33 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_736_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_718_0.x, fxo_ssa_718_0.x, fxo_ssa_718_0.x, fxo_ssa_718_0.x)) < asuint(uint4(fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.x, fxo_tmp_ssa_s33.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_736_0.w;
    r3.xy = fxo_ssa_718_0.xy;
    r5.xy = fxo_tmp_ssa_s33.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_766_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_775_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_784_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_766_0.x, fxo_ssa_766_0.x, fxo_ssa_766_0.x, fxo_ssa_766_0.x)) < asuint(uint4(fxo_ssa_775_0.x, fxo_ssa_775_0.x, fxo_ssa_775_0.x, fxo_ssa_775_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_784_0.w;
    r3.xy = fxo_ssa_766_0.xy;
    r5.xy = fxo_ssa_775_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_814_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_823_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_832_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_814_0.x, fxo_ssa_814_0.x, fxo_ssa_814_0.x, fxo_ssa_814_0.x)) < asuint(uint4(fxo_ssa_823_0.x, fxo_ssa_823_0.x, fxo_ssa_823_0.x, fxo_ssa_823_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_832_0.w;
    r3.xy = fxo_ssa_814_0.xy;
    r5.xy = fxo_ssa_823_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_862_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_871_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_880_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_862_0.x, fxo_ssa_862_0.x, fxo_ssa_862_0.x, fxo_ssa_862_0.x)) < asuint(uint4(fxo_ssa_871_0.x, fxo_ssa_871_0.x, fxo_ssa_871_0.x, fxo_ssa_871_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_880_0.w;
    r3.xy = fxo_ssa_862_0.xy;
    r5.xy = fxo_ssa_871_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_910_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_919_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_928_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_910_0.x, fxo_ssa_910_0.x, fxo_ssa_910_0.x, fxo_ssa_910_0.x)) < asuint(uint4(fxo_ssa_919_0.x, fxo_ssa_919_0.x, fxo_ssa_919_0.x, fxo_ssa_919_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_928_0.w;
    r3.xy = fxo_ssa_910_0.xy;
    r5.xy = fxo_ssa_919_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xyzw = ((r0.zzzz & uint4(1984u, 1920u, 1792u, 1536u))).xyzw;
    uint4 fxo_tmp_ssa_s39 = ((uint4)((asuint(r5) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r5.xyzw = fxo_tmp_ssa_s39.xyzw;
    r5.xyzw = (asint((r5 + uint4(32u, 64u, 128u, 256u)))).xyzw;
    uint4 fxo_ssa_1004_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s41 = asuint((asfloat(uint4(fxo_shared_4_0[asuint((asuint(r5.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r5.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint((asuint(r5.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r5.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1022_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1004_0.x, fxo_ssa_1004_0.x, fxo_ssa_1004_0.x, fxo_ssa_1004_0.x)) < asuint(uint4(fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s41.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1022_0.w;
    r3.xy = fxo_ssa_1004_0.xy;
    r6.xyzw = (asuint(r5.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw;
    r7.xy = fxo_tmp_ssa_s41.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1052_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1061_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1070_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1052_0.x, fxo_ssa_1052_0.x, fxo_ssa_1052_0.x, fxo_ssa_1052_0.x)) < asuint(uint4(fxo_ssa_1061_0.x, fxo_ssa_1061_0.x, fxo_ssa_1061_0.x, fxo_ssa_1061_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1070_0.w;
    r3.xy = fxo_ssa_1052_0.xy;
    r7.xy = fxo_ssa_1061_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1100_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1109_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1118_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1100_0.x, fxo_ssa_1100_0.x, fxo_ssa_1100_0.x, fxo_ssa_1100_0.x)) < asuint(uint4(fxo_ssa_1109_0.x, fxo_ssa_1109_0.x, fxo_ssa_1109_0.x, fxo_ssa_1109_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1118_0.w;
    r3.xy = fxo_ssa_1100_0.xy;
    r7.xy = fxo_ssa_1109_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1148_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1157_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1166_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1148_0.x, fxo_ssa_1148_0.x, fxo_ssa_1148_0.x, fxo_ssa_1148_0.x)) < asuint(uint4(fxo_ssa_1157_0.x, fxo_ssa_1157_0.x, fxo_ssa_1157_0.x, fxo_ssa_1157_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1166_0.w;
    r3.xy = fxo_ssa_1148_0.xy;
    r7.xy = fxo_ssa_1157_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1196_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1205_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1214_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1196_0.x, fxo_ssa_1196_0.x, fxo_ssa_1196_0.x, fxo_ssa_1196_0.x)) < asuint(uint4(fxo_ssa_1205_0.x, fxo_ssa_1205_0.x, fxo_ssa_1205_0.x, fxo_ssa_1205_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1214_0.w;
    r3.xy = fxo_ssa_1196_0.xy;
    r7.xy = fxo_ssa_1205_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1244_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1253_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1262_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1244_0.x, fxo_ssa_1244_0.x, fxo_ssa_1244_0.x, fxo_ssa_1244_0.x)) < asuint(uint4(fxo_ssa_1253_0.x, fxo_ssa_1253_0.x, fxo_ssa_1253_0.x, fxo_ssa_1253_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1262_0.w;
    r3.xy = fxo_ssa_1244_0.xy;
    r7.xy = fxo_ssa_1253_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1292_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s46 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1310_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1292_0.x, fxo_ssa_1292_0.x, fxo_ssa_1292_0.x, fxo_ssa_1292_0.x)) < asuint(uint4(fxo_tmp_ssa_s46.x, fxo_tmp_ssa_s46.x, fxo_tmp_ssa_s46.x, fxo_tmp_ssa_s46.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1310_0.w;
    r3.xy = fxo_ssa_1292_0.xy;
    r7.xy = fxo_tmp_ssa_s46.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_4_0[asuint(r6.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r6.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1340_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1349_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1358_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1340_0.x, fxo_ssa_1340_0.x, fxo_ssa_1340_0.x, fxo_ssa_1340_0.x)) < asuint(uint4(fxo_ssa_1349_0.x, fxo_ssa_1349_0.x, fxo_ssa_1349_0.x, fxo_ssa_1349_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1358_0.w;
    r3.xy = fxo_ssa_1340_0.xy;
    r6.xy = fxo_ssa_1349_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1388_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1397_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1406_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1388_0.x, fxo_ssa_1388_0.x, fxo_ssa_1388_0.x, fxo_ssa_1388_0.x)) < asuint(uint4(fxo_ssa_1397_0.x, fxo_ssa_1397_0.x, fxo_ssa_1397_0.x, fxo_ssa_1397_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1406_0.w;
    r3.xy = fxo_ssa_1388_0.xy;
    r6.xy = fxo_ssa_1397_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1436_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1445_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1454_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1436_0.x, fxo_ssa_1436_0.x, fxo_ssa_1436_0.x, fxo_ssa_1436_0.x)) < asuint(uint4(fxo_ssa_1445_0.x, fxo_ssa_1445_0.x, fxo_ssa_1445_0.x, fxo_ssa_1445_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1454_0.w;
    r3.xy = fxo_ssa_1436_0.xy;
    r6.xy = fxo_ssa_1445_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1484_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1493_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1502_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1484_0.x, fxo_ssa_1484_0.x, fxo_ssa_1484_0.x, fxo_ssa_1484_0.x)) < asuint(uint4(fxo_ssa_1493_0.x, fxo_ssa_1493_0.x, fxo_ssa_1493_0.x, fxo_ssa_1493_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1502_0.w;
    r3.xy = fxo_ssa_1484_0.xy;
    r6.xy = fxo_ssa_1493_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1532_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1541_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1550_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1532_0.x, fxo_ssa_1532_0.x, fxo_ssa_1532_0.x, fxo_ssa_1532_0.x)) < asuint(uint4(fxo_ssa_1541_0.x, fxo_ssa_1541_0.x, fxo_ssa_1541_0.x, fxo_ssa_1541_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1550_0.w;
    r3.xy = fxo_ssa_1532_0.xy;
    r6.xy = fxo_ssa_1541_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1580_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1589_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1598_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1580_0.x, fxo_ssa_1580_0.x, fxo_ssa_1580_0.x, fxo_ssa_1580_0.x)) < asuint(uint4(fxo_ssa_1589_0.x, fxo_ssa_1589_0.x, fxo_ssa_1589_0.x, fxo_ssa_1589_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1598_0.w;
    r3.xy = fxo_ssa_1580_0.xy;
    r6.xy = fxo_ssa_1589_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1628_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s51 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1646_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1628_0.x, fxo_ssa_1628_0.x, fxo_ssa_1628_0.x, fxo_ssa_1628_0.x)) < asuint(uint4(fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s51.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1646_0.w;
    r3.xy = fxo_ssa_1628_0.xy;
    r6.xy = fxo_tmp_ssa_s51.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1686_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s53 = asuint((asfloat(uint4(fxo_shared_4_0[asuint((asuint(r5.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r5.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint((asuint(r5.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint((asuint(r5.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1704_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1686_0.x, fxo_ssa_1686_0.x, fxo_ssa_1686_0.x, fxo_ssa_1686_0.x)) < asuint(uint4(fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x, fxo_tmp_ssa_s53.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1704_0.w;
    r3.xy = fxo_ssa_1686_0.xy;
    r6.xy = fxo_tmp_ssa_s53.xy;
    r7.xyzw = (asuint(r5.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1734_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1743_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1752_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1734_0.x, fxo_ssa_1734_0.x, fxo_ssa_1734_0.x, fxo_ssa_1734_0.x)) < asuint(uint4(fxo_ssa_1743_0.x, fxo_ssa_1743_0.x, fxo_ssa_1743_0.x, fxo_ssa_1743_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1752_0.w;
    r3.xy = fxo_ssa_1734_0.xy;
    r6.xy = fxo_ssa_1743_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1782_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1791_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1800_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1782_0.x, fxo_ssa_1782_0.x, fxo_ssa_1782_0.x, fxo_ssa_1782_0.x)) < asuint(uint4(fxo_ssa_1791_0.x, fxo_ssa_1791_0.x, fxo_ssa_1791_0.x, fxo_ssa_1791_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1800_0.w;
    r3.xy = fxo_ssa_1782_0.xy;
    r6.xy = fxo_ssa_1791_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1830_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1839_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1848_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1830_0.x, fxo_ssa_1830_0.x, fxo_ssa_1830_0.x, fxo_ssa_1830_0.x)) < asuint(uint4(fxo_ssa_1839_0.x, fxo_ssa_1839_0.x, fxo_ssa_1839_0.x, fxo_ssa_1839_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1848_0.w;
    r3.xy = fxo_ssa_1830_0.xy;
    r6.xy = fxo_ssa_1839_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1878_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1887_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1896_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1878_0.x, fxo_ssa_1878_0.x, fxo_ssa_1878_0.x, fxo_ssa_1878_0.x)) < asuint(uint4(fxo_ssa_1887_0.x, fxo_ssa_1887_0.x, fxo_ssa_1887_0.x, fxo_ssa_1887_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1896_0.w;
    r3.xy = fxo_ssa_1878_0.xy;
    r6.xy = fxo_ssa_1887_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1926_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1935_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1944_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1926_0.x, fxo_ssa_1926_0.x, fxo_ssa_1926_0.x, fxo_ssa_1926_0.x)) < asuint(uint4(fxo_ssa_1935_0.x, fxo_ssa_1935_0.x, fxo_ssa_1935_0.x, fxo_ssa_1935_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1944_0.w;
    r3.xy = fxo_ssa_1926_0.xy;
    r6.xy = fxo_ssa_1935_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1974_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1983_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1992_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1974_0.x, fxo_ssa_1974_0.x, fxo_ssa_1974_0.x, fxo_ssa_1974_0.x)) < asuint(uint4(fxo_ssa_1983_0.x, fxo_ssa_1983_0.x, fxo_ssa_1983_0.x, fxo_ssa_1983_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_1992_0.w;
    r3.xy = fxo_ssa_1974_0.xy;
    r6.xy = fxo_ssa_1983_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s55 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s56 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s57 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x, fxo_tmp_ssa_s55.x)) < asuint(uint4(fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_tmp_ssa_s57.w;
    r3.xy = fxo_tmp_ssa_s55.xy;
    r6.xy = fxo_tmp_ssa_s56.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2070_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2079_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2088_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2070_0.x, fxo_ssa_2070_0.x, fxo_ssa_2070_0.x, fxo_ssa_2070_0.x)) < asuint(uint4(fxo_ssa_2079_0.x, fxo_ssa_2079_0.x, fxo_ssa_2079_0.x, fxo_ssa_2079_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2088_0.w;
    r3.xy = fxo_ssa_2070_0.xy;
    r6.xy = fxo_ssa_2079_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2118_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2127_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2136_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2118_0.x, fxo_ssa_2118_0.x, fxo_ssa_2118_0.x, fxo_ssa_2118_0.x)) < asuint(uint4(fxo_ssa_2127_0.x, fxo_ssa_2127_0.x, fxo_ssa_2127_0.x, fxo_ssa_2127_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2136_0.w;
    r3.xy = fxo_ssa_2118_0.xy;
    r6.xy = fxo_ssa_2127_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2166_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2175_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2184_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2166_0.x, fxo_ssa_2166_0.x, fxo_ssa_2166_0.x, fxo_ssa_2166_0.x)) < asuint(uint4(fxo_ssa_2175_0.x, fxo_ssa_2175_0.x, fxo_ssa_2175_0.x, fxo_ssa_2175_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2184_0.w;
    r3.xy = fxo_ssa_2166_0.xy;
    r6.xy = fxo_ssa_2175_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2214_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2223_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2232_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2214_0.x, fxo_ssa_2214_0.x, fxo_ssa_2214_0.x, fxo_ssa_2214_0.x)) < asuint(uint4(fxo_ssa_2223_0.x, fxo_ssa_2223_0.x, fxo_ssa_2223_0.x, fxo_ssa_2223_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2232_0.w;
    r3.xy = fxo_ssa_2214_0.xy;
    r6.xy = fxo_ssa_2223_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2262_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2271_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2280_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2262_0.x, fxo_ssa_2262_0.x, fxo_ssa_2262_0.x, fxo_ssa_2262_0.x)) < asuint(uint4(fxo_ssa_2271_0.x, fxo_ssa_2271_0.x, fxo_ssa_2271_0.x, fxo_ssa_2271_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2280_0.w;
    r3.xy = fxo_ssa_2262_0.xy;
    r6.xy = fxo_ssa_2271_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2310_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2319_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2328_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2310_0.x, fxo_ssa_2310_0.x, fxo_ssa_2310_0.x, fxo_ssa_2310_0.x)) < asuint(uint4(fxo_ssa_2319_0.x, fxo_ssa_2319_0.x, fxo_ssa_2319_0.x, fxo_ssa_2319_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2328_0.w;
    r3.xy = fxo_ssa_2310_0.xy;
    r6.xy = fxo_ssa_2319_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2358_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2367_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2376_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2358_0.x, fxo_ssa_2358_0.x, fxo_ssa_2358_0.x, fxo_ssa_2358_0.x)) < asuint(uint4(fxo_ssa_2367_0.x, fxo_ssa_2367_0.x, fxo_ssa_2367_0.x, fxo_ssa_2367_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2376_0.w;
    r3.xy = fxo_ssa_2358_0.xy;
    r6.xy = fxo_ssa_2367_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2406_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2415_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2424_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2406_0.x, fxo_ssa_2406_0.x, fxo_ssa_2406_0.x, fxo_ssa_2406_0.x)) < asuint(uint4(fxo_ssa_2415_0.x, fxo_ssa_2415_0.x, fxo_ssa_2415_0.x, fxo_ssa_2415_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2424_0.w;
    r3.xy = fxo_ssa_2406_0.xy;
    r6.xy = fxo_ssa_2415_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.z = ((r0.zzzz & (1024u).xxxx)).z;
    uint4 fxo_tmp_ssa_s62 = ((uint4)((asuint(r0.zzzz) & ~(((0xffffffffu >> ((32u - min(asuint((9u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((9u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((9u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((9u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    r0.z = fxo_tmp_ssa_s62.z;
    r0.z = (asint((r0.zzzz + (512u).xxxx))).z;
    uint4 fxo_tmp_ssa_s63 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s64 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4((asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4((asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4((asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4((asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s65 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.x, fxo_tmp_ssa_s63.x)) < asuint(uint4(fxo_tmp_ssa_s64.x, fxo_tmp_ssa_s64.x, fxo_tmp_ssa_s64.x, fxo_tmp_ssa_s64.x)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s66 = (asuint(r0.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u)));
    r0.w = fxo_tmp_ssa_s65.w;
    r3.xy = fxo_tmp_ssa_s66.xy;
    r6.xy = fxo_tmp_ssa_s63.xy;
    r8.xy = fxo_tmp_ssa_s64.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_4_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_4_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2536_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s68 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2554_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2536_0.x, fxo_ssa_2536_0.x, fxo_ssa_2536_0.x, fxo_ssa_2536_0.x)) < asuint(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2554_0.w;
    r3.x = fxo_ssa_2536_0.x;
    r3.w = fxo_ssa_2536_0.w;
    r6.xy = fxo_tmp_ssa_s68.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r7.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2584_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2593_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2602_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2584_0.x, fxo_ssa_2584_0.x, fxo_ssa_2584_0.x, fxo_ssa_2584_0.x)) < asuint(uint4(fxo_ssa_2593_0.x, fxo_ssa_2593_0.x, fxo_ssa_2593_0.x, fxo_ssa_2593_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2602_0.w;
    r3.x = fxo_ssa_2584_0.x;
    r3.w = fxo_ssa_2584_0.w;
    r6.xy = fxo_ssa_2593_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2632_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2641_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2650_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2632_0.x, fxo_ssa_2632_0.x, fxo_ssa_2632_0.x, fxo_ssa_2632_0.x)) < asuint(uint4(fxo_ssa_2641_0.x, fxo_ssa_2641_0.x, fxo_ssa_2641_0.x, fxo_ssa_2641_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2650_0.w;
    r3.x = fxo_ssa_2632_0.x;
    r3.w = fxo_ssa_2632_0.w;
    r6.xy = fxo_ssa_2641_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2680_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2689_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2698_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2680_0.x, fxo_ssa_2680_0.x, fxo_ssa_2680_0.x, fxo_ssa_2680_0.x)) < asuint(uint4(fxo_ssa_2689_0.x, fxo_ssa_2689_0.x, fxo_ssa_2689_0.x, fxo_ssa_2689_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2698_0.w;
    r3.x = fxo_ssa_2680_0.x;
    r3.w = fxo_ssa_2680_0.w;
    r6.xy = fxo_ssa_2689_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2728_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2737_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2746_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2728_0.x, fxo_ssa_2728_0.x, fxo_ssa_2728_0.x, fxo_ssa_2728_0.x)) < asuint(uint4(fxo_ssa_2737_0.x, fxo_ssa_2737_0.x, fxo_ssa_2737_0.x, fxo_ssa_2737_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2746_0.w;
    r3.x = fxo_ssa_2728_0.x;
    r3.w = fxo_ssa_2728_0.w;
    r6.xy = fxo_ssa_2737_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2776_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2785_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2794_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2776_0.x, fxo_ssa_2776_0.x, fxo_ssa_2776_0.x, fxo_ssa_2776_0.x)) < asuint(uint4(fxo_ssa_2785_0.x, fxo_ssa_2785_0.x, fxo_ssa_2785_0.x, fxo_ssa_2785_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2794_0.w;
    r3.x = fxo_ssa_2776_0.x;
    r3.w = fxo_ssa_2776_0.w;
    r6.xy = fxo_ssa_2785_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2824_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2833_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2842_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2824_0.x, fxo_ssa_2824_0.x, fxo_ssa_2824_0.x, fxo_ssa_2824_0.x)) < asuint(uint4(fxo_ssa_2833_0.x, fxo_ssa_2833_0.x, fxo_ssa_2833_0.x, fxo_ssa_2833_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2842_0.w;
    r3.x = fxo_ssa_2824_0.x;
    r3.w = fxo_ssa_2824_0.w;
    r6.xy = fxo_ssa_2833_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2872_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2881_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r3.z, r3.z, r3.z, r3.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2890_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2872_0.x, fxo_ssa_2872_0.x, fxo_ssa_2872_0.x, fxo_ssa_2872_0.x)) < asuint(uint4(fxo_ssa_2881_0.x, fxo_ssa_2881_0.x, fxo_ssa_2881_0.x, fxo_ssa_2881_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2890_0.w;
    r3.x = fxo_ssa_2872_0.x;
    r3.w = fxo_ssa_2872_0.w;
    r6.xy = fxo_ssa_2881_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2920_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2929_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2938_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2920_0.x, fxo_ssa_2920_0.x, fxo_ssa_2920_0.x, fxo_ssa_2920_0.x)) < asuint(uint4(fxo_ssa_2929_0.x, fxo_ssa_2929_0.x, fxo_ssa_2929_0.x, fxo_ssa_2929_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_2938_0.w;
    r3.x = fxo_ssa_2920_0.x;
    r3.w = fxo_ssa_2920_0.w;
    r6.xy = fxo_ssa_2929_0.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s86 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s87 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s88 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s86.x)) < asuint(uint4(fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s87.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_tmp_ssa_s88.w;
    r3.x = fxo_tmp_ssa_s86.x;
    r3.w = fxo_tmp_ssa_s86.w;
    r6.xy = fxo_tmp_ssa_s87.xy;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_4_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_4_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s89 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3025_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3034_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s89.y, fxo_tmp_ssa_s89.y, fxo_tmp_ssa_s89.y, fxo_tmp_ssa_s89.y)) < asuint(uint4(fxo_ssa_3025_0.x, fxo_ssa_3025_0.x, fxo_ssa_3025_0.x, fxo_ssa_3025_0.x)))) ? 0xffffffffu : 0u)));
    r0.w = fxo_ssa_3034_0.w;
    r1.y = fxo_tmp_ssa_s89.y;
    r1.w = fxo_tmp_ssa_s89.w;
    r3.x = fxo_ssa_3025_0.x;
    r3.w = fxo_ssa_3025_0.w;
    if (asuint((r0.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xwxx).x;
        fxo_shared_4_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xwxx).y;
        fxo_shared_4_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3064_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s91 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3082_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3064_0.z, fxo_ssa_3064_0.z, fxo_ssa_3064_0.z, fxo_ssa_3064_0.z)) < asuint(uint4(fxo_tmp_ssa_s91.y, fxo_tmp_ssa_s91.y, fxo_tmp_ssa_s91.y, fxo_tmp_ssa_s91.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3064_0.zw;
    r1.y = fxo_tmp_ssa_s91.y;
    r1.w = fxo_tmp_ssa_s91.w;
    r3.x = fxo_ssa_3082_0.x;
    if (asuint((r3.xxxx).x) != 0u) {
        fxo_shared_4_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r7.wwww).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r7.wwww).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3112_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s93 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3130_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3112_0.z, fxo_ssa_3112_0.z, fxo_ssa_3112_0.z, fxo_ssa_3112_0.z)) < asuint(uint4(fxo_tmp_ssa_s93.y, fxo_tmp_ssa_s93.y, fxo_tmp_ssa_s93.y, fxo_tmp_ssa_s93.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3112_0.zw;
    r1.y = fxo_tmp_ssa_s93.y;
    r1.w = fxo_tmp_ssa_s93.w;
    r3.x = fxo_ssa_3130_0.x;
    if (asuint((r3.xxxx).x) != 0u) {
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3160_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s95 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3178_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3160_0.z, fxo_ssa_3160_0.z, fxo_ssa_3160_0.z, fxo_ssa_3160_0.z)) < asuint(uint4(fxo_tmp_ssa_s95.y, fxo_tmp_ssa_s95.y, fxo_tmp_ssa_s95.y, fxo_tmp_ssa_s95.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3160_0.zw;
    r1.y = fxo_tmp_ssa_s95.y;
    r1.w = fxo_tmp_ssa_s95.w;
    r3.x = fxo_ssa_3178_0.x;
    if (asuint((r3.xxxx).x) != 0u) {
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3208_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r5.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s97 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3226_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3208_0.z, fxo_ssa_3208_0.z, fxo_ssa_3208_0.z, fxo_ssa_3208_0.z)) < asuint(uint4(fxo_tmp_ssa_s97.y, fxo_tmp_ssa_s97.y, fxo_tmp_ssa_s97.y, fxo_tmp_ssa_s97.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3208_0.zw;
    r1.y = fxo_tmp_ssa_s97.y;
    r1.w = fxo_tmp_ssa_s97.w;
    r3.x = fxo_ssa_3226_0.x;
    if (asuint((r3.xxxx).x) != 0u) {
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3256_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s99 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3274_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3256_0.z, fxo_ssa_3256_0.z, fxo_ssa_3256_0.z, fxo_ssa_3256_0.z)) < asuint(uint4(fxo_tmp_ssa_s99.y, fxo_tmp_ssa_s99.y, fxo_tmp_ssa_s99.y, fxo_tmp_ssa_s99.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3256_0.zw;
    r1.y = fxo_tmp_ssa_s99.y;
    r1.w = fxo_tmp_ssa_s99.w;
    r3.x = fxo_ssa_3274_0.x;
    if (asuint((r3.xxxx).x) != 0u) {
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3304_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s101 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3322_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3304_0.z, fxo_ssa_3304_0.z, fxo_ssa_3304_0.z, fxo_ssa_3304_0.z)) < asuint(uint4(fxo_tmp_ssa_s101.y, fxo_tmp_ssa_s101.y, fxo_tmp_ssa_s101.y, fxo_tmp_ssa_s101.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3304_0.zw;
    r1.y = fxo_tmp_ssa_s101.y;
    r1.w = fxo_tmp_ssa_s101.w;
    r2.w = fxo_ssa_3322_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3352_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s103 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3370_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3352_0.z, fxo_ssa_3352_0.z, fxo_ssa_3352_0.z, fxo_ssa_3352_0.z)) < asuint(uint4(fxo_tmp_ssa_s103.y, fxo_tmp_ssa_s103.y, fxo_tmp_ssa_s103.y, fxo_tmp_ssa_s103.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3352_0.zw;
    r1.y = fxo_tmp_ssa_s103.y;
    r1.w = fxo_tmp_ssa_s103.w;
    r2.z = fxo_ssa_3370_0.z;
    if (asuint((r2.zzzz).x) != 0u) {
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3400_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s105 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3418_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3400_0.z, fxo_ssa_3400_0.z, fxo_ssa_3400_0.z, fxo_ssa_3400_0.z)) < asuint(uint4(fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3400_0.zw;
    r1.y = fxo_tmp_ssa_s105.y;
    r1.w = fxo_tmp_ssa_s105.w;
    r2.y = fxo_ssa_3418_0.y;
    if (asuint((r2.yyyy).x) != 0u) {
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3448_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3457_0 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3466_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3448_0.z, fxo_ssa_3448_0.z, fxo_ssa_3448_0.z, fxo_ssa_3448_0.z)) < asuint(uint4(fxo_ssa_3457_0.y, fxo_ssa_3457_0.y, fxo_ssa_3457_0.y, fxo_ssa_3457_0.y)))) ? 0xffffffffu : 0u)));
    r0.zw = fxo_ssa_3448_0.zw;
    r1.y = fxo_ssa_3457_0.y;
    r1.w = fxo_ssa_3457_0.w;
    r2.x = fxo_ssa_3466_0.x;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.ywyy).x;
        fxo_shared_4_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.ywyy).y;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r0.zwzz).x;
        fxo_shared_4_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r0.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s108 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s108.z, fxo_tmp_ssa_s108.z, fxo_tmp_ssa_s108.z, fxo_tmp_ssa_s108.z)).x;
    g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s108.w, fxo_tmp_ssa_s108.w, fxo_tmp_ssa_s108.w, fxo_tmp_ssa_s108.w)).x;
    uint4 fxo_tmp_ssa_s109 = asuint((asfloat(uint4(fxo_shared_4_0[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    g_keys[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x] = asuint(uint4(fxo_tmp_ssa_s109.x, fxo_tmp_ssa_s109.x, fxo_tmp_ssa_s109.x, fxo_tmp_ssa_s109.x)).x;
    g_values[asuint(uint4(r0.y, r0.y, r0.y, r0.y)).x] = asuint(uint4(fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z, fxo_tmp_ssa_s109.z)).x;
    r0.x = fxo_tmp_ssa_s109.x;
    r0.z = fxo_tmp_ssa_s109.z;
    r0.w = fxo_tmp_ssa_s108.w;
    return;
}


[numthreads(256, 1, 1)]
void fxo_entry3(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    r0.x = (((uint4(groupID, 0u).xxxx * (256u).xxxx) + groupIndex.xxxx)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(r0.xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x)) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f)));
    fxo_shared_1_0[(groupID.x * 256u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x;
    fxo_shared_1_0[(groupID.x * 256u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.yz = fxo_tmp_ssa_s4.yz;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    int4 fxo_tmp_expr_s5 = (groupIndex.xxxx * (2u).xxxx);
    int4 fxo_tmp_expr_s6 = (fxo_tmp_expr_s5 + (1u).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x)) < asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)))) ? 0xffffffffu : 0u)));
    r0.z = asuint(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx)).z;
    r0.w = (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w;
    r1.xy = fxo_tmp_ssa_s7.xy;
    r1.zw = fxo_tmp_ssa_s8.zw;
    r2.x = fxo_tmp_ssa_s9.x;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = ((r0.yyyy & uint4(508u, 504u, 496u, 480u))).xyzw;
    uint4 fxo_tmp_ssa_s10 = ((uint4)((asuint(r1) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r1.xyzw = fxo_tmp_ssa_s10.xyzw;
    r1.xyzw = (asint((r1 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_204_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(fxo_shared_1_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_222_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x)) < asuint(uint4(fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z)))) ? 0xffffffffu : 0u)));
    r2.xyzw = (asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r3.xy = fxo_ssa_204_0.xy;
    r3.zw = fxo_tmp_ssa_s12.zw;
    r4.x = fxo_ssa_222_0.x;
    if (asuint((r4.xxxx).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_1_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_1_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_252_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_261_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_270_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x)) < asuint(uint4(fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_270_0.x;
    r3.xy = fxo_ssa_252_0.xy;
    r3.zw = fxo_ssa_261_0.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_300_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_318_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x)) < asuint(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_318_0.x;
    r3.xy = fxo_ssa_300_0.xy;
    r3.zw = fxo_tmp_ssa_s18.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_1_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_1_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_348_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_357_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_366_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x)) < asuint(uint4(fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_348_0.xy;
    r3.xy = fxo_ssa_357_0.xy;
    r3.z = fxo_ssa_366_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_396_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_405_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_414_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x)) < asuint(uint4(fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_396_0.xy;
    r3.xy = fxo_ssa_405_0.xy;
    r3.z = fxo_ssa_414_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_444_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s25 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_462_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x)) < asuint(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_444_0.xy;
    r3.xy = fxo_tmp_ssa_s25.xy;
    r3.z = fxo_ssa_462_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_1_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_502_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(fxo_shared_1_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_520_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x)) < asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_502_0.xy;
    r2.w = fxo_ssa_520_0.w;
    r3.xyzw = (asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r4.xy = fxo_tmp_ssa_s27.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_550_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_559_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_568_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x)) < asuint(uint4(fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_550_0.xy;
    r2.w = fxo_ssa_568_0.w;
    r4.xy = fxo_ssa_559_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_598_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_607_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_616_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x)) < asuint(uint4(fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_598_0.xy;
    r2.w = fxo_ssa_616_0.w;
    r4.xy = fxo_ssa_607_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_646_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_664_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x)) < asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_646_0.xy;
    r2.w = fxo_ssa_664_0.w;
    r4.xy = fxo_tmp_ssa_s30.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_694_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_703_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_712_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x)) < asuint(uint4(fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_694_0.xy;
    r2.w = fxo_ssa_712_0.w;
    r4.xy = fxo_ssa_703_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_742_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_751_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_760_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x)) < asuint(uint4(fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_742_0.xy;
    r2.w = fxo_ssa_760_0.w;
    r4.xy = fxo_ssa_751_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_790_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_799_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_808_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x)) < asuint(uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_790_0.xy;
    r2.w = fxo_ssa_808_0.w;
    r4.xy = fxo_ssa_799_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_838_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_847_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_856_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x)) < asuint(uint4(fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_838_0.xy;
    r2.w = fxo_ssa_856_0.w;
    r4.xy = fxo_ssa_847_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = ((r0.yyyy & uint4(448u, 384u, 448u, 256u))).xyzw;
    uint4 fxo_tmp_ssa_s36 = ((uint4)((asuint(r4) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 5u, 7u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 5u, 7u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 5u, 7u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 5u, 7u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r4.xyzw = fxo_tmp_ssa_s36.xyzw;
    r4.xyzw = (asint((r4 + uint4(32u, 64u, 32u, 128u)))).xyzw;
    uint4 fxo_ssa_932_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s38 = asuint((asfloat(uint4(fxo_shared_1_0[asuint((asuint(r4) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r4) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint((asuint(r4) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint((asuint(r4) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_950_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x)) < asuint(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_950_0.y;
    r2.xy = fxo_ssa_932_0.xy;
    r5.xyzw = (asuint(r4) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw;
    r6.xy = fxo_tmp_ssa_s38.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_980_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_989_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_998_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_980_0.x, fxo_ssa_980_0.x, fxo_ssa_980_0.x, fxo_ssa_980_0.x)) < asuint(uint4(fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_998_0.y;
    r2.xy = fxo_ssa_980_0.xy;
    r6.xy = fxo_ssa_989_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1028_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1037_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1046_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1028_0.x, fxo_ssa_1028_0.x, fxo_ssa_1028_0.x, fxo_ssa_1028_0.x)) < asuint(uint4(fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1046_0.y;
    r2.xy = fxo_ssa_1028_0.xy;
    r6.xy = fxo_ssa_1037_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1076_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1085_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1094_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x)) < asuint(uint4(fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1094_0.y;
    r2.xy = fxo_ssa_1076_0.xy;
    r6.xy = fxo_ssa_1085_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1124_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1133_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1142_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1124_0.x, fxo_ssa_1124_0.x, fxo_ssa_1124_0.x, fxo_ssa_1124_0.x)) < asuint(uint4(fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1142_0.y;
    r2.xy = fxo_ssa_1124_0.xy;
    r6.xy = fxo_ssa_1133_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1172_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1181_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1190_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1172_0.x, fxo_ssa_1172_0.x, fxo_ssa_1172_0.x, fxo_ssa_1172_0.x)) < asuint(uint4(fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1190_0.y;
    r2.xy = fxo_ssa_1172_0.xy;
    r6.xy = fxo_ssa_1181_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1220_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1238_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x)) < asuint(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1238_0.y;
    r2.xy = fxo_ssa_1220_0.xy;
    r6.xy = fxo_tmp_ssa_s43.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_1_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_1_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1268_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1277_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1286_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x)) < asuint(uint4(fxo_ssa_1277_0.x, fxo_ssa_1277_0.x, fxo_ssa_1277_0.x, fxo_ssa_1277_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1286_0.y;
    r2.xy = fxo_ssa_1268_0.xy;
    r5.xy = fxo_ssa_1277_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1316_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1325_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1334_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x)) < asuint(uint4(fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1334_0.y;
    r2.xy = fxo_ssa_1316_0.xy;
    r5.xy = fxo_ssa_1325_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1364_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1373_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1382_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x)) < asuint(uint4(fxo_ssa_1373_0.x, fxo_ssa_1373_0.x, fxo_ssa_1373_0.x, fxo_ssa_1373_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1382_0.y;
    r2.xy = fxo_ssa_1364_0.xy;
    r5.xy = fxo_ssa_1373_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1412_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1421_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1430_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1412_0.x, fxo_ssa_1412_0.x, fxo_ssa_1412_0.x, fxo_ssa_1412_0.x)) < asuint(uint4(fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1430_0.y;
    r2.xy = fxo_ssa_1412_0.xy;
    r5.xy = fxo_ssa_1421_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1460_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1469_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1478_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1460_0.x, fxo_ssa_1460_0.x, fxo_ssa_1460_0.x, fxo_ssa_1460_0.x)) < asuint(uint4(fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1478_0.y;
    r2.xy = fxo_ssa_1460_0.xy;
    r5.xy = fxo_ssa_1469_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1508_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1517_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1526_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x)) < asuint(uint4(fxo_ssa_1517_0.x, fxo_ssa_1517_0.x, fxo_ssa_1517_0.x, fxo_ssa_1517_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1526_0.y;
    r2.xy = fxo_ssa_1508_0.xy;
    r5.xy = fxo_ssa_1517_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s47 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s48 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s49 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x)) < asuint(uint4(fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s49.y;
    r2.xy = fxo_tmp_ssa_s47.xy;
    r5.xy = fxo_tmp_ssa_s48.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_1_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_1_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1611_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s50 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(uint4((asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4((asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4((asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(uint4((asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y, (asuint(r4.yyyy) ^ asuint((64u).xxxx)).y)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1629_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1611_0.x, fxo_ssa_1611_0.x, fxo_ssa_1611_0.x, fxo_ssa_1611_0.x)) < asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s52 = (asuint(r4.yyyy) ^ asuint((64u).xxxx));
    r0.y = fxo_tmp_ssa_s52.y;
    r2.xy = fxo_ssa_1611_0.xy;
    r2.w = fxo_ssa_1629_0.w;
    r4.x = fxo_tmp_ssa_s50.x;
    r4.w = fxo_tmp_ssa_s50.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_1_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xwxx).x;
        fxo_shared_1_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xwxx).y;
        fxo_shared_1_0[asuint(r0.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r0.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1659_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1668_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1677_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1659_0.x, fxo_ssa_1659_0.x, fxo_ssa_1659_0.x, fxo_ssa_1659_0.x)) < asuint(uint4(fxo_ssa_1668_0.x, fxo_ssa_1668_0.x, fxo_ssa_1668_0.x, fxo_ssa_1668_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1677_0.y;
    r2.xy = fxo_ssa_1659_0.xy;
    r4.xy = fxo_ssa_1668_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1707_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1716_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1725_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1707_0.x, fxo_ssa_1707_0.x, fxo_ssa_1707_0.x, fxo_ssa_1707_0.x)) < asuint(uint4(fxo_ssa_1716_0.x, fxo_ssa_1716_0.x, fxo_ssa_1716_0.x, fxo_ssa_1716_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1725_0.y;
    r2.xy = fxo_ssa_1707_0.xy;
    r4.xy = fxo_ssa_1716_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_1_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_1_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1755_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s53 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1773_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1755_0.x, fxo_ssa_1755_0.x, fxo_ssa_1755_0.x, fxo_ssa_1755_0.x)) < asuint(uint4(fxo_tmp_ssa_s53.y, fxo_tmp_ssa_s53.y, fxo_tmp_ssa_s53.y, fxo_tmp_ssa_s53.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1773_0.y;
    r2.xy = fxo_ssa_1755_0.xy;
    r3.y = fxo_tmp_ssa_s53.y;
    r3.w = fxo_tmp_ssa_s53.w;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.ywyy).x;
        fxo_shared_1_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.ywyy).y;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s55 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1812_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1821_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s55.z, fxo_tmp_ssa_s55.z, fxo_tmp_ssa_s55.z, fxo_tmp_ssa_s55.z)) < asuint(uint4(fxo_ssa_1812_0.x, fxo_ssa_1812_0.x, fxo_ssa_1812_0.x, fxo_ssa_1812_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1821_0.y;
    r1.zw = fxo_tmp_ssa_s55.zw;
    r2.xy = fxo_ssa_1812_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_1_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s57 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s58 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s59 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s57.y, fxo_tmp_ssa_s57.y, fxo_tmp_ssa_s57.y, fxo_tmp_ssa_s57.y)) < asuint(uint4(fxo_tmp_ssa_s58.x, fxo_tmp_ssa_s58.x, fxo_tmp_ssa_s58.x, fxo_tmp_ssa_s58.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s59.y;
    r1.yz = fxo_tmp_ssa_s57.yz;
    r2.xy = fxo_tmp_ssa_s58.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_1_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.yzyy).x;
        fxo_shared_1_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.yzyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1899_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1908_0 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_1917_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1899_0.x, fxo_ssa_1899_0.x, fxo_ssa_1899_0.x, fxo_ssa_1899_0.x)) < asuint(uint4(fxo_ssa_1908_0.z, fxo_ssa_1908_0.z, fxo_ssa_1908_0.z, fxo_ssa_1908_0.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1917_0.y;
    r1.xy = fxo_ssa_1899_0.xy;
    r1.zw = fxo_ssa_1908_0.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_1_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_1_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s60 = asuint((asfloat(uint4(fxo_shared_1_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s60.y)).x;
    g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s60.z, fxo_tmp_ssa_s60.z, fxo_tmp_ssa_s60.z, fxo_tmp_ssa_s60.z)).x;
    r0.yz = fxo_tmp_ssa_s60.yz;
    return;
}


[numthreads(1024, 1, 1)]
void fxo_entry4(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;

    r0.x = (((uint4(groupID, 0u).xxxx * (4096u).xxxx) + groupIndex.xxxx)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(r0.xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x)) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f)));
    fxo_shared_5_0[(groupID.x * 4096u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x;
    fxo_shared_5_0[(groupID.x * 4096u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).y;
    r0.yz = fxo_tmp_ssa_s4.yz;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r0.yzw = (asint((r0.xxxx + uint4(0u, 1024u, 2048u, 3072u)))).yzw;
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(((asuint(r0.yzwy) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_keys[asuint(r0.yyyy).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_values[asuint(r0.yyyy).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s8 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s7.y)) : float4(asfloat(4294967295u), 0.0f, 0.0f, asfloat(4294967295u))));
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 1024u)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).x;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 1024u)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)).y;
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(g_keys[asuint(r0.zzzz).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s10 = asuint((asfloat(g_values[asuint(r0.zzzz).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s11 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.y, fxo_tmp_ssa_s5.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s10.y, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)) : float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f)));
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 2048u)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.y, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x)).x;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 2048u)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.y, fxo_tmp_ssa_s11.x, fxo_tmp_ssa_s11.x)).y;
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(g_keys[asuint(r0.wwww).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s13 = asuint((asfloat(g_values[asuint(r0.wwww).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s14 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z, fxo_tmp_ssa_s5.z))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s13.y, fxo_tmp_ssa_s12.x, fxo_tmp_ssa_s12.x)) : float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f)));
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 3072u)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x)).x;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 3072u)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x)).y;
    GroupMemoryBarrierWithGroupSync();
    r1.xy = fxo_tmp_ssa_s14.xy;
    r1.z = fxo_tmp_ssa_s5.z;
    r1.w = fxo_tmp_ssa_s8.w;
    r2.x = fxo_tmp_ssa_s9.x;
    r2.y = fxo_tmp_ssa_s10.y;
    r1.z = (groupIndex.xxxx << ((1u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s15 = ((uint4)((asuint(uint4(1u, 1024u, 2048u, 1024u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 10u, 11u, 10u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 10u, 11u, 10u)), 32u) != 0u))) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 10u, 11u, 10u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 10u, 11u, 10u)), 32u) != 0u))) << (asuint(uint4(1u, 0u, 0u, 0u)) & 31u)))));
    uint4 fxo_tmp_ssa_s16 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(fxo_tmp_ssa_s15.xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(fxo_tmp_ssa_s15.xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(fxo_tmp_ssa_s15.xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(fxo_tmp_ssa_s15.xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s17 = asuint((asfloat(uint4(fxo_shared_5_0[asuint((asuint(fxo_tmp_ssa_s15) ^ asuint(uint4(1u, 2047u, 4095u, 1024u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(fxo_tmp_ssa_s15) ^ asuint(uint4(1u, 2047u, 4095u, 1024u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(fxo_tmp_ssa_s15) ^ asuint(uint4(1u, 2047u, 4095u, 1024u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(fxo_tmp_ssa_s15) ^ asuint(uint4(1u, 2047u, 4095u, 1024u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s18 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s16.x)) < asuint(uint4(fxo_tmp_ssa_s17.z, fxo_tmp_ssa_s17.z, fxo_tmp_ssa_s17.z, fxo_tmp_ssa_s17.z)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s18.w;
    r2.xyzw = fxo_tmp_ssa_s15.xyzw;
    r3.xyzw = (asuint(fxo_tmp_ssa_s15) ^ asuint(uint4(1u, 2047u, 4095u, 1024u))).xyzw;
    r4.xy = fxo_tmp_ssa_s16.xy;
    r4.zw = fxo_tmp_ssa_s17.zw;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = ((r1.zzzz & uint4(2044u, 2040u, 2032u, 2016u))).xyzw;
    uint4 fxo_tmp_ssa_s19 = ((uint4)((asuint(r4) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r4.xyzw = fxo_tmp_ssa_s19.xyzw;
    r4.xyzw = (asint((r4 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_365_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(fxo_shared_5_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_383_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_365_0.x, fxo_ssa_365_0.x, fxo_ssa_365_0.x, fxo_ssa_365_0.x)) < asuint(uint4(fxo_tmp_ssa_s21.z, fxo_tmp_ssa_s21.z, fxo_tmp_ssa_s21.z, fxo_tmp_ssa_s21.z)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_383_0.w;
    r5.xyzw = (asuint(r4.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r6.xy = fxo_ssa_365_0.xy;
    r6.zw = fxo_tmp_ssa_s21.zw;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.zwzz).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.zwzz).y;
        fxo_shared_5_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_5_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_413_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s24 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_431_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_413_0.x, fxo_ssa_413_0.x, fxo_ssa_413_0.x, fxo_ssa_413_0.x)) < asuint(uint4(fxo_tmp_ssa_s24.z, fxo_tmp_ssa_s24.z, fxo_tmp_ssa_s24.z, fxo_tmp_ssa_s24.z)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_431_0.w;
    r6.xy = fxo_ssa_413_0.xy;
    r6.zw = fxo_tmp_ssa_s24.zw;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.zwzz).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.zwzz).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_461_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_479_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_461_0.x, fxo_ssa_461_0.x, fxo_ssa_461_0.x, fxo_ssa_461_0.x)) < asuint(uint4(fxo_tmp_ssa_s27.z, fxo_tmp_ssa_s27.z, fxo_tmp_ssa_s27.z, fxo_tmp_ssa_s27.z)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_479_0.w;
    r6.xy = fxo_ssa_461_0.xy;
    r6.zw = fxo_tmp_ssa_s27.zw;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.zwzz).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.zwzz).y;
        fxo_shared_5_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_5_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_509_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_518_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_527_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_509_0.x, fxo_ssa_509_0.x, fxo_ssa_509_0.x, fxo_ssa_509_0.x)) < asuint(uint4(fxo_ssa_518_0.x, fxo_ssa_518_0.x, fxo_ssa_518_0.x, fxo_ssa_518_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_527_0.w;
    r5.xy = fxo_ssa_509_0.xy;
    r6.xy = fxo_ssa_518_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_557_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_566_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_575_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_557_0.x, fxo_ssa_557_0.x, fxo_ssa_557_0.x, fxo_ssa_557_0.x)) < asuint(uint4(fxo_ssa_566_0.x, fxo_ssa_566_0.x, fxo_ssa_566_0.x, fxo_ssa_566_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_575_0.w;
    r5.xy = fxo_ssa_557_0.xy;
    r6.xy = fxo_ssa_566_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_605_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s34 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.w, r5.w, r5.w, r5.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.w, r5.w, r5.w, r5.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.w, r5.w, r5.w, r5.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.w, r5.w, r5.w, r5.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_623_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_605_0.x, fxo_ssa_605_0.x, fxo_ssa_605_0.x, fxo_ssa_605_0.x)) < asuint(uint4(fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.x, fxo_tmp_ssa_s34.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_623_0.w;
    r5.xy = fxo_ssa_605_0.xy;
    r6.xy = fxo_tmp_ssa_s34.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_5_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_663_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s36 = asuint((asfloat(uint4(fxo_shared_5_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r4.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_681_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_663_0.x, fxo_ssa_663_0.x, fxo_ssa_663_0.x, fxo_ssa_663_0.x)) < asuint(uint4(fxo_tmp_ssa_s36.x, fxo_tmp_ssa_s36.x, fxo_tmp_ssa_s36.x, fxo_tmp_ssa_s36.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_681_0.w;
    r5.xy = fxo_ssa_663_0.xy;
    r6.xyzw = (asuint(r4.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r7.xy = fxo_tmp_ssa_s36.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_711_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_720_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_729_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_711_0.x, fxo_ssa_711_0.x, fxo_ssa_711_0.x, fxo_ssa_711_0.x)) < asuint(uint4(fxo_ssa_720_0.x, fxo_ssa_720_0.x, fxo_ssa_720_0.x, fxo_ssa_720_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_729_0.w;
    r5.xy = fxo_ssa_711_0.xy;
    r7.xy = fxo_ssa_720_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_759_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_768_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_777_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_759_0.x, fxo_ssa_759_0.x, fxo_ssa_759_0.x, fxo_ssa_759_0.x)) < asuint(uint4(fxo_ssa_768_0.x, fxo_ssa_768_0.x, fxo_ssa_768_0.x, fxo_ssa_768_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_777_0.w;
    r5.xy = fxo_ssa_759_0.xy;
    r7.xy = fxo_ssa_768_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_807_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s39 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_825_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_807_0.x, fxo_ssa_807_0.x, fxo_ssa_807_0.x, fxo_ssa_807_0.x)) < asuint(uint4(fxo_tmp_ssa_s39.x, fxo_tmp_ssa_s39.x, fxo_tmp_ssa_s39.x, fxo_tmp_ssa_s39.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_825_0.w;
    r5.xy = fxo_ssa_807_0.xy;
    r7.xy = fxo_tmp_ssa_s39.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r6.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_855_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_864_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_873_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_855_0.x, fxo_ssa_855_0.x, fxo_ssa_855_0.x, fxo_ssa_855_0.x)) < asuint(uint4(fxo_ssa_864_0.x, fxo_ssa_864_0.x, fxo_ssa_864_0.x, fxo_ssa_864_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_873_0.w;
    r5.xy = fxo_ssa_855_0.xy;
    r7.xy = fxo_ssa_864_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_903_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_912_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_921_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_903_0.x, fxo_ssa_903_0.x, fxo_ssa_903_0.x, fxo_ssa_903_0.x)) < asuint(uint4(fxo_ssa_912_0.x, fxo_ssa_912_0.x, fxo_ssa_912_0.x, fxo_ssa_912_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_921_0.w;
    r5.xy = fxo_ssa_903_0.xy;
    r7.xy = fxo_ssa_912_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_951_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_960_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_969_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_951_0.x, fxo_ssa_951_0.x, fxo_ssa_951_0.x, fxo_ssa_951_0.x)) < asuint(uint4(fxo_ssa_960_0.x, fxo_ssa_960_0.x, fxo_ssa_960_0.x, fxo_ssa_960_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_969_0.w;
    r5.xy = fxo_ssa_951_0.xy;
    r7.xy = fxo_ssa_960_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_999_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1008_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1017_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_999_0.x, fxo_ssa_999_0.x, fxo_ssa_999_0.x, fxo_ssa_999_0.x)) < asuint(uint4(fxo_ssa_1008_0.x, fxo_ssa_1008_0.x, fxo_ssa_1008_0.x, fxo_ssa_1008_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1017_0.w;
    r5.xy = fxo_ssa_999_0.xy;
    r7.xy = fxo_ssa_1008_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r7.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r7.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r7.xyzw = ((r1.zzzz & uint4(1984u, 1920u, 1792u, 1536u))).xyzw;
    uint4 fxo_tmp_ssa_s45 = ((uint4)((asuint(r7) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r7.xyzw = fxo_tmp_ssa_s45.xyzw;
    r7.xyzw = (asint((r7 + uint4(32u, 64u, 128u, 256u)))).xyzw;
    uint4 fxo_ssa_1093_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s47 = asuint((asfloat(uint4(fxo_shared_5_0[asuint((asuint(r7.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r7.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint((asuint(r7.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r7.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1111_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1093_0.x, fxo_ssa_1093_0.x, fxo_ssa_1093_0.x, fxo_ssa_1093_0.x)) < asuint(uint4(fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x, fxo_tmp_ssa_s47.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1111_0.w;
    r5.xy = fxo_ssa_1093_0.xy;
    r8.xyzw = (asuint(r7.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw;
    r9.xy = fxo_tmp_ssa_s47.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r8.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r8.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1141_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1150_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1159_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1141_0.x, fxo_ssa_1141_0.x, fxo_ssa_1141_0.x, fxo_ssa_1141_0.x)) < asuint(uint4(fxo_ssa_1150_0.x, fxo_ssa_1150_0.x, fxo_ssa_1150_0.x, fxo_ssa_1150_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1159_0.w;
    r5.xy = fxo_ssa_1141_0.xy;
    r9.xy = fxo_ssa_1150_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1189_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1198_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1207_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1189_0.x, fxo_ssa_1189_0.x, fxo_ssa_1189_0.x, fxo_ssa_1189_0.x)) < asuint(uint4(fxo_ssa_1198_0.x, fxo_ssa_1198_0.x, fxo_ssa_1198_0.x, fxo_ssa_1198_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1207_0.w;
    r5.xy = fxo_ssa_1189_0.xy;
    r9.xy = fxo_ssa_1198_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1237_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1246_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1255_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1237_0.x, fxo_ssa_1237_0.x, fxo_ssa_1237_0.x, fxo_ssa_1237_0.x)) < asuint(uint4(fxo_ssa_1246_0.x, fxo_ssa_1246_0.x, fxo_ssa_1246_0.x, fxo_ssa_1246_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1255_0.w;
    r5.xy = fxo_ssa_1237_0.xy;
    r9.xy = fxo_ssa_1246_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1285_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1294_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1303_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1285_0.x, fxo_ssa_1285_0.x, fxo_ssa_1285_0.x, fxo_ssa_1285_0.x)) < asuint(uint4(fxo_ssa_1294_0.x, fxo_ssa_1294_0.x, fxo_ssa_1294_0.x, fxo_ssa_1294_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1303_0.w;
    r5.xy = fxo_ssa_1285_0.xy;
    r9.xy = fxo_ssa_1294_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1333_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1342_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1351_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1333_0.x, fxo_ssa_1333_0.x, fxo_ssa_1333_0.x, fxo_ssa_1333_0.x)) < asuint(uint4(fxo_ssa_1342_0.x, fxo_ssa_1342_0.x, fxo_ssa_1342_0.x, fxo_ssa_1342_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1351_0.w;
    r5.xy = fxo_ssa_1333_0.xy;
    r9.xy = fxo_ssa_1342_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1381_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1399_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1381_0.x, fxo_ssa_1381_0.x, fxo_ssa_1381_0.x, fxo_ssa_1381_0.x)) < asuint(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1399_0.w;
    r5.xy = fxo_ssa_1381_0.xy;
    r9.xy = fxo_tmp_ssa_s52.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r9.xyxx).x;
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r9.xyxx).y;
        fxo_shared_5_0[asuint(r8.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r8.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1429_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1438_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1447_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1429_0.x, fxo_ssa_1429_0.x, fxo_ssa_1429_0.x, fxo_ssa_1429_0.x)) < asuint(uint4(fxo_ssa_1438_0.x, fxo_ssa_1438_0.x, fxo_ssa_1438_0.x, fxo_ssa_1438_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1447_0.w;
    r5.xy = fxo_ssa_1429_0.xy;
    r8.xy = fxo_ssa_1438_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1477_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1486_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1495_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1477_0.x, fxo_ssa_1477_0.x, fxo_ssa_1477_0.x, fxo_ssa_1477_0.x)) < asuint(uint4(fxo_ssa_1486_0.x, fxo_ssa_1486_0.x, fxo_ssa_1486_0.x, fxo_ssa_1486_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1495_0.w;
    r5.xy = fxo_ssa_1477_0.xy;
    r8.xy = fxo_ssa_1486_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1525_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1534_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1543_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1525_0.x, fxo_ssa_1525_0.x, fxo_ssa_1525_0.x, fxo_ssa_1525_0.x)) < asuint(uint4(fxo_ssa_1534_0.x, fxo_ssa_1534_0.x, fxo_ssa_1534_0.x, fxo_ssa_1534_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1543_0.w;
    r5.xy = fxo_ssa_1525_0.xy;
    r8.xy = fxo_ssa_1534_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1573_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1582_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1591_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1573_0.x, fxo_ssa_1573_0.x, fxo_ssa_1573_0.x, fxo_ssa_1573_0.x)) < asuint(uint4(fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x, fxo_ssa_1582_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1591_0.w;
    r5.xy = fxo_ssa_1573_0.xy;
    r8.xy = fxo_ssa_1582_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1621_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1630_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1639_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1621_0.x, fxo_ssa_1621_0.x, fxo_ssa_1621_0.x, fxo_ssa_1621_0.x)) < asuint(uint4(fxo_ssa_1630_0.x, fxo_ssa_1630_0.x, fxo_ssa_1630_0.x, fxo_ssa_1630_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1639_0.w;
    r5.xy = fxo_ssa_1621_0.xy;
    r8.xy = fxo_ssa_1630_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1669_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1678_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1687_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1669_0.x, fxo_ssa_1669_0.x, fxo_ssa_1669_0.x, fxo_ssa_1669_0.x)) < asuint(uint4(fxo_ssa_1678_0.x, fxo_ssa_1678_0.x, fxo_ssa_1678_0.x, fxo_ssa_1678_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1687_0.w;
    r5.xy = fxo_ssa_1669_0.xy;
    r8.xy = fxo_ssa_1678_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1717_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s57 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1735_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1717_0.x, fxo_ssa_1717_0.x, fxo_ssa_1717_0.x, fxo_ssa_1717_0.x)) < asuint(uint4(fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1735_0.w;
    r5.xy = fxo_ssa_1717_0.xy;
    r8.xy = fxo_tmp_ssa_s57.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r8.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r8.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1775_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s59 = asuint((asfloat(uint4(fxo_shared_5_0[asuint((asuint(r7.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r7.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint((asuint(r7.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint((asuint(r7.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1793_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1775_0.x, fxo_ssa_1775_0.x, fxo_ssa_1775_0.x, fxo_ssa_1775_0.x)) < asuint(uint4(fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1793_0.w;
    r5.xy = fxo_ssa_1775_0.xy;
    r8.xy = fxo_tmp_ssa_s59.xy;
    r9.xyzw = (asuint(r7.ywzw) ^ asuint(uint4(64u, 511u, 128u, 256u))).xyzw;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1823_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1832_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1841_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1823_0.x, fxo_ssa_1823_0.x, fxo_ssa_1823_0.x, fxo_ssa_1823_0.x)) < asuint(uint4(fxo_ssa_1832_0.x, fxo_ssa_1832_0.x, fxo_ssa_1832_0.x, fxo_ssa_1832_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1841_0.w;
    r5.xy = fxo_ssa_1823_0.xy;
    r8.xy = fxo_ssa_1832_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1871_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1880_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1889_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1871_0.x, fxo_ssa_1871_0.x, fxo_ssa_1871_0.x, fxo_ssa_1871_0.x)) < asuint(uint4(fxo_ssa_1880_0.x, fxo_ssa_1880_0.x, fxo_ssa_1880_0.x, fxo_ssa_1880_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1889_0.w;
    r5.xy = fxo_ssa_1871_0.xy;
    r8.xy = fxo_ssa_1880_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1919_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1928_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1937_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1919_0.x, fxo_ssa_1919_0.x, fxo_ssa_1919_0.x, fxo_ssa_1919_0.x)) < asuint(uint4(fxo_ssa_1928_0.x, fxo_ssa_1928_0.x, fxo_ssa_1928_0.x, fxo_ssa_1928_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1937_0.w;
    r5.xy = fxo_ssa_1919_0.xy;
    r8.xy = fxo_ssa_1928_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1967_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1976_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1985_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1967_0.x, fxo_ssa_1967_0.x, fxo_ssa_1967_0.x, fxo_ssa_1967_0.x)) < asuint(uint4(fxo_ssa_1976_0.x, fxo_ssa_1976_0.x, fxo_ssa_1976_0.x, fxo_ssa_1976_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_1985_0.w;
    r5.xy = fxo_ssa_1967_0.xy;
    r8.xy = fxo_ssa_1976_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2015_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2024_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2033_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2015_0.x, fxo_ssa_2015_0.x, fxo_ssa_2015_0.x, fxo_ssa_2015_0.x)) < asuint(uint4(fxo_ssa_2024_0.x, fxo_ssa_2024_0.x, fxo_ssa_2024_0.x, fxo_ssa_2024_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2033_0.w;
    r5.xy = fxo_ssa_2015_0.xy;
    r8.xy = fxo_ssa_2024_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2063_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2072_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2081_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2063_0.x, fxo_ssa_2063_0.x, fxo_ssa_2063_0.x, fxo_ssa_2063_0.x)) < asuint(uint4(fxo_ssa_2072_0.x, fxo_ssa_2072_0.x, fxo_ssa_2072_0.x, fxo_ssa_2072_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2081_0.w;
    r5.xy = fxo_ssa_2063_0.xy;
    r8.xy = fxo_ssa_2072_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s61 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s62 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s63 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.x)) < asuint(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s63.w;
    r5.xy = fxo_tmp_ssa_s61.xy;
    r8.xy = fxo_tmp_ssa_s62.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r9.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2159_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2168_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2177_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2159_0.x, fxo_ssa_2159_0.x, fxo_ssa_2159_0.x, fxo_ssa_2159_0.x)) < asuint(uint4(fxo_ssa_2168_0.x, fxo_ssa_2168_0.x, fxo_ssa_2168_0.x, fxo_ssa_2168_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2177_0.w;
    r5.xy = fxo_ssa_2159_0.xy;
    r8.xy = fxo_ssa_2168_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2207_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2216_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2225_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2207_0.x, fxo_ssa_2207_0.x, fxo_ssa_2207_0.x, fxo_ssa_2207_0.x)) < asuint(uint4(fxo_ssa_2216_0.x, fxo_ssa_2216_0.x, fxo_ssa_2216_0.x, fxo_ssa_2216_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2225_0.w;
    r5.xy = fxo_ssa_2207_0.xy;
    r8.xy = fxo_ssa_2216_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2255_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2264_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2273_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2255_0.x, fxo_ssa_2255_0.x, fxo_ssa_2255_0.x, fxo_ssa_2255_0.x)) < asuint(uint4(fxo_ssa_2264_0.x, fxo_ssa_2264_0.x, fxo_ssa_2264_0.x, fxo_ssa_2264_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2273_0.w;
    r5.xy = fxo_ssa_2255_0.xy;
    r8.xy = fxo_ssa_2264_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2303_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2312_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2321_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2303_0.x, fxo_ssa_2303_0.x, fxo_ssa_2303_0.x, fxo_ssa_2303_0.x)) < asuint(uint4(fxo_ssa_2312_0.x, fxo_ssa_2312_0.x, fxo_ssa_2312_0.x, fxo_ssa_2312_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2321_0.w;
    r5.xy = fxo_ssa_2303_0.xy;
    r8.xy = fxo_ssa_2312_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2351_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2360_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2369_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2351_0.x, fxo_ssa_2351_0.x, fxo_ssa_2351_0.x, fxo_ssa_2351_0.x)) < asuint(uint4(fxo_ssa_2360_0.x, fxo_ssa_2360_0.x, fxo_ssa_2360_0.x, fxo_ssa_2360_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2369_0.w;
    r5.xy = fxo_ssa_2351_0.xy;
    r8.xy = fxo_ssa_2360_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2399_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2408_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2417_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2399_0.x, fxo_ssa_2399_0.x, fxo_ssa_2399_0.x, fxo_ssa_2399_0.x)) < asuint(uint4(fxo_ssa_2408_0.x, fxo_ssa_2408_0.x, fxo_ssa_2408_0.x, fxo_ssa_2408_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2417_0.w;
    r5.xy = fxo_ssa_2399_0.xy;
    r8.xy = fxo_ssa_2408_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2447_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2456_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2465_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2447_0.x, fxo_ssa_2447_0.x, fxo_ssa_2447_0.x, fxo_ssa_2447_0.x)) < asuint(uint4(fxo_ssa_2456_0.x, fxo_ssa_2456_0.x, fxo_ssa_2456_0.x, fxo_ssa_2456_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2465_0.w;
    r5.xy = fxo_ssa_2447_0.xy;
    r8.xy = fxo_ssa_2456_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2495_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2504_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2513_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2495_0.x, fxo_ssa_2495_0.x, fxo_ssa_2495_0.x, fxo_ssa_2495_0.x)) < asuint(uint4(fxo_ssa_2504_0.x, fxo_ssa_2504_0.x, fxo_ssa_2504_0.x, fxo_ssa_2504_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2513_0.w;
    r5.xy = fxo_ssa_2495_0.xy;
    r8.xy = fxo_ssa_2504_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.z = ((r1.zzzz & (1024u).xxxx)).z;
    uint4 fxo_tmp_ssa_s68 = ((uint4)((asuint(r1.zzzz) & ~(((0xffffffffu >> ((32u - min(asuint((9u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((9u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((9u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((9u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    r1.z = fxo_tmp_ssa_s68.z;
    r1.z = (asint((r1.zzzz + (512u).xxxx))).z;
    uint4 fxo_tmp_ssa_s69 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s70 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4((asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4((asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4((asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4((asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x, (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s71 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)) < asuint(uint4(fxo_tmp_ssa_s70.x, fxo_tmp_ssa_s70.x, fxo_tmp_ssa_s70.x, fxo_tmp_ssa_s70.x)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s72 = (asuint(r1.zzzz) ^ asuint(uint4(1023u, 512u, 0u, 0u)));
    r1.w = fxo_tmp_ssa_s71.w;
    r5.xy = fxo_tmp_ssa_s72.xy;
    r8.xy = fxo_tmp_ssa_s69.xy;
    r10.xy = fxo_tmp_ssa_s70.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r10.xyxx).x;
        fxo_shared_5_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r10.xyxx).y;
        fxo_shared_5_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2625_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2634_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2643_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2625_0.x, fxo_ssa_2625_0.x, fxo_ssa_2625_0.x, fxo_ssa_2625_0.x)) < asuint(uint4(fxo_ssa_2634_0.x, fxo_ssa_2634_0.x, fxo_ssa_2634_0.x, fxo_ssa_2634_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2643_0.w;
    r5.x = fxo_ssa_2625_0.x;
    r5.w = fxo_ssa_2625_0.w;
    r8.xy = fxo_ssa_2634_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r9.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2673_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2682_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2691_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2673_0.x, fxo_ssa_2673_0.x, fxo_ssa_2673_0.x, fxo_ssa_2673_0.x)) < asuint(uint4(fxo_ssa_2682_0.x, fxo_ssa_2682_0.x, fxo_ssa_2682_0.x, fxo_ssa_2682_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2691_0.w;
    r5.x = fxo_ssa_2673_0.x;
    r5.w = fxo_ssa_2673_0.w;
    r8.xy = fxo_ssa_2682_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2721_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2730_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2739_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2721_0.x, fxo_ssa_2721_0.x, fxo_ssa_2721_0.x, fxo_ssa_2721_0.x)) < asuint(uint4(fxo_ssa_2730_0.x, fxo_ssa_2730_0.x, fxo_ssa_2730_0.x, fxo_ssa_2730_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2739_0.w;
    r5.x = fxo_ssa_2721_0.x;
    r5.w = fxo_ssa_2721_0.w;
    r8.xy = fxo_ssa_2730_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2769_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2778_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2787_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2769_0.x, fxo_ssa_2769_0.x, fxo_ssa_2769_0.x, fxo_ssa_2769_0.x)) < asuint(uint4(fxo_ssa_2778_0.x, fxo_ssa_2778_0.x, fxo_ssa_2778_0.x, fxo_ssa_2778_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2787_0.w;
    r5.x = fxo_ssa_2769_0.x;
    r5.w = fxo_ssa_2769_0.w;
    r8.xy = fxo_ssa_2778_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2817_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2826_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2835_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2817_0.x, fxo_ssa_2817_0.x, fxo_ssa_2817_0.x, fxo_ssa_2817_0.x)) < asuint(uint4(fxo_ssa_2826_0.x, fxo_ssa_2826_0.x, fxo_ssa_2826_0.x, fxo_ssa_2826_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2835_0.w;
    r5.x = fxo_ssa_2817_0.x;
    r5.w = fxo_ssa_2817_0.w;
    r8.xy = fxo_ssa_2826_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2865_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2874_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2883_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2865_0.x, fxo_ssa_2865_0.x, fxo_ssa_2865_0.x, fxo_ssa_2865_0.x)) < asuint(uint4(fxo_ssa_2874_0.x, fxo_ssa_2874_0.x, fxo_ssa_2874_0.x, fxo_ssa_2874_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2883_0.w;
    r5.x = fxo_ssa_2865_0.x;
    r5.w = fxo_ssa_2865_0.w;
    r8.xy = fxo_ssa_2874_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2913_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2922_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2931_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2913_0.x, fxo_ssa_2913_0.x, fxo_ssa_2913_0.x, fxo_ssa_2913_0.x)) < asuint(uint4(fxo_ssa_2922_0.x, fxo_ssa_2922_0.x, fxo_ssa_2922_0.x, fxo_ssa_2922_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2931_0.w;
    r5.x = fxo_ssa_2913_0.x;
    r5.w = fxo_ssa_2913_0.w;
    r8.xy = fxo_ssa_2922_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2961_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2970_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2979_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2961_0.x, fxo_ssa_2961_0.x, fxo_ssa_2961_0.x, fxo_ssa_2961_0.x)) < asuint(uint4(fxo_ssa_2970_0.x, fxo_ssa_2970_0.x, fxo_ssa_2970_0.x, fxo_ssa_2970_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_2979_0.w;
    r5.x = fxo_ssa_2961_0.x;
    r5.w = fxo_ssa_2961_0.w;
    r8.xy = fxo_ssa_2970_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3009_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3018_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3027_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3009_0.x, fxo_ssa_3009_0.x, fxo_ssa_3009_0.x, fxo_ssa_3009_0.x)) < asuint(uint4(fxo_ssa_3018_0.x, fxo_ssa_3018_0.x, fxo_ssa_3018_0.x, fxo_ssa_3018_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3027_0.w;
    r5.x = fxo_ssa_3009_0.x;
    r5.w = fxo_ssa_3009_0.w;
    r8.xy = fxo_ssa_3018_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s92 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s93 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s94 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x, fxo_tmp_ssa_s92.x)) < asuint(uint4(fxo_tmp_ssa_s93.x, fxo_tmp_ssa_s93.x, fxo_tmp_ssa_s93.x, fxo_tmp_ssa_s93.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s94.w;
    r5.x = fxo_tmp_ssa_s92.x;
    r5.w = fxo_tmp_ssa_s92.w;
    r8.xy = fxo_tmp_ssa_s93.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s95 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s96 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.y, r5.y, r5.y, r5.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.y, r5.y, r5.y, r5.y)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.y, r5.y, r5.y, r5.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.y, r5.y, r5.y, r5.y)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s97 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x, fxo_tmp_ssa_s95.x)) < asuint(uint4(fxo_tmp_ssa_s96.x, fxo_tmp_ssa_s96.x, fxo_tmp_ssa_s96.x, fxo_tmp_ssa_s96.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s97.w;
    r5.x = fxo_tmp_ssa_s95.x;
    r5.w = fxo_tmp_ssa_s95.w;
    r8.xy = fxo_tmp_ssa_s96.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3153_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3162_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3171_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3153_0.x, fxo_ssa_3153_0.x, fxo_ssa_3153_0.x, fxo_ssa_3153_0.x)) < asuint(uint4(fxo_ssa_3162_0.x, fxo_ssa_3162_0.x, fxo_ssa_3162_0.x, fxo_ssa_3162_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3171_0.w;
    r5.x = fxo_ssa_3153_0.x;
    r5.w = fxo_ssa_3153_0.w;
    r8.xy = fxo_ssa_3162_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r9.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3201_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3210_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3219_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3201_0.x, fxo_ssa_3201_0.x, fxo_ssa_3201_0.x, fxo_ssa_3201_0.x)) < asuint(uint4(fxo_ssa_3210_0.x, fxo_ssa_3210_0.x, fxo_ssa_3210_0.x, fxo_ssa_3210_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3219_0.w;
    r5.x = fxo_ssa_3201_0.x;
    r5.w = fxo_ssa_3201_0.w;
    r8.xy = fxo_ssa_3210_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3249_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3258_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3267_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3249_0.x, fxo_ssa_3249_0.x, fxo_ssa_3249_0.x, fxo_ssa_3249_0.x)) < asuint(uint4(fxo_ssa_3258_0.x, fxo_ssa_3258_0.x, fxo_ssa_3258_0.x, fxo_ssa_3258_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3267_0.w;
    r5.x = fxo_ssa_3249_0.x;
    r5.w = fxo_ssa_3249_0.w;
    r8.xy = fxo_ssa_3258_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3297_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3306_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3315_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3297_0.x, fxo_ssa_3297_0.x, fxo_ssa_3297_0.x, fxo_ssa_3297_0.x)) < asuint(uint4(fxo_ssa_3306_0.x, fxo_ssa_3306_0.x, fxo_ssa_3306_0.x, fxo_ssa_3306_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3315_0.w;
    r5.x = fxo_ssa_3297_0.x;
    r5.w = fxo_ssa_3297_0.w;
    r8.xy = fxo_ssa_3306_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3345_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3354_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3363_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3345_0.x, fxo_ssa_3345_0.x, fxo_ssa_3345_0.x, fxo_ssa_3345_0.x)) < asuint(uint4(fxo_ssa_3354_0.x, fxo_ssa_3354_0.x, fxo_ssa_3354_0.x, fxo_ssa_3354_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3363_0.w;
    r5.x = fxo_ssa_3345_0.x;
    r5.w = fxo_ssa_3345_0.w;
    r8.xy = fxo_ssa_3354_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3393_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3402_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3411_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3393_0.x, fxo_ssa_3393_0.x, fxo_ssa_3393_0.x, fxo_ssa_3393_0.x)) < asuint(uint4(fxo_ssa_3402_0.x, fxo_ssa_3402_0.x, fxo_ssa_3402_0.x, fxo_ssa_3402_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3411_0.w;
    r5.x = fxo_ssa_3393_0.x;
    r5.w = fxo_ssa_3393_0.w;
    r8.xy = fxo_ssa_3402_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3441_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3450_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3459_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3441_0.x, fxo_ssa_3441_0.x, fxo_ssa_3441_0.x, fxo_ssa_3441_0.x)) < asuint(uint4(fxo_ssa_3450_0.x, fxo_ssa_3450_0.x, fxo_ssa_3450_0.x, fxo_ssa_3450_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3459_0.w;
    r5.x = fxo_ssa_3441_0.x;
    r5.w = fxo_ssa_3441_0.w;
    r8.xy = fxo_ssa_3450_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3489_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3498_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3507_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3489_0.x, fxo_ssa_3489_0.x, fxo_ssa_3489_0.x, fxo_ssa_3489_0.x)) < asuint(uint4(fxo_ssa_3498_0.x, fxo_ssa_3498_0.x, fxo_ssa_3498_0.x, fxo_ssa_3498_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3507_0.w;
    r5.x = fxo_ssa_3489_0.x;
    r5.w = fxo_ssa_3489_0.w;
    r8.xy = fxo_ssa_3498_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3537_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_3546_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3555_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3537_0.x, fxo_ssa_3537_0.x, fxo_ssa_3537_0.x, fxo_ssa_3537_0.x)) < asuint(uint4(fxo_ssa_3546_0.x, fxo_ssa_3546_0.x, fxo_ssa_3546_0.x, fxo_ssa_3546_0.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_ssa_3555_0.w;
    r5.x = fxo_ssa_3537_0.x;
    r5.w = fxo_ssa_3537_0.w;
    r8.xy = fxo_ssa_3546_0.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s98 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s99 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s100 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x)) < asuint(uint4(fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s99.x)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s100.w;
    r5.x = fxo_tmp_ssa_s98.x;
    r5.w = fxo_tmp_ssa_s98.w;
    r8.xy = fxo_tmp_ssa_s99.xy;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r8.xyxx).x;
        fxo_shared_5_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r8.xyxx).y;
        fxo_shared_5_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xwxx).x;
        fxo_shared_5_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xwxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s101 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s102 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s103 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s101.y, fxo_tmp_ssa_s101.y, fxo_tmp_ssa_s101.y, fxo_tmp_ssa_s101.y)) < asuint(uint4(fxo_tmp_ssa_s102.y, fxo_tmp_ssa_s102.y, fxo_tmp_ssa_s102.y, fxo_tmp_ssa_s102.y)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s103.w;
    r2.yz = fxo_tmp_ssa_s101.yz;
    r3.yz = fxo_tmp_ssa_s102.yz;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.yzyy).x;
        fxo_shared_5_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.yzyy).y;
        fxo_shared_5_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s104 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s105 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s106 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s104.y, fxo_tmp_ssa_s104.y, fxo_tmp_ssa_s104.y, fxo_tmp_ssa_s104.y)) < asuint(uint4(fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y, fxo_tmp_ssa_s105.y)))) ? 0xffffffffu : 0u)));
    r1.w = fxo_tmp_ssa_s106.w;
    r2.yz = fxo_tmp_ssa_s104.yz;
    r3.yz = fxo_tmp_ssa_s105.yz;
    if (asuint((r1.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.yzyy).x;
        fxo_shared_5_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.yzyy).y;
        fxo_shared_5_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3729_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s107 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3747_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3729_0.z, fxo_ssa_3729_0.z, fxo_ssa_3729_0.z, fxo_ssa_3729_0.z)) < asuint(uint4(fxo_tmp_ssa_s107.y, fxo_tmp_ssa_s107.y, fxo_tmp_ssa_s107.y, fxo_tmp_ssa_s107.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_3729_0.zw;
    r2.yz = fxo_tmp_ssa_s107.yz;
    r2.w = fxo_ssa_3747_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r7.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r9.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r9.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3777_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s109 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3795_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3777_0.z, fxo_ssa_3777_0.z, fxo_ssa_3777_0.z, fxo_ssa_3777_0.z)) < asuint(uint4(fxo_tmp_ssa_s109.y, fxo_tmp_ssa_s109.y, fxo_tmp_ssa_s109.y, fxo_tmp_ssa_s109.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_3777_0.zw;
    r2.yz = fxo_tmp_ssa_s109.yz;
    r2.w = fxo_ssa_3795_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r7.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r9.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3825_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s111 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r9.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3843_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3825_0.z, fxo_ssa_3825_0.z, fxo_ssa_3825_0.z, fxo_ssa_3825_0.z)) < asuint(uint4(fxo_tmp_ssa_s111.y, fxo_tmp_ssa_s111.y, fxo_tmp_ssa_s111.y, fxo_tmp_ssa_s111.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_3825_0.zw;
    r2.yz = fxo_tmp_ssa_s111.yz;
    r2.w = fxo_ssa_3843_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r7.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r9.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3873_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r7.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s113 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r8.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3891_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3873_0.z, fxo_ssa_3873_0.z, fxo_ssa_3873_0.z, fxo_ssa_3873_0.z)) < asuint(uint4(fxo_tmp_ssa_s113.y, fxo_tmp_ssa_s113.y, fxo_tmp_ssa_s113.y, fxo_tmp_ssa_s113.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_3873_0.zw;
    r2.yz = fxo_tmp_ssa_s113.yz;
    r2.w = fxo_ssa_3891_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r7.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r8.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3921_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s115 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3939_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3921_0.z, fxo_ssa_3921_0.z, fxo_ssa_3921_0.z, fxo_ssa_3921_0.z)) < asuint(uint4(fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s115.y, fxo_tmp_ssa_s115.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_3921_0.zw;
    r2.yz = fxo_tmp_ssa_s115.yz;
    r2.w = fxo_ssa_3939_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r6.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_3969_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s117 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_3987_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_3969_0.z, fxo_ssa_3969_0.z, fxo_ssa_3969_0.z, fxo_ssa_3969_0.z)) < asuint(uint4(fxo_tmp_ssa_s117.y, fxo_tmp_ssa_s117.y, fxo_tmp_ssa_s117.y, fxo_tmp_ssa_s117.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_3969_0.zw;
    r2.yz = fxo_tmp_ssa_s117.yz;
    r2.w = fxo_ssa_3987_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r6.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_4017_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s119 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r6.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_4035_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_4017_0.z, fxo_ssa_4017_0.z, fxo_ssa_4017_0.z, fxo_ssa_4017_0.z)) < asuint(uint4(fxo_tmp_ssa_s119.y, fxo_tmp_ssa_s119.y, fxo_tmp_ssa_s119.y, fxo_tmp_ssa_s119.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_4017_0.zw;
    r2.yz = fxo_tmp_ssa_s119.yz;
    r2.w = fxo_ssa_4035_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r6.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_4065_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s121 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_4083_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_4065_0.z, fxo_ssa_4065_0.z, fxo_ssa_4065_0.z, fxo_ssa_4065_0.z)) < asuint(uint4(fxo_tmp_ssa_s121.y, fxo_tmp_ssa_s121.y, fxo_tmp_ssa_s121.y, fxo_tmp_ssa_s121.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_4065_0.zw;
    r2.yz = fxo_tmp_ssa_s121.yz;
    r2.w = fxo_ssa_4083_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_4113_0 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s123 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_4131_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_4113_0.z, fxo_ssa_4113_0.z, fxo_ssa_4113_0.z, fxo_ssa_4113_0.z)) < asuint(uint4(fxo_tmp_ssa_s123.y, fxo_tmp_ssa_s123.y, fxo_tmp_ssa_s123.y, fxo_tmp_ssa_s123.y)))) ? 0xffffffffu : 0u)));
    r1.zw = fxo_ssa_4113_0.zw;
    r2.yz = fxo_tmp_ssa_s123.yz;
    r2.w = fxo_ssa_4131_0.w;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.yzyy).x;
        fxo_shared_5_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.yzyy).y;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_5_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s125 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    g_keys[asuint(r0.xxxx).x] = asuint(uint4(fxo_tmp_ssa_s125.z, fxo_tmp_ssa_s125.z, fxo_tmp_ssa_s125.z, fxo_tmp_ssa_s125.z)).x;
    g_values[asuint(r0.xxxx).x] = asuint(uint4(fxo_tmp_ssa_s125.w, fxo_tmp_ssa_s125.w, fxo_tmp_ssa_s125.w, fxo_tmp_ssa_s125.w)).x;
    uint4 fxo_tmp_ssa_s126 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    g_keys[asuint(r0.yyyy).x] = asuint(uint4(fxo_tmp_ssa_s126.z, fxo_tmp_ssa_s126.z, fxo_tmp_ssa_s126.z, fxo_tmp_ssa_s126.z)).x;
    g_values[asuint(r0.yyyy).x] = asuint(uint4(fxo_tmp_ssa_s126.w, fxo_tmp_ssa_s126.w, fxo_tmp_ssa_s126.w, fxo_tmp_ssa_s126.w)).x;
    uint4 fxo_tmp_ssa_s127 = asuint((asfloat(uint4(fxo_shared_5_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    g_keys[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x] = asuint(uint4(fxo_tmp_ssa_s127.x, fxo_tmp_ssa_s127.x, fxo_tmp_ssa_s127.x, fxo_tmp_ssa_s127.x)).x;
    g_values[asuint(uint4(r0.z, r0.z, r0.z, r0.z)).x] = asuint(uint4(fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y, fxo_tmp_ssa_s127.y)).x;
    g_keys[asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x] = asuint(uint4(r1.x, r1.x, r1.x, r1.x)).x;
    g_values[asuint(uint4(r0.w, r0.w, r0.w, r0.w)).x] = asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x;
    r0.xy = fxo_tmp_ssa_s127.xy;
    r1.zw = fxo_tmp_ssa_s126.zw;
    return;
}


[numthreads(512, 1, 1)]
void fxo_entry5(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    r0.x = (((uint4(groupID, 0u).xxxx * (512u).xxxx) + groupIndex.xxxx)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(r0.xxxx) < asuint(asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s4 = asuint((asuint(asfloat(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y))) != 0u ? asfloat(uint4(fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s2.x, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s2.x)) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f)));
    fxo_shared_2_0[(groupID.x * 512u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).x;
    fxo_shared_2_0[(groupID.x * 512u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.yz = fxo_tmp_ssa_s4.yz;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = fxo_tmp_ssa_s3.y;
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    int4 fxo_tmp_expr_s5 = (groupIndex.xxxx * (2u).xxxx);
    int4 fxo_tmp_expr_s6 = (fxo_tmp_expr_s5 + (1u).xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z, ((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx).z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4((asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w, (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x)) < asuint(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)))) ? 0xffffffffu : 0u)));
    r0.z = asuint(((groupIndex.xxxx * (2u).xxxx) + (1u).xxxx)).z;
    r0.w = (asuint(uint4(fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z, fxo_tmp_expr_s6.z)) ^ asuint((1u).xxxx)).w;
    r1.xy = fxo_tmp_ssa_s7.xy;
    r1.zw = fxo_tmp_ssa_s8.zw;
    r2.x = fxo_tmp_ssa_s9.x;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = ((r0.yyyy & uint4(1020u, 1016u, 1008u, 992u))).xyzw;
    uint4 fxo_tmp_ssa_s10 = ((uint4)((asuint(r1) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(1u, 2u, 3u, 4u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(1u, 2u, 3u, 4u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r1.xyzw = fxo_tmp_ssa_s10.xyzw;
    r1.xyzw = (asint((r1 + uint4(2u, 4u, 8u, 16u)))).xyzw;
    uint4 fxo_ssa_204_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(fxo_shared_2_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_222_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x, fxo_ssa_204_0.x)) < asuint(uint4(fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z, fxo_tmp_ssa_s12.z)))) ? 0xffffffffu : 0u)));
    r2.xyzw = (asuint(r1.xyxz) ^ asuint(uint4(3u, 7u, 2u, 15u))).xyzw;
    r3.xy = fxo_ssa_204_0.xy;
    r3.zw = fxo_tmp_ssa_s12.zw;
    r4.x = fxo_ssa_222_0.x;
    if (asuint((r4.xxxx).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_2_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_2_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_252_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_261_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_270_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x, fxo_ssa_252_0.x)) < asuint(uint4(fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z, fxo_ssa_261_0.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_270_0.x;
    r3.xy = fxo_ssa_252_0.xy;
    r3.zw = fxo_ssa_261_0.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_300_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_318_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x, fxo_ssa_300_0.x)) < asuint(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s18.z)))) ? 0xffffffffu : 0u)));
    r2.x = fxo_ssa_318_0.x;
    r3.xy = fxo_ssa_300_0.xy;
    r3.zw = fxo_tmp_ssa_s18.zw;
    if (asuint((r2.xxxx).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.zwzz).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.zwzz).y;
        fxo_shared_2_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_2_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_348_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_357_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_366_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x, fxo_ssa_348_0.x)) < asuint(uint4(fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x, fxo_ssa_357_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_348_0.xy;
    r3.xy = fxo_ssa_357_0.xy;
    r3.z = fxo_ssa_366_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_396_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_405_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_414_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x, fxo_ssa_396_0.x)) < asuint(uint4(fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x, fxo_ssa_405_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_396_0.xy;
    r3.xy = fxo_ssa_405_0.xy;
    r3.z = fxo_ssa_414_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_444_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s25 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.w, r2.w, r2.w, r2.w)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_462_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x, fxo_ssa_444_0.x)) < asuint(uint4(fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x, fxo_tmp_ssa_s25.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_444_0.xy;
    r3.xy = fxo_tmp_ssa_s25.xy;
    r3.z = fxo_ssa_462_0.z;
    if (asuint((r3.zzzz).x) != 0u) {
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.xyxx).x;
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.xyxx).y;
        fxo_shared_2_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_502_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(fxo_shared_2_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_520_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x, fxo_ssa_502_0.x)) < asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_502_0.xy;
    r2.w = fxo_ssa_520_0.w;
    r3.xyzw = (asuint(r1.ywzw) ^ asuint(uint4(4u, 31u, 8u, 16u))).xyzw;
    r4.xy = fxo_tmp_ssa_s27.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_550_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_559_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_568_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x, fxo_ssa_550_0.x)) < asuint(uint4(fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x, fxo_ssa_559_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_550_0.xy;
    r2.w = fxo_ssa_568_0.w;
    r4.xy = fxo_ssa_559_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_598_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_607_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_616_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x, fxo_ssa_598_0.x)) < asuint(uint4(fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x, fxo_ssa_607_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_598_0.xy;
    r2.w = fxo_ssa_616_0.w;
    r4.xy = fxo_ssa_607_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_646_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s30 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_664_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x, fxo_ssa_646_0.x)) < asuint(uint4(fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x, fxo_tmp_ssa_s30.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_646_0.xy;
    r2.w = fxo_ssa_664_0.w;
    r4.xy = fxo_tmp_ssa_s30.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_694_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_703_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_712_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x, fxo_ssa_694_0.x)) < asuint(uint4(fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x, fxo_ssa_703_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_694_0.xy;
    r2.w = fxo_ssa_712_0.w;
    r4.xy = fxo_ssa_703_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_742_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_751_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_760_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x, fxo_ssa_742_0.x)) < asuint(uint4(fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x, fxo_ssa_751_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_742_0.xy;
    r2.w = fxo_ssa_760_0.w;
    r4.xy = fxo_ssa_751_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_790_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_799_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_808_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x, fxo_ssa_790_0.x)) < asuint(uint4(fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x, fxo_ssa_799_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_790_0.xy;
    r2.w = fxo_ssa_808_0.w;
    r4.xy = fxo_ssa_799_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_838_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_847_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_856_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x, fxo_ssa_838_0.x)) < asuint(uint4(fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x, fxo_ssa_847_0.x)))) ? 0xffffffffu : 0u)));
    r2.xy = fxo_ssa_838_0.xy;
    r2.w = fxo_ssa_856_0.w;
    r4.xy = fxo_ssa_847_0.xy;
    if (asuint((r2.wwww).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = ((r0.yyyy & uint4(960u, 896u, 768u, 512u))).xyzw;
    uint4 fxo_tmp_ssa_s36 = ((uint4)((asuint(r4) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u))) | ((asuint(groupIndex.xxxx) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(5u, 6u, 7u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(5u, 6u, 7u, 8u)), 32u) != 0u))) << (asuint(uint4(0u, 0u, 0u, 0u)) & 31u)))));
    r4.xyzw = fxo_tmp_ssa_s36.xyzw;
    r4.xyzw = (asint((r4 + uint4(32u, 64u, 128u, 256u)))).xyzw;
    uint4 fxo_ssa_932_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s38 = asuint((asfloat(uint4(fxo_shared_2_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint((asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_950_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x, fxo_ssa_932_0.x)) < asuint(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_950_0.y;
    r2.xy = fxo_ssa_932_0.xy;
    r5.xyzw = (asuint(r4.xyxz) ^ asuint(uint4(63u, 127u, 32u, 255u))).xyzw;
    r6.xy = fxo_tmp_ssa_s38.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r5.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_980_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_989_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_998_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_980_0.x, fxo_ssa_980_0.x, fxo_ssa_980_0.x, fxo_ssa_980_0.x)) < asuint(uint4(fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x, fxo_ssa_989_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_998_0.y;
    r2.xy = fxo_ssa_980_0.xy;
    r6.xy = fxo_ssa_989_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1028_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1037_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1046_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1028_0.x, fxo_ssa_1028_0.x, fxo_ssa_1028_0.x, fxo_ssa_1028_0.x)) < asuint(uint4(fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x, fxo_ssa_1037_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1046_0.y;
    r2.xy = fxo_ssa_1028_0.xy;
    r6.xy = fxo_ssa_1037_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1076_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1085_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1094_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x, fxo_ssa_1076_0.x)) < asuint(uint4(fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x, fxo_ssa_1085_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1094_0.y;
    r2.xy = fxo_ssa_1076_0.xy;
    r6.xy = fxo_ssa_1085_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1124_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1133_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1142_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1124_0.x, fxo_ssa_1124_0.x, fxo_ssa_1124_0.x, fxo_ssa_1124_0.x)) < asuint(uint4(fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x, fxo_ssa_1133_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1142_0.y;
    r2.xy = fxo_ssa_1124_0.xy;
    r6.xy = fxo_ssa_1133_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1172_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1181_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1190_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1172_0.x, fxo_ssa_1172_0.x, fxo_ssa_1172_0.x, fxo_ssa_1172_0.x)) < asuint(uint4(fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x, fxo_ssa_1181_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1190_0.y;
    r2.xy = fxo_ssa_1172_0.xy;
    r6.xy = fxo_ssa_1181_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1220_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1238_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x, fxo_ssa_1220_0.x)) < asuint(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1238_0.y;
    r2.xy = fxo_ssa_1220_0.xy;
    r6.xy = fxo_tmp_ssa_s43.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r5.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1268_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s45 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1286_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x, fxo_ssa_1268_0.x)) < asuint(uint4(fxo_tmp_ssa_s45.x, fxo_tmp_ssa_s45.x, fxo_tmp_ssa_s45.x, fxo_tmp_ssa_s45.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1286_0.y;
    r2.xy = fxo_ssa_1268_0.xy;
    r5.xy = fxo_tmp_ssa_s45.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1316_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1325_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1334_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x, fxo_ssa_1316_0.x)) < asuint(uint4(fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x, fxo_ssa_1325_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1334_0.y;
    r2.xy = fxo_ssa_1316_0.xy;
    r5.xy = fxo_ssa_1325_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1364_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1373_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1382_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x, fxo_ssa_1364_0.x)) < asuint(uint4(fxo_ssa_1373_0.x, fxo_ssa_1373_0.x, fxo_ssa_1373_0.x, fxo_ssa_1373_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1382_0.y;
    r2.xy = fxo_ssa_1364_0.xy;
    r5.xy = fxo_ssa_1373_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1412_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1421_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1430_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1412_0.x, fxo_ssa_1412_0.x, fxo_ssa_1412_0.x, fxo_ssa_1412_0.x)) < asuint(uint4(fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x, fxo_ssa_1421_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1430_0.y;
    r2.xy = fxo_ssa_1412_0.xy;
    r5.xy = fxo_ssa_1421_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1460_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1469_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.z, r2.z, r2.z, r2.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1478_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1460_0.x, fxo_ssa_1460_0.x, fxo_ssa_1460_0.x, fxo_ssa_1460_0.x)) < asuint(uint4(fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x, fxo_ssa_1469_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1478_0.y;
    r2.xy = fxo_ssa_1460_0.xy;
    r5.xy = fxo_ssa_1469_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1508_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1517_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1526_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x, fxo_ssa_1508_0.x)) < asuint(uint4(fxo_ssa_1517_0.x, fxo_ssa_1517_0.x, fxo_ssa_1517_0.x, fxo_ssa_1517_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1526_0.y;
    r2.xy = fxo_ssa_1508_0.xy;
    r5.xy = fxo_ssa_1517_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1556_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s48 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1574_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1556_0.x, fxo_ssa_1556_0.x, fxo_ssa_1556_0.x, fxo_ssa_1556_0.x)) < asuint(uint4(fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x, fxo_tmp_ssa_s48.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1574_0.y;
    r2.xy = fxo_ssa_1556_0.xy;
    r5.xy = fxo_tmp_ssa_s48.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
        fxo_shared_2_0[asuint(r5.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r5.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1614_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s50 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4((asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4((asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4((asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4((asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x, (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1632_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1614_0.x, fxo_ssa_1614_0.x, fxo_ssa_1614_0.x, fxo_ssa_1614_0.x)) < asuint(uint4(fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s50.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1632_0.y;
    r2.xy = (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).xy;
    r2.w = (asuint(r4.ywyz) ^ asuint(uint4(64u, 511u, 0u, 128u))).w;
    r5.xy = fxo_ssa_1614_0.xy;
    r6.xy = fxo_tmp_ssa_s50.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1662_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r5.z, r5.z, r5.z, r5.z)).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1680_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1662_0.x, fxo_ssa_1662_0.x, fxo_ssa_1662_0.x, fxo_ssa_1662_0.x)) < asuint(uint4(fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x, fxo_tmp_ssa_s52.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1680_0.y;
    r5.xy = fxo_ssa_1662_0.xy;
    r6.xy = fxo_tmp_ssa_s52.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1710_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1719_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1728_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1710_0.x, fxo_ssa_1710_0.x, fxo_ssa_1710_0.x, fxo_ssa_1710_0.x)) < asuint(uint4(fxo_ssa_1719_0.x, fxo_ssa_1719_0.x, fxo_ssa_1719_0.x, fxo_ssa_1719_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1728_0.y;
    r5.xy = fxo_ssa_1710_0.xy;
    r6.xy = fxo_ssa_1719_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1758_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1767_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1776_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1758_0.x, fxo_ssa_1758_0.x, fxo_ssa_1758_0.x, fxo_ssa_1758_0.x)) < asuint(uint4(fxo_ssa_1767_0.x, fxo_ssa_1767_0.x, fxo_ssa_1767_0.x, fxo_ssa_1767_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1776_0.y;
    r5.xy = fxo_ssa_1758_0.xy;
    r6.xy = fxo_ssa_1767_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1806_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1815_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1824_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1806_0.x, fxo_ssa_1806_0.x, fxo_ssa_1806_0.x, fxo_ssa_1806_0.x)) < asuint(uint4(fxo_ssa_1815_0.x, fxo_ssa_1815_0.x, fxo_ssa_1815_0.x, fxo_ssa_1815_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1824_0.y;
    r5.xy = fxo_ssa_1806_0.xy;
    r6.xy = fxo_ssa_1815_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1854_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1863_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1872_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1854_0.x, fxo_ssa_1854_0.x, fxo_ssa_1854_0.x, fxo_ssa_1854_0.x)) < asuint(uint4(fxo_ssa_1863_0.x, fxo_ssa_1863_0.x, fxo_ssa_1863_0.x, fxo_ssa_1863_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1872_0.y;
    r5.xy = fxo_ssa_1854_0.xy;
    r6.xy = fxo_ssa_1863_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1902_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1911_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_1920_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1902_0.x, fxo_ssa_1902_0.x, fxo_ssa_1902_0.x, fxo_ssa_1902_0.x)) < asuint(uint4(fxo_ssa_1911_0.x, fxo_ssa_1911_0.x, fxo_ssa_1911_0.x, fxo_ssa_1911_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_1920_0.y;
    r5.xy = fxo_ssa_1902_0.xy;
    r6.xy = fxo_ssa_1911_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s56 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s57 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s58 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x, fxo_tmp_ssa_s56.x)) < asuint(uint4(fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x, fxo_tmp_ssa_s57.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s58.y;
    r5.xy = fxo_tmp_ssa_s56.xy;
    r6.xy = fxo_tmp_ssa_s57.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.wwww).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r4.wwww).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r2.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_1998_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s59 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2016_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_1998_0.x, fxo_ssa_1998_0.x, fxo_ssa_1998_0.x, fxo_ssa_1998_0.x)) < asuint(uint4(fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2016_0.y;
    r5.xy = fxo_ssa_1998_0.xy;
    r6.xy = fxo_tmp_ssa_s59.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r6.xyxx).x;
        fxo_shared_2_0[asuint(r4.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r6.xyxx).y;
        fxo_shared_2_0[asuint(r2.wwww).x].words[(0u >> 2u) + 0u] = asuint(r5.xyxx).x;
        fxo_shared_2_0[asuint(r2.wwww).x].words[(0u >> 2u) + 1u] = asuint(r5.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s61 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s62 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(uint4(r2.x, r2.x, r2.x, r2.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.x, r2.x, r2.x, r2.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.x, r2.x, r2.x, r2.x)).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(uint4(r2.x, r2.x, r2.x, r2.x)).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_tmp_ssa_s63 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.y)) < asuint(uint4(fxo_tmp_ssa_s62.z, fxo_tmp_ssa_s62.z, fxo_tmp_ssa_s62.z, fxo_tmp_ssa_s62.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s63.y;
    r2.y = fxo_tmp_ssa_s61.y;
    r2.w = fxo_tmp_ssa_s61.w;
    r4.zw = fxo_tmp_ssa_s62.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r4.zwzz).x;
        fxo_shared_2_0[asuint(r4.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r4.zwzz).y;
        fxo_shared_2_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.ywyy).x;
        fxo_shared_2_0[asuint(r2.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.ywyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2094_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r4.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s64 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r5.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2112_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2094_0.x, fxo_ssa_2094_0.x, fxo_ssa_2094_0.x, fxo_ssa_2094_0.x)) < asuint(uint4(fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.y, fxo_tmp_ssa_s64.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2112_0.y;
    r2.xy = fxo_ssa_2094_0.xy;
    r4.yz = fxo_tmp_ssa_s64.yz;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r4.yzyy).x;
        fxo_shared_2_0[asuint(r4.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r4.yzyy).y;
        fxo_shared_2_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r5.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2142_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2151_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2160_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2142_0.x, fxo_ssa_2142_0.x, fxo_ssa_2142_0.x, fxo_ssa_2142_0.x)) < asuint(uint4(fxo_ssa_2151_0.x, fxo_ssa_2151_0.x, fxo_ssa_2151_0.x, fxo_ssa_2151_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2160_0.y;
    r2.xy = fxo_ssa_2142_0.xy;
    r4.xy = fxo_ssa_2151_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 0u] = asuint(r4.xyxx).x;
        fxo_shared_2_0[asuint(r1.wwww).x].words[(0u >> 2u) + 1u] = asuint(r4.xyxx).y;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.wwww).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2190_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_tmp_ssa_s66 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2208_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2190_0.x, fxo_ssa_2190_0.x, fxo_ssa_2190_0.x, fxo_ssa_2190_0.x)) < asuint(uint4(fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y, fxo_tmp_ssa_s66.y)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2208_0.y;
    r2.xy = fxo_ssa_2190_0.xy;
    r3.y = fxo_tmp_ssa_s66.y;
    r3.w = fxo_tmp_ssa_s66.w;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r3.ywyy).x;
        fxo_shared_2_0[asuint(r1.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r3.ywyy).y;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r3.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s68 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.yyyy).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2247_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2256_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.z)) < asuint(uint4(fxo_ssa_2247_0.x, fxo_ssa_2247_0.x, fxo_ssa_2247_0.x, fxo_ssa_2247_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2256_0.y;
    r1.zw = fxo_tmp_ssa_s68.zw;
    r2.xy = fxo_ssa_2247_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r1.yyyy).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_2_0[asuint(r3.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s70 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r1.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2295_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2304_0 = asuint((asfloat(((asuint(uint4(fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.y, fxo_tmp_ssa_s70.y)) < asuint(uint4(fxo_ssa_2295_0.x, fxo_ssa_2295_0.x, fxo_ssa_2295_0.x, fxo_ssa_2295_0.x)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2304_0.y;
    r1.yz = fxo_tmp_ssa_s70.yz;
    r2.xy = fxo_ssa_2295_0.xy;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 0u] = asuint(r2.xyxx).x;
        fxo_shared_2_0[asuint(r1.xxxx).x].words[(0u >> 2u) + 1u] = asuint(r2.xyxx).y;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.yzyy).x;
        fxo_shared_2_0[asuint(r2.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.yzyy).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_ssa_2334_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    uint4 fxo_ssa_2343_0 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.wwww).x].words[(asuint((0u).xxxx).x >> 2) + 1u]))));
    uint4 fxo_ssa_2352_0 = asuint((asfloat(((asuint(uint4(fxo_ssa_2334_0.x, fxo_ssa_2334_0.x, fxo_ssa_2334_0.x, fxo_ssa_2334_0.x)) < asuint(uint4(fxo_ssa_2343_0.z, fxo_ssa_2343_0.z, fxo_ssa_2343_0.z, fxo_ssa_2343_0.z)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_ssa_2352_0.y;
    r1.xy = fxo_ssa_2334_0.xy;
    r1.zw = fxo_ssa_2343_0.zw;
    if (asuint((r0.yyyy).x) != 0u) {
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 0u] = asuint(r1.zwzz).x;
        fxo_shared_2_0[asuint(r0.zzzz).x].words[(0u >> 2u) + 1u] = asuint(r1.zwzz).y;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 0u] = asuint(r1.xyxx).x;
        fxo_shared_2_0[asuint(r0.wwww).x].words[(0u >> 2u) + 1u] = asuint(r1.xyxx).y;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s72 = asuint((asfloat(uint4(fxo_shared_2_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u]))));
    g_keys[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.y, fxo_tmp_ssa_s72.y)).x;
    g_values[asuint(uint4(r0.x, r0.x, r0.x, r0.x)).x] = asuint(uint4(fxo_tmp_ssa_s72.z, fxo_tmp_ssa_s72.z, fxo_tmp_ssa_s72.z, fxo_tmp_ssa_s72.z)).x;
    r0.yz = fxo_tmp_ssa_s72.yz;
    return;
}

technique Sort1024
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

technique Sort128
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
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

technique Sort2048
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
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique Sort256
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique Sort4096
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
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique Sort512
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

