// Decompiled by fxopack.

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
float4 g_gpuDebugMousePosition;
uint g_gpuDecalsBlockCapacity;
float g_gpuDecalsClusterizationFarPlane;
uint g_heatmapMode;
uint2 g_clustersSlice;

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

struct GpuDecalsTransformParams
{
    float4 position;
    float4 rotation;
    float4 scale;
};

struct GpuDecalsReceiver
{
    uint decalsCount;
    bool enabled;
    GpuDecalsTransformParams transform;
};

struct GpuDecalsGeneralParams
{
    uint mask;
    uint sortOrder;
    float cutoff;
    uint tintColor;
    float lifetime;
};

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
StructuredBuffer g_gpuDebugNumbersReadonly;
StructuredBuffer<GpuDecalsReceiver> g_gpuDecalsReceivers;
StructuredBuffer<GpuDecalsGeneralParams> g_gpuDecalsGeneralBuffer;
StructuredBuffer<GpuDecalsTransformParams> g_gpuDecalsTransformBuffer;
struct fxo_structured_element_32 { uint words[8]; };
RWStructuredBuffer<fxo_structured_element_32> g_gpuDebugNumbers;
RWBuffer<uint> g_gpuDebugNumbersIndirectArgs;
RWStructuredBuffer<uint> g_gpuDecalsClusters;
RWStructuredBuffer<uint> g_gpuDecalsClustersCounters;
RWStructuredBuffer<uint> g_gpuDecalsClustersSortingBuffer;
RWStructuredBuffer<uint> g_gpuDecalsClustersSortingIndirectArgs;

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

[numthreads(1, 1, 1)]
void fxo_entry0()
{
    g_gpuDecalsClustersSortingIndirectArgs[0u] = 0u;
}

