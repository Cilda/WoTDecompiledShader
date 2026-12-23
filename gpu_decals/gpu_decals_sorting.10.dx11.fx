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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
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

    if (asuint((asfloat(groupIndex.xxxx)).x) == 0u) {
        fxo_shared_0_1[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint((0.0f).xxxx).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.x = asuint((asfloat(g_gpuDecalsClustersSortingBuffer[asuint(asfloat(uint4(groupID, 0u)).xxxx).x]).xxxx.xxxx)).x;
    r0.y = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.y = asuint((asfloat(min(asuint(asfloat(r0.yyyy)), asuint((asfloat(64u)).xxxx))))).y;
    r0.z = (r0.xxxx << ((6u).xxxx & 31u)).z;
    r0.z = (r0.zzzz >> ((1u).xxxx & 31u)).z;
    r0.z = (r0.zzzz + groupIndex.xxxx).z;
    r0.w = (groupIndex.xxxx << ((1u).xxxx & 31u)).w;
    r1.x = asuint((asfloat((asuint(asfloat(r0.wwww)) < asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r1.xxxx)).x) != 0u) {
        r1.x = asuint((asfloat(g_gpuDecalsClusters[asuint(asfloat(r0.zzzz)).x]).xxxx.xxxx)).x;
        r1.y = (r1.xxxx & (65535u).xxxx).y;
        r1.zw = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u])))).zw;
        r1.z = (r1.zzzz & (65536u).xxxx).z;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            InterlockedAdd(fxo_shared_0_1[asuint((0.0f).xxxx).x >> 2u], asuint((asfloat(1u)).xxxx).x);
            r1.x = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint((asfloat(2147483648u)).xxxx)))).x;
        }
        else {
            r1.x = asuint((asfloat(r1.wwww))).x;
        }
    }
    else {
        r1.xy = asuint((float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f))).xy;
    }
    fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
    fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    r1.xy = asuint((asfloat((asuint(float4(asfloat(1u), asfloat(32u), 0.0f, 0.0f)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(31u), asfloat(5u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(31u), asfloat(5u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(31u), asfloat(5u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(31u), asfloat(5u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u)))))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r0.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        r0.y = asuint((asfloat(g_gpuDecalsClusters[asuint(asfloat(r0.zzzz)).x]).xxxx.xxxx)).y;
        r2.y = (r0.yyyy >> ((16u).xxxx & 31u)).y;
        r1.zw = asuint((asfloat(uint4(g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_gpuDecalsGeneralBuffer[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u])))).zw;
        r0.y = (r1.zzzz & (65536u).xxxx).y;
        if (asuint((asfloat(r0.yyyy)).x) != 0u) {
            InterlockedAdd(fxo_shared_0_1[asuint((0.0f).xxxx).x >> 2u], asuint((asfloat(1u)).xxxx).x);
            r2.x = asuint((asfloat(asuint(asfloat(r1.wwww)) | asuint((asfloat(2147483648u)).xxxx)))).x;
        }
        else {
            r2.x = asuint((asfloat(r1.wwww))).x;
        }
    }
    else {
        r2.xy = asuint((float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f))).xy;
    }
    fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
    fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(asuint(asfloat(r1.xxxy)) ^ asuint(float4(0.0f, 0.0f, asfloat(1u), asfloat(63u)))))).zw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyzw = (r0.wwww & uint4(60u, 56u, 48u, 32u)).xyzw;
    r2.xyzw = asuint((asfloat((asuint(asfloat(r2.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r2.xyzw = (r2.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r3.xyzw = asuint((asfloat(asuint(asfloat(r2.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = asuint((asfloat(asuint(asfloat(r2.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_0_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(4u >> 2u) + 0u] = asuint(asfloat(r2.yyyy)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(4u >> 2u) + 0u] = asuint(asfloat(r1.wwww)).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.y = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u])))).y;
    r0.w = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2) + 0u])))).w;
    r0.w = (r0.wwww << ((16u).xxxx & 31u)).w;
    r0.y = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.yyyy))))).y;
    g_gpuDecalsClusters[asuint(asfloat(r0.zzzz)).x] = asuint(asfloat(r0.yyyy)).x;
    if (asuint((asfloat(groupIndex.xxxx)).x) == 0u) {
        r0.y = asuint((asfloat(uint4(fxo_shared_0_1[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_0_1[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).y;
        r0.z = asuint((asfloat(g_gpuDecalsClustersCounters[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).z;
        r0.y = (r0.yyyy << ((16u).xxxx & 31u)).y;
        r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) | asuint(asfloat(r0.yyyy))))).y;
        g_gpuDecalsClustersCounters[asuint(asfloat(r0.xxxx)).x] = asuint(asfloat(r0.yyyy)).x;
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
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

