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
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(dispatchThreadID, 0u).xyxx)));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)) + float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    uint4 fxo_tmp_ssa_s4 = asuint((float4(asuint(float4(asfloat(g_depthWidth), asfloat(g_depthHeight), 0.0f, 0.0f).xxxy))));
    precise float4 fxo_tmp_precise_s5 = (asfloat(uint4(asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).x)) / asfloat(uint4(fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.w, fxo_tmp_ssa_s4.z, fxo_tmp_ssa_s4.z)));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    uint4 fxo_tmp_ssa_s7 = asuint((g_deviceDepthMap.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy).xyzw));
    uint4 fxo_tmp_ssa_s8 = asuint((min(asfloat(fxo_tmp_ssa_s7.wwww), asfloat(fxo_tmp_ssa_s7.zzzz))));
    uint4 fxo_tmp_ssa_s9 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z, fxo_tmp_ssa_s8.z)), asfloat(uint4(fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.y, fxo_tmp_ssa_s7.y)))));
    uint4 fxo_tmp_ssa_s10 = asuint((min(asfloat(uint4(fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y, fxo_tmp_ssa_s9.y)), asfloat(uint4(fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x, fxo_tmp_ssa_s7.x)))));
    g_linearDepthMip0[uint2(dispatchThreadID.x, dispatchThreadID.y)] = asfloat(uint4(fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x, fxo_tmp_ssa_s10.x));
    r0.x = fxo_tmp_ssa_s10.x;
    r0.y = fxo_tmp_ssa_s9.y;
    r0.z = fxo_tmp_ssa_s8.z;
    r0.w = fxo_tmp_ssa_s7.w;
    return;
}

