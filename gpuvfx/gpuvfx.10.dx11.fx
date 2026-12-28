// Decompiled by fxopack.

/* DXBC shader #6 could not be decompiled: Shader #6: opcode 176 at token 189: invalid component mask */

struct fxo_shared_7_0_element { uint words[1]; };
groupshared fxo_shared_7_0_element fxo_shared_7_0[128];
struct FogParams
{
    float4 m_densityHeightFalloffDistance;
    float4 m_colorEdgeFog;
    float4 m_scatterColorSunExp;
    float4 m_outerBB;
    float4 m_innerBB;
    float4 m_scatterStartEnabled;
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
bool g_gpuVfxAccessPong;
float4 g_frustumPlanesMain[6];
float2 g_FSQuadTCAdjust;
uint g_myVfxID;
float g_timeMult;
float g_emitterLifetimeNormalized;
float4 g_nearFarPlane;
float4x4 g_worldMatrix;
float4x4 g_invWorldMatrix;
float2 g_minMaxLifetime;
float g_lodFactor;
uint g_maxParticleCount;
float g_modelRadius;
bool g_useParticlesContours;
bool g_clearGlobalCounters;
uint gs_vfxCountersShared[128];

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_useDebugParticlesCount = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
struct fxo_structured_element_64 { uint words[16]; };
StructuredBuffer<fxo_structured_element_64> g_gpuVfxParticlesSRV;
Buffer<uint4> g_gpuVfxPerVfxCountersSRV;
Buffer<uint4> g_particlesIndirectionPerVfxSRV;
Texture2D g_timelines;
Texture2D g_depthTex;
Texture2D g_normalMapBuffer;
Buffer g_gpuVfxMeshInstancingBuffer;
Buffer<uint4> g_gpuVfxGlobalCountersSRV;
Buffer<uint4> g_gpuVfxParticlesIndirectionSRV;
Buffer g_particlesIndirectionCulledPerVfxSRV;
RWBuffer<uint> g_gpuVfxGlobalCountersUAV;
RWBuffer<uint> g_gpuVfxDeadIndirectionUAV;
RWStructuredBuffer<fxo_structured_element_64> g_gpuVfxParticlesUAV;
RWBuffer g_gpuVfxParticlesIndirectionUAV;
RWBuffer<uint> g_indirectionCommandDrawMeshUAV;
RWBuffer g_meshTransformInstancesUAV;
RWBuffer<uint> g_aliveParticleCountPerVfxUAV;
RWBuffer<uint> g_perVfxCountersUAV;
RWBuffer<uint> g_particlesIndirectionPerVfxUAV;
RWBuffer<uint> g_indirectionCommandManageGlobalUAV;
RWBuffer<uint> g_indirectionCommandManageParticlesPerVfxUAV;
RWBuffer<uint> g_indirectionCommandSolveUAV;
RWBuffer<uint> g_indirectionCommandDrawUAV;

struct fxo_shared_0_1x128_element { uint words[1]; };
groupshared fxo_shared_0_1x128_element fxo_shared_0_1x128[128];

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupThreadID : SV_GroupThreadID)
{
    [loop]
    for (uint index = groupThreadID.x; index < 128u; index += 64u)
    {
        fxo_shared_0_1x128[index].words[0] = g_indirectionCommandDrawUAV[index * 4u + 1u].x;
    }

    GroupMemoryBarrierWithGroupSync();

    if (dispatchThreadID.x < 128u)
    {
        uint index1 = 0u;

        [loop]
        for (uint index2 = 0u; index2 < dispatchThreadID.x; index2++)
        {
            uint fxo_shared_0_1x128Value = fxo_shared_0_1x128[index2].words[0];

            index1 += fxo_shared_0_1x128Value;
        }

        g_perVfxCountersUAV[dispatchThreadID.x + 128u] = index1;
    }
}

[numthreads(64, 1, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_gpuVfxGlobalCountersUAV[0u].x)
    {
        uint4 gpuVfxParticlesIndirectionSRVSample = g_gpuVfxParticlesIndirectionSRV.Load(int(g_gpuVfxAccessPong
            ? dispatchThreadID.x + 0x3e800u : dispatchThreadID.x));
        uint words = g_gpuVfxParticlesSRV[gpuVfxParticlesIndirectionSRVSample.x].words[3];
        uint perVfxCountersUAVValue = g_perVfxCountersUAV[(words & 127u) | 128u].x;
        uint previous;

        InterlockedAdd(g_perVfxCountersUAV[words & 127u], 1u, previous);
        g_particlesIndirectionPerVfxUAV[perVfxCountersUAVValue + previous] = gpuVfxParticlesIndirectionSRVSample.x;
    }
}

