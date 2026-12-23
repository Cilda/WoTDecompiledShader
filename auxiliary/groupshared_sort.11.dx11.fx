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
uint g_keysCount;
uint2 g_lds128[128];
uint2 g_lds256[256];
uint2 g_lds512[512];
uint2 g_lds1024[1024];
uint2 g_lds2048[2048];
uint2 g_lds4096[4096];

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

    r0.x = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * (1024u).xxxx + groupIndex.xxxx).x;
    r0.y = asuint((asfloat((asuint(asfloat(r0.xxxx)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xxyx) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f))).yz;
    fxo_shared_3_0[(groupID.x * 1024u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.yzyy)).x;
    fxo_shared_3_0[(groupID.x * 1024u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.yzyy)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    r0.z = (groupIndex.xxxx * (2u).xxxx + (1u).xxxx).z;
    r0.w = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint((asfloat(1u)).xxxx)))).w;
    r1.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = (r0.yyyy & uint4(2044u, 2040u, 2032u, 2016u)).xyzw;
    r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r1.xyzw = (r1.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r2.xyzw = asuint((asfloat(asuint(asfloat(r1.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r4.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r4.xxxx)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_3_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xyzw = asuint((asfloat(asuint(asfloat(r1.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = (r0.yyyy & uint4(1984u, 1920u, 1792u, 1536u)).xyzw;
    r4.xyzw = asuint((asfloat((asuint(asfloat(r4.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r4.xyzw = (r4.xyzw + uint4(32u, 64u, 128u, 256u)).xyzw;
    r5.xyzw = asuint((asfloat(asuint(asfloat(r4.xyxz)) ^ asuint(float4(asfloat(63u), asfloat(127u), asfloat(32u), asfloat(255u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r6.xyzw = asuint((asfloat(asuint(asfloat(r4.ywzw)) ^ asuint(float4(asfloat(64u), asfloat(511u), asfloat(128u), asfloat(256u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r6.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.y = (r0.yyyy & (1024u).xxxx).y;
    r0.y = asuint((asfloat((asuint(asfloat(r0.yyyy)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(9u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(9u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(9u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(9u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).y;
    r0.y = (r0.yyyy + (512u).xxxx).y;
    r2.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) ^ asuint((asfloat(1023u)).xxxx)))).x;
    r2.yw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.y = asuint((asfloat((asuint(asfloat(r2.yyyy)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r3.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.ywyy)).x;
        fxo_shared_3_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.yz = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.yzyy)).x;
        fxo_shared_3_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.yzyy)).y;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.yw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.ywyy)).x;
        fxo_shared_3_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.ywyy)).y;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yz = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.yzyy)).x;
        fxo_shared_3_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.yzyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_3_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_3_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.yz = asuint((asfloat(uint4(fxo_shared_3_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_3_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_3_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    g_keys[(groupID.x * 1024u + groupIndex)] = asuint(asfloat(r0.yyyy)).x;
    g_values[(groupID.x * 1024u + groupIndex)] = asuint(asfloat(r0.zzzz)).x;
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

    r0.x = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * (128u).xxxx + groupIndex.xxxx).x;
    r0.y = asuint((asfloat((asuint(asfloat(r0.xxxx)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xxyx) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f))).yz;
    fxo_shared_0_0[(groupID.x * 128u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.yzyy)).x;
    fxo_shared_0_0[(groupID.x * 128u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.yzyy)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    r0.z = (groupIndex.xxxx * (2u).xxxx + (1u).xxxx).z;
    r0.w = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint((asfloat(1u)).xxxx)))).w;
    r1.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = (r0.yyyy & uint4(252u, 248u, 240u, 224u)).xyzw;
    r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r1.xyzw = (r1.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r2.xyzw = asuint((asfloat(asuint(asfloat(r1.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r4.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r4.xxxx)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xyzw = asuint((asfloat(asuint(asfloat(r1.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyw = (r0.yyyy & uint4(192u, 128u, 0u, 192u)).xyw;
    r2.xyw = asuint((asfloat((asuint(asfloat(r2.xyxw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), 0.0f, asfloat(5u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), 0.0f, asfloat(5u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), 0.0f, asfloat(5u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), 0.0f, asfloat(5u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyw;
    r2.xyw = (r2.xyxw + uint4(32u, 64u, 0u, 32u)).xyw;
    r4.xyz = asuint((asfloat(asuint(asfloat(r2.xywx)) ^ asuint(float4(asfloat(63u), asfloat(127u), asfloat(32u), 0.0f))))).xyz;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r5.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.yw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.ywyy)).x;
        fxo_shared_0_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.ywyy)).y;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yz = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.yzyy)).x;
        fxo_shared_0_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.yzyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_0_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_0_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.yz = asuint((asfloat(uint4(fxo_shared_0_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_0_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_0_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    g_keys[(groupID.x * 128u + groupIndex)] = asuint(asfloat(r0.yyyy)).x;
    g_values[(groupID.x * 128u + groupIndex)] = asuint(asfloat(r0.zzzz)).x;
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

    r0.x = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * (2048u).xxxx + groupIndex.xxxx).x;
    r0.y = asuint((asfloat((asuint(asfloat(r0.xxxx)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xxyx) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f))).yz;
    fxo_shared_4_0[(groupID.x * 2048u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.yzyy)).x;
    fxo_shared_4_0[(groupID.x * 2048u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.yzyy)).y;
    r0.y = (r0.xxxx + (1024u).xxxx).y;
    r0.z = asuint((asfloat((asuint(asfloat(r0.yyyy)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).z;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.yyyy)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.yyyy)).x]).xxxx.xxxx)).y;
    r0.zw = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r1.xxxy) : float4(0.0f, 0.0f, asfloat(4294967295u), asfloat(4294967295u)))).zw;
    fxo_shared_4_0[((groupID.x * 2048u + groupIndex) + 1024u)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
    fxo_shared_4_0[((groupID.x * 2048u + groupIndex) + 1024u)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.z = (groupIndex.xxxx << ((1u).xxxx & 31u)).z;
    r1.xy = asuint((asfloat((asuint(float4(asfloat(1u), asfloat(1024u), 0.0f, 0.0f)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(31u), asfloat(10u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(31u), asfloat(10u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(31u), asfloat(10u), 0.0f, 0.0f)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(31u), asfloat(10u), 0.0f, 0.0f)), 32u) != 0u))) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u)))))).xy;
    r1.zw = asuint((asfloat(asuint(asfloat(r1.xxxy)) ^ asuint(float4(0.0f, 0.0f, asfloat(1u), asfloat(2047u)))))).zw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.zwzz)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyzw = (r0.zzzz & uint4(2044u, 2040u, 2032u, 2016u)).xyzw;
    r2.xyzw = asuint((asfloat((asuint(asfloat(r2.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r2.xyzw = (r2.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r3.xyzw = asuint((asfloat(asuint(asfloat(r2.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r4.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.w = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.w = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.w = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = asuint((asfloat(asuint(asfloat(r2.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xyzw = (r0.zzzz & uint4(1984u, 1920u, 1792u, 1536u)).xyzw;
    r5.xyzw = asuint((asfloat((asuint(asfloat(r5.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r5.xyzw = (r5.xyzw + uint4(32u, 64u, 128u, 256u)).xyzw;
    r6.xyzw = asuint((asfloat(asuint(asfloat(r5.xyxz)) ^ asuint(float4(asfloat(63u), asfloat(127u), asfloat(32u), asfloat(255u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r7.xyzw = asuint((asfloat(asuint(asfloat(r5.ywzw)) ^ asuint(float4(asfloat(64u), asfloat(511u), asfloat(128u), asfloat(256u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.z = (r0.zzzz & (1024u).xxxx).z;
    r0.z = asuint((asfloat((asuint(asfloat(r0.zzzz)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(9u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(9u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(9u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(9u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).z;
    r0.z = (r0.zzzz + (512u).xxxx).z;
    r3.xy = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint(float4(asfloat(1023u), asfloat(512u), 0.0f, 0.0f))))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r6.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.w = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_4_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.xw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r0.w = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r0.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xwxx)).x;
        fxo_shared_4_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xwxx)).y;
        fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r3.xxxx)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r3.xxxx)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r3.xxxx)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r3.xxxx)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r3.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r3.xxxx)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.w = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.z = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r2.zzzz)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.y = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r2.yyyy)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.yw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r2.x = asuint((asfloat((asuint(asfloat(r0.zzzz)) < asuint(asfloat(r1.yyyy))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.ywyy)).x;
        fxo_shared_4_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.ywyy)).y;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.zwzz)).x;
        fxo_shared_4_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.zw = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    g_keys[(groupID.x * 2048u + groupIndex)] = asuint(asfloat(r0.zzzz)).x;
    g_values[(groupID.x * 2048u + groupIndex)] = asuint(asfloat(r0.wwww)).x;
    r0.xz = asuint((asfloat(uint4(fxo_shared_4_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_4_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_4_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xz;
    g_keys[((groupID.x * 2048u + groupIndex) + 1024u)] = asuint(asfloat(r0.xxxx)).x;
    g_values[((groupID.x * 2048u + groupIndex) + 1024u)] = asuint(asfloat(r0.zzzz)).x;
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

    r0.x = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * (256u).xxxx + groupIndex.xxxx).x;
    r0.y = asuint((asfloat((asuint(asfloat(r0.xxxx)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xxyx) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f))).yz;
    fxo_shared_1_0[(groupID.x * 256u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.yzyy)).x;
    fxo_shared_1_0[(groupID.x * 256u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.yzyy)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    r0.z = (groupIndex.xxxx * (2u).xxxx + (1u).xxxx).z;
    r0.w = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint((asfloat(1u)).xxxx)))).w;
    r1.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = (r0.yyyy & uint4(508u, 504u, 496u, 480u)).xyzw;
    r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r1.xyzw = (r1.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r2.xyzw = asuint((asfloat(asuint(asfloat(r1.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r4.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r4.xxxx)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_1_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_1_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xyzw = asuint((asfloat(asuint(asfloat(r1.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = (r0.yyyy & uint4(448u, 384u, 448u, 256u)).xyzw;
    r4.xyzw = asuint((asfloat((asuint(asfloat(r4.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(5u), asfloat(7u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(5u), asfloat(7u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(5u), asfloat(7u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(5u), asfloat(7u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r4.xyzw = (r4.xyzw + uint4(32u, 64u, 32u, 128u)).xyzw;
    r5.xyzw = asuint((asfloat(asuint(asfloat(r4.xyzw)) ^ asuint(float4(asfloat(63u), asfloat(127u), asfloat(32u), asfloat(255u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.y = asuint((asfloat(asuint(asfloat(r4.yyyy)) ^ asuint((asfloat(64u)).xxxx)))).y;
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xwxx)).x;
        fxo_shared_1_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xwxx)).y;
        fxo_shared_1_0[asuint(asfloat(r0.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.yw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.ywyy)).x;
        fxo_shared_1_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.ywyy)).y;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_1_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yz = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.yzyy)).x;
        fxo_shared_1_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.yzyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_1_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_1_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.yz = asuint((asfloat(uint4(fxo_shared_1_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_1_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_1_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    g_keys[(groupID.x * 256u + groupIndex)] = asuint(asfloat(r0.yyyy)).x;
    g_values[(groupID.x * 256u + groupIndex)] = asuint(asfloat(r0.zzzz)).x;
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

    r0.x = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * (4096u).xxxx + groupIndex.xxxx).x;
    r0.y = asuint((asfloat((asuint(asfloat(r0.xxxx)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xxyx) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f))).yz;
    fxo_shared_5_0[(groupID.x * 4096u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.yzyy)).x;
    fxo_shared_5_0[(groupID.x * 4096u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.yzyy)).y;
    r0.yzw = (r0.xxxx + uint4(0u, 1024u, 2048u, 3072u)).yzw;
    r1.xyz = asuint((asfloat((asuint(asfloat(r0.yzwy)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).xyz;
    r2.x = asuint((asfloat(g_keys[asuint(asfloat(r0.yyyy)).x]).xxxx.xxxx)).x;
    r2.y = asuint((asfloat(g_values[asuint(asfloat(r0.yyyy)).x]).xxxx.xxxx)).y;
    r1.xw = asuint((asuint(asfloat(r1.xxxx)) != 0u ? asfloat(r2.xxxy) : float4(asfloat(4294967295u), 0.0f, 0.0f, asfloat(4294967295u)))).xw;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 1024u)].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xwxx)).x;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 1024u)].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xwxx)).y;
    r2.x = asuint((asfloat(g_keys[asuint(asfloat(r0.zzzz)).x]).xxxx.xxxx)).x;
    r2.y = asuint((asfloat(g_values[asuint(asfloat(r0.zzzz)).x]).xxxx.xxxx)).y;
    r1.xy = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r2.xyxx) : float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f))).xy;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 2048u)].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 2048u)].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.wwww)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.wwww)).x]).xxxx.xxxx)).y;
    r1.xy = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r1.xyxx) : float4(asfloat(4294967295u), asfloat(4294967295u), 0.0f, 0.0f))).xy;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 3072u)].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
    fxo_shared_5_0[((groupID.x * 4096u + groupIndex) + 3072u)].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    GroupMemoryBarrierWithGroupSync();
    r1.z = (groupIndex.xxxx << ((1u).xxxx & 31u)).z;
    r2.xyzw = asuint((asfloat((asuint(float4(asfloat(1u), asfloat(1024u), asfloat(2048u), asfloat(1024u))) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(31u), asfloat(10u), asfloat(11u), asfloat(10u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(31u), asfloat(10u), asfloat(11u), asfloat(10u))), 32u) != 0u))) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(31u), asfloat(10u), asfloat(11u), asfloat(10u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(31u), asfloat(10u), asfloat(11u), asfloat(10u))), 32u) != 0u))) << (asuint(float4(asfloat(1u), 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r3.xyzw = asuint((asfloat(asuint(asfloat(r2.xyzw)) ^ asuint(float4(asfloat(1u), asfloat(2047u), asfloat(4095u), asfloat(1024u)))))).xyzw;
    r4.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.w = asuint((asfloat((asuint(asfloat(r4.xxxx)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = (r1.zzzz & uint4(2044u, 2040u, 2032u, 2016u)).xyzw;
    r4.xyzw = asuint((asfloat((asuint(asfloat(r4.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r4.xyzw = (r4.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r5.xyzw = asuint((asfloat(asuint(asfloat(r4.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r6.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.w = asuint((asfloat((asuint(asfloat(r6.xxxx)) < asuint(asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.zwzz)).y;
        fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r6.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.w = asuint((asfloat((asuint(asfloat(r6.xxxx)) < asuint(asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.zwzz)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r6.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r1.w = asuint((asfloat((asuint(asfloat(r6.xxxx)) < asuint(asfloat(r6.zzzz))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.zwzz)).y;
        fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r6.xyzw = asuint((asfloat(asuint(asfloat(r4.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r7.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r7.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r7.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r7.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r7.xyzw = (r1.zzzz & uint4(1984u, 1920u, 1792u, 1536u)).xyzw;
    r7.xyzw = asuint((asfloat((asuint(asfloat(r7.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r7.xyzw = (r7.xyzw + uint4(32u, 64u, 128u, 256u)).xyzw;
    r8.xyzw = asuint((asfloat(asuint(asfloat(r7.xyxz)) ^ asuint(float4(asfloat(63u), asfloat(127u), asfloat(32u), asfloat(255u)))))).xyzw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r9.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r9.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r9.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r9.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r9.xyzw = asuint((asfloat(asuint(asfloat(r7.ywzw)) ^ asuint(float4(asfloat(64u), asfloat(511u), asfloat(128u), asfloat(256u)))))).xyzw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.z = (r1.zzzz & (1024u).xxxx).z;
    r1.z = asuint((asfloat((asuint(asfloat(r1.zzzz)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(9u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(9u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(9u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(9u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).z;
    r1.z = (r1.zzzz + (512u).xxxx).z;
    r5.xy = asuint((asfloat(asuint(asfloat(r1.zzzz)) ^ asuint(float4(asfloat(1023u), asfloat(512u), 0.0f, 0.0f))))).xy;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r10.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r8.xxxx)) < asuint(asfloat(r10.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r10.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r10.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).xw;
    r8.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.w = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r8.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r8.xyxx)).x;
        fxo_shared_5_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r8.xyxx)).y;
        fxo_shared_5_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xwxx)).x;
        fxo_shared_5_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xwxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r3.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r1.w = asuint((asfloat((asuint(asfloat(r2.yyyy)) < asuint(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r3.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r1.w = asuint((asfloat((asuint(asfloat(r2.yyyy)) < asuint(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r1.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r7.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r9.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r7.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r9.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r7.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r9.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r7.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r8.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r6.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r6.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r6.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.yz = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.w = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.yyyy))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.yzyy)).x;
        fxo_shared_5_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.yzyy)).y;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_5_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    g_keys[(groupID.x * 4096u + groupIndex)] = asuint(asfloat(r1.zzzz)).x;
    g_values[(groupID.x * 4096u + groupIndex)] = asuint(asfloat(r1.wwww)).x;
    r1.zw = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    g_keys[((groupID.x * 4096u + groupIndex) + 1024u)] = asuint(asfloat(r1.zzzz)).x;
    g_values[((groupID.x * 4096u + groupIndex) + 1024u)] = asuint(asfloat(r1.wwww)).x;
    r0.xy = asuint((asfloat(uint4(fxo_shared_5_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_5_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_5_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    g_keys[((groupID.x * 4096u + groupIndex) + 2048u)] = asuint(asfloat(r0.xxxx)).x;
    g_values[((groupID.x * 4096u + groupIndex) + 2048u)] = asuint(asfloat(r0.yyyy)).x;
    g_keys[((groupID.x * 4096u + groupIndex) + 3072u)] = asuint(asfloat(r1.xxxx)).x;
    g_values[((groupID.x * 4096u + groupIndex) + 3072u)] = asuint(asfloat(r1.yyyy)).x;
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

    r0.x = (asuint(asfloat(uint4(groupID, 0u)).xxxx) * (512u).xxxx + groupIndex.xxxx).x;
    r0.y = asuint((asfloat((asuint(asfloat(r0.xxxx)) < asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_keysCount), 0.0f).zzzz)) ? 0xffffffffu : 0u))).y;
    r1.x = asuint((asfloat(g_keys[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).x;
    r1.y = asuint((asfloat(g_values[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.yz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r1.xxyx) : float4(0.0f, asfloat(4294967295u), asfloat(4294967295u), 0.0f))).yz;
    fxo_shared_2_0[(groupID.x * 512u + groupIndex)].words[(0u >> 2u) + 0u] = asuint(asfloat(r0.yzyy)).x;
    fxo_shared_2_0[(groupID.x * 512u + groupIndex)].words[(0u >> 2u) + 1u] = asuint(asfloat(r0.yzyy)).y;
    GroupMemoryBarrierWithGroupSync();
    r0.y = (groupIndex.xxxx << ((1u).xxxx & 31u)).y;
    r0.z = (groupIndex.xxxx * (2u).xxxx + (1u).xxxx).z;
    r0.w = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint((asfloat(1u)).xxxx)))).w;
    r1.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xyzw = (r0.yyyy & uint4(1020u, 1016u, 1008u, 992u)).xyzw;
    r1.xyzw = asuint((asfloat((asuint(asfloat(r1.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r1.xyzw = (r1.xyzw + uint4(2u, 4u, 8u, 16u)).xyzw;
    r2.xyzw = asuint((asfloat(asuint(asfloat(r1.xyxz)) ^ asuint(float4(asfloat(3u), asfloat(7u), asfloat(2u), asfloat(15u)))))).xyzw;
    r3.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r4.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r4.xxxx)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.x = asuint((asfloat((asuint(asfloat(r3.xxxx)) < asuint(asfloat(r3.zzzz))) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r2.xxxx)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.zwzz)).y;
        fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.z = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.xxxx))) ? 0xffffffffu : 0u))).z;
    if (asuint((asfloat(r3.zzzz)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r3.xyzw = asuint((asfloat(asuint(asfloat(r1.ywzw)) ^ asuint(float4(asfloat(4u), asfloat(31u), asfloat(8u), asfloat(16u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r2.w = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).w;
    if (asuint((asfloat(r2.wwww)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r4.xyzw = (r0.yyyy & uint4(960u, 896u, 768u, 512u)).xyzw;
    r4.xyzw = asuint((asfloat((asuint(asfloat(r4.xyzw)) & ~(((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u))) | ((asuint(asfloat(groupIndex.xxxx)) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(float4(asfloat(5u), asfloat(6u), asfloat(7u), asfloat(8u))), 32u) != 0u))) << (asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)) & 31u)))))).xyzw;
    r4.xyzw = (r4.xyzw + uint4(32u, 64u, 128u, 256u)).xyzw;
    r5.xyzw = asuint((asfloat(asuint(asfloat(r4.xyxz)) ^ asuint(float4(asfloat(63u), asfloat(127u), asfloat(32u), asfloat(255u)))))).xyzw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r5.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r5.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r5.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r5.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xyw = asuint((asfloat(asuint(asfloat(r4.ywyz)) ^ asuint(float4(asfloat(64u), asfloat(511u), 0.0f, asfloat(128u)))))).xyw;
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r5.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r6.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r5.xxxx)) < asuint(asfloat(r6.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r6.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r4.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r6.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r5.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r2.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r5.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.yw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r4.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.yyyy)) < asuint(asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r4.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.zwzz)).y;
        fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.ywyy)).x;
        fxo_shared_2_0[asuint(asfloat(r2.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.ywyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.yz = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.yzyy)).x;
        fxo_shared_2_0[asuint(asfloat(r4.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.yzyy)).y;
        fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r5.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r4.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r4.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r4.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r4.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r3.yw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).yw;
    r0.y = asuint((asfloat((asuint(asfloat(r2.xxxx)) < asuint(asfloat(r3.yyyy))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r3.ywyy)).x;
        fxo_shared_2_0[asuint(asfloat(r1.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r3.ywyy)).y;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r3.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.zzzz)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.yyyy)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r3.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.yz = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    r2.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r0.y = asuint((asfloat((asuint(asfloat(r1.yyyy)) < asuint(asfloat(r2.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r2.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r1.xxxx)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r2.xyxx)).y;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.yzyy)).x;
        fxo_shared_2_0[asuint(asfloat(r2.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.yzyy)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r1.xy = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).xy;
    r1.zw = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u])))).zw;
    r0.y = asuint((asfloat((asuint(asfloat(r1.xxxx)) < asuint(asfloat(r1.zzzz))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.zwzz)).x;
        fxo_shared_2_0[asuint(asfloat(r0.zzzz)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.zwzz)).y;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 0u] = asuint(asfloat(r1.xyxx)).x;
        fxo_shared_2_0[asuint(asfloat(r0.wwww)).x].words[(0u >> 2u) + 1u] = asuint(asfloat(r1.xyxx)).y;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.yz = asuint((asfloat(uint4(fxo_shared_2_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u], fxo_shared_2_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 1u], fxo_shared_2_0[asuint(asfloat(r0.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2) + 0u])))).yz;
    g_keys[(groupID.x * 512u + groupIndex)] = asuint(asfloat(r0.yyyy)).x;
    g_values[(groupID.x * 512u + groupIndex)] = asuint(asfloat(r0.zzzz)).x;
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

