// Decompiled by fxopack.

groupshared uint fxo_shared_2_0[1];
groupshared uint fxo_shared_2_1[1];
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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < int exposedRuntime = 1; >;
float4 g_tankSize < int exposed = 1; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; >;
float4 g_dirtWetParams < int exposed = 1; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; >;
float g_waterLevelWS < int exposed = 1; string name = "Water level WS"; string groupName = "Dirt Settings"; >;
uint g_ldsGroupCount;
uint g_ldsGlobalStartOffset;
uint g_scanBuffer[512];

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
selection int g_edgeDrawerMode < int exposedRuntime = 1; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < int exposed = 1; > = false : [true, false];
selection bool g_perFrameClear = false : [true, false];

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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool fxo_selection0)
{
    uint4 r0 = 0u;
    if (fxo_selection0 == true) {

        r0.x = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) < asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).zzzz)) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
            uint4 fxo_shader_fxo_mul_left_284 = asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx);
            uint4 fxo_shader_fxo_mul_right_284 = asuint((asfloat(3u)).xxxx);
            uint4 fxo_shader_fxo_mul_partial_low_284 = (fxo_shader_fxo_mul_left_284 & 0xffffu) * (fxo_shader_fxo_mul_right_284 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_284 = (fxo_shader_fxo_mul_left_284 >> 16) * (fxo_shader_fxo_mul_right_284 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_284 = (fxo_shader_fxo_mul_left_284 & 0xffffu) * (fxo_shader_fxo_mul_right_284 >> 16);
            uint4 fxo_shader_fxo_mul_carry_284 = (fxo_shader_fxo_mul_partial_low_284 >> 16) + (fxo_shader_fxo_mul_partial_high_left_284 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_284 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_284 = (fxo_shader_fxo_mul_partial_low_284 & 0xffffu) | (fxo_shader_fxo_mul_carry_284 << 16);
            uint4 fxo_shader_fxo_mul_high_284 = (fxo_shader_fxo_mul_left_284 >> 16) * (fxo_shader_fxo_mul_right_284 >> 16) + (fxo_shader_fxo_mul_partial_high_left_284 >> 16) + (fxo_shader_fxo_mul_partial_high_right_284 >> 16) + (fxo_shader_fxo_mul_carry_284 >> 16);
            fxo_shader_fxo_mul_high_284 -= ((asint(fxo_shader_fxo_mul_left_284) < 0) ? fxo_shader_fxo_mul_right_284 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_284) < 0) ? fxo_shader_fxo_mul_left_284 : (0u).xxxx);
            r0.x = (fxo_shader_fxo_mul_low_284).x;
            g_indirectArgsSubMeshes[asuint(asfloat(r0.xxxx)).x] = float4(0.0f, 0.0f, 0.0f, 0.0f);
            r0.yz = (uint4(0u, 3u, 3u, 0u) * asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) + uint4(0u, 1u, 2u, 0u)).yz;
            g_indirectArgsSubMeshes[asuint(asfloat(r0.yyyy)).x] = float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u));
            g_indirectArgsSubMeshes[asuint(asfloat(r0.zzzz)).x] = float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u));
            g_countersUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x] = asuint((0.0f).xxxx).x;
        }
    }
    else {

        g_hashCountsAndOffsetsUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x] = asuint((0.0f).xxxx).x;
        r0.x = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) << ((2u).xxxx & 31u)).x;
        g_indirectDrawArgs[asuint(asfloat(r0.xxxx)).x] = float4(asfloat(192u), asfloat(192u), asfloat(192u), asfloat(192u));
        r0.yzw = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) * uint4(0u, 4u, 4u, 4u) + uint4(0u, 1u, 2u, 3u)).yzw;
        g_indirectDrawArgs[asuint(asfloat(r0.yyyy)).x] = float4(0.0f, 0.0f, 0.0f, 0.0f);
        g_indirectDrawArgs[asuint(asfloat(r0.zzzz)).x] = float4(0.0f, 0.0f, 0.0f, 0.0f);
        g_indirectDrawArgs[asuint(asfloat(r0.wwww)).x] = float4(0.0f, 0.0f, 0.0f, 0.0f);
        if (dispatchThreadID.x == 0u) {
            g_indirectArgsMeshlets[asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)).x] = float4(0.0f, 0.0f, 0.0f, 0.0f);
            g_indirectArgsMeshlets[asuint(float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u))).x] = float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u));
            g_indirectArgsMeshlets[asuint(float4(asfloat(2u), asfloat(2u), asfloat(2u), asfloat(2u))).x] = float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u));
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

    r0.x = asuint((asfloat(g_countersSRV[asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy).x]).xxxx.xxxx)).x;
    r0.y = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) >= asuint(asfloat(r0.xxxx))) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        return;
    }
    if (dispatchThreadID.x == 0u) {
        g_indirectArgsMeshlets[asuint(float4(0.0f, 0.0f, 0.0f, 0.0f)).x] = asfloat(r0.xxxx);
    }
    r0.xyz = asuint((asfloat((asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wyww) < asuint(float4(asfloat(1u), asfloat(7u), asfloat(2u), 0.0f))) ? 0xffffffffu : 0u))).xyz;
    r0.w = (asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy) + asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx)).w;
    r1.x = asuint((asfloat(min(asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx), asuint((asfloat(255u)).xxxx))))).x;
    r1.y = (asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy) << ((8u).xxxx & 31u)).y;
    r1.y = (r1.yyyy + (4294965504u).xxxx).y;
    r1.x = (r1.yyyy + r1.xxxx).x;
    r1.x = (asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * (7u).xxxx + r1.xxxx).x;
    r0.w = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(r1.xxxx))).w;
    r0.w = asuint((asfloat(g_visibleSubMeshesSRV[asuint(asfloat(r0.wwww)).x]).xxxx.xxxx)).w;
    r1.x = (r0.wwww & (15u).xxxx).x;
    r1.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >> (asuint((asfloat(4u)).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u)))))).y;
    r0.w = (r0.wwww >> ((12u).xxxx & 31u)).w;
    r1.zw = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 1u])))).zw;
    r2.x = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u])))).x;
    r2.yz = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 0u])))).yz;
    r3.xy = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 0u])))).xy;
    r3.zw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 1u])))).zw;
    r4.xy = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 0u])))).xy;
    r4.w = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u])))).w;
    r0.w = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).w;
    r5.xyzw = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u)))) ? 0xffffffffu : 0u))).xyzw;
    r1.xz = (r2.xxyx & r0.wwww).xz;
    r2.w = asuint((asfloat(r3.xxxx))).w;
    r2.xy = (r2.zwzz & r5.xxxx).xy;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r2.xxyx))))).xz;
    r2.xy = (r3.yzyy & r5.yyyy).xy;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r2.xxyx))))).xz;
    r4.z = asuint((asfloat(r3.wwww))).z;
    r2.xyzw = (r4.zxyw & r5.zzww).xyzw;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r2.xxyx))))).xz;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r2.zzwz))))).xz;
    const uint4 fxo_shader_fxo_dividend_349 = asuint(asfloat(r1.xxxx));
    const uint4 fxo_shader_fxo_divisor_349 = asuint((asfloat(24u)).xxxx);
    const uint4 fxo_shader_fxo_safe_divisor_349 = max(fxo_shader_fxo_divisor_349, 1u);
    r0.w = (fxo_shader_fxo_divisor_349 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_349 / fxo_shader_fxo_safe_divisor_349).w;
    r0.w = (r1.yyyy + r0.wwww).w;
    r1.x = asuint((asfloat(uint4(g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u])))).x;
    r0.w = asuint((asfloat(uint4(g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r0.wwww)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u])))).w;
    r1.y = (r1.zzzz + r1.wwww).y;
    r0.w = (r0.wwww + r1.yyyy).w;
    r1.yzw = asuint((asfloat(uint4(g_materialManifest[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_materialManifest[asuint(asfloat(r0.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u])))).yzw;
    r0.w = asuint((asfloat(0u - asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww)))).w;
    r0.y = (r0.wwww & r0.zzzz).y;
    r0.w = (asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww) + (4294967293u).xxxx).w;
    r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).z;
    r0.xyz = (r0.xyzx & r1.yzwy).xyz;
    r0.w = asuint(((0.0f).xxxx)).w;
    r0.xy = asuint((asfloat(asuint(asfloat(r0.ywyy)) | asuint(asfloat(r0.xzxx))))).xy;
    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
    r0.y = (r0.xxxx >> ((16u).xxxx & 31u)).y;
    r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) ^ asuint(asfloat(r0.xxxx))))).y;
    uint4 fxo_shader_fxo_mul_left_7883 = asuint(asfloat(r0.yyyy));
    uint4 fxo_shader_fxo_mul_right_7883 = asuint((-2.217365e-35f).xxxx);
    uint4 fxo_shader_fxo_mul_partial_low_7883 = (fxo_shader_fxo_mul_left_7883 & 0xffffu) * (fxo_shader_fxo_mul_right_7883 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_7883 = (fxo_shader_fxo_mul_left_7883 >> 16) * (fxo_shader_fxo_mul_right_7883 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_7883 = (fxo_shader_fxo_mul_left_7883 & 0xffffu) * (fxo_shader_fxo_mul_right_7883 >> 16);
    uint4 fxo_shader_fxo_mul_carry_7883 = (fxo_shader_fxo_mul_partial_low_7883 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7883 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_7883 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_7883 = (fxo_shader_fxo_mul_partial_low_7883 & 0xffffu) | (fxo_shader_fxo_mul_carry_7883 << 16);
    uint4 fxo_shader_fxo_mul_high_7883 = (fxo_shader_fxo_mul_left_7883 >> 16) * (fxo_shader_fxo_mul_right_7883 >> 16) + (fxo_shader_fxo_mul_partial_high_left_7883 >> 16) + (fxo_shader_fxo_mul_partial_high_right_7883 >> 16) + (fxo_shader_fxo_mul_carry_7883 >> 16);
    fxo_shader_fxo_mul_high_7883 -= ((asint(fxo_shader_fxo_mul_left_7883) < 0) ? fxo_shader_fxo_mul_right_7883 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_7883) < 0) ? fxo_shader_fxo_mul_left_7883 : (0u).xxxx);
    r0.y = (fxo_shader_fxo_mul_low_7883).y;
    r0.z = (r0.yyyy >> ((13u).xxxx & 31u)).z;
    r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint(asfloat(r0.yyyy))))).y;
    uint4 fxo_shader_fxo_mul_left_9103 = asuint(asfloat(r0.yyyy));
    uint4 fxo_shader_fxo_mul_right_9103 = asuint((-89.34025f).xxxx);
    uint4 fxo_shader_fxo_mul_partial_low_9103 = (fxo_shader_fxo_mul_left_9103 & 0xffffu) * (fxo_shader_fxo_mul_right_9103 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_9103 = (fxo_shader_fxo_mul_left_9103 >> 16) * (fxo_shader_fxo_mul_right_9103 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_9103 = (fxo_shader_fxo_mul_left_9103 & 0xffffu) * (fxo_shader_fxo_mul_right_9103 >> 16);
    uint4 fxo_shader_fxo_mul_carry_9103 = (fxo_shader_fxo_mul_partial_low_9103 >> 16) + (fxo_shader_fxo_mul_partial_high_left_9103 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_9103 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_9103 = (fxo_shader_fxo_mul_partial_low_9103 & 0xffffu) | (fxo_shader_fxo_mul_carry_9103 << 16);
    uint4 fxo_shader_fxo_mul_high_9103 = (fxo_shader_fxo_mul_left_9103 >> 16) * (fxo_shader_fxo_mul_right_9103 >> 16) + (fxo_shader_fxo_mul_partial_high_left_9103 >> 16) + (fxo_shader_fxo_mul_partial_high_right_9103 >> 16) + (fxo_shader_fxo_mul_carry_9103 >> 16);
    fxo_shader_fxo_mul_high_9103 -= ((asint(fxo_shader_fxo_mul_left_9103) < 0) ? fxo_shader_fxo_mul_right_9103 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_9103) < 0) ? fxo_shader_fxo_mul_left_9103 : (0u).xxxx);
    r0.y = (fxo_shader_fxo_mul_low_9103).y;
    r0.z = (r0.yyyy >> ((16u).xxxx & 31u)).z;
    r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint(asfloat(r0.yyyy))))).y;
    r0.y = (r0.yyyy & (4095u).xxxx).y;
    r2.yw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).yw;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.y = asuint(((0.0f).xxxx)).y;
    while (true) {
        r1.z = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint((asfloat(64u)).xxxx)) ? 0xffffffffu : 0u))).z;
        r1.y = asuint(((0.0f).xxxx)).y;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            break;
        }
        r1.z = (r0.wwww + r0.yyyy).z;
        r1.z = (r1.zzzz & (4095u).xxxx).z;
        r1.w = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).w;
        r3.x = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r3.xxxx)).x) != 0u) {
            r0.z = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u])))).z;
            r1.y = asuint(((asfloat(4294967295u)).xxxx)).y;
            break;
        }
        r1.z = asuint((asfloat((asint(asfloat(r1.wwww)) == asint((asfloat(4294967295u)).xxxx)) ? 0xffffffffu : 0u))).z;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            r0.z = asuint(((0.0f).xxxx)).z;
            r1.y = asuint(((0.0f).xxxx)).y;
            break;
        }
        r2.x = (r0.wwww + (1u).xxxx).x;
        r0.zw = asuint((asfloat(r2.yyyx))).zw;
        r1.y = asuint((asfloat(r3.xxxx))).y;
    }
    r2.z = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).z;
    InterlockedAdd(g_hashCountsAndOffsetsUAV[asuint(asfloat(r2.zwzz)).x], asuint(asfloat(r1.xxxx)).x);
    return;
}

