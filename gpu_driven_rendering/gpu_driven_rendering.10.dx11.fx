// Decompiled by fxopack.

groupshared uint fxo_shared_2_0[1];
groupshared uint fxo_shared_2_1[1];
static const uint4 fxo_icb_2[7] =
    {
        uint4(0u, 0u, 0u, 0u),
        uint4(1u, 0u, 0u, 0u),
        uint4(1u, 0u, 0u, 0u),
        uint4(1u, 0u, 0u, 0u),
        uint4(2u, 0u, 0u, 0u),
        uint4(2u, 0u, 0u, 0u),
        uint4(0u, 0u, 0u, 0u)
    };
struct fxo_shared_6_0_element { uint words[256]; };
groupshared fxo_shared_6_0_element fxo_shared_6_0[2];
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

ubuffer CurrentDataParams
{
    uint g_currentHashOffset;
    uint g_currentTask;
    uint g_currentTaskCount;
    uint g_currentTechnique;
    uint g_instanceCount;
    uint g_subMeshCount;
    uint2 g_padding;
    float4 g_lodThresholds;
    float4 g_lodDistancesSquared;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;
uint g_ldsGroupCount;
uint g_ldsGlobalStartOffset;
uint g_scanBuffer[512];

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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool g_perFrameClear = false : [true, false];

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
StructuredBuffer g_debugDrawCommandsStatic;
Texture2DArray g_textureAtlasBC1;
Texture2DArray g_textureAtlasBC3;
Texture2DArray g_textureAtlasBC7;
Texture2DArray g_textureAtlasRGBA8;
Texture2D g_detailTexture;
struct fxo_structured_element_8 { uint words[2]; };
StructuredBuffer<fxo_structured_element_8> g_drawHashesHashMap;
ByteAddressBuffer g_globalVertexBuffer;
ByteAddressBuffer g_globalColorBuffer;
ByteAddressBuffer g_meshletTriangles;
struct fxo_structured_element_16 { uint words[4]; };
StructuredBuffer<fxo_structured_element_16> g_cullingParams;
struct fxo_structured_element_152 { uint words[38]; };
StructuredBuffer<fxo_structured_element_152> g_instanceParams;
struct fxo_structured_element_164 { uint words[41]; };
StructuredBuffer<fxo_structured_element_164> g_meshParams;
struct fxo_structured_element_24 { uint words[6]; };
StructuredBuffer<fxo_structured_element_24> g_subMeshes;
struct fxo_structured_element_28 { uint words[7]; };
StructuredBuffer<fxo_structured_element_28> g_meshlets;
StructuredBuffer g_packedMaterialsBase;
StructuredBuffer g_packedMaterialsCold;
StructuredBuffer g_packedMaterialsHot;
StructuredBuffer<uint> g_visibleSubMeshesSRV;
StructuredBuffer g_visibleMeshlets;
StructuredBuffer<uint> g_hashCountsAndOffsetsSRV;
StructuredBuffer<uint> g_countersSRV;
struct fxo_structured_element_12 { uint words[3]; };
StructuredBuffer<fxo_structured_element_12> g_materialManifest;
Texture2D g_dirtTexture;
RWBuffer g_gpuDebugIndirectArgs;
RWStructuredBuffer g_debugDrawCommands;
RWStructuredBuffer<uint> g_visibleSubMeshesUAV;
struct fxo_structured_element_32 { uint words[8]; };
RWStructuredBuffer<fxo_structured_element_32> g_visibleMeshletsUAV;
RWBuffer<uint> g_indirectDrawArgs;
RWBuffer g_indirectArgsMeshlets;
RWBuffer g_indirectArgsSubMeshes;
RWStructuredBuffer<uint> g_hashCountsAndOffsetsUAV;
RWStructuredBuffer<uint> g_countersUAV;

[numthreads(256, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool PerFrameClear)
{
    uint4 r0 = 0u;
    if (PerFrameClear == true) {

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).zzzz)))) ? 0xffffffffu : 0u)));
        r0.x = fxo_tmp_ssa_s1.x;
        if (asuint((r0.xxxx).x) != 0u) {
            r0.x = ((uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx))).x;
            g_indirectArgsSubMeshes[asuint(r0.xxxx).x] = (uint4(0u, 0u, 0u, 0u)).x;
            r0.yz = (((uint4(0u, 3u, 3u, 0u) * uint4(dispatchThreadID, 0u).xxxx) + uint4(0u, 1u, 2u, 0u))).yz;
            g_indirectArgsSubMeshes[asuint(r0.yyyy).x] = (uint4(1u, 1u, 1u, 1u)).x;
            g_indirectArgsSubMeshes[asuint(r0.zzzz).x] = (uint4(1u, 1u, 1u, 1u)).x;
            g_countersUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x] = asuint((0u).xxxx).x;
        }
    }
    else {

        g_hashCountsAndOffsetsUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x] = asuint((0u).xxxx).x;
        r0.x = (uint4(dispatchThreadID, 0u).xxxx << ((2u).xxxx & 31u)).x;
        g_indirectDrawArgs[(dispatchThreadID.x << (2u & 31u))] = (uint4(192u, 192u, 192u, 192u)).x;
        g_indirectDrawArgs[asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).y, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).y, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).y, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).y)).x] = (uint4(0u, 0u, 0u, 0u)).x;
        g_indirectDrawArgs[asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).z, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).z, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).z, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).z)).x] = (uint4(0u, 0u, 0u, 0u)).x;
        g_indirectDrawArgs[asuint(uint4(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).w, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).w, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).w, ((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u)).w)).x] = (uint4(0u, 0u, 0u, 0u)).x;
        r0.yzw = asuint(((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 4u, 4u, 4u)) + uint4(0u, 1u, 2u, 3u))).yzw;
        if (dispatchThreadID.x == 0u) {
            g_indirectArgsMeshlets[0u] = (uint4(0u, 0u, 0u, 0u)).x;
            g_indirectArgsMeshlets[1u] = (uint4(1u, 1u, 1u, 1u)).x;
            g_indirectArgsMeshlets[2u] = (uint4(1u, 1u, 1u, 1u)).x;
        }
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_countersSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy)).x]).xxxx.xxxx));
    r0.x = fxo_tmp_ssa_s1.x;
    r0.y = asuint(asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) >= asuint(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)))) ? 0xffffffffu : 0u)).y;
    if (asuint((r0.yyyy).x) != 0u) {
        return;
    }
    if (dispatchThreadID.x == 0u) {
        g_indirectArgsMeshlets[0u] = (r0.xxxx).x;
    }
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(((asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wyww)) < asuint(uint4(1u, 7u, 2u, 0u)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s3 = (((asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy)) + uint4(dispatchThreadID, 0u).xxxx));
    uint4 fxo_tmp_ssa_s4 = ((uint4)(min(asuint(uint4(dispatchThreadID, 0u).xxxx), asuint((255u).xxxx))));
    r0.xyz = fxo_tmp_ssa_s2.xyz;
    r0.w = fxo_tmp_ssa_s3.w;
    r1.x = fxo_tmp_ssa_s4.x;
    r1.y = (asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy) << ((8u).xxxx & 31u)).y;
    r1.y = (asint((r1.yyyy + (4294965504u).xxxx))).y;
    int4 fxo_tmp_expr_s5 = asint((r1.yyyy + r1.xxxx));
    uint4 fxo_tmp_ssa_s6 = (((asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * (7u).xxxx) + uint4(fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x, fxo_tmp_expr_s5.x)));
    uint4 fxo_tmp_ssa_s7 = asuint((asfloat(g_visibleSubMeshesSRV[asuint(uint4(asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x)))).w, asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x)))).w, asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x)))).w, asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x, fxo_tmp_ssa_s6.x)))).w)).x]).xxxx.xxxx));
    r0.w = fxo_tmp_ssa_s7.w;
    r1.x = fxo_tmp_ssa_s6.x;
    r1.x = ((r0.wwww & (15u).xxxx)).x;
    uint4 fxo_tmp_ssa_s8 = ((uint4)((asuint(r0.wwww) >> (asuint((4u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u)))));
    r1.y = fxo_tmp_ssa_s8.y;
    r0.w = (r0.wwww >> ((12u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(uint4(g_instanceParams[asuint(r0.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r0.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r0.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r0.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 1u]))));
    uint4 fxo_tmp_ssa_s10 = asuint((asfloat(uint4(g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s11 = asuint((asfloat(uint4(g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((40u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((40u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((68u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((68u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((68u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((68u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s13 = asuint((asfloat(uint4(g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((96u).xxxx).x >> 2u) + 1u]))));
    uint4 fxo_tmp_ssa_s14 = asuint((asfloat(uint4(g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((124u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((124u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((124u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((124u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s15 = asuint((asfloat(uint4(g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(uint4(fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z, fxo_tmp_ssa_s9.z)).x].words[(asuint((152u).xxxx).x >> 2u) + 0u]))));
    r1.zw = fxo_tmp_ssa_s9.zw;
    r2.x = fxo_tmp_ssa_s10.x;
    r2.yz = fxo_tmp_ssa_s11.yz;
    r3.xy = fxo_tmp_ssa_s12.xy;
    r3.zw = fxo_tmp_ssa_s13.zw;
    r4.xy = fxo_tmp_ssa_s14.xy;
    r4.w = fxo_tmp_ssa_s15.w;
    r0.w = asuint((asfloat(((asint(r1.xxxx) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).w;
    r5.xyzw = asuint((asfloat(((asint(r1.xxxx) == asint(uint4(1u, 2u, 3u, 4u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xz = ((r2.xxyx & r0.wwww)).xz;
    r2.w = r3.xxxx.w;
    r2.xy = ((r2.zwzz & r5.xxxx)).xy;
    uint4 fxo_ssa_0 = (asuint(r1.xxzx) | asuint(r2.xxyx));
    r1.x = fxo_ssa_0.x;
    r1.z = fxo_ssa_0.z;
    r2.xy = ((r3.yzyy & r5.yyyy)).xy;
    uint4 fxo_ssa_1 = (asuint(r1.xxzx) | asuint(r2.xxyx));
    r1.x = fxo_ssa_1.x;
    r1.z = fxo_ssa_1.z;
    r4.z = r3.wwww.z;
    r2.xyzw = ((r4.zxyw & r5.zzww)).xyzw;
    uint4 fxo_tmp_expr_s17 = (asuint(r1.xxzx) | asuint(r2.xxyx));
    const uint4 fxo_dividend_349 = asuint(asfloat(uint4((asuint(uint4(fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.z, fxo_tmp_expr_s17.x)) | asuint(r2.zzwz)).x, (asuint(uint4(fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.z, fxo_tmp_expr_s17.x)) | asuint(r2.zzwz)).x, (asuint(uint4(fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.z, fxo_tmp_expr_s17.x)) | asuint(r2.zzwz)).x, (asuint(uint4(fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.z, fxo_tmp_expr_s17.x)) | asuint(r2.zzwz)).x)));
    const uint4 fxo_divisor_349 = asuint((24u).xxxx);
    const uint4 fxo_safe_divisor_349 = max(fxo_divisor_349, 1u);
    uint4 fxo_ssa_357_0 = (asint((uint4(r1.y, r1.y, r1.y, r1.y) + uint4((fxo_dividend_349 / fxo_divisor_349).w, (fxo_dividend_349 / fxo_divisor_349).w, (fxo_dividend_349 / fxo_divisor_349).w, (fxo_dividend_349 / fxo_divisor_349).w))));
    uint4 fxo_ssa_364_0 = asuint((asfloat(uint4(g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_ssa_375_0 = asuint((asfloat(uint4(g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((20u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((20u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((20u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w, fxo_ssa_357_0.w)).x].words[(asuint((20u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_expr_s18 = uint4(fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.x, fxo_tmp_expr_s17.z, fxo_tmp_expr_s17.x);
    uint4 fxo_tmp_expr_s19 = (asuint(fxo_tmp_expr_s18) | asuint(r2.zzwz));
    uint4 fxo_tmp_expr_s20 = uint4(fxo_tmp_expr_s19.z, fxo_tmp_expr_s19.z, fxo_tmp_expr_s19.z, fxo_tmp_expr_s19.z);
    uint4 fxo_tmp_expr_s21 = uint4(r1.w, r1.w, r1.w, r1.w);
    uint4 fxo_tmp_expr_s22 = (fxo_tmp_expr_s20 + fxo_tmp_expr_s21);
    uint4 fxo_ssa_400_0 = asuint((asfloat(uint4(g_materialManifest[asuint(uint4(asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(uint4(asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(uint4(asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_materialManifest[asuint(uint4(asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w, asint((uint4(fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w, fxo_ssa_375_0.w) + uint4(asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y, asint(fxo_tmp_expr_s22).y))).w)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u]))));
    uint4 fxo_tmp_ssa_s23 = ((uint4)(0u - asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww))));
    r0.w = fxo_tmp_ssa_s23.w;
    r1.x = fxo_ssa_364_0.x;
    r1.yzw = fxo_ssa_400_0.yzw;
    r0.y = ((r0.wwww & r0.zzzz)).y;
    uint4 fxo_tmp_ssa_s24 = (asint((asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww) + (4294967293u).xxxx)));
    uint4 fxo_tmp_ssa_s25 = asuint((asuint(asfloat(uint4(r0.z, r0.z, r0.z, r0.z))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_ssa_s24.w, fxo_tmp_ssa_s24.w, fxo_tmp_ssa_s24.w, fxo_tmp_ssa_s24.w))));
    r0.z = fxo_tmp_ssa_s25.z;
    r0.w = fxo_tmp_ssa_s24.w;
    r0.xyz = ((r0.xyzx & r1.yzwy)).xyz;
    uint4 fxo_ssa_448_0 = asuint(((0.0f).xxxx));
    uint fxo_expr_7 = fxo_ssa_448_0.w;
    uint4 fxo_expr_8 = uint4(r0.y, fxo_expr_7, r0.y, r0.y);
    uint4 fxo_expr_9 = asuint(fxo_expr_8);
    uint4 fxo_tmp_expr_s30 = uint4(r0.x, r0.z, r0.x, r0.x);
    uint4 fxo_tmp_expr_s31 = asuint(fxo_tmp_expr_s30);
    uint4 fxo_expr_12 = (fxo_expr_9 | fxo_tmp_expr_s31);
    uint4 fxo_ssa_3 = (asuint(uint4(r0.y, fxo_ssa_448_0.w, r0.y, r0.y)) | asuint(uint4(r0.x, r0.z, r0.x, r0.x)));
    r0.x = (asuint(uint4(fxo_expr_12.y, fxo_expr_12.y, fxo_expr_12.y, fxo_expr_12.y)) | asuint(uint4(fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x, fxo_expr_12.x))).x;
    r0.y = fxo_ssa_3.y;
    r0.w = fxo_ssa_448_0.w;
    r0.y = (r0.xxxx >> ((16u).xxxx & 31u)).y;
    uint4 fxo_tmp_expr_s34 = (asuint(r0.yyyy) ^ asuint(r0.xxxx));
    r0.y = (uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y) * asuint((-2.217365e-35f).xxxx)).y;
    r0.z = (r0.yyyy >> ((13u).xxxx & 31u)).z;
    uint4 fxo_tmp_expr_s35 = (asuint(r0.zzzz) ^ asuint(r0.yyyy));
    r0.y = (uint4(fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.y, fxo_tmp_expr_s35.y) * asuint((-89.34025f).xxxx)).y;
    r0.z = (r0.yyyy >> ((16u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s36 = (asuint(r0.zzzz) ^ asuint(r0.yyyy));
    r0.y = fxo_tmp_ssa_s36.y;
    r0.y = ((r0.yyyy & (4095u).xxxx)).y;
    uint4 fxo_ssa_532_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_540_0 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_548_0 = asuint(((0.0f).xxxx));
    r0.zw = fxo_ssa_540_0.zw;
    r1.y = fxo_ssa_548_0.y;
    r2.y = fxo_ssa_532_0.y;
    r2.w = fxo_ssa_532_0.w;
    while (true) {
        r1.z = asuint((asfloat(((asuint(r0.wwww) >= asuint((64u).xxxx))) ? 0xffffffffu : 0u))).z;
        r1.y = asuint(((0.0f).xxxx)).y;
        if (asuint((r1.zzzz).x) != 0u) {
            break;
        }
        r1.z = (asint((r0.wwww + r0.yyyy))).z;
        r1.z = ((r1.zzzz & (4095u).xxxx)).z;
        r1.w = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).w;
        r3.x = asuint((asfloat(((asint(r0.xxxx) == asint(r1.wwww))) ? 0xffffffffu : 0u))).x;
        if (asuint((r3.xxxx).x) != 0u) {
            r0.z = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u])))).z;
            r1.y = asuint(((asfloat(4294967295u)).xxxx)).y;
            break;
        }
        r1.z = asuint((asfloat(((asint(r1.wwww) == asint((4294967295u).xxxx))) ? 0xffffffffu : 0u))).z;
        if (asuint((r1.zzzz).x) != 0u) {
            r0.z = asuint(((0.0f).xxxx)).z;
            r1.y = asuint(((0.0f).xxxx)).y;
            break;
        }
        r2.x = (asint((r0.wwww + (1u).xxxx))).x;
        r0.zw = r2.yyyx.zw;
        r1.y = r3.xxxx.y;
    }
    InterlockedAdd(g_hashCountsAndOffsetsUAV[asuint(uint4(asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).z, r2.w, asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).z, asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).z)).x], asuint(r1.xxxx).x);
    r2.z = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).z;
    return;
}

[numthreads(37, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).zzzz)))) ? 0xffffffffu : 0u)));
    r0.x = fxo_tmp_ssa_s1.x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = ((uint4(dispatchThreadID, 0u).xxxx * asuint((asfloat(3u)).xxxx))).x;
        r0.y = asuint((asfloat(g_countersSRV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx)).y;
        r0.y = (asint((r0.yyyy + (63u).xxxx))).y;
        r0.y = (r0.yyyy >> ((6u).xxxx & 31u)).y;
        g_indirectArgsSubMeshes[asuint(r0.xxxx).x] = (r0.yyyy).x;
        r0.yz = (((uint4(dispatchThreadID, 0u).xxxx * uint4(0u, 3u, 3u, 0u)) + uint4(0u, 1u, 2u, 0u))).yz;
        g_indirectArgsSubMeshes[asuint(r0.yyyy).x] = (uint4(1u, 1u, 1u, 1u)).x;
        g_indirectArgsSubMeshes[asuint(r0.zzzz).x] = (uint4(1u, 1u, 1u, 1u)).x;
    }
    return;
}


[numthreads(64, 1, 1)]
void fxo_entry3(uint groupIndex : SV_GroupIndex, uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupID : SV_GroupID)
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

    r0.x = asuint((asfloat(((asint(groupIndex.xxxx) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).x;
    if (asuint((groupIndex.xxxx).x) == 0u) {
        fxo_shared_2_0[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint((0u).xxxx).x;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).xxxx)))) ? 0xffffffffu : 0u)));
    r0.y = fxo_tmp_ssa_s1.y;
    if (asuint((r0.yyyy).x) != 0u) {
        r1.xyz = asuint((asfloat(uint4(g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
        r2.xyz = asuint((asfloat(uint4(g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u])))).xyz;
        r3.xyz = asuint((asfloat(uint4(g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u])))).xyz;
        r4.xyw = asuint((asfloat(uint4(g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u])))).xyw;
        r0.z = asuint((asfloat(uint4(g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((128u).xxxx).x >> 2u) + 0u])))).z;
        r5.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
        r0.w = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((156u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((156u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((156u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((156u).xxxx).x >> 2u) + 0u])))).w;
        r6.xyz = r5.xyzx.xyz;
        r6.w = asuint(((1.0f).xxxx)).w;
        r7.x = r1.xxxx.x;
        r7.y = r2.xxxx.y;
        r7.z = r3.xxxx.z;
        r7.w = r4.xxxx.w;
        r7.x = asuint((dot(asfloat(r6).xyzw, asfloat(r7).xyzw).xxxx)).x;
        r8.x = r1.yyyy.x;
        r8.y = r2.yyyy.y;
        r8.z = r3.yyyy.z;
        r8.w = r4.yyyy.w;
        r7.y = asuint((dot(asfloat(r6).xyzw, asfloat(r8).xyzw).xxxx)).y;
        r4.x = r1.zzzz.x;
        r4.y = r2.zzzz.y;
        r4.z = r3.zzzz.z;
        r7.z = asuint((dot(asfloat(r6).xyzw, asfloat(r4).xyzw).xxxx)).z;
        r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
        r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
        r1.xy = asuint((sqrt(asfloat(r1.xyxx)))).xy;
        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
        r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        precise float4 fxo_tmp_precise_s4 = (asfloat(r1.xxxx) * asfloat(r5.wwww));
        uint4 fxo_tmp_ssa_s5 = asuint((fxo_tmp_precise_s4));
        r1.y = fxo_tmp_ssa_s5.y;
        r1.z = asuint((asfloat(((asuint(uint4(groupID, 0u).yyyy) < asuint((7u).xxxx))) ? 0xffffffffu : 0u))).z;
        if (asuint((r1.zzzz).x) != 0u) {
            r1.zw = asuint((asfloat(uint4(g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((144u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((144u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((144u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x].words[(asuint((144u).xxxx).x >> 2u) + 1u])))).zw;
            r2.x = uint4(groupID, 0u).yyyy.x;
            r2.x = ((1u).xxxx << (asuint(asfloat(fxo_icb_2[asuint((asfloat(r2.xxxx)).x)]).xxxx) & 31u)).x;
            r1.w = ((r1.wwww & r2.xxxx)).w;
            r2.x = asuint((asfloat(((asuint((3u).xxxx) < asuint(uint4(groupID, 0u).yyyy))) ? 0xffffffffu : 0u))).x;
            r2.y = ((uint4(groupID, 0u).yyyy * asuint((asfloat(6u)).xxxx))).y;
            r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? (0.0f).xxxx : asfloat(r2.yyyy))).x;
            r3.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r2.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.w = asuint(((1.0f).xxxx)).w;
            r2.y = asuint((dot(asfloat(r7).xyzw, asfloat(r3).xyzw).xxxx)).y;
            precise float4 fxo_precise_401 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            uint4 fxo_ssa_401_0 = asuint((fxo_precise_401));
            r2.y = fxo_ssa_401_0.y;
            r2.z = (asint((r2.xxxx + (1u).xxxx))).z;
            r3.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r2.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.z = asuint((dot(asfloat(r7).xyzw, asfloat(r3).xyzw).xxxx)).z;
            precise float4 fxo_tmp_precise_s8 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.zzzz));
            uint4 fxo_tmp_ssa_s9 = asuint((fxo_tmp_precise_s8));
            r2.z = fxo_tmp_ssa_s9.z;
            r2.yz = asuint((asfloat(((asfloat(r2.yyzy) < float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).yz;
            r2.y = ((uint4)((asuint(r2.zzzz) | asuint(r2.yyyy)))).y;
            r3.xyzw = (asint((r2.xxxx + uint4(2u, 3u, 4u, 5u)))).xyzw;
            r4.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.x = asuint((dot(asfloat(r7).xyzw, asfloat(r4).xyzw).xxxx)).x;
            precise float4 fxo_tmp_precise_s10 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.xxxx));
            uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
            r2.x = fxo_tmp_ssa_s11.x;
            r2.x = asuint((asfloat(((asfloat(r2.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
            r2.x = ((uint4)((asuint(r2.xxxx) | asuint(r2.yyyy)))).x;
            r4.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r3.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.y = asuint((dot(asfloat(r7).xyzw, asfloat(r4).xyzw).xxxx)).y;
            precise float4 fxo_precise_530 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            uint4 fxo_ssa_530_0 = asuint((fxo_precise_530));
            r2.y = fxo_ssa_530_0.y;
            r2.y = asuint((asfloat(((asfloat(r2.yyyy) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r2.x = ((uint4)((asuint(r2.yyyy) | asuint(r2.xxxx)))).x;
            r4.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r3.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.y = asuint((dot(asfloat(r7).xyzw, asfloat(r4).xyzw).xxxx)).y;
            precise float4 fxo_precise_571 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            uint4 fxo_ssa_571_0 = asuint((fxo_precise_571));
            r2.y = fxo_ssa_571_0.y;
            r2.y = asuint((asfloat(((asfloat(r2.yyyy) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
            r2.x = ((uint4)((asuint(r2.yyyy) | asuint(r2.xxxx)))).x;
            r3.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r3.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.y = asuint((dot(asfloat(r7).xyzw, asfloat(r3).xyzw).xxxx)).y;
            precise float4 fxo_precise_612 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            uint4 fxo_ssa_612_0 = asuint((fxo_precise_612));
            r1.x = fxo_ssa_612_0.x;
            r1.x = asuint((asfloat(((asfloat(r1.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
            r1.x = ((uint4)((asuint(r1.xxxx) | asuint(r2.xxxx)))).x;
            r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x;
            r2.xyz = asuint((asfloat(((asint(r1.zzzz) == asint(uint4(1u, 1u, 2u, 0u)))) ? 0xffffffffu : 0u))).xyz;
            r1.z = asuint((asuint(asfloat(r2.yyyy)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).z;
            r1.z = asuint((asuint(asfloat(uint4(groupID, 0u)).yyyy) != 0u ? (asfloat(1u)).xxxx : asfloat(r1.zzzz))).z;
            r1.x = ((r1.zzzz * r1.xxxx)).x;
            r3.xyz = asuint((asfloat(((asint(uint4(groupID, 0u).yyyy) == asint(uint4(6u, 5u, 4u, 0u)))) ? 0xffffffffu : 0u))).xyz;
            r2.xyz = ((r2.xyzx & uint4(1u, 1u, 1u, 0u))).xyz;
            r2.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r2.xyzx) : float4(asfloat(1u), asfloat(1u), asfloat(1u), 0.0f))).xyz;
            r1.x = ((r1.xxxx * r2.xxxx)).x;
            r1.x = ((r2.yyyy * r1.xxxx)).x;
            r1.x = ((r2.zzzz * r1.xxxx)).x;
            r1.z = asuint((asfloat(((asuint(uint4(groupID, 0u).yyyy) >= asuint((1u).xxxx))) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat(((asuint((3u).xxxx) >= asuint(uint4(groupID, 0u).yyyy))) ? 0xffffffffu : 0u))).x;
            r1.z = ((r1.zzzz & r2.xxxx)).z;
            r2.x = (asint((uint4(groupID, 0u).yyyy + (4294967295u).xxxx))).x;
            r2.y = (asint((r0.wwww + (4294967295u).xxxx))).y;
            r2.x = ((uint4)(min(asuint(r2.yyyy), asuint(r2.xxxx)))).x;
            precise float4 fxo_tmp_precise_s12 = (asfloat(r7.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).wwww);
            uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
            r2.z = fxo_tmp_ssa_s13.z;
            precise float4 fxo_tmp_precise_s14 = mad(asfloat(r7.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).wwww, asfloat(r2.zzzz));
            uint4 fxo_tmp_ssa_s15 = asuint((fxo_tmp_precise_s14));
            r2.z = fxo_tmp_ssa_s15.z;
            precise float4 fxo_tmp_precise_s16 = mad(asfloat(r7.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).wwww, asfloat(r2.zzzz));
            uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
            r2.z = fxo_tmp_ssa_s17.z;
            precise float4 fxo_tmp_precise_s18 = (asfloat(r2.zzzz) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).wwww);
            uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
            r2.z = fxo_tmp_ssa_s19.z;
            precise float4 fxo_tmp_precise_s20 = (asfloat(r1.yyyy) * asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s21 = asuint((fxo_tmp_precise_s20));
            r2.w = fxo_tmp_ssa_s21.w;
            precise float4 fxo_tmp_precise_s22 = (asfloat(r2.zzzz) * asfloat(r2.zzzz));
            uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
            r2.z = fxo_tmp_ssa_s23.z;
            precise float4 fxo_tmp_precise_s24 = (asfloat(r2.zzzz) * float4(g_lodThresholds.x, g_lodThresholds.y, g_lodThresholds.z, g_lodThresholds.w));
            r3.xyzw = asuint((fxo_tmp_precise_s24)).xyzw;
            r3.xyzw = asuint((asfloat(((asfloat(r3) >= asfloat(r2.wwww))) ? 0xffffffffu : 0u))).xyzw;
            r3.xyzw = ((r3 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u))).xyzw;
            r2.z = asuint((dot(asfloat(r3).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
            r2.z = asuint((asfloat(uint4(asfloat(r2.zzzz))))).z;
            r2.y = ((uint4)(min(asuint(r2.yyyy), asuint(r2.zzzz)))).y;
            r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).z;
            r1.xw = asuint((asfloat(((asint(r1.xxxw) != asint(uint4(0u, 0u, 0u, 0u)))) ? 0xffffffffu : 0u))).xw;
            r1.x = ((r1.xxxx & r1.wwww)).x;
            r1.x = ((r1.xxxx & (1u).xxxx)).x;
        }
        else {
            r1.w = (uint4(groupID, 0u).yyyy << ((1u).xxxx & 31u)).w;
            r1.w = (asint((r1.wwww + (10u).xxxx))).w;
            r2.xyz = asuint((asfloat(uint4(g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
            r1.w = (asint((r1.wwww + (1u).xxxx))).w;
            r3.xyz = asuint((asfloat(uint4(g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xyz;
            r2.xyz = asuint((max(asfloat(r2.xyzx), asfloat(r7.xyzx)))).xyz;
            r2.xyz = asuint((min(asfloat(r3.xyzx), asfloat(r2.xyzx)))).xyz;
            precise float4 fxo_tmp_precise_s25 = ((-asfloat(r2.xyzx)) + asfloat(r7.xyzx));
            uint4 fxo_tmp_ssa_s26 = asuint((fxo_tmp_precise_s25));
            r2.xyz = fxo_tmp_ssa_s26.xyz;
            r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
            precise float4 fxo_tmp_precise_s27 = (asfloat(r1.yyyy) * asfloat(r1.yyyy));
            uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
            r1.y = fxo_tmp_ssa_s28.y;
            r1.y = asuint((asfloat(((asfloat(r1.yyyy) >= asfloat(r1.wwww))) ? 0xffffffffu : 0u))).y;
            r1.x = ((r1.yyyy & (1u).xxxx)).x;
            precise float4 fxo_tmp_precise_s29 = (asfloat(r7.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx));
            uint4 fxo_tmp_ssa_s30 = asuint((fxo_tmp_precise_s29));
            r2.xyz = fxo_tmp_ssa_s30.xyz;
            r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
            r2.xyzw = asuint((asfloat(((asfloat(r1.yyyy) >= float4(g_lodDistancesSquared.x, g_lodDistancesSquared.y, g_lodDistancesSquared.z, g_lodDistancesSquared.w))) ? 0xffffffffu : 0u))).xyzw;
            r2.xyzw = ((r2 & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u))).xyzw;
            r1.y = asuint((dot(asfloat(r2).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r0.w = (asint((r0.wwww + (4294967295u).xxxx))).w;
            r1.z = ((uint4)(min(asuint(r0.wwww), asuint(r1.yyyy)))).z;
        }
        if (asuint((r1.xxxx).x) != 0u) {
            r0.w = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((20u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((20u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((20u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((20u).xxxx).x >> 2u) + 0u])))).w;
            r1.y = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((48u).xxxx).x >> 2u) + 0u])))).y;
            r1.w = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((76u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((76u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((76u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((76u).xxxx).x >> 2u) + 0u])))).w;
            r2.x = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((104u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((104u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((104u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((104u).xxxx).x >> 2u) + 0u])))).x;
            r0.z = asuint((asfloat(uint4(g_meshParams[asuint(r0.zzzz).x].words[(asuint((132u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((132u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((132u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(r0.zzzz).x].words[(asuint((132u).xxxx).x >> 2u) + 0u])))).z;
            r3.xyzw = asuint((asfloat(((asint(r1.zzzz) == asint(uint4(0u, 1u, 2u, 3u)))) ? 0xffffffffu : 0u))).xyzw;
            r2.y = asuint((asfloat(((asint(r1.zzzz) == asint((4u).xxxx))) ? 0xffffffffu : 0u))).y;
            r0.w = ((r0.wwww & r3.xxxx)).w;
            r1.y = ((r1.yyyy & r3.yyyy)).y;
            r0.w = ((uint4)((asuint(r0.wwww) | asuint(r1.yyyy)))).w;
            r1.y = ((r1.wwww & r3.zzzz)).y;
            r0.w = ((uint4)((asuint(r0.wwww) | asuint(r1.yyyy)))).w;
            r1.y = ((r2.xxxx & r3.wwww)).y;
            r0.w = ((uint4)((asuint(r0.wwww) | asuint(r1.yyyy)))).w;
            r0.z = ((r0.zzzz & r2.yyyy)).z;
            r0.z = ((uint4)((asuint(r0.wwww) | asuint(r0.zzzz)))).z;
            uint fxo_atomic_previous_1198;
            InterlockedAdd(fxo_shared_2_0[asuint((0u).xxxx).x >> 2u], asuint(r0.zzzz).x, fxo_atomic_previous_1198);
            r2.x = (fxo_atomic_previous_1198.xxxx).x;
        }
        else {
            r2.x = asuint(((0.0f).xxxx)).x;
            r0.z = asuint(((0.0f).xxxx)).z;
        }
    }
    else {
        r1.xz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xz;
        r2.x = asuint(((0.0f).xxxx)).x;
        r0.z = asuint(((0.0f).xxxx)).z;
    }
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(fxo_shared_2_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_2_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_2_0[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_2_0[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    r0.w = fxo_tmp_ssa_s2.w;
    r1.y = asuint(asfloat(((asuint((0u).xxxx) < asuint(uint4(fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w, fxo_tmp_ssa_s2.w)))) ? 0xffffffffu : 0u)).y;
    r0.x = ((r0.xxxx & r1.yyyy)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        r3.x = uint4(groupID, 0u).yyyy.x;
        r3.y = asuint(((0.0f).xxxx)).y;
        uint fxo_atomic_previous_1273;
        InterlockedAdd(g_countersUAV[asuint(r3.xyxx).x], asuint(r0.wwww).x, fxo_atomic_previous_1273);
        r3.x = (fxo_atomic_previous_1273.xxxx).x;
        fxo_shared_2_1[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r3.xxxx).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.x = asuint((asfloat(((asint(r1.xxxx) == asint((1u).xxxx))) ? 0xffffffffu : 0u))).x;
    r0.x = ((r0.xxxx & r0.yyyy)).x;
    uint4 fxo_tmp_ssa_s3 = asuint(asfloat(((asuint((0u).xxxx) < asuint(r0.zzzz))) ? 0xffffffffu : 0u));
    r0.y = fxo_tmp_ssa_s3.y;
    r0.x = ((r0.yyyy & r0.xxxx)).x;
    if (asuint((r0.xxxx).x) != 0u) {
        r0.x = asuint((asfloat(uint4(fxo_shared_2_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_2_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_2_1[(asuint((0u).xxxx).x >> 2u) + 0u], fxo_shared_2_1[(asuint((0u).xxxx).x >> 2u) + 0u])))).x;
        r0.x = (asint((r2.xxxx + r0.xxxx))).x;
        r0.y = asuint((asfloat(((asuint(uint4(groupID, 0u).yyyy) < asuint((7u).xxxx))) ? 0xffffffffu : 0u))).y;
        r0.w = (((asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * uint4(groupID, 0u).yyyy) + r0.xxxx)).w;
        r0.x = ((uint4)(min(asuint(r0.xxxx), asuint((255u).xxxx)))).x;
        r1.x = (uint4(groupID, 0u).yyyy << ((8u).xxxx & 31u)).x;
        r1.x = (asint((r1.xxxx + (4294965504u).xxxx))).x;
        r0.x = (asint((r0.xxxx + r1.xxxx))).x;
        r0.x = (((asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * (7u).xxxx) + r0.xxxx)).x;
        r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(r0.xxxx))).x;
        r0.y = asuint(((0.0f).xxxx)).y;
        while (true) {
            r0.w = asuint((asfloat(((asuint(r0.yyyy) >= asuint(r0.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((r0.wwww).x) != 0u) {
                break;
            }
            r0.w = (asint((r0.yyyy + r0.xxxx))).w;
            r1.x = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((4u).xxxx) & 31u))) | ((asuint(r0.yyyy) << (asuint((4u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((4u).xxxx) & 31u))))).x;
            r1.x = ((uint4)((asuint(r1.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((12u).xxxx) & 31u))) | ((asuint(uint4(dispatchThreadID, 0u).xxxx) << (asuint((12u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((20u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((20u).xxxx), 32u) != 0u))) << (asuint((12u).xxxx) & 31u))))).x;
            r1.x = ((uint4)((asuint(r1.xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((4u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((4u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(r1.zzzz) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((4u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((4u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))))).x;
            g_visibleSubMeshesUAV[asuint(r0.wwww).x] = asuint(r1.xxxx).x;
            r0.y = (asint((r0.yyyy + (1u).xxxx))).y;
        }
    }
    return;
}

[numthreads(64, 1, 1)]
void fxo_entry4(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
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
    uint4 r11 = 0u;
    uint4 r12 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(((asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wyww)) < asuint(uint4(1u, 7u, 2u, 0u)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s2 = (((asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy)) + uint4(groupID, 0u).xxxx));
    uint4 fxo_tmp_ssa_s3 = ((uint4)(min(asuint(uint4(groupID, 0u).xxxx), asuint((255u).xxxx))));
    r0.xyz = fxo_tmp_ssa_s1.xyz;
    r0.w = fxo_tmp_ssa_s2.w;
    r1.x = fxo_tmp_ssa_s3.x;
    r1.y = (asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy) << ((8u).xxxx & 31u)).y;
    r1.y = (asint((r1.yyyy + (4294965504u).xxxx))).y;
    int4 fxo_tmp_expr_s4 = asint((r1.yyyy + r1.xxxx));
    uint4 fxo_tmp_ssa_s5 = (((asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * (7u).xxxx) + uint4(fxo_tmp_expr_s4.x, fxo_tmp_expr_s4.x, fxo_tmp_expr_s4.x, fxo_tmp_expr_s4.x)));
    uint4 fxo_tmp_ssa_s6 = asuint((asfloat(g_visibleSubMeshesSRV[asuint(uint4(asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)))).w, asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)))).w, asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)))).w, asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(uint4(fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x, fxo_tmp_ssa_s5.x)))).w)).x]).xxxx.xxxx));
    r0.w = fxo_tmp_ssa_s6.w;
    r1.x = fxo_tmp_ssa_s5.x;
    r1.x = ((r0.wwww & (15u).xxxx)).x;
    uint4 fxo_tmp_ssa_s7 = ((uint4)((asuint(r0.wwww) >> (asuint((4u).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u)))));
    r1.y = fxo_tmp_ssa_s7.y;
    r2.w = (r0.wwww >> ((12u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s8 = asuint((asfloat(uint4(g_instanceParams[asuint(r2.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r2.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r2.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r2.wwww).x].words[(asuint((128u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s10 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 2u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((24u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s11 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((40u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s12 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((52u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((52u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((52u).xxxx).x >> 2u) + 2u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((52u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s13 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((68u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((68u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((68u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((68u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s14 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((80u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((80u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((80u).xxxx).x >> 2u) + 2u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((80u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s15 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((96u).xxxx).x >> 2u) + 1u]))));
    uint4 fxo_tmp_ssa_s16 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((108u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((108u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((108u).xxxx).x >> 2u) + 2u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((108u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s17 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((124u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((124u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((124u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((124u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((136u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((136u).xxxx).x >> 2u) + 1u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((136u).xxxx).x >> 2u) + 2u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((136u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((152u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((152u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((160u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((160u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((160u).xxxx).x >> 2u) + 0u], g_meshParams[asuint(fxo_tmp_ssa_s8.xyzw.xxxx).x].words[(asuint((160u).xxxx).x >> 2u) + 0u]))));
    r0.w = fxo_tmp_ssa_s20.w;
    r3.xyzw = fxo_tmp_ssa_s8.xyzw;
    r4.x = fxo_tmp_ssa_s9.x;
    r4.yz = fxo_tmp_ssa_s11.yz;
    r5.xyzw = fxo_tmp_ssa_s10.xyzw;
    r6.xyzw = fxo_tmp_ssa_s12.xyzw;
    r7.xy = fxo_tmp_ssa_s13.xy;
    r7.zw = fxo_tmp_ssa_s15.zw;
    r8.xyzw = fxo_tmp_ssa_s14.xyzw;
    r9.xyzw = fxo_tmp_ssa_s16.xyzw;
    r10.xy = fxo_tmp_ssa_s17.xy;
    r10.w = fxo_tmp_ssa_s19.w;
    r11.xyzw = fxo_tmp_ssa_s18.xyzw;
    r1.z = asuint((asfloat(((asint(r1.xxxx) == asint((0u).xxxx))) ? 0xffffffffu : 0u))).z;
    r12.xyzw = asuint((asfloat(((asint(r1.xxxx) == asint(uint4(1u, 2u, 3u, 4u)))) ? 0xffffffffu : 0u))).xyzw;
    r5.xyzw = ((r5 & r1.zzzz)).xyzw;
    r1.xz = ((r4.xxyx & r1.zzzz)).xz;
    r6.xyzw = ((r6 & r12.xxxx)).xyzw;
    r4.w = r7.xxxx.w;
    r4.xy = ((r4.zwzz & r12.xxxx)).xy;
    uint4 fxo_tmp_ssa_s21 = (asuint(r1.xxzx) | asuint(r4.xxyx));
    uint4 fxo_tmp_ssa_s22 = (asuint(r5) | asuint(r6));
    r1.x = fxo_tmp_ssa_s21.x;
    r1.z = fxo_tmp_ssa_s21.z;
    r5.xyzw = fxo_tmp_ssa_s22.xyzw;
    r4.xyzw = ((r8 & r12.yyyy)).xyzw;
    r6.xy = ((r7.yzyy & r12.yyyy)).xy;
    uint4 fxo_ssa_2 = (asuint(r1.xxzx) | asuint(r6.xxyx));
    uint4 fxo_tmp_ssa_s24 = (asuint(r5) | asuint(r4));
    r1.x = fxo_ssa_2.x;
    r1.z = fxo_ssa_2.z;
    r4.xyzw = fxo_tmp_ssa_s24.xyzw;
    r5.xyzw = ((r9 & r12.zzzz)).xyzw;
    r10.z = r7.wwww.z;
    r6.xyzw = ((r10.zxyw & r12.zzww)).xyzw;
    uint4 fxo_ssa_4 = (asuint(r1.xxzx) | asuint(r6.xxyx));
    uint4 fxo_ssa_5 = (asuint(r4) | asuint(r5));
    r1.x = fxo_ssa_4.x;
    r1.z = fxo_ssa_4.z;
    r4.xyzw = fxo_ssa_5.xyzw;
    r5.xyzw = ((r11 & r12.wwww)).xyzw;
    const uint4 fxo_dividend_448 = asuint(asfloat(uint4((asuint(r1.xxzx) | asuint(r6.zzwz)).x, (asuint(r1.xxzx) | asuint(r6.zzwz)).x, (asuint(r1.xxzx) | asuint(r6.zzwz)).x, (asuint(r1.xxzx) | asuint(r6.zzwz)).x)));
    const uint4 fxo_divisor_448 = asuint((24u).xxxx);
    const uint4 fxo_safe_divisor_448 = max(fxo_divisor_448, 1u);
    uint4 fxo_ssa_456_0 = (asint((uint4(r1.y, r1.y, r1.y, r1.y) + uint4((fxo_dividend_448 / fxo_divisor_448).x, (fxo_dividend_448 / fxo_divisor_448).x, (fxo_dividend_448 / fxo_divisor_448).x, (fxo_dividend_448 / fxo_divisor_448).x))));
    uint4 fxo_ssa_463_0 = asuint((asfloat(uint4(g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_ssa_474_0 = asuint((asfloat(uint4(g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_expr_s26 = (asuint(r1.xxzx) | asuint(r6.zzwz));
    uint fxo_expr_2 = fxo_ssa_474_0.y;
    uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
    uint4 fxo_expr_4 = uint4(fxo_tmp_expr_s26.z, fxo_tmp_expr_s26.z, fxo_tmp_expr_s26.z, fxo_tmp_expr_s26.z);
    uint4 fxo_expr_5 = (fxo_expr_3 + fxo_expr_4);
    uint fxo_expr_6 = fxo_ssa_474_0.y;
    uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
    uint4 fxo_expr_8 = uint4(fxo_tmp_expr_s26.z, fxo_tmp_expr_s26.z, fxo_tmp_expr_s26.z, fxo_tmp_expr_s26.z);
    uint4 fxo_expr_9 = (fxo_expr_7 + fxo_expr_8);
    float4 fxo_tmp_expr_s28 = (asuint(asfloat(r3.zzzw)) != 0u ? float4(0.0f, 0.0f, asfloat(1u), asfloat(1u)) : float4(0.0f, 0.0f, 0.0f, 0.0f));
    int4 fxo_expr_11 = asint(fxo_expr_9);
    uint4 fxo_expr_12 = uint4(fxo_expr_11.y, fxo_expr_11.y, fxo_expr_11.y, fxo_expr_11.y);
    int4 fxo_expr_13 = asint((fxo_expr_12 + r3.wzyw));
    uint4 fxo_ssa_529_0 = asuint((asfloat(uint4(g_materialManifest[asuint(uint4(asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(uint4(asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(uint4(asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_materialManifest[asuint(uint4(asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z, asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw)).z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u]))));
    uint4 fxo_tmp_ssa_s29 = ((uint4)(0u - asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww))));
    uint4 fxo_ssa_6 = asint((uint4(asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y, asint(fxo_expr_9).y) + r3.wzyw));
    uint4 fxo_ssa_7 = (asuint(r4) | asuint(r5));
    uint4 fxo_ssa_8 = asint((r0.wwww + uint4(asint(fxo_expr_5).y, asint(fxo_expr_5).y, asint(fxo_expr_5).y, asint(fxo_expr_5).y)));
    r0.w = fxo_tmp_ssa_s29.w;
    r1.x = fxo_ssa_474_0.x;
    r1.yzw = fxo_ssa_529_0.yzw;
    r3.xyz = asuint(fxo_ssa_6).xyz;
    r4.xyzw = fxo_ssa_7.xyzw;
    r5.xyzw = fxo_ssa_463_0.xyzw;
    r6.x = asuint(fxo_ssa_8).x;
    r6.yz = (uint4(asuint(fxo_tmp_expr_s28).z, asuint(fxo_tmp_expr_s28).z, asuint(fxo_tmp_expr_s28).w, asuint(fxo_tmp_expr_s28).z) * uint4(fxo_expr_13.y, fxo_expr_13.y, fxo_expr_13.x, fxo_expr_13.y)).yz;
    r0.y = ((r0.wwww & r0.zzzz)).y;
    uint4 fxo_tmp_ssa_s30 = (asint((asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww) + (4294967293u).xxxx)));
    uint4 fxo_tmp_ssa_s31 = asuint((asuint(asfloat(uint4(r0.z, r0.z, r0.z, r0.z))) != 0u ? (0.0f).xxxx : asfloat(uint4(fxo_tmp_ssa_s30.w, fxo_tmp_ssa_s30.w, fxo_tmp_ssa_s30.w, fxo_tmp_ssa_s30.w))));
    r0.z = fxo_tmp_ssa_s31.z;
    r0.w = fxo_tmp_ssa_s30.w;
    r0.xyz = ((r0.xyzx & r1.yzwy)).xyz;
    uint4 fxo_ssa_577_0 = asuint(((0.0f).xxxx));
    uint4 fxo_expr_14 = uint4(r0.y, fxo_ssa_577_0.w, r0.y, r0.y);
    uint4 fxo_expr_15 = asuint(fxo_expr_14);
    uint4 fxo_tmp_expr_s35 = uint4(r0.x, r0.z, r0.x, r0.x);
    uint4 fxo_tmp_expr_s36 = asuint(fxo_tmp_expr_s35);
    uint4 fxo_expr_18 = (fxo_expr_15 | fxo_tmp_expr_s36);
    uint4 fxo_ssa_10 = (asuint(uint4(r0.y, fxo_ssa_577_0.w, r0.y, r0.y)) | asuint(uint4(r0.x, r0.z, r0.x, r0.x)));
    r0.x = (asuint(uint4(fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y, fxo_expr_18.y)) | asuint(uint4(fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x, fxo_expr_18.x))).x;
    r0.y = fxo_ssa_10.y;
    r0.w = fxo_ssa_577_0.w;
    r0.y = (r0.xxxx >> ((16u).xxxx & 31u)).y;
    uint4 fxo_tmp_expr_s39 = (asuint(r0.yyyy) ^ asuint(r0.xxxx));
    r0.y = (uint4(fxo_tmp_expr_s39.y, fxo_tmp_expr_s39.y, fxo_tmp_expr_s39.y, fxo_tmp_expr_s39.y) * asuint((-2.217365e-35f).xxxx)).y;
    r0.z = (r0.yyyy >> ((13u).xxxx & 31u)).z;
    uint4 fxo_tmp_expr_s40 = (asuint(r0.zzzz) ^ asuint(r0.yyyy));
    r0.y = (uint4(fxo_tmp_expr_s40.y, fxo_tmp_expr_s40.y, fxo_tmp_expr_s40.y, fxo_tmp_expr_s40.y) * asuint((-89.34025f).xxxx)).y;
    r0.z = (r0.yyyy >> ((16u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s41 = (asuint(r0.zzzz) ^ asuint(r0.yyyy));
    r0.y = fxo_tmp_ssa_s41.y;
    r0.y = ((r0.yyyy & (4095u).xxxx)).y;
    uint4 fxo_ssa_661_0 = asuint(((0.0f).xxxx));
    uint4 fxo_tmp_ssa_s42 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    uint4 fxo_ssa_674_0 = asuint(((0.0f).xxxx));
    r0.zw = fxo_tmp_ssa_s42.zw;
    r1.y = fxo_ssa_674_0.y;
    r3.y = fxo_ssa_661_0.y;
    while (true) {
        r1.z = asuint((asfloat(((asuint(r0.wwww) >= asuint((64u).xxxx))) ? 0xffffffffu : 0u))).z;
        r1.y = asuint(((0.0f).xxxx)).y;
        if (asuint((r1.zzzz).x) != 0u) {
            break;
        }
        r1.z = (asint((r0.wwww + r0.yyyy))).z;
        r1.z = ((r1.zzzz & (4095u).xxxx)).z;
        r1.w = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).w;
        r3.z = asuint((asfloat(((asint(r0.xxxx) == asint(r1.wwww))) ? 0xffffffffu : 0u))).z;
        if (asuint((r3.zzzz).x) != 0u) {
            r0.z = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(r1.zzzz).x].words[(asuint((4u).xxxx).x >> 2u) + 0u])))).z;
            r1.y = asuint(((asfloat(4294967295u)).xxxx)).y;
            break;
        }
        r1.z = asuint((asfloat(((asint(r1.wwww) == asint((4294967295u).xxxx))) ? 0xffffffffu : 0u))).z;
        if (asuint((r1.zzzz).x) != 0u) {
            r0.z = asuint(((0.0f).xxxx)).z;
            r1.y = asuint(((0.0f).xxxx)).y;
            break;
        }
        r3.x = (asint((r0.wwww + (1u).xxxx))).x;
        r0.zw = r3.yyyx.zw;
        r1.y = r3.zzzz.y;
    }
    uint4 fxo_tmp_ssa_s43 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(uint4(asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).x, asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).x, asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).x, asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).x)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s44 = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx));
    r0.x = fxo_tmp_ssa_s44.x;
    r0.y = fxo_tmp_ssa_s43.y;
    r0.z = (asint((r5.yyyy + (63u).xxxx))).z;
    r0.z = (r0.zzzz >> ((6u).xxxx & 31u)).z;
    uint4 fxo_tmp_ssa_s45 = ((uint4)((asuint((1u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((30u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((30u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u))) | ((asuint(r0.xxxx) << (asuint((2u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((30u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((30u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u)))));
    uint4 fxo_ssa_840_0 = asuint(((0.0f).xxxx));
    uint4 fxo_ssa_845_0 = asuint(((0.0f).xxxx));
    r0.x = fxo_tmp_ssa_s45.x;
    r0.w = fxo_ssa_845_0.w;
    r1.yzw = asuint(asint((r4.wwxy + r5.xxzw))).yzw;
    r6.w = fxo_ssa_840_0.w;
    while (true) {
        r3.x = asuint((asfloat(((asuint(r0.wwww) >= asuint(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        if (asuint((r3.xxxx).x) != 0u) {
            break;
        }
        r3.x = ((uint4)((asuint(uint4(groupThreadID, 0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((26u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((26u).xxxx), 32u) != 0u))) << (asuint((6u).xxxx) & 31u))) | ((asuint(r0.wwww) << (asuint((6u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((26u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((26u).xxxx), 32u) != 0u))) << (asuint((6u).xxxx) & 31u))))).x;
        r3.y = asuint((asfloat(((asuint(r3.xxxx) >= asuint(r5.yyyy))) ? 0xffffffffu : 0u))).y;
        if (asuint((r3.yyyy).x) != 0u) {
            return;
        }
        r3.x = (asint((r1.yyyy + r3.xxxx))).x;
        r3.xy = asuint((asfloat(uint4(g_meshlets[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_meshlets[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_meshlets[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_meshlets[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u])))).xy;
        r2.x = (((r3.xxxx * (24u).xxxx) + r1.zzzz)).x;
        r3.x = (r3.xxxx << ((2u).xxxx & 31u)).x;
        r2.y = (asint((r1.wwww + r3.xxxx))).y;
        r3.x = (asint((r4.zzzz + r3.yyyy))).x;
        r2.z = (asint((r1.xxxx + r3.xxxx))).z;
        uint fxo_atomic_previous_938;
        InterlockedAdd(g_indirectDrawArgs[asuint(r0.xxxx).x], asuint((1u).xxxx).x, fxo_atomic_previous_938);
        r3.x = (fxo_atomic_previous_938.xxxx).x;
        r3.x = (asint((r0.yyyy + r3.xxxx))).x;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 0u] = asuint(r2.xyzw).x;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 1u] = asuint(r2.xyzw).y;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 2u] = asuint(r2.xyzw).z;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((0u).xxxx).x >> 2u) + 3u] = asuint(r2.xyzw).w;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 0u] = asuint(r6.xyzw).x;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 1u] = asuint(r6.xyzw).y;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 2u] = asuint(r6.xyzw).z;
        g_visibleMeshletsUAV[asuint(r3.xxxx).x].words[(asuint((16u).xxxx).x >> 2u) + 3u] = asuint(r6.xyzw).w;
        r0.w = (asint((r0.wwww + (1u).xxxx))).w;
    }
    return;
}


[numthreads(256, 1, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    r0.x = (uint4(dispatchThreadID, 0u).xxxx << ((2u).xxxx & 31u)).x;
    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x]).xxxx.xxxx));
    fxo_shared_6_0[0u].words[((dispatchThreadID.x << (2u & 31u)) >> 2u) + 0u] = asuint(uint4(fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.y)).x;
    GroupMemoryBarrierWithGroupSync();
    uint4 fxo_tmp_ssa_s2 = asuint((float4(0.0f, 0.0f, asfloat(1u), 0.0f)));
    r0.yz = fxo_tmp_ssa_s2.yz;
    while (true) {
        r0.w = asuint((asfloat(((asuint(r0.zzzz) >= asuint((256u).xxxx))) ? 0xffffffffu : 0u))).w;
        if (asuint((r0.wwww).x) != 0u) {
            break;
        }
        r0.w = (asint(((0u - r0.yyyy) + (1u).xxxx))).w;
        r1.x = asuint((asfloat(((asuint(uint4(dispatchThreadID, 0u).xxxx) < asuint(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        if (asuint((r1.xxxx).x) != 0u) {
            r1.x = asuint((asfloat(uint4(fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u])))).x;
        }
        else {
            r1.y = asuint((asfloat(uint4(fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r0.xxxx).x >> 2) + 0u])))).y;
            r1.z = (asint(((0u - r0.zzzz) + uint4(dispatchThreadID, 0u).xxxx))).z;
            r1.z = (r1.zzzz << ((2u).xxxx & 31u)).z;
            r1.z = asuint((asfloat(uint4(fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r1.zzzz).x >> 2) + 0u], fxo_shared_6_0[asuint(r0.yyyy).x].words[(asuint(r1.zzzz).x >> 2) + 0u])))).z;
            r1.x = (asint((r1.zzzz + r1.yyyy))).x;
        }
        fxo_shared_6_0[asuint(r0.wwww).x].words[(asuint(r0.xxxx).x >> 2) + 0u] = asuint(r1.xxxx).x;
        GroupMemoryBarrierWithGroupSync();
        r0.z = (r0.zzzz << ((1u).xxxx & 31u)).z;
        r0.yz = r0.wwzw.yz;
    }
    r0.x = (asint((r0.xxxx + (4294967292u).xxxx))).x;
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(fxo_shared_6_0[asuint((0u).xxxx).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint((0u).xxxx).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint((0u).xxxx).x].words[(asuint(r0.xxxx).x >> 2) + 0u], fxo_shared_6_0[asuint((0u).xxxx).x].words[(asuint(r0.xxxx).x >> 2) + 0u]))));
    g_hashCountsAndOffsetsUAV[asuint(asuint(uint4(dispatchThreadID, 0u).xxxx)).x] = asuint(uint4(asuint((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) != 0u ? asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)) : (0.0f).xxxx)).x, asuint((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) != 0u ? asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)) : (0.0f).xxxx)).x, asuint((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) != 0u ? asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)) : (0.0f).xxxx)).x, asuint((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) != 0u ? asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)) : (0.0f).xxxx)).x)).x;
    r0.x = asuint((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) != 0u ? asfloat(uint4(fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x, fxo_tmp_ssa_s3.x)) : (0.0f).xxxx)).x;
    return;
}

technique CleanIndirectArgs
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_perFrameClear);
    }
}

technique FillRenderHashes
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

technique GenerateIndirectDispatch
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

technique InstanceCullingAndLodSelection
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

technique MeshletPrepare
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

technique RenderHashCountsPrefixSum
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