[numthreads(16, 16, 1)]
void fxo_entry2(uint3 groupThreadID : SV_GroupThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;

    uint4 fxo_tmp_ssa_s1 = (asint((asuint(float4(asfloat(g_depthWidth), asfloat(g_depthHeight), 0.0f, 0.0f).xxyx) + uint4(0u, 1u, 1u, 0u))));
    uint4 fxo_tmp_ssa_s2 = ((uint4)(asuint(asint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.z)) >> (asuint(uint4(5u, 5u, 6u, 6u)) & 31u))));
    r0.x = asuint(((uint4(groupThreadID, 0u).yyyy * (16u).xxxx) + uint4(groupThreadID, 0u).xxxx)).x;
    r0.yz = fxo_tmp_ssa_s1.yz;
    r0.w = asuint(((uint4(groupThreadID, 0u).yyyy * (16u).xxxx) + uint4(groupThreadID, 0u).xxxx)).x;
    r1.x = fxo_tmp_ssa_s2.x;
    r1.y = (fxo_tmp_ssa_s2.yyyw * fxo_tmp_ssa_s2.xxxz).y;
    r1.z = fxo_tmp_ssa_s2.z;
    r1.w = (fxo_tmp_ssa_s2.yyyw * fxo_tmp_ssa_s2.xxxz).w;
    while (true) {
        r2.x = asuint((asfloat(((asuint(r0.wwww) >= asuint(r1.yyyy))) ? 0xffffffffu : 0u))).x;
        if (asuint((r2.xxxx).x) != 0u) {
            break;
        }
        const uint4 fxo_dividend_83 = asuint(asfloat(r0.wwww));
        const uint4 fxo_divisor_83 = asuint(asfloat(r1.xxxx));
        const uint4 fxo_safe_divisor_83 = max(fxo_divisor_83, 1u);
        r2.x = (fxo_divisor_83 == 0u ? 0xffffffffu : fxo_dividend_83 / fxo_safe_divisor_83).x;
        r3.x = (fxo_divisor_83 == 0u ? 0xffffffffu : fxo_dividend_83 % fxo_safe_divisor_83).x;
        r3.yzw = r2.xxxx.yzw;
        r2.xyzw = (r3.xwww << (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r2.x = asuint((((float4)asfloat(asuint(g_linearDepthMip4[asint(r2.xyzw).xy]))).xyzw)).x;
        r4.xyzw = ((uint4)((asuint(uint4(1u, 0u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r3.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r2.y = asuint((((float4)asfloat(asuint(g_linearDepthMip4[asint(r4.xyzw).xy]))).yxzw)).y;
        r2.x = asuint((min(asfloat(r2.yyyy), asfloat(r2.xxxx)))).x;
        r4.xyzw = ((uint4)((asuint(uint4(0u, 1u, 1u, 1u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r3.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r2.y = asuint((((float4)asfloat(asuint(g_linearDepthMip4[asint(r4.xyzw).xy]))).yxzw)).y;
        r4.xyzw = ((uint4)((asuint(uint4(1u, 1u, 1u, 1u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r3.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r2.z = asuint((((float4)asfloat(asuint(g_linearDepthMip4[asint(r4.xyzw).xy]))).yzxw)).z;
        r2.y = asuint((min(asfloat(r2.zzzz), asfloat(r2.yyyy)))).y;
        r2.x = asuint((min(asfloat(r2.yyyy), asfloat(r2.xxxx)))).x;
        g_linearDepthMip5[asuint(r3.xyzw).xy] = asfloat(r2.xxxx);
        r0.w = (asint((r0.wwww + (256u).xxxx))).w;
    }
    DeviceMemoryBarrierWithGroupSync();
    r0.w = r0.xxxx.w;
    while (true) {
        r1.x = asuint((asfloat(((asuint(r0.wwww) >= asuint(r1.wwww))) ? 0xffffffffu : 0u))).x;
        if (asuint((r1.xxxx).x) != 0u) {
            break;
        }
        const uint4 fxo_dividend_256 = asuint(asfloat(r0.wwww));
        const uint4 fxo_divisor_256 = asuint(asfloat(r1.zzzz));
        const uint4 fxo_safe_divisor_256 = max(fxo_divisor_256, 1u);
        r1.x = (fxo_divisor_256 == 0u ? 0xffffffffu : fxo_dividend_256 / fxo_safe_divisor_256).x;
        r2.x = (fxo_divisor_256 == 0u ? 0xffffffffu : fxo_dividend_256 % fxo_safe_divisor_256).x;
        r2.yzw = r1.xxxx.yzw;
        r3.xyzw = (r2.xwww << (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r1.x = asuint((((float4)asfloat(asuint(g_linearDepthMip5[asint(r3.xyzw).xy]))).xyzw)).x;
        r3.xyzw = ((uint4)((asuint(uint4(1u, 0u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r2.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r1.y = asuint((((float4)asfloat(asuint(g_linearDepthMip5[asint(r3.xyzw).xy]))).yxzw)).y;
        r1.x = asuint((min(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        r3.xyzw = ((uint4)((asuint(uint4(0u, 1u, 1u, 1u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r2.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r1.y = asuint((((float4)asfloat(asuint(g_linearDepthMip5[asint(r3.xyzw).xy]))).yxzw)).y;
        r3.xyzw = ((uint4)((asuint(uint4(1u, 1u, 1u, 1u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r2.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r3.x = asuint((((float4)asfloat(asuint(g_linearDepthMip5[asint(r3.xyzw).xy]))).xyzw)).x;
        r1.y = asuint((min(asfloat(r1.yyyy), asfloat(r3.xxxx)))).y;
        r1.x = asuint((min(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        g_linearDepthMip6[asuint(r2.xyzw).xy] = asfloat(r1.xxxx);
        r0.w = (asint((r0.wwww + (256u).xxxx))).w;
    }
    DeviceMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s3 = ((uint4)(asuint(asint(r0.yyzy) >> (asuint(uint4(0u, 7u, 7u, 0u)) & 31u))));
    r0.y = fxo_tmp_ssa_s3.y;
    r0.z = (uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z) * uint4(fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y, fxo_tmp_ssa_s3.y)).z;
    r0.w = r0.xxxx.w;
    while (true) {
        r1.x = asuint((asfloat(((asuint(r0.wwww) >= asuint(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        if (asuint((r1.xxxx).x) != 0u) {
            break;
        }
        const uint4 fxo_dividend_447 = asuint(asfloat(r0.wwww));
        const uint4 fxo_divisor_447 = asuint(asfloat(r0.yyyy));
        const uint4 fxo_safe_divisor_447 = max(fxo_divisor_447, 1u);
        r1.x = (fxo_divisor_447 == 0u ? 0xffffffffu : fxo_dividend_447 / fxo_safe_divisor_447).x;
        r2.x = (fxo_divisor_447 == 0u ? 0xffffffffu : fxo_dividend_447 % fxo_safe_divisor_447).x;
        r2.yzw = r1.xxxx.yzw;
        r1.xyzw = (r2.xwww << (uint4(1u, 1u, 1u, 1u) & 31u)).xyzw;
        r1.x = asuint((((float4)asfloat(asuint(g_linearDepthMip6[asint(r1.xyzw).xy]))).xyzw)).x;
        r3.xyzw = ((uint4)((asuint(uint4(1u, 0u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r2.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r1.y = asuint((((float4)asfloat(asuint(g_linearDepthMip6[asint(r3.xyzw).xy]))).yxzw)).y;
        r1.x = asuint((min(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        r3.xyzw = ((uint4)((asuint(uint4(0u, 1u, 1u, 1u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r2.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r1.y = asuint((((float4)asfloat(asuint(g_linearDepthMip6[asint(r3.xyzw).xy]))).yxzw)).y;
        r3.xyzw = ((uint4)((asuint(uint4(1u, 1u, 1u, 1u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))) | ((asuint(r2.xwww) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(31u, 31u, 31u, 31u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(31u, 31u, 31u, 31u)), 32u) != 0u))) << (asuint(uint4(1u, 1u, 1u, 1u)) & 31u))))).xyzw;
        r1.z = asuint((((float4)asfloat(asuint(g_linearDepthMip6[asint(r3.xyzw).xy]))).yzxw)).z;
        r1.y = asuint((min(asfloat(r1.zzzz), asfloat(r1.yyyy)))).y;
        r1.x = asuint((min(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        g_linearDepthMip7[asuint(r2.xyzw).xy] = asfloat(r1.xxxx);
        r0.w = (asint((r0.wwww + (256u).xxxx))).w;
    }
    return;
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

