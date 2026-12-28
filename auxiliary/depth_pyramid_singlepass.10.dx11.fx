// Decompiled by fxopack.

struct fxo_shared_0_0_element { uint words[16]; };
groupshared fxo_shared_0_0_element fxo_shared_0_0[16];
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

ubuffer DepthPyramidParams
{
    uint g_depthWidth;
    uint g_depthHeight;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float groupDepth[256];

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
Texture2D g_deviceDepthMap;
RWTexture2D g_linearDepthMip0;
RWTexture2D g_linearDepthMip1;
RWTexture2D g_linearDepthMip2;
RWTexture2D g_linearDepthMip3;
RWTexture2D g_linearDepthMip4;
RWTexture2D g_linearDepthMip5;
RWTexture2D g_linearDepthMip6;
RWTexture2D g_linearDepthMip7;

SamplerState SS_FILTER_POINT_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};

[numthreads(16, 16, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(dispatchThreadID, 0u).xyxx)));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)) + float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint4 fxo_tmp_ssa_s4 = asuint((float4(asuint(float4(asfloat(g_depthWidth), asfloat(g_depthHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).x)) / asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    uint4 fxo_tmp_ssa_s7 = asuint((g_deviceDepthMap.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy).xyzw));
    uint4 fxo_tmp_ssa_s8 = asuint((min(asfloat(fxo_tmp_ssa_s7.yyyy), asfloat(fxo_tmp_ssa_s7.xxxx))));
    uint4 fxo_tmp_ssa_s9 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x, fxo_tmp_ssa_s8.x)), asfloat(uint4(fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z, fxo_tmp_ssa_s7.z)))));
    uint4 fxo_tmp_ssa_s10 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x, fxo_tmp_ssa_s9.x)), asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)))));

    r0.x = fxo_tmp_ssa_s10.x;
    r0.yzw = fxo_tmp_ssa_s7.yzw;
    r0.y = (uint4(groupThreadID, 0u).yyyy << ((2u).xxxx & 31u)).y;
    fxo_shared_0_0[groupThreadID.x].words[((groupThreadID.y << (2u & 31u)) >> 2u) + 0u] = asuint(r0.xxxx).x;
    g_linearDepthMip0[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(r0.xxxx);
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = ((uint4(groupThreadID, 0u).xyxy & uint4(1u, 1u, 3u, 3u))).xyzw;
    r1.xyzw = asuint((asfloat(((asint(r1) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xyzw;
    r0.zw = ((r1.yyyw & r1.xxxz)).zw;

    if (((0u - uint((groupThreadID.y & 1u) == 0u)) & (0u - uint((groupThreadID.x & 1u) == 0u))) != 0u) {
        r0.z = (asint((uint4(groupThreadID, 0u).xxxx + (1u).xxxx))).z;
        r1.x = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u])))).x;
        r1.y = (asint((r0.yyyy + (4u).xxxx))).y;
        r1.z = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).z;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.yyyy).x >> 2) + 0u])))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r1.zzzz)))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r1.xxxx)))).z;
        r0.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).x;
        r1.xyzw = (uint4(dispatchThreadID, 0u).xyyy >> (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        g_linearDepthMip1[uint2((dispatchThreadID.x >> (1u & 31u)), (dispatchThreadID.y >> (1u & 31u)))] = asfloat(r0.xxxx);
        fxo_shared_0_0[groupThreadID.x].words[((groupThreadID.y << (2u & 31u)) >> 2u) + 0u] = asuint(r0.xxxx).x;
    }

    GroupMemoryBarrierWithGroupSync();

    if (((0u - uint((groupThreadID.y & 3u) == 0u)) & (0u - uint((groupThreadID.x & 3u) == 0u))) != 0u) {
        r0.z = (asint((uint4(groupThreadID, 0u).xxxx + (2u).xxxx))).z;
        r0.w = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u])))).w;
        r1.x = (asint((r0.yyyy + (8u).xxxx))).x;
        r1.y = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u])))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r1.yyyy)))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r0.wwww)))).z;
        r0.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).x;
        r1.xyzw = (uint4(dispatchThreadID, 0u).xyyy >> (uint4(2u, 2u, 2u, 2u) & 31u)).xyzw;
        g_linearDepthMip2[uint2((dispatchThreadID.x >> (2u & 31u)), (dispatchThreadID.y >> (2u & 31u)))] = asfloat(r0.xxxx);
        fxo_shared_0_0[groupThreadID.x].words[((groupThreadID.y << (2u & 31u)) >> 2u) + 0u] = asuint(r0.xxxx).x;
    }

    GroupMemoryBarrierWithGroupSync();
    r0.zw = ((uint4(groupThreadID, 0u).xxxy & uint4(0u, 0u, 7u, 7u))).zw;
    r0.zw = asuint((asfloat(((asint(r0.zzzw) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).zw;
    r0.z = ((r0.wwww & r0.zzzz)).z;

    if (((0u - uint((groupThreadID.y & 7u) == 0u)) & (0u - uint((groupThreadID.x & 7u) == 0u))) != 0u) {
        r0.z = (asint((uint4(groupThreadID, 0u).xxxx + (4u).xxxx))).z;
        r0.w = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r0.yyyy).x >> 2) + 0u])))).w;
        r1.x = (asint((r0.yyyy + (16u).xxxx))).x;
        r1.y = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint(r1.xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(r0.zzzz).x].words[(asuint(r1.xxxx).x >> 2) + 0u])))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r1.yyyy)))).z;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r0.wwww)))).z;
        r0.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.xxxx)))).x;
        fxo_shared_0_0[groupThreadID.x].words[((groupThreadID.y << (2u & 31u)) >> 2u) + 0u] = asuint(r0.xxxx).x;
        r1.xyzw = (uint4(dispatchThreadID, 0u).xyyy >> (uint4(3u, 3u, 3u, 3u) & 31u)).xyzw;
        g_linearDepthMip3[uint2((dispatchThreadID.x >> (3u & 31u)), (dispatchThreadID.y >> (3u & 31u)))] = asfloat(r0.xxxx);
    }

    GroupMemoryBarrierWithGroupSync();
    r0.yz = asuint((asfloat(((asint(uint4(groupThreadID, 0u).xxyx) == asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).yz;
    r0.y = ((r0.zzzz & r0.yyyy)).y;

    if (((0u - uint(groupThreadID.y == 0u)) & (0u - uint(groupThreadID.x == 0u))) != 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((0u).xxxx).x >> 2) + 0u])))).y;
        r0.z = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asuint(uint4(groupThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2) + 0u])))).z;
        r0.w = asuint((asfloat(uint4(fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((32u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((32u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((32u).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint((8u).xxxx).x].words[(asuint((32u).xxxx).x >> 2) + 0u])))).w;
        r0.z = asuint((min(asfloat(r0.wwww), asfloat(r0.zzzz)))).z;
        r0.y = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r0.x = asuint((min(asfloat(r0.yyyy), asfloat(r0.xxxx)))).x;
        r1.xyzw = (uint4(dispatchThreadID, 0u).xyyy >> (uint4(4u, 4u, 4u, 4u) & 31u)).xyzw;
        g_linearDepthMip4[uint2((dispatchThreadID.x >> (4u & 31u)), (dispatchThreadID.y >> (4u & 31u)))] = asfloat(r0.xxxx);
    }

    return;
}

[numthreads(16, 16, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    float2 sum = float2(dispatchThreadID.xy) + 0.5;
    float4 deviceDepthMapSample = g_deviceDepthMap.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared,
        float2(sum.x / float(g_depthWidth), sum.y / float(g_depthHeight)));

    g_linearDepthMip0[dispatchThreadID.xy] = min(min(min(deviceDepthMapSample.w, deviceDepthMapSample.z),
        deviceDepthMapSample.y), deviceDepthMapSample.x);
}

[numthreads(16, 16, 1)]
void fxo_entry2(uint3 groupThreadID : SV_GroupThreadID)
{
    uint index = groupThreadID.y * 16u + groupThreadID.x;
    uint value = g_depthWidth + 1u;
    uint value1 = g_depthHeight + 1u;
    int2 value2 = int(value) >> uint2(5u, 6u);
    int2 value3 = (int(value1) >> uint2(5u, 6u)) * value2;

    [loop]
    for (uint index1 = index; index1 < uint(value3.x); index1 += 256u)
    {
        uint value4 = index1 / uint(value2.x);
        uint value5 = index1 % uint(value2.x);
        uint value6 = value5 << 1u;
        uint value7 = (value5 << 1) | 1u;
        float value8 = min(g_linearDepthMip4[uint2(value7, (value4 << 1) | 0u)].x,
            g_linearDepthMip4[uint2(value6, value4 << 1u)].x);
        uint value9 = (value4 << 1) | 1u;

        g_linearDepthMip5[uint2(value5, value4)] = min(min(g_linearDepthMip4[uint2(value7, value9)].x,
            g_linearDepthMip4[uint2((value5 << 1) | 0u, value9)].x), value8);
    }

    DeviceMemoryBarrierWithGroupSync();

    [loop]
    for (uint index2 = index; index2 < uint(value3.y); index2 += 256u)
    {
        uint value10 = index2 / uint(value2.y);
        uint value11 = index2 % uint(value2.y);
        float linearDepthMip5Value = g_linearDepthMip5[uint2(value11 << 1u, value10 << 1u)].x;
        uint value12 = (value11 << 1) | 1u;
        float linearDepthMip5Value1 = g_linearDepthMip5[uint2(value12, (value10 << 1) | 0u)].x;
        uint value13 = (value10 << 1) | 1u;
        float linearDepthMip5Value2 = g_linearDepthMip5[uint2((value11 << 1) | 0u, value13)].x;
        float linearDepthMip5Value3 = g_linearDepthMip5[uint2(value12, value13)].x;

        g_linearDepthMip6[uint2(value11, value10)] = min(min(linearDepthMip5Value2, linearDepthMip5Value3),
            min(linearDepthMip5Value1, linearDepthMip5Value));
    }

    DeviceMemoryBarrierWithGroupSync();

    int value14 = int(value) >> 7u;
    int value15 = (int(value1) >> 7u) * value14;

    [loop]
    for (; index < uint(value15); index += 256u)
    {
        uint value16 = index / uint(value14);
        uint value17 = index % uint(value14);
        float linearDepthMip6Value = g_linearDepthMip6[uint2(value17 << 1u, value16 << 1u)].x;
        uint value18 = (value17 << 1) | 1u;
        float linearDepthMip6Value1 = g_linearDepthMip6[uint2(value18, (value16 << 1) | 0u)].x;
        uint value19 = (value16 << 1) | 1u;
        float linearDepthMip6Value2 = g_linearDepthMip6[uint2((value17 << 1) | 0u, value19)].x;
        float linearDepthMip6Value3 = g_linearDepthMip6[uint2(value18, value19)].x;

        g_linearDepthMip7[uint2(value17, value16)] = min(min(linearDepthMip6Value3, linearDepthMip6Value2),
            min(linearDepthMip6Value1, linearDepthMip6Value));
    }
}

technique BuildDepthPyramid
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

technique ReduceDepthSlice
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
        ComputeShader = compile cs_5_0 fxo_entry1();
    }
}

technique ReduceDepthTail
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
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

