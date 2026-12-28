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
RWBuffer<uint> g_indirectArgsMeshlets;
RWBuffer<uint> g_indirectArgsSubMeshes;
RWStructuredBuffer<uint> g_hashCountsAndOffsetsUAV;
RWStructuredBuffer<uint> g_countersUAV;

groupshared uint fxo_shared_0_1[1];

groupshared uint fxo_shared_1_1[1];

[numthreads(256, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool PerFrameClear)
{
    uint3 value;

    if (!PerFrameClear)
    {
        value = dispatchThreadID.x * 4u + uint3(1u, 2u, 3u);
    }
    else if (dispatchThreadID.x < g_currentTaskCount)
    {
        g_indirectArgsSubMeshes[dispatchThreadID.x * 3u] = 0u;

        uint2 value1 = 3u * dispatchThreadID.x + uint2(1u, 2u);

        g_indirectArgsSubMeshes[value1.x] = 1u;
        g_indirectArgsSubMeshes[value1.y] = 1u;
        g_countersUAV[dispatchThreadID.x] = 0u;
    }

    if (!PerFrameClear)
    {
        g_hashCountsAndOffsetsUAV[dispatchThreadID.x] = 0u;
        g_indirectDrawArgs[dispatchThreadID.x << 2u] = 192u;
        g_indirectDrawArgs[value.x] = 0u;
        g_indirectDrawArgs[value.y] = 0u;
        g_indirectDrawArgs[value.z] = 0u;

        if (dispatchThreadID.x == 0u)
        {
            g_indirectArgsMeshlets[0u] = 0u;
            g_indirectArgsMeshlets[1u] = 1u;
            g_indirectArgsMeshlets[2u] = 1u;
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    uint countersSRV = g_countersSRV[g_currentTask];

    if (dispatchThreadID.x < countersSRV)
    {
        if (dispatchThreadID.x == 0u)
        {
            g_indirectArgsMeshlets[0u] = countersSRV;
        }

        bool condition1 = g_currentTask < 7u;
        bool2 condition = g_currentTechnique < uint2(1u, 2u);
        uint value = g_subMeshCount * g_currentTask + dispatchThreadID.x;
        uint visibleSubMeshesSRV = g_visibleSubMeshesSRV[condition1 ? value : g_subMeshCount * 7u
            + ((g_currentTask << 8u) + 0xfffff900u + min(dispatchThreadID.x, 255u))];
        uint value1 = visibleSubMeshesSRV & 15u;
        uint value2 = visibleSubMeshesSRV >> 4u & 255u;
        uint value3 = visibleSubMeshesSRV >> 12u;
        uint words = g_instanceParams[value3].words[32];
        bool condition2 = value1 == 0u;
        bool4 condition3 = value1 == uint4(1u, 2u, 3u, 4u);
        uint4 value4 = condition3
            ? uint4(g_meshParams[words].words[11], g_meshParams[words].words[18], g_meshParams[words].words[25],
            g_meshParams[words].words[32]) : 0u;
        uint4 value5 = condition3
            ? uint4(g_meshParams[words].words[17], g_meshParams[words].words[24], g_meshParams[words].words[31],
            g_meshParams[words].words[38]) : 0u;
        uint value6 = value2 + ((condition2 ? g_meshParams[words].words[4] : 0u) | value4.x | value4.y | value4.z
            | value4.w) / 24u;
        uint value7 = g_subMeshes[value6].words[5]
            + (((condition2 ? g_meshParams[words].words[10] : 0u) | value5.x | value5.y | value5.z | value5.w)
            + g_instanceParams[value3].words[33]);
        int value8 = condition.y ? -int(g_currentTechnique) : 0;
        uint value9 = g_currentTechnique + 0xfffffffdu;
        uint value10 = 0u | (condition.y ? 0u : value9) & g_materialManifest[value7].words[2]
            | (uint(value8) & g_materialManifest[value7].words[1]
            | (condition.x ? g_materialManifest[value7].words[0] : 0u));
        uint value11 = (value10 >> 16u ^ value10) * 0x85ebca6bu;
        uint value12 = (value11 >> 13u ^ value11) * 0xc2b2ae35u;
        uint value13 = (value12 >> 16u ^ value12) & 4095u;
        uint index = 0u;
        int value16;
        uint value15;

        [loop]
        while (true)
        {
            if (index >= 64u)
            {
                value15 = 0u;
                value16 = 0;
                break;
            }

            uint value14 = index + value13 & 4095u;
            uint words1 = g_drawHashesHashMap[value14].words[0];

            if (value10 == words1)
            {
                value15 = g_drawHashesHashMap[value14].words[1];
                value16 = -1;
                break;
            }

            if (words1 == 0xffffffffu)
            {
                value15 = 0u;
                value16 = 0;
                break;
            }

            index += 1u;
        }

        InterlockedAdd(g_hashCountsAndOffsetsUAV[value16 != 0 ? value15 : 0xdeadbeefu], g_subMeshes[value6].words[1]);
    }
}

[numthreads(37, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_currentTaskCount)
    {
        g_indirectArgsSubMeshes[dispatchThreadID.x * 3u] = g_countersSRV[dispatchThreadID.x] + 63u >> 6u;

        uint2 value = dispatchThreadID.x * 3u + uint2(1u, 2u);

        g_indirectArgsSubMeshes[value.x] = 1u;
        g_indirectArgsSubMeshes[value.y] = 1u;
    }
}

static const int fxo_table3_0[7] = {
    0, 1, 1, 1, 2, 2, 0
};

[numthreads(64, 1, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupID : SV_GroupID, uint groupIndex
    : SV_GroupIndex)
{
    if (groupIndex == 0u)
    {
        fxo_shared_0_1[0u] = 0u;
    }

    GroupMemoryBarrierWithGroupSync();

    bool condition = dispatchThreadID.x < g_instanceCount;
    int value11;
    uint value14, value12, value15;

    if (condition)
    {
        uint words = g_instanceParams[dispatchThreadID.x].words[0];
        uint words1 = g_instanceParams[dispatchThreadID.x].words[1];
        uint words2 = g_instanceParams[dispatchThreadID.x].words[2];
        uint words3 = g_instanceParams[dispatchThreadID.x].words[4];
        uint words4 = g_instanceParams[dispatchThreadID.x].words[5];
        uint words5 = g_instanceParams[dispatchThreadID.x].words[6];
        uint words6 = g_instanceParams[dispatchThreadID.x].words[8];
        uint words7 = g_instanceParams[dispatchThreadID.x].words[9];
        uint words8 = g_instanceParams[dispatchThreadID.x].words[10];
        uint words9 = g_instanceParams[dispatchThreadID.x].words[32];
        uint words10 = g_meshParams[words9].words[0];
        uint words11 = g_meshParams[words9].words[1];
        uint words12 = g_meshParams[words9].words[2];
        uint words13 = g_meshParams[words9].words[3];
        uint words14 = g_meshParams[words9].words[39];
        float dotProduct = dot(float4(asfloat(words10), asfloat(words11), asfloat(words12), 1.0),
            float4(asfloat(words), asfloat(words3), asfloat(words6),
            asfloat(g_instanceParams[dispatchThreadID.x].words[12])));
        float dotProduct1 = dot(float4(asfloat(words10), asfloat(words11), asfloat(words12), 1.0),
            float4(asfloat(words1), asfloat(words4), asfloat(words7),
            asfloat(g_instanceParams[dispatchThreadID.x].words[13])));
        float dotProduct2 = dot(float4(asfloat(words10), asfloat(words11), asfloat(words12), 1.0),
            float4(asfloat(words2), asfloat(words5), asfloat(words8),
            asfloat(g_instanceParams[dispatchThreadID.x].words[14])));
        float value = max(length(float3(asfloat(words6), asfloat(words7), asfloat(words8))),
            max(length(float3(asfloat(words3), asfloat(words4), asfloat(words5))),
            length(float3(asfloat(words), asfloat(words1), asfloat(words2)))));
        float product = value * asfloat(words13);

        if (groupID.y < 7u)
        {
            uint value1 = g_instanceParams[dispatchThreadID.x].words[37] & uint(1 << fxo_table3_0[groupID.y]);
            uint value2 = 3u < groupID.y ? 0u : groupID.y * 6u;
            float product1 = asfloat(words13) * value;
            float sum = product1 + dot(float4(dotProduct, dotProduct1, dotProduct2, 1.0),
                float4(asfloat(g_cullingParams[value2].words[0]), asfloat(g_cullingParams[value2].words[1]),
                asfloat(g_cullingParams[value2].words[2]), asfloat(g_cullingParams[value2].words[3])));
            uint value3 = value2 + 1u;
            float sum1 = product1 + dot(float4(dotProduct, dotProduct1, dotProduct2, 1.0),
                float4(asfloat(g_cullingParams[value3].words[0]), asfloat(g_cullingParams[value3].words[1]),
                asfloat(g_cullingParams[value3].words[2]), asfloat(g_cullingParams[value3].words[3])));
            uint4 value4 = value2 + uint4(2u, 3u, 4u, 5u);
            bool condition1 = product1
                + dot(float4(dotProduct, dotProduct1, dotProduct2, 1.0),
                float4(asfloat(g_cullingParams[value4.x].words[0]), asfloat(g_cullingParams[value4.x].words[1]),
                asfloat(g_cullingParams[value4.x].words[2]), asfloat(g_cullingParams[value4.x].words[3]))) < 0.0
                || sum1 < 0.0 || sum < 0.0;
            float dotProduct3 = dot(float4(dotProduct, dotProduct1, dotProduct2, 1.0),
                float4(asfloat(g_cullingParams[value4.y].words[0]), asfloat(g_cullingParams[value4.y].words[1]),
                asfloat(g_cullingParams[value4.y].words[2]), asfloat(g_cullingParams[value4.y].words[3])));
            bool condition2 = product1
                + dot(float4(dotProduct, dotProduct1, dotProduct2, 1.0),
                float4(asfloat(g_cullingParams[value4.z].words[0]), asfloat(g_cullingParams[value4.z].words[1]),
                asfloat(g_cullingParams[value4.z].words[2]), asfloat(g_cullingParams[value4.z].words[3]))) < 0.0
                || product1 + dotProduct3 < 0.0 || condition1;
            float sum2 = product1 + dot(float4(dotProduct, dotProduct1, dotProduct2, 1.0),
                float4(asfloat(g_cullingParams[value4.w].words[0]), asfloat(g_cullingParams[value4.w].words[1]),
                asfloat(g_cullingParams[value4.w].words[2]), asfloat(g_cullingParams[value4.w].words[3])));
            bool2 condition3 = g_instanceParams[dispatchThreadID.x].words[36] == uint2(1u, 2u);
            int value5 = (groupID.y != 0u ? 1 : condition3.x ? 0 : 1) * (sum2 < 0.0 || condition2 ? 0 : 1);
            int3 value6 = groupID.y == uint3(6u, 5u, 4u) ? (condition3.xxy ? 1 : 0) : 1;
            bool condition4 = groupID.y >= 1u && 3u >= groupID.y;
            uint value7 = words14 + 0xffffffffu;
            uint value8 = min(value7, groupID.y + 0xffffffffu);
            float transformed = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_jitteredViewProjMat).w;
            float product2 = product * product;
            float product3 = transformed * transformed;

            value11 = value6.z * (value6.y * (value5 * value6.x)) != 0 && value1 != 0u ? 1 : 0;
            value12 = condition4 ? value8
                : min(value7, uint(dot(product3 * g_lodThresholds >= product2 ? 1.0 : 0.0,
                float4(1.0, 1.0, 1.0, 1.0))));
        }
        else
        {
            uint value9 = (groupID.y << 1u) + 10u;
            uint value10 = value9 + 1u;
            float sum3 = dotProduct - min(asfloat(g_cullingParams[value10].words[0]),
                max(asfloat(g_cullingParams[value9].words[0]), dotProduct));
            float sum4 = dotProduct1
                - min(asfloat(g_cullingParams[value10].words[1]),
                max(asfloat(g_cullingParams[value9].words[1]), dotProduct1));
            float sum5 = dotProduct2
                - min(asfloat(g_cullingParams[value10].words[2]),
                max(asfloat(g_cullingParams[value9].words[2]), dotProduct2));
            float sum6 = dotProduct - g_cameraPos.x;
            float sum7 = dotProduct1 - g_cameraPos.y;
            float sum8 = dotProduct2 - g_cameraPos.z;

            value11 = product * product >= dot(float3(sum3, sum4, sum5), float3(sum3, sum4, sum5)) ? 1 : 0;
            value12 = min(words14 + 0xffffffffu,
                uint(dot(dot(float3(sum6, sum7, sum8), float3(sum6, sum7, sum8)) >= g_lodDistancesSquared ? 1.0 : 0.0,
                float4(1.0, 1.0, 1.0, 1.0))));
        }

        if (value11 != 0)
        {
            uint4 value13 = value12 == uint4(0u, 1u, 2u, 3u)
                ? uint4(g_meshParams[words9].words[5], g_meshParams[words9].words[12], g_meshParams[words9].words[19],
                g_meshParams[words9].words[26]) : 0u;

            value14 = value13.x | value13.y | value13.z | value13.w
                | (value12 == 4u ? g_meshParams[words9].words[33] : 0u);

            uint previous;

            InterlockedAdd(fxo_shared_0_1[0u], value14, previous);
            value15 = previous;
        }
        else
        {
            value14 = 0u;
            value15 = 0u;
        }
    }
    else
    {
        value14 = 0u;
        value11 = 0;
        value12 = 0u;
        value15 = 0u;
    }

    GroupMemoryBarrierWithGroupSync();

    uint fxo_shared_0_1Value = fxo_shared_0_1[0u];

    if (groupIndex == 0u && 0u < fxo_shared_0_1Value)
    {
        uint previous1;

        InterlockedAdd(g_countersUAV[groupID.y], fxo_shared_0_1Value, previous1);
        fxo_shared_1_1[0u] = previous1;
    }

    GroupMemoryBarrierWithGroupSync();

    if (0u < value14 && value11 == 1 && condition)
    {
        uint fxo_shared_1_1Value = fxo_shared_1_1[0u];
        uint value16 = value15 + fxo_shared_1_1Value;
        bool condition5 = groupID.y < 7u;
        uint value17 = g_subMeshCount * groupID.y + value16;
        uint value18 = condition5 ? value17 : g_subMeshCount * 7u
            + (min(value16, 255u) + ((groupID.y << 8u) + 0xfffff900u));

        [loop]
        for (uint index = 0u; index < value14; index++)
        {
            g_visibleSubMeshesUAV[index + value18] = (value12 & 15u)
                | (((dispatchThreadID.x << 12) | ((((index & 255u) << 4) | 0u) & 4095u)) & 0xfffffff0u);
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry4(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    bool condition1 = g_currentTask < 7u;
    bool2 condition = g_currentTechnique < uint2(1u, 2u);
    uint value = g_subMeshCount * g_currentTask + groupID.x;
    uint visibleSubMeshesSRV = g_visibleSubMeshesSRV[condition1 ? value : g_subMeshCount * 7u
        + ((g_currentTask << 8u) + 0xfffff900u + min(groupID.x, 255u))];
    uint value1 = visibleSubMeshesSRV & 15u;
    uint value2 = visibleSubMeshesSRV >> 4u & 255u;
    uint value3 = visibleSubMeshesSRV >> 12u;
    uint words = g_instanceParams[value3].words[32];
    uint words1 = g_instanceParams[value3].words[34];
    uint words2 = g_instanceParams[value3].words[35];
    bool condition2 = value1 == 0u;
    bool4 condition3 = value1 == uint4(1u, 2u, 3u, 4u);
    uint4 value4 = condition3
        ? uint4(g_meshParams[words].words[13], g_meshParams[words].words[20], g_meshParams[words].words[27],
        g_meshParams[words].words[32]) : 0u;
    uint4 value5 = condition3
        ? uint4(g_meshParams[words].words[14], g_meshParams[words].words[21], g_meshParams[words].words[28],
        g_meshParams[words].words[38]) : 0u;
    uint4 value6 = condition3
        ? uint4(g_meshParams[words].words[15], g_meshParams[words].words[22], g_meshParams[words].words[29],
        g_meshParams[words].words[34]) : 0u;
    uint4 value7 = condition3
        ? uint4(g_meshParams[words].words[16], g_meshParams[words].words[23], g_meshParams[words].words[30],
        g_meshParams[words].words[35]) : 0u;
    uint4 value8 = condition3
        ? uint4(g_meshParams[words].words[11], g_meshParams[words].words[18], g_meshParams[words].words[25],
        g_meshParams[words].words[36]) : 0u;
    uint4 value9 = condition3
        ? uint4(g_meshParams[words].words[17], g_meshParams[words].words[24], g_meshParams[words].words[31],
        g_meshParams[words].words[37]) : 0u;
    uint value10 = (condition2 ? g_meshParams[words].words[8] : 0u) | value6.x | value6.y | value6.z | value8.w;
    uint value11 = value2 + ((condition2 ? g_meshParams[words].words[4] : 0u) | value8.x | value8.y | value8.z
        | value4.w) / 24u;
    uint words3 = g_subMeshes[value11].words[1];
    uint words4 = g_subMeshes[value11].words[4];
    uint value12 = g_subMeshes[value11].words[5]
        + ((condition2 ? g_meshParams[words].words[10] : 0u) | value9.x | value9.y | value9.z | value5.w);
    uint value13 = g_meshParams[words].words[40] + value12;
    uint value14 = value12 + g_instanceParams[value3].words[33];
    uint value15 = (words1 != 0u ? 1u : 0u) * (value12 + words1);
    uint value16 = (words2 != 0u ? 1u : 0u) * (value12 + words2);
    int value17 = condition.y ? -int(g_currentTechnique) : 0;
    uint value18 = g_currentTechnique + 0xfffffffdu;
    uint value19 = 0u | (condition.y ? 0u : value18) & g_materialManifest[value14].words[2]
        | (uint(value17) & g_materialManifest[value14].words[1]
        | (condition.x ? g_materialManifest[value14].words[0] : 0u));
    uint value20 = (value19 >> 16u ^ value19) * 0x85ebca6bu;
    uint value21 = (value20 >> 13u ^ value20) * 0xc2b2ae35u;
    uint value22 = (value21 >> 16u ^ value21) & 4095u;
    uint index = 0u;
    int value25;
    uint value24;

    [loop]
    while (true)
    {
        if (index >= 64u)
        {
            value24 = 0u;
            value25 = 0;
            break;
        }

        uint value23 = index + value22 & 4095u;
        uint words5 = g_drawHashesHashMap[value23].words[0];

        if (value19 == words5)
        {
            value24 = g_drawHashesHashMap[value23].words[1];
            value25 = -1;
            break;
        }

        if (words5 == 0xffffffffu)
        {
            value24 = 0u;
            value25 = 0;
            break;
        }

        index += 1u;
    }

    uint value26 = value25 != 0 ? value24 : 0xdeadbeefu;
    uint hashCountsAndOffsetsSRV = g_hashCountsAndOffsetsSRV[value26];
    uint value27 = words3 + 63u >> 6u;
    uint value28 = ((condition2 ? g_meshParams[words].words[9] : 0u) | value7.x | value7.y | value7.z | value9.w)
        + g_subMeshes[value11].words[0];
    uint value29 = ((condition2 ? g_meshParams[words].words[6] : 0u) | value4.x | value4.y | value4.z | value6.w)
        + g_subMeshes[value11].words[2];
    uint value30 = ((condition2 ? g_meshParams[words].words[7] : 0u) | value5.x | value5.y | value5.z | value7.w)
        + g_subMeshes[value11].words[3];
    uint value31 = (value26 << 2) | 1u;

    [loop]
    for (uint index1 = 0u; index1 < value27; index1++)
    {
        uint value32 = (index1 << 6) | (groupThreadID.x & 63u);

        if (value32 >= words3)
        {
            break;
        }

        uint value33 = value28 + value32;
        uint words6 = g_meshlets[value33].words[0];
        uint previous;

        InterlockedAdd(g_indirectDrawArgs[value31], 1u, previous);

        uint value34 = hashCountsAndOffsetsSRV + previous;

        g_visibleMeshletsUAV[value34].words[0] = words6 * 24u + value29;
        g_visibleMeshletsUAV[value34].words[1] = value30 + (words6 << 2u);
        g_visibleMeshletsUAV[value34].words[2] = words4 + (value10 + g_meshlets[value33].words[1]);
        g_visibleMeshletsUAV[value34].words[3] = value3;
        g_visibleMeshletsUAV[value34].words[4] = value13;
        g_visibleMeshletsUAV[value34].words[5] = value15;
        g_visibleMeshletsUAV[value34].words[6] = value16;
        g_visibleMeshletsUAV[value34].words[7] = 0u;
    }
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

