// Decompiled by fxopack.

groupshared uint fxo_shared_0_0[16];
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
uint4 g_sizeParams;
uint g_occupancyIdx;
uint g_groupsWidth;
uint4x4 g_groupMask;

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
Texture2D g_source;
struct fxo_structured_element_64 { uint words[16]; };
RWStructuredBuffer<fxo_structured_element_64> g_occupancyMasks;


[numthreads(16, 32, 1)]
void fxo_entry0(uint3 groupThreadID : SV_GroupThreadID, uint3 groupID : SV_GroupID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    if (groupThreadID.x == 0u) {
        fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
        fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 0u] = asuint(uint4(0u, 0u, 0u, 0u)).x;
        fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 1u] = asuint(uint4(0u, 0u, 0u, 0u)).y;
        fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 2u] = asuint(uint4(0u, 0u, 0u, 0u)).z;
        fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 3u] = asuint(uint4(0u, 0u, 0u, 0u)).w;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s1 = ((uint4(groupID, 0u).xyxx * asuint(float4(asfloat(g_sizeParams.x), asfloat(g_sizeParams.y), asfloat(g_sizeParams.z), asfloat(g_sizeParams.w)).xyxx)));
    uint4 fxo_tmp_ssa_s2 = (((uint4(groupThreadID, 0u).xyxx * asuint(float4(asfloat(g_sizeParams.x), asfloat(g_sizeParams.y), asfloat(g_sizeParams.z), asfloat(g_sizeParams.w)).zwzz)) + uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)));
    uint4 fxo_ssa_90_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_98_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    r0.xy = fxo_tmp_ssa_s2.xy;
    r0.zw = fxo_ssa_98_0.zw;
    r1.zw = fxo_ssa_90_0.zw;
    while (true) {
        r2.x = asuint((asfloat(((asuint(r0.wwww) >= asuint(asuint(float4(asfloat(g_sizeParams.x), asfloat(g_sizeParams.y), asfloat(g_sizeParams.z), asfloat(g_sizeParams.w)).wwww)))) ? 0xffffffffu : 0u))).x;
        if (asuint((r2.xxxx).x) != 0u) {
            break;
        }
        r1.y = (asint((r0.wwww + r0.yyyy))).y;
        r2.x = r0.zzzz.x;
        r2.y = asuint(((0.0f).xxxx)).y;
        while (true) {
            r2.z = asuint((asfloat(((asuint(r2.yyyy) >= asuint(asuint(float4(asfloat(g_sizeParams.x), asfloat(g_sizeParams.y), asfloat(g_sizeParams.z), asfloat(g_sizeParams.w)).zzzz)))) ? 0xffffffffu : 0u))).z;
            if (asuint((r2.zzzz).x) != 0u) {
                break;
            }
            r1.x = (asint((r0.xxxx + r2.yyyy))).x;
            r1.x = asuint((g_source.Load(asint(r1.xyzw).xyz).wxyz)).x;
            r2.x = asuint((max(asfloat(r1.xxxx), asfloat(r2.xxxx)))).x;
            r2.y = (asint((r2.yyyy + (1u).xxxx))).y;
        }
        r0.z = r2.xxxx.z;
        r0.w = (asint((r0.wwww + (1u).xxxx))).w;
    }
    r0.x = (uint4(groupThreadID, 0u).yyyy << ((4u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s4 = ((uint4)((asuint(uint4(groupThreadID, 0u).yyyy) >> (asuint((3u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((25u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((25u).xxxx), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s5 = ((uint4)((asuint(uint4(r0.x, r0.x, r0.x, r0.x)) >> (asuint((5u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u)))));
    r0.x = fxo_tmp_ssa_s5.x;
    r0.y = asuint(((uint4(groupThreadID, 0u).yyyy * (16u).xxxx) + uint4(groupThreadID, 0u).xxxx)).y;
    r0.w = fxo_tmp_ssa_s4.w;
    r0.y = ((1u).xxxx << (r0.yyyy & 31u)).y;
    r0.x = (r0.xxxx << ((2u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s6 = ((r0.wwww * (16u).xxxx) + r0.xxxx);
    uint4 fxo_tmp_ssa_s7 = asuint(asfloat((((0.003921569f).xxxx < asfloat(uint4(r0.z, r0.z, r0.z, r0.z)))) ? 0xffffffffu : 0u));
    r0.x = asuint(fxo_tmp_ssa_s6).x;
    r0.z = fxo_tmp_ssa_s7.z;
    r0.y = ((r0.yyyy & r0.zzzz)).y;
    InterlockedOr(fxo_shared_0_0[asuint(r0.xxxx).x >> 2u], asuint(r0.yyyy).x);
    GroupMemoryBarrierWithGroupSync();
    if (groupThreadID.x == 0u) {
        r0.x = (((uint4(groupID, 0u).yyyy * asuint(float4(asfloat(g_occupancyIdx), asfloat(g_groupsWidth), 0.0f, 0.0f).yyyy)) + uint4(groupID, 0u).xxxx)).x;
        r0.x = (asint((r0.xxxx + asuint(float4(asfloat(g_occupancyIdx), asfloat(g_groupsWidth), 0.0f, 0.0f).xxxx)))).x;
        r1.xyzw = asuint((asfloat(uint4(fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 1u], fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 2u], fxo_shared_0_0[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r2.xyzw = asuint((asfloat(uint4(fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 1u], fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 2u], fxo_shared_0_0[(asuint((16u).xxxx).x >> 2u) + 3u])))).xyzw;
        r3.xyzw = asuint((asfloat(uint4(fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 1u], fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 2u], fxo_shared_0_0[(asuint((32u).xxxx).x >> 2u) + 3u])))).xyzw;
        r4.xyzw = asuint((asfloat(uint4(fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 0u], fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 1u], fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 2u], fxo_shared_0_0[(asuint((48u).xxxx).x >> 2u) + 3u])))).xyzw;
        r5.x = r1.xxxx.x;
        r5.y = r2.xxxx.y;
        r5.z = r3.xxxx.z;
        r5.w = r4.xxxx.w;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r5.xyzw).x;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r5.xyzw).y;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r5.xyzw).z;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r5.xyzw).w;
        r5.x = r1.yyyy.x;
        r5.y = r2.yyyy.y;
        r5.z = r3.yyyy.z;
        r5.w = r4.yyyy.w;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r5.xyzw).x;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r5.xyzw).y;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r5.xyzw).z;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r5.xyzw).w;
        r5.x = r1.zzzz.x;
        r5.y = r2.zzzz.y;
        r5.z = r3.zzzz.z;
        r5.w = r4.zzzz.w;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 0u] = asuint(r5.xyzw).x;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 1u] = asuint(r5.xyzw).y;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 2u] = asuint(r5.xyzw).z;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((32u).xxxx).x >> 2u) + 3u] = asuint(r5.xyzw).w;
        r4.x = r1.wwww.x;
        r4.y = r2.wwww.y;
        r4.z = r3.wwww.z;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 0u] = asuint(r4.xyzw).x;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 1u] = asuint(r4.xyzw).y;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 2u] = asuint(r4.xyzw).z;
        g_occupancyMasks[asuint(r0.xxxx).x].words[(asuint((48u).xxxx).x >> 2u) + 3u] = asuint(r4.xyzw).w;
    }
    return;
}

technique Convolve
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