[numthreads(37, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;

    r0.x = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) < asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).zzzz)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        uint4 fxo_shader_fxo_mul_left_284 = asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx);
        uint4 fxo_shader_fxo_mul_right_284 = asuint((asfloat(3u)).xxxx);
        uint4 fxo_shader_fxo_mul_partial_low_284 = (fxo_shader_fxo_mul_left_284 & 0xffffu) * (fxo_shader_fxo_mul_right_284 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_left_284 = (fxo_shader_fxo_mul_left_284 >> 16) * (fxo_shader_fxo_mul_right_284 & 0xffffu);
        uint4 fxo_shader_fxo_mul_partial_high_right_284 = (fxo_shader_fxo_mul_left_284 & 0xffffu) * (fxo_shader_fxo_mul_right_284 >> 16);
        uint4 fxo_shader_fxo_mul_carry_284 = (fxo_shader_fxo_mul_partial_low_284 >> 16) + (fxo_shader_fxo_mul_partial_high_left_284 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_284 & 0xffffu);
        uint4 fxo_shader_fxo_mul_low_284 = (fxo_shader_fxo_mul_partial_low_284 & 0xffffu) | (fxo_shader_fxo_mul_carry_284 << 16);
        uint4 fxo_shader_fxo_mul_high_284 = (fxo_shader_fxo_mul_left_284 >> 16) * (fxo_shader_fxo_mul_right_284 >> 16) + (fxo_shader_fxo_mul_partial_high_left_284 >> 16) + (fxo_shader_fxo_mul_partial_high_right_284 >> 16) + (fxo_shader_fxo_mul_carry_284 >> 16);
        fxo_shader_fxo_mul_high_284 -= ((asint(fxo_shader_fxo_mul_left_284) < 0) ? fxo_shader_fxo_mul_right_284 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_284) < 0) ? fxo_shader_fxo_mul_left_284 : (0u).xxxx);
        r0.x = (fxo_shader_fxo_mul_low_284).x;
        r0.y = asuint((asfloat(g_countersSRV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x]).xxxx.xxxx)).y;
        r0.y = (r0.yyyy + (63u).xxxx).y;
        r0.y = (r0.yyyy >> ((6u).xxxx & 31u)).y;
        g_indirectArgsSubMeshes[asuint(asfloat(r0.xxxx)).x] = asfloat(r0.yyyy);
        r0.yz = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) * uint4(0u, 3u, 3u, 0u) + uint4(0u, 1u, 2u, 0u)).yz;
        g_indirectArgsSubMeshes[asuint(asfloat(r0.yyyy)).x] = float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u));
        g_indirectArgsSubMeshes[asuint(asfloat(r0.zzzz)).x] = float4(asfloat(1u), asfloat(1u), asfloat(1u), asfloat(1u));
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
    static const float4 fxo_icb_2[7] =
    {
        asfloat(uint4(0u, 0u, 0u, 0u)),
        asfloat(uint4(1u, 0u, 0u, 0u)),
        asfloat(uint4(1u, 0u, 0u, 0u)),
        asfloat(uint4(1u, 0u, 0u, 0u)),
        asfloat(uint4(2u, 0u, 0u, 0u)),
        asfloat(uint4(2u, 0u, 0u, 0u)),
        asfloat(uint4(0u, 0u, 0u, 0u))
    };

    r0.x = asuint((asfloat((asint(asfloat(groupIndex.xxxx)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(groupIndex.xxxx)).x) == 0u) {
        fxo_shared_2_0[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint((0.0f).xxxx).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.y = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) < asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).xxxx)) ? 0xffffffffu : 0u))).y;
    if (asuint((asfloat(r0.yyyy)).x) != 0u) {
        r1.xyz = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
        r2.xyz = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u])))).xyz;
        r3.xyz = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(32u)).xxxx).x >> 2u) + 0u])))).xyz;
        r4.xyw = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 2u])))).xyw;
        r0.z = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u])))).z;
        r5.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
        r0.w = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(156u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(156u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(156u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(156u)).xxxx).x >> 2u) + 0u])))).w;
        r6.xyz = asuint((asfloat(r5.xyzx))).xyz;
        r6.w = asuint(((1.0f).xxxx)).w;
        r7.x = asuint((asfloat(r1.xxxx))).x;
        r7.y = asuint((asfloat(r2.xxxx))).y;
        r7.z = asuint((asfloat(r3.xxxx))).z;
        r7.w = asuint((asfloat(r4.xxxx))).w;
        r7.x = asuint((dot(asfloat(r6.xyzw).xyzw, asfloat(r7.xyzw).xyzw).xxxx)).x;
        r8.x = asuint((asfloat(r1.yyyy))).x;
        r8.y = asuint((asfloat(r2.yyyy))).y;
        r8.z = asuint((asfloat(r3.yyyy))).z;
        r8.w = asuint((asfloat(r4.yyyy))).w;
        r7.y = asuint((dot(asfloat(r6.xyzw).xyzw, asfloat(r8.xyzw).xyzw).xxxx)).y;
        r4.x = asuint((asfloat(r1.zzzz))).x;
        r4.y = asuint((asfloat(r2.zzzz))).y;
        r4.z = asuint((asfloat(r3.zzzz))).z;
        r7.z = asuint((dot(asfloat(r6.xyzw).xyzw, asfloat(r4.xyzw).xyzw).xxxx)).z;
        r1.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
        r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
        r1.xy = asuint((sqrt(asfloat(r1.xyxx)))).xy;
        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        r1.y = asuint((dot(asfloat(r3.xyzx).xyz, asfloat(r3.xyzx).xyz).xxxx)).y;
        r1.y = asuint((sqrt(asfloat(r1.yyyy)))).y;
        r1.x = asuint((max(asfloat(r1.yyyy), asfloat(r1.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_5098 = asfloat(r1.xxxx) * asfloat(r5.wwww);
        r1.y = asuint((fxo_shader_fxo_precise_5098)).y;
        r1.z = asuint((asfloat((asuint(asfloat(uint4(groupID, 0u)).yyyy) < asuint((asfloat(7u)).xxxx)) ? 0xffffffffu : 0u))).z;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            r1.zw = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(144u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(144u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(144u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x].words[(asuint((asfloat(144u)).xxxx).x >> 2u) + 1u])))).zw;
            r2.x = asuint((asfloat(uint4(groupID, 0u)).yyyy)).x;
            r2.x = ((1u).xxxx << (asuint(fxo_icb_2[asuint((asfloat(r2.xxxx)).x)].xxxx) & 31u)).x;
            r1.w = (r1.wwww & r2.xxxx).w;
            r2.x = asuint((asfloat((asuint((asfloat(3u)).xxxx) < asuint(asfloat(uint4(groupID, 0u)).yyyy)) ? 0xffffffffu : 0u))).x;
            uint4 fxo_shader_fxo_mul_left_6226 = asuint(asfloat(uint4(groupID, 0u)).yyyy);
            uint4 fxo_shader_fxo_mul_right_6226 = asuint((asfloat(6u)).xxxx);
            uint4 fxo_shader_fxo_mul_partial_low_6226 = (fxo_shader_fxo_mul_left_6226 & 0xffffu) * (fxo_shader_fxo_mul_right_6226 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_6226 = (fxo_shader_fxo_mul_left_6226 >> 16) * (fxo_shader_fxo_mul_right_6226 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_6226 = (fxo_shader_fxo_mul_left_6226 & 0xffffu) * (fxo_shader_fxo_mul_right_6226 >> 16);
            uint4 fxo_shader_fxo_mul_carry_6226 = (fxo_shader_fxo_mul_partial_low_6226 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6226 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_6226 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_6226 = (fxo_shader_fxo_mul_partial_low_6226 & 0xffffu) | (fxo_shader_fxo_mul_carry_6226 << 16);
            uint4 fxo_shader_fxo_mul_high_6226 = (fxo_shader_fxo_mul_left_6226 >> 16) * (fxo_shader_fxo_mul_right_6226 >> 16) + (fxo_shader_fxo_mul_partial_high_left_6226 >> 16) + (fxo_shader_fxo_mul_partial_high_right_6226 >> 16) + (fxo_shader_fxo_mul_carry_6226 >> 16);
            fxo_shader_fxo_mul_high_6226 -= ((asint(fxo_shader_fxo_mul_left_6226) < 0) ? fxo_shader_fxo_mul_right_6226 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_6226) < 0) ? fxo_shader_fxo_mul_left_6226 : (0u).xxxx);
            r2.y = (fxo_shader_fxo_mul_low_6226).y;
            r2.x = asuint((asuint(asfloat(r2.xxxx)) != 0u ? (0.0f).xxxx : asfloat(r2.yyyy))).x;
            r3.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r2.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r7.w = asuint(((1.0f).xxxx)).w;
            r2.y = asuint((dot(asfloat(r7.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_8039 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            r2.y = asuint((fxo_shader_fxo_precise_8039)).y;
            r2.z = (r2.xxxx + (1u).xxxx).z;
            r3.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r2.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.z = asuint((dot(asfloat(r7.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx)).z;
            precise float4 fxo_shader_fxo_precise_8727 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.zzzz));
            r2.z = asuint((fxo_shader_fxo_precise_8727)).z;
            r2.yz = asuint((asfloat((asfloat(r2.yyzy) < float4(0.0f, 0.0f, 0.0f, 0.0f)) ? 0xffffffffu : 0u))).yz;
            r2.y = asuint((asfloat(asuint(asfloat(r2.zzzz)) | asuint(asfloat(r2.yyyy))))).y;
            r3.xyzw = (r2.xxxx + uint4(2u, 3u, 4u, 5u)).xyzw;
            r4.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.x = asuint((dot(asfloat(r7.xyzw).xyzw, asfloat(r4.xyzw).xyzw).xxxx)).x;
            precise float4 fxo_shader_fxo_precise_9640 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.xxxx));
            r2.x = asuint((fxo_shader_fxo_precise_9640)).x;
            r2.x = asuint((asfloat((asfloat(r2.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            r2.x = asuint((asfloat(asuint(asfloat(r2.xxxx)) | asuint(asfloat(r2.yyyy))))).x;
            r4.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r3.yyyy)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.y = asuint((dot(asfloat(r7.xyzw).xyzw, asfloat(r4.xyzw).xyzw).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_10470 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            r2.y = asuint((fxo_shader_fxo_precise_10470)).y;
            r2.y = asuint((asfloat((asfloat(r2.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
            r2.x = asuint((asfloat(asuint(asfloat(r2.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
            r4.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.y = asuint((dot(asfloat(r7.xyzw).xyzw, asfloat(r4.xyzw).xyzw).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_11302 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            r2.y = asuint((fxo_shader_fxo_precise_11302)).y;
            r2.y = asuint((asfloat((asfloat(r2.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
            r2.x = asuint((asfloat(asuint(asfloat(r2.yyyy)) | asuint(asfloat(r2.xxxx))))).x;
            r3.xyzw = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r3.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
            r2.y = asuint((dot(asfloat(r7.xyzw).xyzw, asfloat(r3.xyzw).xyzw).xxxx)).y;
            precise float4 fxo_shader_fxo_precise_12134 = mad(asfloat(r5.wwww), asfloat(r1.xxxx), asfloat(r2.yyyy));
            r1.x = asuint((fxo_shader_fxo_precise_12134)).x;
            r1.x = asuint((asfloat((asfloat(r1.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            r1.x = asuint((asfloat(asuint(asfloat(r1.xxxx)) | asuint(asfloat(r2.xxxx))))).x;
            r1.x = asuint((asuint(asfloat(r1.xxxx)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).x;
            r2.xyz = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint(float4(asfloat(1u), asfloat(1u), asfloat(2u), 0.0f))) ? 0xffffffffu : 0u))).xyz;
            r1.z = asuint((asuint(asfloat(r2.yyyy)) != 0u ? (0.0f).xxxx : (asfloat(1u)).xxxx)).z;
            r1.z = asuint((asuint(asfloat(uint4(groupID, 0u)).yyyy) != 0u ? (asfloat(1u)).xxxx : asfloat(r1.zzzz))).z;
            uint4 fxo_shader_fxo_mul_left_12903 = asuint(asfloat(r1.zzzz));
            uint4 fxo_shader_fxo_mul_right_12903 = asuint(asfloat(r1.xxxx));
            uint4 fxo_shader_fxo_mul_partial_low_12903 = (fxo_shader_fxo_mul_left_12903 & 0xffffu) * (fxo_shader_fxo_mul_right_12903 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_12903 = (fxo_shader_fxo_mul_left_12903 >> 16) * (fxo_shader_fxo_mul_right_12903 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_12903 = (fxo_shader_fxo_mul_left_12903 & 0xffffu) * (fxo_shader_fxo_mul_right_12903 >> 16);
            uint4 fxo_shader_fxo_mul_carry_12903 = (fxo_shader_fxo_mul_partial_low_12903 >> 16) + (fxo_shader_fxo_mul_partial_high_left_12903 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_12903 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_12903 = (fxo_shader_fxo_mul_partial_low_12903 & 0xffffu) | (fxo_shader_fxo_mul_carry_12903 << 16);
            uint4 fxo_shader_fxo_mul_high_12903 = (fxo_shader_fxo_mul_left_12903 >> 16) * (fxo_shader_fxo_mul_right_12903 >> 16) + (fxo_shader_fxo_mul_partial_high_left_12903 >> 16) + (fxo_shader_fxo_mul_partial_high_right_12903 >> 16) + (fxo_shader_fxo_mul_carry_12903 >> 16);
            fxo_shader_fxo_mul_high_12903 -= ((asint(fxo_shader_fxo_mul_left_12903) < 0) ? fxo_shader_fxo_mul_right_12903 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_12903) < 0) ? fxo_shader_fxo_mul_left_12903 : (0u).xxxx);
            r1.x = (fxo_shader_fxo_mul_low_12903).x;
            r3.xyz = asuint((asfloat((asint(asfloat(uint4(groupID, 0u)).yyyy) == asint(float4(asfloat(6u), asfloat(5u), asfloat(4u), 0.0f))) ? 0xffffffffu : 0u))).xyz;
            r2.xyz = (r2.xyzx & uint4(1u, 1u, 1u, 0u)).xyz;
            r2.xyz = asuint((asuint(asfloat(r3.xyzx)) != 0u ? asfloat(r2.xyzx) : float4(asfloat(1u), asfloat(1u), asfloat(1u), 0.0f))).xyz;
            uint4 fxo_shader_fxo_mul_left_14433 = asuint(asfloat(r1.xxxx));
            uint4 fxo_shader_fxo_mul_right_14433 = asuint(asfloat(r2.xxxx));
            uint4 fxo_shader_fxo_mul_partial_low_14433 = (fxo_shader_fxo_mul_left_14433 & 0xffffu) * (fxo_shader_fxo_mul_right_14433 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_14433 = (fxo_shader_fxo_mul_left_14433 >> 16) * (fxo_shader_fxo_mul_right_14433 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_14433 = (fxo_shader_fxo_mul_left_14433 & 0xffffu) * (fxo_shader_fxo_mul_right_14433 >> 16);
            uint4 fxo_shader_fxo_mul_carry_14433 = (fxo_shader_fxo_mul_partial_low_14433 >> 16) + (fxo_shader_fxo_mul_partial_high_left_14433 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_14433 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_14433 = (fxo_shader_fxo_mul_partial_low_14433 & 0xffffu) | (fxo_shader_fxo_mul_carry_14433 << 16);
            uint4 fxo_shader_fxo_mul_high_14433 = (fxo_shader_fxo_mul_left_14433 >> 16) * (fxo_shader_fxo_mul_right_14433 >> 16) + (fxo_shader_fxo_mul_partial_high_left_14433 >> 16) + (fxo_shader_fxo_mul_partial_high_right_14433 >> 16) + (fxo_shader_fxo_mul_carry_14433 >> 16);
            fxo_shader_fxo_mul_high_14433 -= ((asint(fxo_shader_fxo_mul_left_14433) < 0) ? fxo_shader_fxo_mul_right_14433 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_14433) < 0) ? fxo_shader_fxo_mul_left_14433 : (0u).xxxx);
            r1.x = (fxo_shader_fxo_mul_low_14433).x;
            uint4 fxo_shader_fxo_mul_left_15637 = asuint(asfloat(r2.yyyy));
            uint4 fxo_shader_fxo_mul_right_15637 = asuint(asfloat(r1.xxxx));
            uint4 fxo_shader_fxo_mul_partial_low_15637 = (fxo_shader_fxo_mul_left_15637 & 0xffffu) * (fxo_shader_fxo_mul_right_15637 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_15637 = (fxo_shader_fxo_mul_left_15637 >> 16) * (fxo_shader_fxo_mul_right_15637 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_15637 = (fxo_shader_fxo_mul_left_15637 & 0xffffu) * (fxo_shader_fxo_mul_right_15637 >> 16);
            uint4 fxo_shader_fxo_mul_carry_15637 = (fxo_shader_fxo_mul_partial_low_15637 >> 16) + (fxo_shader_fxo_mul_partial_high_left_15637 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_15637 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_15637 = (fxo_shader_fxo_mul_partial_low_15637 & 0xffffu) | (fxo_shader_fxo_mul_carry_15637 << 16);
            uint4 fxo_shader_fxo_mul_high_15637 = (fxo_shader_fxo_mul_left_15637 >> 16) * (fxo_shader_fxo_mul_right_15637 >> 16) + (fxo_shader_fxo_mul_partial_high_left_15637 >> 16) + (fxo_shader_fxo_mul_partial_high_right_15637 >> 16) + (fxo_shader_fxo_mul_carry_15637 >> 16);
            fxo_shader_fxo_mul_high_15637 -= ((asint(fxo_shader_fxo_mul_left_15637) < 0) ? fxo_shader_fxo_mul_right_15637 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_15637) < 0) ? fxo_shader_fxo_mul_left_15637 : (0u).xxxx);
            r1.x = (fxo_shader_fxo_mul_low_15637).x;
            uint4 fxo_shader_fxo_mul_left_16841 = asuint(asfloat(r2.zzzz));
            uint4 fxo_shader_fxo_mul_right_16841 = asuint(asfloat(r1.xxxx));
            uint4 fxo_shader_fxo_mul_partial_low_16841 = (fxo_shader_fxo_mul_left_16841 & 0xffffu) * (fxo_shader_fxo_mul_right_16841 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_left_16841 = (fxo_shader_fxo_mul_left_16841 >> 16) * (fxo_shader_fxo_mul_right_16841 & 0xffffu);
            uint4 fxo_shader_fxo_mul_partial_high_right_16841 = (fxo_shader_fxo_mul_left_16841 & 0xffffu) * (fxo_shader_fxo_mul_right_16841 >> 16);
            uint4 fxo_shader_fxo_mul_carry_16841 = (fxo_shader_fxo_mul_partial_low_16841 >> 16) + (fxo_shader_fxo_mul_partial_high_left_16841 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_16841 & 0xffffu);
            uint4 fxo_shader_fxo_mul_low_16841 = (fxo_shader_fxo_mul_partial_low_16841 & 0xffffu) | (fxo_shader_fxo_mul_carry_16841 << 16);
            uint4 fxo_shader_fxo_mul_high_16841 = (fxo_shader_fxo_mul_left_16841 >> 16) * (fxo_shader_fxo_mul_right_16841 >> 16) + (fxo_shader_fxo_mul_partial_high_left_16841 >> 16) + (fxo_shader_fxo_mul_partial_high_right_16841 >> 16) + (fxo_shader_fxo_mul_carry_16841 >> 16);
            fxo_shader_fxo_mul_high_16841 -= ((asint(fxo_shader_fxo_mul_left_16841) < 0) ? fxo_shader_fxo_mul_right_16841 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_16841) < 0) ? fxo_shader_fxo_mul_left_16841 : (0u).xxxx);
            r1.x = (fxo_shader_fxo_mul_low_16841).x;
            r1.z = asuint((asfloat((asuint(asfloat(uint4(groupID, 0u)).yyyy) >= asuint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).z;
            r2.x = asuint((asfloat((asuint((asfloat(3u)).xxxx) >= asuint(asfloat(uint4(groupID, 0u)).yyyy)) ? 0xffffffffu : 0u))).x;
            r1.z = (r1.zzzz & r2.xxxx).z;
            r2.x = (asuint(asfloat(uint4(groupID, 0u)).yyyy) + (4294967295u).xxxx).x;
            r2.y = (r0.wwww + (4294967295u).xxxx).y;
            r2.x = asuint((asfloat(min(asuint(asfloat(r2.yyyy)), asuint(asfloat(r2.xxxx)))))).x;
            precise float4 fxo_shader_fxo_precise_18575 = asfloat(r7.yyyy) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]).wwww;
            r2.z = asuint((fxo_shader_fxo_precise_18575)).z;
            precise float4 fxo_shader_fxo_precise_18822 = mad(asfloat(r7.xxxx), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]).wwww, asfloat(r2.zzzz));
            r2.z = asuint((fxo_shader_fxo_precise_18822)).z;
            precise float4 fxo_shader_fxo_precise_19091 = mad(asfloat(r7.zzzz), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]).wwww, asfloat(r2.zzzz));
            r2.z = asuint((fxo_shader_fxo_precise_19091)).z;
            precise float4 fxo_shader_fxo_precise_19360 = asfloat(r2.zzzz) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]).wwww;
            r2.z = asuint((fxo_shader_fxo_precise_19360)).z;
            precise float4 fxo_shader_fxo_precise_19607 = asfloat(r1.yyyy) * asfloat(r1.yyyy);
            r2.w = asuint((fxo_shader_fxo_precise_19607)).w;
            precise float4 fxo_shader_fxo_precise_19743 = asfloat(r2.zzzz) * asfloat(r2.zzzz);
            r2.z = asuint((fxo_shader_fxo_precise_19743)).z;
            precise float4 fxo_shader_fxo_precise_19879 = asfloat(r2.zzzz) * float4(g_lodThresholds.x, g_lodThresholds.y, g_lodThresholds.z, g_lodThresholds.w).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_19879)).xyzw;
            r3.xyzw = asuint((asfloat((asfloat(r3.xyzw) >= asfloat(r2.wwww)) ? 0xffffffffu : 0u))).xyzw;
            r3.xyzw = (r3.xyzw & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
            r2.z = asuint((dot(asfloat(r3.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).z;
            r2.z = asuint((asfloat(uint4(asfloat(r2.zzzz))))).z;
            r2.y = asuint((asfloat(min(asuint(asfloat(r2.yyyy)), asuint(asfloat(r2.zzzz)))))).y;
            r1.z = asuint((asuint(asfloat(r1.zzzz)) != 0u ? asfloat(r2.xxxx) : asfloat(r2.yyyy))).z;
            r1.xw = asuint((asfloat((asint(asfloat(r1.xxxw)) != asint(float4(0.0f, 0.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xw;
            r1.x = (r1.xxxx & r1.wwww).x;
            r1.x = (r1.xxxx & (1u).xxxx).x;
        }
        else {
            r1.w = (asuint(asfloat(uint4(groupID, 0u)).yyyy) << ((1u).xxxx & 31u)).w;
            r1.w = (r1.wwww + (10u).xxxx).w;
            r2.xyz = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
            r1.w = (r1.wwww + (1u).xxxx).w;
            r3.xyz = asuint((asfloat(uint4(g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_cullingParams[asuint(asfloat(r1.wwww)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xyz;
            r2.xyz = asuint((max(asfloat(r2.xyzx), asfloat(r7.xyzx)))).xyz;
            r2.xyz = asuint((min(asfloat(r3.xyzx), asfloat(r2.xyzx)))).xyz;
            precise float4 fxo_shader_fxo_precise_22024 = (-asfloat(r2.xyzx)) + asfloat(r7.xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_22024)).xyz;
            r1.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
            precise float4 fxo_shader_fxo_precise_22252 = asfloat(r1.yyyy) * asfloat(r1.yyyy);
            r1.y = asuint((fxo_shader_fxo_precise_22252)).y;
            r1.y = asuint((asfloat((asfloat(r1.yyyy) >= asfloat(r1.wwww)) ? 0xffffffffu : 0u))).y;
            r1.x = (r1.yyyy & (1u).xxxx).x;
            precise float4 fxo_shader_fxo_precise_22531 = asfloat(r7.xyzx) + (-float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx);
            r2.xyz = asuint((fxo_shader_fxo_precise_22531)).xyz;
            r1.y = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).y;
            r2.xyzw = asuint((asfloat((asfloat(r1.yyyy) >= float4(g_lodDistancesSquared.x, g_lodDistancesSquared.y, g_lodDistancesSquared.z, g_lodDistancesSquared.w).xyzw) ? 0xffffffffu : 0u))).xyzw;
            r2.xyzw = (r2.xyzw & uint4(1065353216u, 1065353216u, 1065353216u, 1065353216u)).xyzw;
            r1.y = asuint((dot(asfloat(r2.xyzw).xyzw, float4(1.0f, 1.0f, 1.0f, 1.0f).xyzw).xxxx)).y;
            r1.y = asuint((asfloat(uint4(asfloat(r1.yyyy))))).y;
            r0.w = (r0.wwww + (4294967295u).xxxx).w;
            r1.z = asuint((asfloat(min(asuint(asfloat(r0.wwww)), asuint(asfloat(r1.yyyy)))))).z;
        }
        if (asuint((asfloat(r1.xxxx)).x) != 0u) {
            r0.w = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(20u)).xxxx).x >> 2u) + 0u])))).w;
            r1.y = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(48u)).xxxx).x >> 2u) + 0u])))).y;
            r1.w = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(76u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(76u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(76u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(76u)).xxxx).x >> 2u) + 0u])))).w;
            r2.x = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(104u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(104u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(104u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(104u)).xxxx).x >> 2u) + 0u])))).x;
            r0.z = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(132u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(132u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(132u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r0.zzzz)).x].words[(asuint((asfloat(132u)).xxxx).x >> 2u) + 0u])))).z;
            r3.xyzw = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint(float4(0.0f, asfloat(1u), asfloat(2u), asfloat(3u)))) ? 0xffffffffu : 0u))).xyzw;
            r2.y = asuint((asfloat((asint(asfloat(r1.zzzz)) == asint((asfloat(4u)).xxxx)) ? 0xffffffffu : 0u))).y;
            r0.w = (r0.wwww & r3.xxxx).w;
            r1.y = (r1.yyyy & r3.yyyy).y;
            r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.yyyy))))).w;
            r1.y = (r1.wwww & r3.zzzz).y;
            r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.yyyy))))).w;
            r1.y = (r2.xxxx & r3.wwww).y;
            r0.w = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r1.yyyy))))).w;
            r0.z = (r0.zzzz & r2.yyyy).z;
            r0.z = asuint((asfloat(asuint(asfloat(r0.wwww)) | asuint(asfloat(r0.zzzz))))).z;
            uint fxo_shader_fxo_atomic_previous_26226;
            InterlockedAdd(fxo_shared_2_0[asuint((0.0f).xxxx).x >> 2u], asuint(asfloat(r0.zzzz)).x, fxo_shader_fxo_atomic_previous_26226);
            r2.x = (fxo_shader_fxo_atomic_previous_26226.xxxx).x;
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
    r0.w = asuint((asfloat(uint4(fxo_shared_2_0[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_2_0[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_2_0[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_2_0[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).w;
    r1.y = asuint((asfloat((asuint((0.0f).xxxx) < asuint(asfloat(r0.wwww))) ? 0xffffffffu : 0u))).y;
    r0.x = (r0.xxxx & r1.yyyy).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r3.x = asuint((asfloat(uint4(groupID, 0u)).yyyy)).x;
        r3.y = asuint(((0.0f).xxxx)).y;
        uint fxo_shader_fxo_atomic_previous_27311;
        InterlockedAdd(g_countersUAV[asuint(asfloat(r3.xyxx)).x], asuint(asfloat(r0.wwww)).x, fxo_shader_fxo_atomic_previous_27311);
        r3.x = (fxo_shader_fxo_atomic_previous_27311.xxxx).x;
        fxo_shared_2_1[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r3.xxxx)).x;
    }
    GroupMemoryBarrierWithGroupSync();
    r0.x = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    r0.x = (r0.xxxx & r0.yyyy).x;
    r0.y = asuint((asfloat((asuint((0.0f).xxxx) < asuint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).y;
    r0.x = (r0.yyyy & r0.xxxx).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.x = asuint((asfloat(uint4(fxo_shared_2_1[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_2_1[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_2_1[(asuint((0.0f).xxxx).x >> 2u) + 0u], fxo_shared_2_1[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).x;
        r0.x = (r2.xxxx + r0.xxxx).x;
        r0.y = asuint((asfloat((asuint(asfloat(uint4(groupID, 0u)).yyyy) < asuint((asfloat(7u)).xxxx)) ? 0xffffffffu : 0u))).y;
        r0.w = (asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * asuint(asfloat(uint4(groupID, 0u)).yyyy) + r0.xxxx).w;
        r0.x = asuint((asfloat(min(asuint(asfloat(r0.xxxx)), asuint((asfloat(255u)).xxxx))))).x;
        r1.x = (asuint(asfloat(uint4(groupID, 0u)).yyyy) << ((8u).xxxx & 31u)).x;
        r1.x = (r1.xxxx + (4294965504u).xxxx).x;
        r0.x = (r0.xxxx + r1.xxxx).x;
        r0.x = (asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * (7u).xxxx + r0.xxxx).x;
        r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(r0.xxxx))).x;
        r0.y = asuint(((0.0f).xxxx)).y;
        while (true) {
            r0.w = asuint((asfloat((asuint(asfloat(r0.yyyy)) >= asuint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).w;
            if (asuint((asfloat(r0.wwww)).x) != 0u) {
                break;
            }
            r0.w = (r0.yyyy + r0.xxxx).w;
            r1.x = asuint((asfloat((asuint((0.0f).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(4u)).xxxx) & 31u))) | ((asuint(asfloat(r0.yyyy)) << (asuint((asfloat(4u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u))) << (asuint((asfloat(4u)).xxxx) & 31u)))))).x;
            r1.x = asuint((asfloat((asuint(asfloat(r1.xxxx)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(20u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(20u)).xxxx), 32u) != 0u))) << (asuint((asfloat(12u)).xxxx) & 31u))) | ((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) << (asuint((asfloat(12u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(20u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(20u)).xxxx), 32u) != 0u))) << (asuint((asfloat(12u)).xxxx) & 31u)))))).x;
            r1.x = asuint((asfloat((asuint(asfloat(r1.xxxx)) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(4u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(4u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u))) | ((asuint(asfloat(r1.zzzz)) << (asuint((0.0f).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(4u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(4u)).xxxx), 32u) != 0u))) << (asuint((0.0f).xxxx) & 31u)))))).x;
            g_visibleSubMeshesUAV[asuint(asfloat(r0.wwww)).x] = asuint(asfloat(r1.xxxx)).x;
            r0.y = (r0.yyyy + (1u).xxxx).y;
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

    r0.xyz = asuint((asfloat((asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wyww) < asuint(float4(asfloat(1u), asfloat(7u), asfloat(2u), 0.0f))) ? 0xffffffffu : 0u))).xyz;
    r0.w = (asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy) + asuint(asfloat(uint4(groupID, 0u)).xxxx)).w;
    r1.x = asuint((asfloat(min(asuint(asfloat(uint4(groupID, 0u)).xxxx), asuint((asfloat(255u)).xxxx))))).x;
    r1.y = (asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).yyyy) << ((8u).xxxx & 31u)).y;
    r1.y = (r1.yyyy + (4294965504u).xxxx).y;
    r1.x = (r1.yyyy + r1.xxxx).x;
    r1.x = (asuint(float4(asfloat(g_instanceCount), asfloat(g_subMeshCount), asfloat(g_padding.x), asfloat(g_padding.y)).yyyy) * (7u).xxxx + r1.xxxx).x;
    r0.w = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.wwww) : asfloat(r1.xxxx))).w;
    r0.w = asuint((asfloat(g_visibleSubMeshesSRV[asuint(asfloat(r0.wwww)).x]).xxxx.xxxx)).w;
    r1.x = (r0.wwww & (15u).xxxx).x;
    r1.y = asuint((asfloat((asuint(asfloat(r0.wwww)) >> (asuint((asfloat(4u)).xxxx) & 31u)) & ((0xffffffffu >> ((32u - min(asuint((asfloat(8u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(8u)).xxxx), 32u) != 0u)))))).y;
    r2.w = (r0.wwww >> ((12u).xxxx & 31u)).w;
    r3.xyzw = asuint((asfloat(uint4(g_instanceParams[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(asfloat(r2.wwww)).x].words[(asuint((asfloat(128u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r4.x = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u])))).x;
    r5.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(24u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(24u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(24u)).xxxx).x >> 2u) + 2u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(24u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r4.yz = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(40u)).xxxx).x >> 2u) + 0u])))).yz;
    r6.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(52u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(52u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(52u)).xxxx).x >> 2u) + 2u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(52u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r7.xy = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(68u)).xxxx).x >> 2u) + 0u])))).xy;
    r8.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(80u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(80u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(80u)).xxxx).x >> 2u) + 2u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(80u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r7.zw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(96u)).xxxx).x >> 2u) + 1u])))).zw;
    r9.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(108u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(108u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(108u)).xxxx).x >> 2u) + 2u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(108u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r10.xy = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(124u)).xxxx).x >> 2u) + 0u])))).xy;
    r11.xyzw = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(136u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(136u)).xxxx).x >> 2u) + 1u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(136u)).xxxx).x >> 2u) + 2u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(136u)).xxxx).x >> 2u) + 3u])))).xyzw;
    r10.w = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(152u)).xxxx).x >> 2u) + 0u])))).w;
    r0.w = asuint((asfloat(uint4(g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(160u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(160u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(160u)).xxxx).x >> 2u) + 0u], g_meshParams[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(160u)).xxxx).x >> 2u) + 0u])))).w;
    r1.z = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
    r12.xyzw = asuint((asfloat((asint(asfloat(r1.xxxx)) == asint(float4(asfloat(1u), asfloat(2u), asfloat(3u), asfloat(4u)))) ? 0xffffffffu : 0u))).xyzw;
    r5.xyzw = (r5.xyzw & r1.zzzz).xyzw;
    r1.xz = (r4.xxyx & r1.zzzz).xz;
    r6.xyzw = (r6.xyzw & r12.xxxx).xyzw;
    r4.w = asuint((asfloat(r7.xxxx))).w;
    r4.xy = (r4.zwzz & r12.xxxx).xy;
    r5.xyzw = asuint((asfloat(asuint(asfloat(r5.xyzw)) | asuint(asfloat(r6.xyzw))))).xyzw;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r4.xxyx))))).xz;
    r4.xyzw = (r8.xyzw & r12.yyyy).xyzw;
    r6.xy = (r7.yzyy & r12.yyyy).xy;
    r4.xyzw = asuint((asfloat(asuint(asfloat(r5.xyzw)) | asuint(asfloat(r4.xyzw))))).xyzw;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r6.xxyx))))).xz;
    r5.xyzw = (r9.xyzw & r12.zzzz).xyzw;
    r10.z = asuint((asfloat(r7.wwww))).z;
    r6.xyzw = (r10.zxyw & r12.zzww).xyzw;
    r4.xyzw = asuint((asfloat(asuint(asfloat(r4.xyzw)) | asuint(asfloat(r5.xyzw))))).xyzw;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r6.xxyx))))).xz;
    r5.xyzw = (r11.xyzw & r12.wwww).xyzw;
    r4.xyzw = asuint((asfloat(asuint(asfloat(r4.xyzw)) | asuint(asfloat(r5.xyzw))))).xyzw;
    r1.xz = asuint((asfloat(asuint(asfloat(r1.xxzx)) | asuint(asfloat(r6.zzwz))))).xz;
    const uint4 fxo_shader_fxo_dividend_448 = asuint(asfloat(r1.xxxx));
    const uint4 fxo_shader_fxo_divisor_448 = asuint((asfloat(24u)).xxxx);
    const uint4 fxo_shader_fxo_safe_divisor_448 = max(fxo_shader_fxo_divisor_448, 1u);
    r1.x = (fxo_shader_fxo_divisor_448 == 0u ? 0xffffffffu : fxo_shader_fxo_dividend_448 / fxo_shader_fxo_safe_divisor_448).x;
    r1.x = (r1.yyyy + r1.xxxx).x;
    r5.xyzw = asuint((asfloat(uint4(g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u], g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u])))).xyzw;
    r1.xy = asuint((asfloat(uint4(g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u], g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u], g_subMeshes[asuint(asfloat(r1.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u])))).xy;
    r1.y = (r1.yyyy + r1.zzzz).y;
    r6.x = (r0.wwww + r1.yyyy).x;
    r1.zw = asuint((asuint(asfloat(r3.zzzw)) != 0u ? float4(0.0f, 0.0f, asfloat(1u), asfloat(1u)) : float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r3.xyz = (r1.yyyy + r3.wzyw).xyz;
    uint4 fxo_shader_fxo_mul_left_9121 = asuint(asfloat(r1.zzwz));
    uint4 fxo_shader_fxo_mul_right_9121 = asuint(asfloat(r3.yyxy));
    uint4 fxo_shader_fxo_mul_partial_low_9121 = (fxo_shader_fxo_mul_left_9121 & 0xffffu) * (fxo_shader_fxo_mul_right_9121 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_9121 = (fxo_shader_fxo_mul_left_9121 >> 16) * (fxo_shader_fxo_mul_right_9121 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_9121 = (fxo_shader_fxo_mul_left_9121 & 0xffffu) * (fxo_shader_fxo_mul_right_9121 >> 16);
    uint4 fxo_shader_fxo_mul_carry_9121 = (fxo_shader_fxo_mul_partial_low_9121 >> 16) + (fxo_shader_fxo_mul_partial_high_left_9121 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_9121 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_9121 = (fxo_shader_fxo_mul_partial_low_9121 & 0xffffu) | (fxo_shader_fxo_mul_carry_9121 << 16);
    uint4 fxo_shader_fxo_mul_high_9121 = (fxo_shader_fxo_mul_left_9121 >> 16) * (fxo_shader_fxo_mul_right_9121 >> 16) + (fxo_shader_fxo_mul_partial_high_left_9121 >> 16) + (fxo_shader_fxo_mul_partial_high_right_9121 >> 16) + (fxo_shader_fxo_mul_carry_9121 >> 16);
    fxo_shader_fxo_mul_high_9121 -= ((asint(fxo_shader_fxo_mul_left_9121) < 0) ? fxo_shader_fxo_mul_right_9121 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_9121) < 0) ? fxo_shader_fxo_mul_left_9121 : (0u).xxxx);
    r6.yz = (fxo_shader_fxo_mul_low_9121).yz;
    r1.yzw = asuint((asfloat(uint4(g_materialManifest[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_materialManifest[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_materialManifest[asuint(asfloat(r3.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u])))).yzw;
    r0.w = asuint((asfloat(0u - asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww)))).w;
    r0.y = (r0.wwww & r0.zzzz).y;
    r0.w = (asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).wwww) + (4294967293u).xxxx).w;
    r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? (0.0f).xxxx : asfloat(r0.wwww))).z;
    r0.xyz = (r0.xyzx & r1.yzwy).xyz;
    r0.w = asuint(((0.0f).xxxx)).w;
    r0.xy = asuint((asfloat(asuint(asfloat(r0.ywyy)) | asuint(asfloat(r0.xzxx))))).xy;
    r0.x = asuint((asfloat(asuint(asfloat(r0.yyyy)) | asuint(asfloat(r0.xxxx))))).x;
    r0.y = (r0.xxxx >> ((16u).xxxx & 31u)).y;
    r0.y = asuint((asfloat(asuint(asfloat(r0.yyyy)) ^ asuint(asfloat(r0.xxxx))))).y;
    uint4 fxo_shader_fxo_mul_left_11458 = asuint(asfloat(r0.yyyy));
    uint4 fxo_shader_fxo_mul_right_11458 = asuint((-2.217365e-35f).xxxx);
    uint4 fxo_shader_fxo_mul_partial_low_11458 = (fxo_shader_fxo_mul_left_11458 & 0xffffu) * (fxo_shader_fxo_mul_right_11458 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_11458 = (fxo_shader_fxo_mul_left_11458 >> 16) * (fxo_shader_fxo_mul_right_11458 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_11458 = (fxo_shader_fxo_mul_left_11458 & 0xffffu) * (fxo_shader_fxo_mul_right_11458 >> 16);
    uint4 fxo_shader_fxo_mul_carry_11458 = (fxo_shader_fxo_mul_partial_low_11458 >> 16) + (fxo_shader_fxo_mul_partial_high_left_11458 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_11458 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_11458 = (fxo_shader_fxo_mul_partial_low_11458 & 0xffffu) | (fxo_shader_fxo_mul_carry_11458 << 16);
    uint4 fxo_shader_fxo_mul_high_11458 = (fxo_shader_fxo_mul_left_11458 >> 16) * (fxo_shader_fxo_mul_right_11458 >> 16) + (fxo_shader_fxo_mul_partial_high_left_11458 >> 16) + (fxo_shader_fxo_mul_partial_high_right_11458 >> 16) + (fxo_shader_fxo_mul_carry_11458 >> 16);
    fxo_shader_fxo_mul_high_11458 -= ((asint(fxo_shader_fxo_mul_left_11458) < 0) ? fxo_shader_fxo_mul_right_11458 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_11458) < 0) ? fxo_shader_fxo_mul_left_11458 : (0u).xxxx);
    r0.y = (fxo_shader_fxo_mul_low_11458).y;
    r0.z = (r0.yyyy >> ((13u).xxxx & 31u)).z;
    r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint(asfloat(r0.yyyy))))).y;
    uint4 fxo_shader_fxo_mul_left_12708 = asuint(asfloat(r0.yyyy));
    uint4 fxo_shader_fxo_mul_right_12708 = asuint((-89.34025f).xxxx);
    uint4 fxo_shader_fxo_mul_partial_low_12708 = (fxo_shader_fxo_mul_left_12708 & 0xffffu) * (fxo_shader_fxo_mul_right_12708 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_left_12708 = (fxo_shader_fxo_mul_left_12708 >> 16) * (fxo_shader_fxo_mul_right_12708 & 0xffffu);
    uint4 fxo_shader_fxo_mul_partial_high_right_12708 = (fxo_shader_fxo_mul_left_12708 & 0xffffu) * (fxo_shader_fxo_mul_right_12708 >> 16);
    uint4 fxo_shader_fxo_mul_carry_12708 = (fxo_shader_fxo_mul_partial_low_12708 >> 16) + (fxo_shader_fxo_mul_partial_high_left_12708 & 0xffffu) + (fxo_shader_fxo_mul_partial_high_right_12708 & 0xffffu);
    uint4 fxo_shader_fxo_mul_low_12708 = (fxo_shader_fxo_mul_partial_low_12708 & 0xffffu) | (fxo_shader_fxo_mul_carry_12708 << 16);
    uint4 fxo_shader_fxo_mul_high_12708 = (fxo_shader_fxo_mul_left_12708 >> 16) * (fxo_shader_fxo_mul_right_12708 >> 16) + (fxo_shader_fxo_mul_partial_high_left_12708 >> 16) + (fxo_shader_fxo_mul_partial_high_right_12708 >> 16) + (fxo_shader_fxo_mul_carry_12708 >> 16);
    fxo_shader_fxo_mul_high_12708 -= ((asint(fxo_shader_fxo_mul_left_12708) < 0) ? fxo_shader_fxo_mul_right_12708 : (0u).xxxx) + ((asint(fxo_shader_fxo_mul_right_12708) < 0) ? fxo_shader_fxo_mul_left_12708 : (0u).xxxx);
    r0.y = (fxo_shader_fxo_mul_low_12708).y;
    r0.z = (r0.yyyy >> ((16u).xxxx & 31u)).z;
    r0.y = asuint((asfloat(asuint(asfloat(r0.zzzz)) ^ asuint(asfloat(r0.yyyy))))).y;
    r0.y = (r0.yyyy & (4095u).xxxx).y;
    r3.y = asuint(((0.0f).xxxx)).y;
    r0.zw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).zw;
    r1.y = asuint(((0.0f).xxxx)).y;
    while (true) {
        r1.z = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint((asfloat(64u)).xxxx)) ? 0xffffffffu : 0u))).z;
        r1.y = asuint(((0.0f).xxxx)).y;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            break;
        }
        r1.z = (r0.wwww + r0.yyyy).z;
        r1.z = (r1.zzzz & (4095u).xxxx).z;
        r1.w = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).w;
        r3.z = asuint((asfloat((asint(asfloat(r0.xxxx)) == asint(asfloat(r1.wwww))) ? 0xffffffffu : 0u))).z;
        if (asuint((asfloat(r3.zzzz)).x) != 0u) {
            r0.z = asuint((asfloat(uint4(g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u], g_drawHashesHashMap[asuint(asfloat(r1.zzzz)).x].words[(asuint((asfloat(4u)).xxxx).x >> 2u) + 0u])))).z;
            r1.y = asuint(((asfloat(4294967295u)).xxxx)).y;
            break;
        }
        r1.z = asuint((asfloat((asint(asfloat(r1.wwww)) == asint((asfloat(4294967295u)).xxxx)) ? 0xffffffffu : 0u))).z;
        if (asuint((asfloat(r1.zzzz)).x) != 0u) {
            r0.z = asuint(((0.0f).xxxx)).z;
            r1.y = asuint(((0.0f).xxxx)).y;
            break;
        }
        r3.x = (r0.wwww + (1u).xxxx).x;
        r0.zw = asuint((asfloat(r3.yyyx))).zw;
        r1.y = asuint((asfloat(r3.zzzz))).y;
    }
    r0.x = asuint((asuint(asfloat(r1.yyyy)) != 0u ? asfloat(r0.zzzz) : (-6.2598534e+18f).xxxx)).x;
    r0.y = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asfloat(r0.xxxx)).x]).xxxx.xxxx)).y;
    r0.z = (r5.yyyy + (63u).xxxx).z;
    r0.z = (r0.zzzz >> ((6u).xxxx & 31u)).z;
    r1.yzw = (r4.wwxy + r5.xxzw).yzw;
    r0.x = asuint((asfloat((asuint((asfloat(1u)).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(30u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(30u)).xxxx), 32u) != 0u))) << (asuint((asfloat(2u)).xxxx) & 31u))) | ((asuint(asfloat(r0.xxxx)) << (asuint((asfloat(2u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(30u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(30u)).xxxx), 32u) != 0u))) << (asuint((asfloat(2u)).xxxx) & 31u)))))).x;
    r6.w = asuint(((0.0f).xxxx)).w;
    r0.w = asuint(((0.0f).xxxx)).w;
    while (true) {
        r3.x = asuint((asfloat((asuint(asfloat(r0.wwww)) >= asuint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r3.xxxx)).x) != 0u) {
            break;
        }
        r3.x = asuint((asfloat((asuint(asfloat(uint4(groupThreadID, 0u)).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((asfloat(26u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(26u)).xxxx), 32u) != 0u))) << (asuint((asfloat(6u)).xxxx) & 31u))) | ((asuint(asfloat(r0.wwww)) << (asuint((asfloat(6u)).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((asfloat(26u)).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((asfloat(26u)).xxxx), 32u) != 0u))) << (asuint((asfloat(6u)).xxxx) & 31u)))))).x;
        r3.y = asuint((asfloat((asuint(asfloat(r3.xxxx)) >= asuint(asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).y;
        if (asuint((asfloat(r3.yyyy)).x) != 0u) {
            return;
        }
        r3.x = (r1.yyyy + r3.xxxx).x;
        r3.xy = asuint((asfloat(uint4(g_meshlets[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_meshlets[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u], g_meshlets[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u], g_meshlets[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u])))).xy;
        r2.x = (r3.xxxx * (24u).xxxx + r1.zzzz).x;
        r3.x = (r3.xxxx << ((2u).xxxx & 31u)).x;
        r2.y = (r1.wwww + r3.xxxx).y;
        r3.x = (r4.zzzz + r3.yyyy).x;
        r2.z = (r1.xxxx + r3.xxxx).z;
        uint fxo_shader_fxo_atomic_previous_18215;
        InterlockedAdd(g_indirectDrawArgs[asuint(asfloat(r0.xxxx)).x], asuint((asfloat(1u)).xxxx).x, fxo_shader_fxo_atomic_previous_18215);
        r3.x = (fxo_shader_fxo_atomic_previous_18215.xxxx).x;
        r3.x = (r0.yyyy + r3.xxxx).x;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 0u] = asuint(asfloat(r2.xyzw)).x;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 1u] = asuint(asfloat(r2.xyzw)).y;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 2u] = asuint(asfloat(r2.xyzw)).z;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((0.0f).xxxx).x >> 2u) + 3u] = asuint(asfloat(r2.xyzw)).w;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 0u] = asuint(asfloat(r6.xyzw)).x;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 1u] = asuint(asfloat(r6.xyzw)).y;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 2u] = asuint(asfloat(r6.xyzw)).z;
        g_visibleMeshletsUAV[asuint(asfloat(r3.xxxx)).x].words[(asuint((asfloat(16u)).xxxx).x >> 2u) + 3u] = asuint(asfloat(r6.xyzw)).w;
        r0.w = (r0.wwww + (1u).xxxx).w;
    }
    return;
}

