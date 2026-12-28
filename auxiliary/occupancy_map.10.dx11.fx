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

groupshared uint fxo_shared_0_16[16];

[numthreads(16, 32, 1)]
void fxo_entry0(uint3 groupID : SV_GroupID, uint3 groupThreadID : SV_GroupThreadID)
{
    bool condition = groupThreadID.x != 0u;

    if (!condition)
    {
        fxo_shared_0_16[0u] = 0u;

        uint3 value = 0u + uint3(1u, 2u, 3u);

        fxo_shared_0_16[value.x] = 0u;
        fxo_shared_0_16[value.y] = 0u;
        fxo_shared_0_16[value.z] = 0u;
        fxo_shared_0_16[4u] = 0u;

        uint3 value1 = 4u + uint3(1u, 2u, 3u);

        fxo_shared_0_16[value1.x] = 0u;
        fxo_shared_0_16[value1.y] = 0u;
        fxo_shared_0_16[value1.z] = 0u;
        fxo_shared_0_16[8u] = 0u;

        uint3 value2 = 8u + uint3(1u, 2u, 3u);

        fxo_shared_0_16[value2.x] = 0u;
        fxo_shared_0_16[value2.y] = 0u;
        fxo_shared_0_16[value2.z] = 0u;
        fxo_shared_0_16[12u] = 0u;

        uint3 value3 = 12u + uint3(1u, 2u, 3u);

        fxo_shared_0_16[value3.x] = 0u;
        fxo_shared_0_16[value3.y] = 0u;
        fxo_shared_0_16[value3.z] = 0u;
    }

    GroupMemoryBarrierWithGroupSync();

    uint2 value4 = groupThreadID.xy * g_sizeParams.zw + groupID.xy * g_sizeParams.xy;
    float value5 = 0.0;

    [loop]
    for (uint index = 0u; index < g_sizeParams.w; index++)
    {
        uint value6 = index + value4.y;

        [loop]
        for (uint index1 = 0u; index1 < g_sizeParams.z; index1++)
        {
            value5 = max(g_source.Load(int3(int(value4.x + index1), int(value6), 0)).w, value5);
        }
    }

    uint value7 = groupThreadID.y >> 3u & 0x1ffffffu;
    uint value8 = 1u << groupThreadID.y * 16u + groupThreadID.x;
    uint value9 = (groupThreadID.y << 4u >> 5u & 3u) << 2u;

    InterlockedOr(fxo_shared_0_16[(value7 * 16u + value9) / 4u], 0.003921569 < value5 ? value8 : 0u);
    GroupMemoryBarrierWithGroupSync();

    if (!condition)
    {
        uint value10 = groupID.y * g_groupsWidth + groupID.x + g_occupancyIdx;
        uint fxo_shared_0_16Value = fxo_shared_0_16[0u];
        uint3 value11 = 0u + uint3(1u, 2u, 3u);
        uint fxo_shared_0_16Value1 = fxo_shared_0_16[value11.x];
        uint fxo_shared_0_16Value2 = fxo_shared_0_16[value11.y];
        uint fxo_shared_0_16Value3 = fxo_shared_0_16[value11.z];
        uint fxo_shared_0_16Value4 = fxo_shared_0_16[4u];
        uint3 value12 = 4u + uint3(1u, 2u, 3u);
        uint fxo_shared_0_16Value5 = fxo_shared_0_16[value12.x];
        uint fxo_shared_0_16Value6 = fxo_shared_0_16[value12.y];
        uint fxo_shared_0_16Value7 = fxo_shared_0_16[value12.z];
        uint fxo_shared_0_16Value8 = fxo_shared_0_16[8u];
        uint3 value13 = 8u + uint3(1u, 2u, 3u);
        uint fxo_shared_0_16Value9 = fxo_shared_0_16[value13.x];
        uint fxo_shared_0_16Value10 = fxo_shared_0_16[value13.y];
        uint fxo_shared_0_16Value11 = fxo_shared_0_16[value13.z];
        uint fxo_shared_0_16Value12 = fxo_shared_0_16[12u];
        uint3 value14 = 12u + uint3(1u, 2u, 3u);
        uint fxo_shared_0_16Value13 = fxo_shared_0_16[value14.x];
        uint fxo_shared_0_16Value14 = fxo_shared_0_16[value14.y];
        uint fxo_shared_0_16Value15 = fxo_shared_0_16[value14.z];

        g_occupancyMasks[value10].words[0] = fxo_shared_0_16Value;
        g_occupancyMasks[value10].words[1] = fxo_shared_0_16Value4;
        g_occupancyMasks[value10].words[2] = fxo_shared_0_16Value8;
        g_occupancyMasks[value10].words[3] = fxo_shared_0_16Value12;
        g_occupancyMasks[value10].words[4] = fxo_shared_0_16Value1;
        g_occupancyMasks[value10].words[5] = fxo_shared_0_16Value5;
        g_occupancyMasks[value10].words[6] = fxo_shared_0_16Value9;
        g_occupancyMasks[value10].words[7] = fxo_shared_0_16Value13;
        g_occupancyMasks[value10].words[8] = fxo_shared_0_16Value2;
        g_occupancyMasks[value10].words[9] = fxo_shared_0_16Value6;
        g_occupancyMasks[value10].words[10] = fxo_shared_0_16Value10;
        g_occupancyMasks[value10].words[11] = fxo_shared_0_16Value14;
        g_occupancyMasks[value10].words[12] = fxo_shared_0_16Value3;
        g_occupancyMasks[value10].words[13] = fxo_shared_0_16Value7;
        g_occupancyMasks[value10].words[14] = fxo_shared_0_16Value11;
        g_occupancyMasks[value10].words[15] = fxo_shared_0_16Value15;
    }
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