[numthreads(64, 1, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID)).x)
    {
        uint4 particlesIndirectionPerVfxSRVSample = g_particlesIndirectionPerVfxSRV.Load(int(g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID + 128u)).x + dispatchThreadID.x));
        uint gpuVfxParticlesUAVValue = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8];
        uint gpuVfxParticlesUAVValue1 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9];
        uint value = gpuVfxParticlesUAVValue & 65535u;
        uint value1 = gpuVfxParticlesUAVValue1 & 65535u;

        g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = 0u;
        g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(f16tof32(gpuVfxParticlesUAVValue >> 16u)) * 0x10000u + f32tof16(f16tof32(value));
        g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(f16tof32(gpuVfxParticlesUAVValue1 >> 16u)) * 0x10000u + f32tof16(f16tof32(value1));
    }
}

[numthreads(64, 1, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    g_gpuVfxDeadIndirectionUAV[dispatchThreadID.x] = dispatchThreadID.x != 0u ? dispatchThreadID.x + 0xffffffffu
        : 0x3e800u;
}

[numthreads(64, 1, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool UseDebugParticlesCount)
{
    if (dispatchThreadID.x == 0u)
    {
        uint value;

        if (!g_clearGlobalCounters)
        {
            uint gpuVfxGlobalCountersUAVValue = g_gpuVfxGlobalCountersUAV[0u].x;

            value = gpuVfxGlobalCountersUAVValue;
        }
        else
        {
            value = 0u;
        }

        g_gpuVfxGlobalCountersUAV[1u] = value;
        g_gpuVfxGlobalCountersUAV[0u] = 0u;
        g_indirectionCommandManageGlobalUAV[0u] = value + 63u >> 6u;
        g_indirectionCommandManageGlobalUAV[1u] = 1u;
        g_indirectionCommandManageGlobalUAV[2u] = 1u;
        g_indirectionCommandManageParticlesPerVfxUAV[0u] = 0u;
        g_indirectionCommandManageParticlesPerVfxUAV[1u] = 1u;
        g_indirectionCommandManageParticlesPerVfxUAV[2u] = 1u;
    }

    if (dispatchThreadID.x < 128u)
    {
        g_indirectionCommandSolveUAV[dispatchThreadID.x * 3u] = 0u;

        uint2 value1 = dispatchThreadID.x * 3u + uint2(1u, 2u);

        g_indirectionCommandSolveUAV[value1.x] = 1u;
        g_indirectionCommandSolveUAV[value1.y] = 1u;

        if (UseDebugParticlesCount)
        {
            g_aliveParticleCountPerVfxUAV[dispatchThreadID.x] = g_gpuVfxPerVfxCountersSRV.Load(int(dispatchThreadID.x)).x;
        }
    }
}

[numthreads(1, 1, 1)]
void fxo_entry6()
{
    uint indirectionCommandManageGlobalUAVValue = g_indirectionCommandManageGlobalUAV[0u].x;

    g_indirectionCommandManageGlobalUAV[0u] = max(g_gpuVfxGlobalCountersSRV.Load(1).x + 63u >> 6u,
        indirectionCommandManageGlobalUAVValue);
}

[numthreads(1, 1, 1)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    g_indirectionCommandDrawMeshUAV[5u * dispatchThreadID.x + 1u] = 0u;
}

[numthreads(64, 1, 1)]
void fxo_entry8(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (dispatchThreadID.x < 128u)
    {
        g_perVfxCountersUAV[dispatchThreadID.x] = 0u;
        g_perVfxCountersUAV[dispatchThreadID.x + 128u] = 0u;
        g_indirectionCommandDrawUAV[dispatchThreadID.x << 2u] = g_useParticlesContours ? 8u : 4u;
        g_indirectionCommandDrawUAV[dispatchThreadID.x * 4u + 1u] = 0u;
    }
}

technique ManagementAllVfx
{
    pass p0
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
            DepthFunc = GEQUAL;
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

technique ManagementGlobal
{
    pass p0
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
            DepthFunc = GEQUAL;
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
        // シェーダー参照を一意に解決できませんでした。
    }
}

technique ManagementPutAllParticlesInOrderPerVfx
{
    pass p0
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
            DepthFunc = GEQUAL;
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

technique RemoveVfxParticles
{
    pass p0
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
            DepthFunc = GEQUAL;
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

technique SetupDeadParticles
{
    pass p0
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
            DepthFunc = GEQUAL;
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

technique SetupGlobal
{
    pass p0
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
            DepthFunc = GEQUAL;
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
        ComputeShader = compile cs_5_0 fxo_entry5(g_useDebugParticlesCount);
    }
}

technique SetupManagementIndirect
{
    pass p0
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
            DepthFunc = GEQUAL;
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
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique SetupMeshParticlePerVfxCounters
{
    pass p0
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
            DepthFunc = GEQUAL;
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
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

technique SetupPerVfxCounters
{
    pass p0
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
            DepthFunc = GEQUAL;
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
        ComputeShader = compile cs_5_0 fxo_entry8();
    }
}