[numthreads(32, 1, 1)]
void fxo_entry1(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    if (!(g_gpuDecalsReceivers[groupID.x].decalsCount == 0u || !g_gpuDecalsReceivers[groupID.x].enabled))
    {
        float2 sum = g_farNearPlane.y + float2(0.01, 0.1);
        float3 sum1 = g_cameraDir * sum.x + g_cameraPos.xyz;
        float ratio = rcp(g_gpuDecalsClusterizationFarPlane);
        float2 product = g_screen.xy * 0.03125;
        float3 sum2 = g_cameraDir * sum.y + g_cameraPos.xyz;
        uint2 value = uint2(ceil(product));
        float2 value1 = float2(value);
        uint value2 = value.y * value.x;

        [loop]
        for (uint index = groupIndex; index < g_gpuDecalsBlockCapacity; index += 32u)
        {
            uint value3 = groupID.x * g_gpuDecalsBlockCapacity + index;

            if (g_gpuDecalsGeneralBuffer[value3].mask == 0u)
            {
                continue;
            }

            float3 position = g_gpuDecalsTransformBuffer[value3].position.xyz;
            float4 rotation = g_gpuDecalsTransformBuffer[value3].rotation;
            float3 product1 = rotation.xyw * rotation.xyx;
            float2 product2 = rotation.zw * rotation.xy;
            float product3 = rotation.w * rotation.z;
            float3 product4 = rotation.xyz * rotation.z;
            float sum3 = product4.x - product2.y;
            float sum4 = sum3 * 2.0;
            float3 sum5 = product4.zzy + product1;
            float sum6 = 1.0 - (product1.y + product1.x) * 2.0;
            float product5 = rotation.x * rotation.y;
            float sum7 = product5 + product3;
            float sum8 = sum7 * 2.0;
            float sum9 = sum5.z * 2.0;
            float sum10 = product4.y - product1.z;
            float sum11 = sum10 * 2.0;
            float2 sum12 = 1.0 - sum5.xy * 2.0;
            float sum13 = product5 - product3;
            float sum14 = sum13 * 2.0;
            float sum15 = product2.y + product2.x;
            float sum16 = sum15 * 2.0;
            float3 product6 = g_gpuDecalsTransformBuffer[value3].scale.xyz * 0.5;
            float product8 = product6.x * sum14;
            float product9 = product6.x * sum16;
            float product10 = product6.y * sum8;
            float2 product7 = product6.xy * sum12.yx;
            float product11 = product6.y * sum11;
            float product12 = product6.z * sum4;
            float product13 = product6.z * sum9;
            float product14 = product6.z * sum6;
            float3 sum17 = sum1 - position;
            float value4 = min(product6.x, max(-product6.x, dot(sum17, float3(sum12.y, sum14, sum16))));
            float value5 = min(product6.y, max(-product6.y, dot(sum17, float3(sum8, sum12.x, sum11))));
            float value6 = min(product6.z, max(-product6.z, dot(sum17, float3(sum4, sum9, sum6))));
            float sum18 = value5 * sum11 + (value4 * sum16 + position.z);
            float sum19 = value6 * sum4 + (value5 * sum8 + (value4 * sum12.y + position.x));
            float sum20 = value6 * sum9 + (value5 * sum12.x + (value4 * sum14 + position.y));
            float value7 = min(ratio
                * length(float3(sum19 - g_cameraPos.x, sum20 - g_cameraPos.y, value6 * sum6 + sum18 - g_cameraPos.z)),
                100000.0);
            float sum22 = position.y - sum14 * product6.x;
            float sum23 = position.z - sum16 * product6.x;
            float product16 = -sum8 * product6.y;
            float2 product15 = -sum12 * product6.yx;
            float sum21 = product15.y + position.x;
            float sum24 = product16 + sum21;
            float sum25 = product15.x + sum22;
            float product17 = -sum11 * product6.y;
            float sum26 = product17 + sum23;
            float product18 = -sum4 * product6.z;
            float sum27 = product18 + sum24;
            float product19 = -sum9 * product6.z;
            float sum28 = product19 + sum25;
            float product20 = -sum6 * product6.z;
            float sum29 = product20 + sum26;
            bool condition = 0.0 < dot(g_cameraDir, float3(sum27 - sum1.x, sum28 - sum1.y, sum29 - sum1.z));
            float3 transformed = mul(float4(float3(sum27, sum28, sum29), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum30 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float product21 = ratio * length(float3(sum27 - g_cameraPos.x, sum28 - g_cameraPos.y, sum29
                - g_cameraPos.z));
            float2 value8 = condition ? min(100000.0, sum30) : 100000.0;
            float value9 = condition ? min(value7, product21) : value7;
            float2 value10 = condition ? max(sum30, -100000.0) : -100000.0;
            float value11 = condition ? max(product21, -100000.0) : -100000.0;
            float sum32 = sum14 * product6.x + position.y;
            float sum33 = sum16 * product6.x + position.z;
            float sum35 = product15.x + sum32;
            float sum36 = product17 + sum33;
            float sum38 = product19 + sum35;
            float sum39 = product20 + sum36;
            float product24 = sum8 * product6.y;
            float sum41 = product24 + sum21;
            float2 product22 = sum12 * product6.yx;
            float sum31 = product22.y + position.x;
            float sum34 = product16 + sum31;
            float sum37 = product18 + sum34;
            bool condition1 = 0.0 < dot(g_cameraDir, float3(sum37 - sum1.x, sum38 - sum1.y, sum39 - sum1.z));
            float3 transformed1 = mul(float4(float3(sum37, sum38, sum39), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum40 = transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5;
            float product23 = ratio * length(float3(sum37 - g_cameraPos.x, sum38 - g_cameraPos.y, sum39
                - g_cameraPos.z));
            float2 value12 = condition1 ? min(value8, sum40) : value8;
            float value13 = condition1 ? min(value9, product23) : value9;
            float2 value14 = condition1 ? max(value10, sum40) : value10;
            float value15 = condition1 ? max(value11, product23) : value11;
            uint value16 = condition1 ? (condition ? 3u : 2u) : condition ? 1u : 0u;
            float sum42 = product22.x + sum22;
            float product25 = sum11 * product6.y;
            float sum43 = product25 + sum23;
            float sum44 = product18 + sum41;
            float sum45 = product19 + sum42;
            float sum46 = product20 + sum43;
            bool condition2 = 0.0 < dot(g_cameraDir, float3(sum44 - sum1.x, sum45 - sum1.y, sum46 - sum1.z));
            float3 transformed2 = mul(float4(float3(sum44, sum45, sum46), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum47 = transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5;
            float product26 = ratio * length(float3(sum44 - g_cameraPos.x, sum45 - g_cameraPos.y, sum46
                - g_cameraPos.z));
            float2 value17 = condition2 ? min(value12, sum47) : value12;
            float value18 = condition2 ? min(value13, product26) : value13;
            float2 value19 = condition2 ? max(value14, sum47) : value14;
            float value20 = condition2 ? max(value15, product26) : value15;
            uint value21 = condition2 ? value16 + 4u : value16;
            float sum48 = product24 + sum31;
            float sum49 = product22.x + sum32;
            float sum50 = product25 + sum33;
            float sum51 = product18 + sum48;
            float sum52 = product19 + sum49;
            float sum53 = product20 + sum50;
            bool condition3 = 0.0 < dot(g_cameraDir, float3(sum51 - sum1.x, sum52 - sum1.y, sum53 - sum1.z));
            float3 transformed3 = mul(float4(float3(sum51, sum52, sum53), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum54 = transformed3.xy / transformed3.z * float2(0.5, -0.5) + 0.5;
            float product27 = ratio * length(float3(sum51 - g_cameraPos.x, sum52 - g_cameraPos.y, sum53
                - g_cameraPos.z));
            float2 value22 = condition3 ? min(sum54, value17) : value17;
            float value23 = condition3 ? min(product27, value18) : value18;
            float2 value24 = condition3 ? max(sum54, value19) : value19;
            float value25 = condition3 ? max(product27, value20) : value20;
            uint value26 = condition3 ? value21 + 8u : value21;
            float product28 = sum4 * product6.z;
            float sum55 = product28 + sum24;
            float product29 = sum9 * product6.z;
            float sum56 = product29 + sum25;
            float product30 = sum6 * product6.z;
            float sum57 = product30 + sum26;
            bool condition4 = 0.0 < dot(g_cameraDir, float3(sum55 - sum1.x, sum56 - sum1.y, sum57 - sum1.z));
            float3 transformed4 = mul(float4(float3(sum55, sum56, sum57), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum58 = transformed4.xy / transformed4.z * float2(0.5, -0.5) + 0.5;
            float product31 = ratio * length(float3(sum55 - g_cameraPos.x, sum56 - g_cameraPos.y, sum57
                - g_cameraPos.z));
            float2 value27 = condition4 ? min(sum58, value22) : value22;
            float value28 = condition4 ? min(product31, value23) : value23;
            float2 value29 = condition4 ? max(value24, sum58) : value24;
            float value30 = condition4 ? max(value25, product31) : value25;
            uint value31 = condition4 ? value26 + 16u : value26;
            float sum59 = product28 + sum34;
            float sum60 = product29 + sum35;
            float sum61 = product30 + sum36;
            bool condition5 = 0.0 < dot(g_cameraDir, float3(sum59 - sum1.x, sum60 - sum1.y, sum61 - sum1.z));
            float3 transformed5 = mul(float4(float3(sum59, sum60, sum61), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum62 = transformed5.xy / transformed5.z * float2(0.5, -0.5) + 0.5;
            float product32 = ratio * length(float3(sum59 - g_cameraPos.x, sum60 - g_cameraPos.y, sum61
                - g_cameraPos.z));
            float2 value32 = condition5 ? min(sum62, value27) : value27;
            float value33 = condition5 ? min(product32, value28) : value28;
            float2 value34 = condition5 ? max(sum62, value29) : value29;
            float value35 = condition5 ? max(product32, value30) : value30;
            uint value36 = condition5 ? value31 + 32u : value31;
            float sum63 = product28 + sum41;
            float sum64 = product29 + sum42;
            float sum65 = product30 + sum43;
            bool condition6 = 0.0 < dot(g_cameraDir, float3(sum63 - sum1.x, sum64 - sum1.y, sum65 - sum1.z));
            float3 transformed6 = mul(float4(float3(sum63, sum64, sum65), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum66 = transformed6.xy / transformed6.z * float2(0.5, -0.5) + 0.5;
            float product33 = ratio * length(float3(sum63 - g_cameraPos.x, sum64 - g_cameraPos.y, sum65
                - g_cameraPos.z));
            float2 value37 = condition6 ? min(sum66, value32) : value32;
            float value38 = condition6 ? min(product33, value33) : value33;
            float2 value39 = condition6 ? max(value34, sum66) : value34;
            float value40 = condition6 ? max(value35, product33) : value35;
            uint value41 = condition6 ? value36 + 64u : value36;
            float sum67 = product28 + sum48;
            float sum68 = product29 + sum49;
            float sum69 = product30 + sum50;
            bool condition7 = 0.0 < dot(g_cameraDir, float3(sum67 - sum1.x, sum68 - sum1.y, sum69 - sum1.z));
            float3 transformed7 = mul(float4(float3(sum67, sum68, sum69), 1.0), g_jitteredViewProjMat).xyw;
            float2 sum70 = transformed7.xy / transformed7.z * float2(0.5, -0.5) + 0.5;
            float product34 = ratio * length(float3(sum67 - g_cameraPos.x, sum68 - g_cameraPos.y, sum69
                - g_cameraPos.z));
            float2 value42 = condition7 ? min(sum70, value37) : value37;
            float value43 = condition7 ? min(product34, value38) : value38;
            float value45 = condition7 ? max(product34, value40) : value40;
            float2 value44 = condition7 ? max(sum70, value39) : value39;
            uint value46 = condition7 ? value41 + 128u : value41;
            bool condition8 = value46 != 0u;

            if (condition8)
            {
                if (value46 != 255u)
                {
                    float sum71 = product12 * 2.0;
                    float sum72 = product13 * 2.0;
                    float sum73 = product14 * 2.0;
                    float dotProduct = dot(g_cameraDir, float3(sum71, sum72, sum73));
                    bool condition9 = abs(dotProduct) >= 1e-06;
                    float sum75 = product8 * 2.0;
                    float sum76 = product9 * 2.0;
                    float sum77 = product10 * 2.0;
                    float2 sum74 = product7 * 2.0;
                    float dotProduct1 = dot(g_cameraDir, float3(sum74.x, sum75, sum76));
                    bool condition10 = abs(dotProduct1) >= 1e-06;
                    float sum78 = product11 * 2.0;
                    float dotProduct2 = dot(g_cameraDir, float3(sum77, sum74.y, sum78));
                    bool condition11 = abs(dotProduct2) >= 1e-06;
                    float value47 = value44.x;
                    float value48 = value44.y;

                    [loop]
                    for (uint index1 = 0u; index1 < 8u; index1++)
                    {
                        int value49 = int(index1) & 1;

                        if (value49 == 0)
                        {
                            float sum79 = float(value49) * 2.0 - 1.0;
                            float2 sum80 = float2(int2(index1 >> uint2(1u, 2u) & 1u)) * 2.0 - 1.0;
                            float sum81 = sum80.y * product12
                                + (sum80.x * product10 + (sum79 * product7.x + position.x));
                            float sum82 = sum80.y * product13
                                + (sum80.x * product7.y + (sum79 * product8 + position.y));
                            float sum83 = sum80.y * product14 + (sum80.x * product11 + (sum79 * product9 + position.z));
                            float ratio1 = -dot(g_cameraDir, float3(sum81 - sum2.x, sum82 - sum2.y, sum83 - sum2.z))
                                / dotProduct1;
                            bool condition12 = ratio1 >= 0.0 && 1.0 >= ratio1;
                            float sum84 = ratio1 * sum74.x + sum81;
                            float sum85 = ratio1 * sum75 + sum82;
                            float sum86 = ratio1 * sum76 + sum83;
                            float3 transformed8 = mul(float4(float3(sum84, sum85, sum86), 1.0),
                                g_jitteredViewProjMat).xyw;
                            float2 sum87 = transformed8.xy / transformed8.z * float2(0.5, -0.5) + 0.5;
                            float product35 = ratio * length(float3(sum84 - g_cameraPos.x, sum85 - g_cameraPos.y, sum86
                                - g_cameraPos.z));
                            bool condition13 = ((value46 >> (index1 | 1u) ^ value46 >> index1) & 1u) != 0u;

                            value47 = condition13 ? (condition10 ? (condition12 ? max(value47, sum87.x) : value47)
                                : value47) : value47;
                            value43 = condition13 ? (condition10 ? (condition12 ? min(product35, value43) : value43)
                                : value43) : value43;
                            value42 = condition13 ? (condition10 ? (condition12 ? min(sum87, value42) : value42)
                                : value42) : value42;
                            value48 = condition13 ? (condition10 ? (condition12 ? max(value48, sum87.y) : value48)
                                : value48) : value48;
                            value45 = condition13 ? (condition10 ? (condition12 ? max(value45, product35) : value45)
                                : value45) : value45;
                        }

                        bool2 condition14 = (index1 & uint2(2u, 4u)) != 0u;

                        if (!condition14.x)
                        {
                            float sum88 = float(value49) * 2.0 - 1.0;
                            float2 sum89 = float2(int2(index1 >> uint2(1u, 2u) & 1u)) * 2.0 - 1.0;
                            float sum90 = sum89.y * product12
                                + (sum89.x * product10 + (sum88 * product7.x + position.x));
                            float sum91 = sum89.y * product13
                                + (sum89.x * product7.y + (sum88 * product8 + position.y));
                            float sum92 = sum89.y * product14 + (sum89.x * product11 + (sum88 * product9 + position.z));
                            float ratio2 = -dot(g_cameraDir, float3(sum90 - sum2.x, sum91 - sum2.y, sum92 - sum2.z))
                                / dotProduct2;
                            bool condition15 = ratio2 >= 0.0 && 1.0 >= ratio2;
                            float sum93 = ratio2 * sum77 + sum90;
                            float sum94 = ratio2 * sum74.y + sum91;
                            float sum95 = ratio2 * sum78 + sum92;
                            float3 transformed9 = mul(float4(float3(sum93, sum94, sum95), 1.0),
                                g_jitteredViewProjMat).xyw;
                            float2 sum96 = transformed9.xy / transformed9.z * float2(0.5, -0.5) + 0.5;
                            float product36 = ratio * length(float3(sum93 - g_cameraPos.x, sum94 - g_cameraPos.y, sum95
                                - g_cameraPos.z));
                            bool condition16 = ((value46 >> (index1 | 2u) ^ value46 >> index1) & 1u) != 0u;

                            value47 = condition16 ? (condition11 ? (condition15 ? max(value47, sum96.x) : value47)
                                : value47) : value47;
                            value43 = condition16 ? (condition11 ? (condition15 ? min(value43, product36) : value43)
                                : value43) : value43;
                            value42 = condition16 ? (condition11 ? (condition15 ? min(value42, sum96) : value42)
                                : value42) : value42;
                            value48 = condition16 ? (condition11 ? (condition15 ? max(value48, sum96.y) : value48)
                                : value48) : value48;
                            value45 = condition16 ? (condition11 ? (condition15 ? max(value45, product36) : value45)
                                : value45) : value45;
                        }

                        if (!condition14.y)
                        {
                            float sum97 = float(value49) * 2.0 - 1.0;
                            float2 sum98 = float2(int2(index1 >> uint2(1u, 2u) & 1u)) * 2.0 - 1.0;
                            float sum99 = sum98.y * product12
                                + (sum98.x * product10 + (sum97 * product7.x + position.x));
                            float sum100 = sum98.y * product13
                                + (sum98.x * product7.y + (sum97 * product8 + position.y));
                            float sum101 = sum98.y * product14
                                + (sum98.x * product11 + (sum97 * product9 + position.z));
                            float ratio3 = -dot(g_cameraDir, float3(sum99 - sum2.x, sum100 - sum2.y, sum101 - sum2.z))
                                / dotProduct;
                            bool condition17 = ratio3 >= 0.0 && 1.0 >= ratio3;
                            float sum102 = ratio3 * sum71 + sum99;
                            float sum103 = ratio3 * sum72 + sum100;
                            float sum104 = ratio3 * sum73 + sum101;
                            float3 transformed10 = mul(float4(float3(sum102, sum103, sum104), 1.0),
                                g_jitteredViewProjMat).xyw;
                            float2 sum105 = transformed10.xy / transformed10.z * float2(0.5, -0.5) + 0.5;
                            float product37 = ratio * length(float3(sum102 - g_cameraPos.x, sum103 - g_cameraPos.y,
                                sum104 - g_cameraPos.z));
                            bool condition18 = ((value46 >> (index1 | 4u) ^ value46 >> index1) & 1u) != 0u;

                            value47 = condition18 ? (condition9 ? (condition17 ? max(value47, sum105.x) : value47)
                                : value47) : value47;
                            value42 = condition18 ? (condition9 ? (condition17 ? min(value42, sum105) : value42)
                                : value42) : value42;
                            value43 = condition18 ? (condition9 ? (condition17 ? min(value43, product37) : value43)
                                : value43) : value43;
                            value48 = condition18 ? (condition9 ? (condition17 ? max(value48, sum105.y) : value48)
                                : value48) : value48;
                            value45 = condition18 ? (condition9 ? (condition17 ? max(value45, product37) : value45)
                                : value45) : value45;
                        }
                    }

                    value44 = float2(value47, value48);
                }
            }

            if (!condition8)
            {
                continue;
            }

            float2 product38 = product * value42;
            float2 product39 = product * value44;
            float product40 = log2(value43 * 42.0 + 1.0) * 2.948621;
            float product41 = log2(value45 * 42.0 + 1.0) * 2.948621;
            uint2 value50 = uint2(max(floor(min(product39, product38)), 0.0));
            uint index2 = uint(max(floor(min(product41, product40)), 0.0));
            uint2 value51 = uint2(min(value1, ceil(max(product39, product38))));
            uint value52 = uint(min(16.0, ceil(max(product41, product40))));
            uint value53 = value3 << 16u;
            uint index3 = value2 * index2;

            [loop]
            for (; index2 < value52; index2++)
            {
                uint index4 = value50.y * value.x + index3;

                [loop]
                for (uint index5 = value50.y; index5 < value51.y; index5++)
                {
                    uint index7 = value50.x;
                    uint index6 = value50.x + index4;

                    [loop]
                    while (index7 < value51.x)
                    {
                        uint previous;

                        InterlockedAdd(g_gpuDecalsClustersCounters[index6], 1u, previous);

                        if (previous < 64u)
                        {
                            uint value54 = previous + (index6 << 6u);

                            InterlockedOr(g_gpuDecalsClusters[value54 >> 1u], (value54 & 1u) != 0u ? value53 : value3);
                        }

                        index7 += 1u;
                        index6 += 1u;
                    }

                    index4 += value.x;
                }

                index3 += value.x * value.y;
            }
        }
    }
}

[numthreads(16, 1, 1)]
void fxo_entry2(uint3 groupID : SV_GroupID, uint groupIndex : SV_GroupIndex)
{
    uint2 value = uint2(ceil(g_screen.xy * 0.03125));
    uint value1 = value.x * groupIndex * value.y + (groupID.y * value.x + groupID.x);

    if (g_gpuDecalsClustersCounters[value1] != 0u)
    {
        uint previous;

        InterlockedAdd(g_gpuDecalsClustersSortingIndirectArgs[0u], 1u, previous);
        g_gpuDecalsClustersSortingBuffer[previous] = value1;
    }
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    uint2 value = uint2(ceil(g_screen.xy * 0.03125));
    uint2 value1 = uint2(floor(input.sv_position0.xy * 0.03125));
    uint value2 = value1.y * value.x + value1.x;
    uint index = 0u;

    [loop]
    for (uint index1 = g_clustersSlice.x; index1 < g_clustersSlice.y; index1++)
    {
        uint value3 = g_gpuDecalsClustersCounters[value.x * index1 * value.y + value2] & 65535u;
        bool2 condition = g_heatmapMode == uint2(1u, 2u);

        index = condition.x ? index + min(value3, 64u) : condition.y
            ? uint(max(int(value3 + 0xffffffc0u), 0) + int(index)) : index;
    }

    output.sv_target0 = float4(float(index) * float3(0.06, 0.0, 0.11), float(value2));

    return output;
}

[numthreads(1, 1, 1)]
void fxo_entry5(uint3 groupID : SV_GroupID)
{
    uint2 value = uint2(ceil(g_screen.xy * 0.03125));
    uint value1 = groupID.y * value.x + groupID.x;
    uint index = 0u;

    [loop]
    for (uint index1 = g_clustersSlice.x; index1 < g_clustersSlice.y; index1++)
    {
        uint value2 = g_gpuDecalsClustersCounters[value.x * index1 * value.y + value1] & 65535u;
        bool2 condition = g_heatmapMode == uint2(1u, 2u);

        index = condition.x ? index + min(value2, 64u) : condition.y
            ? uint(int(index) + max(int(value2 + 0xffffffc0u), 0)) : index;
    }

    if (index != 0u)
    {
        uint value3 = groupID.y + 1u;
        float4 transformed = mul(float4(float3(float(groupID.x) * g_screen.z * 32.0 - g_TAAParams.x, float(value3)
            * g_screen.w * 32.0 - g_TAAParams.y, 999.99994), 1.0), g_worldReconstructionMat);
        float3 ratio = transformed.xyz / transformed.w;
        uint previous;

        InterlockedAdd(g_gpuDebugNumbersIndirectArgs[0u], 6u, previous);

        uint value4 = previous / 6u;

        g_gpuDebugNumbers[value4].words[0] = asuint(ratio.x);
        g_gpuDebugNumbers[value4].words[1] = asuint(ratio.y);
        g_gpuDebugNumbers[value4].words[2] = asuint(ratio.z);
        g_gpuDebugNumbers[value4].words[3] = asuint(1024.0 / g_screen.y * g_lodCameraPos.w * 0.5);
        g_gpuDebugNumbers[value4].words[4] = index;
        g_gpuDebugNumbers[value4].words[5] = 0u;
        g_gpuDebugNumbers[value4].words[6] = 255u;
        g_gpuDebugNumbers[value4].words[7] = 0xffffffffu;

        uint previous1;

        InterlockedExchange(g_gpuDebugNumbersIndirectArgs[1u], 1u, previous1);
    }
}

technique Clear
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
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

technique Clusterization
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

technique Collect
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

technique Heatmap
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = ONE;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique Tooltip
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