[numthreads(256, 1, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    r0.x = (asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) << ((2u).xxxx & 31u)).x;
    r0.y = asuint((asfloat(g_hashCountsAndOffsetsUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x]).xxxx.xxxx)).y;
    fxo_shared_6_0[0u].words[((dispatchThreadID.x << (2u & 31u)) >> 2u) + 0u] = asuint(asfloat(r0.yyyy)).x;
    GroupMemoryBarrierWithGroupSync();
    r0.yz = asuint((float4(0.0f, 0.0f, asfloat(1u), 0.0f))).yz;
    while (true) {
        r0.w = asuint((asfloat((asuint(asfloat(r0.zzzz)) >= asuint((asfloat(256u)).xxxx)) ? 0xffffffffu : 0u))).w;
        if (asuint((asfloat(r0.wwww)).x) != 0u) {
            break;
        }
        r0.w = (asuint((-asfloat(r0.yyyy))) + (1u).xxxx).w;
        r1.x = asuint((asfloat((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) < asuint(asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r1.xxxx)).x) != 0u) {
            r1.x = asuint((asfloat(uint4(fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u])))).x;
        }
        else {
            r1.y = asuint((asfloat(uint4(fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u])))).y;
            r1.z = (asuint((-asfloat(r0.zzzz))) + asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx)).z;
            r1.z = (r1.zzzz << ((2u).xxxx & 31u)).z;
            r1.z = asuint((asfloat(uint4(fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u], fxo_shared_6_0[asuint(asfloat(r0.yyyy)).x].words[(asuint(asfloat(r1.zzzz)).x >> 2) + 0u])))).z;
            r1.x = (r1.zzzz + r1.yyyy).x;
        }
        fxo_shared_6_0[asuint(asfloat(r0.wwww)).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u] = asuint(asfloat(r1.xxxx)).x;
        GroupMemoryBarrierWithGroupSync();
        r0.z = (r0.zzzz << ((1u).xxxx & 31u)).z;
        r0.yz = asuint((asfloat(r0.wwzw))).yz;
    }
    r0.x = (r0.xxxx + (4294967292u).xxxx).x;
    r0.x = asuint((asfloat(uint4(fxo_shared_6_0[asuint((0.0f).xxxx).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint((0.0f).xxxx).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint((0.0f).xxxx).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u], fxo_shared_6_0[asuint((0.0f).xxxx).x].words[(asuint(asfloat(r0.xxxx)).x >> 2) + 0u])))).x;
    r0.x = asuint((asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx) != 0u ? asfloat(r0.xxxx) : (0.0f).xxxx)).x;
    g_hashCountsAndOffsetsUAV[asuint(asfloat(uint4(dispatchThreadID, 0u)).xxxx).x] = asuint(asfloat(r0.xxxx)).x;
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

