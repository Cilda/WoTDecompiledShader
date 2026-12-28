// Decompiled by fxopack.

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
float2 g_FSQuadTCAdjust;
int g_debugMode;
float4 g_neighborhoodSampleOffsets[5];
float4 g_neighborhoodSampleWeights[3];
float4 g_neighborhoodLowPassKernelWeights[3];
float4 g_historyBufferDRRParams;
float4 g_downsampledVelocityBufferDRRParams;
float4 g_prevDownsampledVelocityBufferDRRParams;
float4 g_toneMapperParams;
float g_accAlpha;
float g_velocityFactor;
float2 g_additionalVelocity;
float g_maxFinalBlendFactor;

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
selection int g_scalarDownsampleLevel = 0 : [0, 1, 2];
selection bool g_checkStencil = false : [true, false];
selection bool g_stencilValueSystem = false : [true, false];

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
Texture2D g_srcBuffer;
Texture2D g_historyBuffer;
Texture2D g_avgLumBuffer;
Texture2D g_downsampledVelocityBuffer;
Texture2D g_prevDownsampledVelocityBuffer;
Texture2D g_particlesAlphaBuffer;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_avgLumBufferSampler = sampler_state
{
    Texture = g_avgLumBuffer;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_downsampledVelocitySampler = sampler_state
{
    Texture = g_downsampledVelocityBuffer;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_historyBufferSampler = sampler_state
{
    Texture = g_historyBuffer;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_particlesAlphaBufferSampler = sampler_state
{
    Texture = g_particlesAlphaBuffer;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_prevDownsampledVelocitySampler = sampler_state
{
    Texture = g_prevDownsampledVelocityBuffer;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_srcBufferSampler = sampler_state
{
    Texture = g_srcBuffer;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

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

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 srcBufferSample = tex2Dlod(g_srcBufferSampler, float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0));
    float3 ratio = srcBufferSample.xyz / (1.0 - dot(srcBufferSample.xyz, float3(0.299, 0.587, 0.114)));

    output.sv_target0 = float4(tex2Dlod(g_avgLumBufferSampler, float4(float2(0.0, 0.0), 0.0, 0.0)).x
        / g_toneMapperParams.x * (ratio * ratio), 0.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 srcBufferSample = tex2Dlod(g_srcBufferSampler,
        float4(saturate(input.sv_position0.xy * g_TAAParams.zw) * g_DRRParams.xy, 0.0, 0.0));
    float3 ratio = 1.0 / rsqrt(g_toneMapperParams.x
        / tex2Dlod(g_avgLumBufferSampler, float4(float2(0.0, 0.0), 0.0, 0.0)).x * srcBufferSample.xyz);

    output.sv_target0 = float4(ratio / (dot(ratio, float3(0.299, 0.587, 0.114)) + 1.0), 1.0);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 factor = saturate(input.texcoord1);
    float2 product = factor * g_DRRParams.xy;
    float4 srcBufferSample = tex2Dlod(g_srcBufferSampler, float4(product, 0.0, 0.0));
    float2 product1 = factor * g_DRRParams.xy;
    float4 srcBufferSample1 = tex2Dlod(g_srcBufferSampler,
        float4(product1 + g_neighborhoodSampleOffsets[0].zw, 0.0, 0.0));
    float4 sum = g_neighborhoodSampleWeights[0].x * srcBufferSample + srcBufferSample1
        * g_neighborhoodSampleWeights[0].y;
    float4 sum1 = product1.xyxy + g_neighborhoodSampleOffsets[1];
    float4 srcBufferSample2 = tex2Dlod(g_srcBufferSampler, float4(sum1.xy, 0.0, 0.0));
    float4 srcBufferSample3 = tex2Dlod(g_srcBufferSampler, float4(sum1.zw, 0.0, 0.0));
    float4 sum2 = product1.xyxy + g_neighborhoodSampleOffsets[2];
    float4 srcBufferSample4 = tex2Dlod(g_srcBufferSampler, float4(sum2.xy, 0.0, 0.0));
    float4 srcBufferSample5 = tex2Dlod(g_srcBufferSampler, float4(sum2.zw, 0.0, 0.0));
    float4 sum3 = product1.xyxy + g_neighborhoodSampleOffsets[3];
    float4 srcBufferSample6 = tex2Dlod(g_srcBufferSampler, float4(sum3.xy, 0.0, 0.0));
    float4 srcBufferSample7 = tex2Dlod(g_srcBufferSampler, float4(sum3.zw, 0.0, 0.0));
    float4 srcBufferSample8 = tex2Dlod(g_srcBufferSampler,
        float4(product1 + g_neighborhoodSampleOffsets[4].xy, 0.0, 0.0));
    float4 sum4 = g_neighborhoodSampleWeights[2].x * srcBufferSample8
        + (g_neighborhoodSampleWeights[1].w * srcBufferSample7
        + (g_neighborhoodSampleWeights[1].z * srcBufferSample6
        + (g_neighborhoodSampleWeights[1].y * srcBufferSample5
        + (g_neighborhoodSampleWeights[1].x * srcBufferSample4
        + (g_neighborhoodSampleWeights[0].w * srcBufferSample3
        + (g_neighborhoodSampleWeights[0].z * srcBufferSample2 + sum))))));
    float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float2 sum5 = g_TAAParams.zw * 2.0 + input.texcoord1;
    float2 product2 = saturate(sum5) * g_DRRParams.xy;
    float4 hierarchicalZMapSample1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2,
        0.0);
    bool condition = hierarchicalZMapSample1.x < hierarchicalZMapSample.x;
    float value = condition ? hierarchicalZMapSample1.x : hierarchicalZMapSample.x;
    float2 value1 = condition ? sum5 : input.texcoord1;
    float2 sum6 = input.texcoord1 - g_TAAParams.zw * 2.0;
    float2 product3 = saturate(sum6) * g_DRRParams.xy;
    float4 hierarchicalZMapSample2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        float2(product3.x, product2.y), 0.0);
    bool condition1 = hierarchicalZMapSample2.x < value;
    float value2 = condition1 ? hierarchicalZMapSample2.x : value;
    float4 hierarchicalZMapSample3 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product3,
        0.0);
    bool condition2 = hierarchicalZMapSample3.x < value2;
    float value3 = condition2 ? hierarchicalZMapSample3.x : value2;
    float4 hierarchicalZMapSample4 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        float2(product2.x, product3.y), 0.0);
    bool condition3 = hierarchicalZMapSample4.x < value3;
    float value4 = condition3 ? hierarchicalZMapSample4.x : value3;
    float4 gBufferChannel3Sample = g_GBufferChannel3.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        saturate(condition3 ? float2(sum5.x, sum6.y) : condition2 ? sum6 : condition1 ? float2(sum6.x, sum5.y)
        : value1) * g_DRRParams.xy, 0.0);

    if (g_farNearPlane.z * 1.0001
        / g_farPlane.x < g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1
        - gBufferChannel3Sample.xy, 0.0).x)
    {
        float3 sum7 = g_neighborhoodLowPassKernelWeights[0].x * srcBufferSample.xyz + srcBufferSample1.xyz
            * g_neighborhoodLowPassKernelWeights[0].y;
        float4 value5 = min(srcBufferSample, srcBufferSample1);
        float4 value6 = max(srcBufferSample, srcBufferSample1);
        float3 sum8 = g_neighborhoodLowPassKernelWeights[2].x * srcBufferSample8.xyz
            + (g_neighborhoodLowPassKernelWeights[1].w * srcBufferSample7.xyz
            + (g_neighborhoodLowPassKernelWeights[1].z * srcBufferSample6.xyz
            + (g_neighborhoodLowPassKernelWeights[1].y * srcBufferSample5.xyz
            + (g_neighborhoodLowPassKernelWeights[1].x * srcBufferSample4.xyz
            + (g_neighborhoodLowPassKernelWeights[0].w * srcBufferSample3.xyz
            + (g_neighborhoodLowPassKernelWeights[0].z * srcBufferSample2.xyz + sum7))))));
        float4 value7 = min(srcBufferSample8,
            min(srcBufferSample7, min(srcBufferSample6,
            min(srcBufferSample5, min(srcBufferSample4, min(srcBufferSample3, min(srcBufferSample2, value5)))))));
        float4 value8 = max(srcBufferSample8,
            max(srcBufferSample7, max(srcBufferSample6,
            max(srcBufferSample5, max(srcBufferSample4, max(srcBufferSample3, max(srcBufferSample2, value6)))))));
        float value9 = max(hierarchicalZMapSample4.x,
            max(hierarchicalZMapSample3.x,
            max(hierarchicalZMapSample2.x, max(hierarchicalZMapSample1.x, hierarchicalZMapSample.x))));
        float2 sum9 = input.texcoord1 - gBufferChannel3Sample.xy;
        bool2 condition4 = sum9 == saturate(sum9);
        float4 value10 = condition4.y && condition4.x
            ? tex2Dlod(g_historyBufferSampler,
            float4(min(1.0 - g_historyBufferDRRParams.zw, sum9) * g_historyBufferDRRParams.xy, 0.0, 0.0)) : sum4;
        float2 product4 = gBufferChannel3Sample.xy * g_screen.xy;
        float vectorLength = length(product4);
        float value11 = min(dot(abs(product4), float2(2.0, 2.0)), 1.0);
        float dotProduct = dot(value10.xyz, float3(0.299, 0.587, 0.114));
        float sum10 = dot(value8.xyz, float3(0.299, 0.587, 0.114)) - dot(value7.xyz, float3(0.299, 0.587, 0.114));
        float sum11 = 1.0 - tex2Dlod(g_particlesAlphaBufferSampler, float4(product, 0.0, 0.0)).w;
        float product5 = sum11 * sum11;
        float value12 = max(vectorLength * 2.0, abs(value10.w) * 0.5);
        float ratio = abs(vectorLength - value12) / max(max(vectorLength, value12), 1.0);
        float sum12 = value11 * 0.125 + 0.125;
        float product6 = (value11 * sum12 * 4.0 + 1.0) * (dotProduct * sum12);
        float blended = lerp(min(max(saturate(product6 / (dotProduct + sum10)), ratio * g_velocityFactor), 0.5), 1.0,
            product5);
        float3 blended1 = lerp(sum4.xyz, srcBufferSample.xyz, saturate(value11 * 0.5 + 1.0 / (sum10 * 3.0 + 1.0)));
        bool condition5 = 0.0 < product5;
        float value13 = min((abs(value10.w) + vectorLength) * 10.0, 1.0);
        float value14 = condition5 ? 1.0 : min(value13 + 1.0 - saturate((value9 - value4) * 1000.0), 1.0);
        bool condition6 = value10.w < 0.0 && !(value8.w == 1.0 || value7.w == -1.0);
        float3 value15 = max(blended1, max(value8.xyz, value7.xyz));
        float3 product7 = -(min(blended1, min(value8.xyz, value7.xyz)) + value15) * 0.5;
        float3 sum13 = product7 + value10.xyz;
        float3 sum14 = product7 + value15;
        float3 ratio1 = 1.0 / (blended1 - value10.xyz);
        float3 value16 = min(ratio1 * (-sum13 - sum14), ratio1 * (sum14 - sum13));
        float value17 = max(value16.y, value16.x);

        sum4 = float4(-min(-lerp(lerp(value10.xyz, sum8, condition6 ? 1.0 : value14
            * saturate(max(value16.z, value17))), blended1, blended), 0.0), 1.0);
    }

    output.sv_target0 = sum4;

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 factor = saturate(input.texcoord1);
    float2 product = factor * g_DRRParams.xy;
    float4 srcBufferSample = tex2Dlod(g_srcBufferSampler, float4(product, 0.0, 0.0));
    float2 product1 = factor * g_DRRParams.xy;
    float4 srcBufferSample1 = tex2Dlod(g_srcBufferSampler,
        float4(product1 + g_neighborhoodSampleOffsets[0].zw, 0.0, 0.0));
    float4 sum = g_neighborhoodSampleWeights[0].x * srcBufferSample + srcBufferSample1
        * g_neighborhoodSampleWeights[0].y;
    float4 sum1 = product1.xyxy + g_neighborhoodSampleOffsets[1];
    float4 srcBufferSample2 = tex2Dlod(g_srcBufferSampler, float4(sum1.xy, 0.0, 0.0));
    float4 srcBufferSample3 = tex2Dlod(g_srcBufferSampler, float4(sum1.zw, 0.0, 0.0));
    float4 sum2 = product1.xyxy + g_neighborhoodSampleOffsets[2];
    float4 srcBufferSample4 = tex2Dlod(g_srcBufferSampler, float4(sum2.xy, 0.0, 0.0));
    float4 srcBufferSample5 = tex2Dlod(g_srcBufferSampler, float4(sum2.zw, 0.0, 0.0));
    float4 sum3 = product1.xyxy + g_neighborhoodSampleOffsets[3];
    float4 srcBufferSample6 = tex2Dlod(g_srcBufferSampler, float4(sum3.xy, 0.0, 0.0));
    float4 srcBufferSample7 = tex2Dlod(g_srcBufferSampler, float4(sum3.zw, 0.0, 0.0));
    float4 srcBufferSample8 = tex2Dlod(g_srcBufferSampler,
        float4(product1 + g_neighborhoodSampleOffsets[4].xy, 0.0, 0.0));
    float4 sum4 = g_neighborhoodSampleWeights[2].x * srcBufferSample8
        + (g_neighborhoodSampleWeights[1].w * srcBufferSample7
        + (g_neighborhoodSampleWeights[1].z * srcBufferSample6
        + (g_neighborhoodSampleWeights[1].y * srcBufferSample5
        + (g_neighborhoodSampleWeights[1].x * srcBufferSample4
        + (g_neighborhoodSampleWeights[0].w * srcBufferSample3
        + (g_neighborhoodSampleWeights[0].z * srcBufferSample2 + sum))))));
    float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float2 sum5 = g_TAAParams.zw * 2.0 + input.texcoord1;
    float2 product2 = saturate(sum5) * g_DRRParams.xy;
    float4 hierarchicalZMapSample1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product2,
        0.0);
    bool condition = hierarchicalZMapSample1.x < hierarchicalZMapSample.x;
    float value = condition ? hierarchicalZMapSample1.x : hierarchicalZMapSample.x;
    float2 value1 = condition ? sum5 : input.texcoord1;
    float2 sum6 = input.texcoord1 - g_TAAParams.zw * 2.0;
    float2 product3 = saturate(sum6) * g_DRRParams.xy;
    float4 hierarchicalZMapSample2 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        float2(product3.x, product2.y), 0.0);
    bool condition1 = hierarchicalZMapSample2.x < value;
    float value2 = condition1 ? hierarchicalZMapSample2.x : value;
    float4 hierarchicalZMapSample3 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product3,
        0.0);
    bool condition2 = hierarchicalZMapSample3.x < value2;
    float value3 = condition2 ? hierarchicalZMapSample3.x : value2;
    float4 hierarchicalZMapSample4 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        float2(product2.x, product3.y), 0.0);
    bool condition3 = hierarchicalZMapSample4.x < value3;
    float value4 = condition3 ? hierarchicalZMapSample4.x : value3;
    float4 gBufferChannel3Sample = g_GBufferChannel3.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
        saturate(condition3 ? float2(sum5.x, sum6.y) : condition2 ? sum6 : condition1 ? float2(sum6.x, sum5.y)
        : value1) * g_DRRParams.xy, 0.0);

    if (g_farNearPlane.z * 1.0001
        / g_farPlane.x < g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1
        - gBufferChannel3Sample.xy, 0.0).x)
    {
        float3 sum7 = g_neighborhoodLowPassKernelWeights[0].x * srcBufferSample.xyz + srcBufferSample1.xyz
            * g_neighborhoodLowPassKernelWeights[0].y;
        float4 value5 = min(srcBufferSample, srcBufferSample1);
        float4 value6 = max(srcBufferSample, srcBufferSample1);
        float3 sum8 = g_neighborhoodLowPassKernelWeights[2].x * srcBufferSample8.xyz
            + (g_neighborhoodLowPassKernelWeights[1].w * srcBufferSample7.xyz
            + (g_neighborhoodLowPassKernelWeights[1].z * srcBufferSample6.xyz
            + (g_neighborhoodLowPassKernelWeights[1].y * srcBufferSample5.xyz
            + (g_neighborhoodLowPassKernelWeights[1].x * srcBufferSample4.xyz
            + (g_neighborhoodLowPassKernelWeights[0].w * srcBufferSample3.xyz
            + (g_neighborhoodLowPassKernelWeights[0].z * srcBufferSample2.xyz + sum7))))));
        float4 value7 = min(srcBufferSample8,
            min(srcBufferSample7, min(srcBufferSample6,
            min(srcBufferSample5, min(srcBufferSample4, min(srcBufferSample3, min(srcBufferSample2, value5)))))));
        float4 value8 = max(srcBufferSample8,
            max(srcBufferSample7, max(srcBufferSample6,
            max(srcBufferSample5, max(srcBufferSample4, max(srcBufferSample3, max(srcBufferSample2, value6)))))));
        float value9 = max(hierarchicalZMapSample4.x,
            max(hierarchicalZMapSample3.x,
            max(hierarchicalZMapSample2.x, max(hierarchicalZMapSample1.x, hierarchicalZMapSample.x))));
        float2 sum9 = input.texcoord1 - gBufferChannel3Sample.xy;
        bool2 condition4 = sum9 == saturate(sum9);
        float4 value10 = condition4.y && condition4.x
            ? tex2Dlod(g_historyBufferSampler,
            float4(min(1.0 - g_historyBufferDRRParams.zw, sum9) * g_historyBufferDRRParams.xy, 0.0, 0.0)) : sum4;
        float2 product4 = gBufferChannel3Sample.xy * g_screen.xy;
        float vectorLength = length(product4);
        float value11 = min(dot(abs(product4), float2(2.0, 2.0)), 1.0);
        float dotProduct = dot(value10.xyz, float3(0.299, 0.587, 0.114));
        float sum10 = dot(value8.xyz, float3(0.299, 0.587, 0.114)) - dot(value7.xyz, float3(0.299, 0.587, 0.114));
        float sum11 = 1.0 - tex2Dlod(g_particlesAlphaBufferSampler, float4(product, 0.0, 0.0)).w;
        float product5 = sum11 * sum11;
        float value12 = max(vectorLength * 2.0, abs(value10.w) * 0.5);
        float ratio = abs(vectorLength - value12) / max(max(vectorLength, value12), 1.0);
        float sum12 = value11 * 0.125 + 0.125;
        float product6 = (value11 * sum12 * 4.0 + 1.0) * (dotProduct * sum12);
        float blended = lerp(min(max(saturate(product6 / (dotProduct + sum10)), ratio * g_velocityFactor), 0.5), 1.0,
            product5);
        float3 blended1 = lerp(sum4.xyz, srcBufferSample.xyz, saturate(value11 * 0.5 + 1.0 / (sum10 * 3.0 + 1.0)));
        bool condition5 = 0.0 < product5;
        float value13 = min((abs(value10.w) + vectorLength) * 10.0, 1.0);
        float value14 = condition5 ? 1.0 : min(value13 + 1.0 - saturate((value9 - value4) * 1000.0), 1.0);
        bool condition6 = value10.w < 0.0 && !(value8.w == 1.0 || value7.w == -1.0);
        float3 value15 = max(blended1, max(value8.xyz, value7.xyz));
        float3 product7 = -(min(blended1, min(value8.xyz, value7.xyz)) + value15) * 0.5;
        float3 sum13 = product7 + value10.xyz;
        float3 sum14 = product7 + value15;
        float3 ratio1 = 1.0 / (blended1 - value10.xyz);
        float3 value16 = min(ratio1 * (-sum13 - sum14), ratio1 * (sum14 - sum13));
        float value17 = max(value16.y, value16.x);

        sum4 = float4(-min(-lerp(lerp(value10.xyz, sum8, condition6 ? 1.0 : value14
            * saturate(max(value16.z, value17))), blended1, blended), 0.0), 1.0);
    }

    output.sv_target0 = sum4;
    output.sv_target1 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int ScalarDownsampleLevel)
{
    PS_OUTPUT output;
    float2 factor = saturate(input.texcoord1);
    float4 downsampledVelocityBufferSample = tex2Dlod(g_downsampledVelocitySampler,
        float4(factor * g_downsampledVelocityBufferDRRParams.xy, 0.0, 0.0));
    float2 sum = input.texcoord1 - downsampledVelocityBufferSample.xy;
    float2 value;

    if (ScalarDownsampleLevel == 0)
    {
        value = g_screen.xy;
    }
    else if (ScalarDownsampleLevel == 1)
    {
        value = g_screen.xy * 2.0;
    }
    else
    {
        value = g_screen.xy * 4.0;
    }

    float2 sum1 = downsampledVelocityBufferSample.xy + g_additionalVelocity;
    bool2 condition = sum == saturate(sum);
    float2 product = sum1 * value;
    float2 sum2 = input.texcoord1 - sum1 * value;
    float vectorLength = length(product);
    float value1 = min(dot(abs(product), float2(2.0, 2.0)), 1.0);
    float sum3 = value1 * 0.125 + 0.125;
    bool2 condition1 = sum2 == saturate(sum2);
    bool condition2 = condition1.y && condition1.x;
    float2 sum4 = 1.0 - g_prevDownsampledVelocityBufferDRRParams.zw;
    float2 value2;

    if (ScalarDownsampleLevel == 0)
    {
        value2 = min(sum4, sum2);
    }
    else
    {
        value2 = min(sum2, sum4);
    }

    float2 product1 = value2 * g_prevDownsampledVelocityBufferDRRParams.xy;
    float sum5 = vectorLength * 2.0;
    float value3 = max(sum5,
        length((condition2 ? tex2Dlod(g_prevDownsampledVelocitySampler, float4(product1, 0.0, 0.0)).xy : 0.0) * value)
        * 0.5);
    float value4;

    if (ScalarDownsampleLevel == 0)
    {
        value4 = max(value3, vectorLength);
    }
    else
    {
        value4 = max(vectorLength, value3);
    }

    float product2 = abs(vectorLength - value3) / max(value4, 1.0) * g_velocityFactor;

    if (ScalarDownsampleLevel != 0)
    {
        factor = saturate(g_TAAParams.zw * (ScalarDownsampleLevel == 1 ? -0.5 : -1.5) + input.texcoord1);
    }

    float2 product3 = factor * g_DRRParams.xy;
    float4 srcBufferSample = tex2Dlod(g_srcBufferSampler,
        float4(product3 + g_neighborhoodSampleOffsets[0].zw, 0.0, 0.0));
    float4 srcBufferSample1 = tex2Dlod(g_srcBufferSampler, float4(factor * g_DRRParams.xy, 0.0, 0.0));
    float4 value5 = min(srcBufferSample, srcBufferSample1);
    float4 sum6 = product3.xyxy + g_neighborhoodSampleOffsets[1];
    float4 srcBufferSample2 = tex2Dlod(g_srcBufferSampler, float4(sum6.xy, 0.0, 0.0));
    float4 srcBufferSample3 = tex2Dlod(g_srcBufferSampler, float4(sum6.zw, 0.0, 0.0));
    float4 sum7 = product3.xyxy + g_neighborhoodSampleOffsets[2];
    float4 srcBufferSample4 = tex2Dlod(g_srcBufferSampler, float4(sum7.xy, 0.0, 0.0));
    float4 srcBufferSample5 = tex2Dlod(g_srcBufferSampler, float4(sum7.zw, 0.0, 0.0));
    float4 sum8 = product3.xyxy + g_neighborhoodSampleOffsets[3];
    float4 srcBufferSample6 = tex2Dlod(g_srcBufferSampler, float4(sum8.xy, 0.0, 0.0));
    float4 srcBufferSample7 = tex2Dlod(g_srcBufferSampler, float4(sum8.zw, 0.0, 0.0));
    float4 srcBufferSample8 = tex2Dlod(g_srcBufferSampler,
        float4(product3 + g_neighborhoodSampleOffsets[4].xy, 0.0, 0.0));
    float4 value6 = min(srcBufferSample8,
        min(srcBufferSample7, min(min(srcBufferSample5,
        min(min(srcBufferSample3, min(value5, srcBufferSample2)), srcBufferSample4)), srcBufferSample6)));
    float4 value7 = max(srcBufferSample, srcBufferSample1);
    float4 sum9 = g_neighborhoodSampleWeights[0].x * srcBufferSample1 + srcBufferSample
        * g_neighborhoodSampleWeights[0].y;
    float4 sum10 = g_neighborhoodSampleWeights[2].x * srcBufferSample8
        + (g_neighborhoodSampleWeights[1].w * srcBufferSample7
        + (g_neighborhoodSampleWeights[1].z * srcBufferSample6
        + (g_neighborhoodSampleWeights[1].y * srcBufferSample5
        + (g_neighborhoodSampleWeights[1].x * srcBufferSample4
        + (g_neighborhoodSampleWeights[0].w * srcBufferSample3
        + (g_neighborhoodSampleWeights[0].z * srcBufferSample2 + sum9))))));
    float4 value8 = max(srcBufferSample8,
        max(srcBufferSample7, max(srcBufferSample6,
        max(srcBufferSample5, max(srcBufferSample4, max(srcBufferSample3, max(srcBufferSample2, value7)))))));
    float4 sum11 = value8 - value6;
    float4 value9 = condition.y && condition.x
        ? tex2Dlod(g_historyBufferSampler,
        float4(min(sum, 1.0 - g_historyBufferDRRParams.zw) * g_historyBufferDRRParams.xy, 0.0, 0.0)) : sum10;
    float4 product4 = value9 * 4.0;
    float4 value10 = min(value8, max(value6, value9));
    float4 sum12 = sum11 * 16.0 + 1.0;
    float4 factor1 = saturate((value1 * sum3 * 4.0 + 1.0) * (sum3 * product4) / (sum11 * 4.0 + product4));
    float4 value11;

    if (ScalarDownsampleLevel == 0)
    {
        value11 = max(factor1, product2);
    }
    else
    {
        value11 = max(product2, factor1);
    }

    output.sv_target0 = -min(-lerp(value10, lerp(sum10, srcBufferSample1, saturate(value1 * 0.5 + 1.0 / sum12)),
        min(value11, g_maxFinalBlendFactor)), 0.0);

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform int ScalarDownsampleLevel)
{
    PS_OUTPUT output;
    float2 factor = saturate(input.texcoord1);
    float4 downsampledVelocityBufferSample = tex2Dlod(g_downsampledVelocitySampler,
        float4(factor * g_downsampledVelocityBufferDRRParams.xy, 0.0, 0.0));
    float2 sum = input.texcoord1 - downsampledVelocityBufferSample.xy;
    float2 value;

    if (ScalarDownsampleLevel == 0)
    {
        value = g_screen.xy;
    }
    else if (ScalarDownsampleLevel == 1)
    {
        value = g_screen.xy * 2.0;
    }
    else
    {
        value = g_screen.xy * 4.0;
    }

    float2 sum1 = downsampledVelocityBufferSample.xy + g_additionalVelocity;
    bool2 condition = sum == saturate(sum);
    float2 product = sum1 * value;
    float2 sum2 = input.texcoord1 - sum1 * value;
    float vectorLength = length(product);
    float value1 = min(dot(abs(product), float2(2.0, 2.0)), 1.0);
    float sum3 = value1 * 0.125 + 0.125;
    bool2 condition1 = sum2 == saturate(sum2);
    float2 sum4 = 1.0 - g_prevDownsampledVelocityBufferDRRParams.zw;
    float2 value2;

    if (ScalarDownsampleLevel == 0)
    {
        value2 = min(sum4, sum2);
    }
    else
    {
        value2 = min(sum2, sum4);
    }

    float2 value3 = condition1.y && condition1.x
        ? tex2Dlod(g_prevDownsampledVelocitySampler,
        float4(value2 * g_prevDownsampledVelocityBufferDRRParams.xy, 0.0, 0.0)).xy : 0.0;
    float sum5 = vectorLength * 2.0;

    if (ScalarDownsampleLevel != 0)
    {
        factor = saturate(g_TAAParams.zw * (ScalarDownsampleLevel == 1 ? -0.5 : -1.5) + input.texcoord1);
    }

    float2 product1 = factor * g_DRRParams.xy;
    float4 srcBufferSample = tex2Dlod(g_srcBufferSampler,
        float4(product1 + g_neighborhoodSampleOffsets[0].zw, 0.0, 0.0));
    float4 srcBufferSample1 = tex2Dlod(g_srcBufferSampler, float4(factor * g_DRRParams.xy, 0.0, 0.0));
    float4 sum6 = product1.xyxy + g_neighborhoodSampleOffsets[1];
    float4 srcBufferSample2 = tex2Dlod(g_srcBufferSampler, float4(sum6.xy, 0.0, 0.0));
    float4 srcBufferSample3 = tex2Dlod(g_srcBufferSampler, float4(sum6.zw, 0.0, 0.0));
    float4 sum7 = product1.xyxy + g_neighborhoodSampleOffsets[2];
    float4 srcBufferSample4 = tex2Dlod(g_srcBufferSampler, float4(sum7.xy, 0.0, 0.0));
    float4 srcBufferSample5 = tex2Dlod(g_srcBufferSampler, float4(sum7.zw, 0.0, 0.0));
    float4 sum8 = product1.xyxy + g_neighborhoodSampleOffsets[3];
    float4 srcBufferSample6 = tex2Dlod(g_srcBufferSampler, float4(sum8.xy, 0.0, 0.0));
    float4 srcBufferSample7 = tex2Dlod(g_srcBufferSampler, float4(sum8.zw, 0.0, 0.0));
    float value7 = min(srcBufferSample7.w,
        min(min(srcBufferSample5.w,
        min(min(srcBufferSample3.w, min(min(srcBufferSample.w, srcBufferSample1.w), srcBufferSample2.w)),
        srcBufferSample4.w)), srcBufferSample6.w));
    float4 srcBufferSample8 = tex2Dlod(g_srcBufferSampler,
        float4(product1 + g_neighborhoodSampleOffsets[4].xy, 0.0, 0.0));
    float value8;

    if (ScalarDownsampleLevel == 0)
    {
        value8 = min(value7, srcBufferSample8.w);
    }
    else
    {
        value8 = min(srcBufferSample8.w, value7);
    }

    float value9 = max(srcBufferSample.w, srcBufferSample1.w);
    float sum9 = g_neighborhoodSampleWeights[0].x * srcBufferSample1.w + srcBufferSample.w
        * g_neighborhoodSampleWeights[0].y;
    float sum10 = g_neighborhoodSampleWeights[2].x * srcBufferSample8.w
        + (g_neighborhoodSampleWeights[1].w * srcBufferSample7.w
        + (g_neighborhoodSampleWeights[1].z * srcBufferSample6.w
        + (g_neighborhoodSampleWeights[1].y * srcBufferSample5.w
        + (g_neighborhoodSampleWeights[1].x * srcBufferSample4.w
        + (g_neighborhoodSampleWeights[0].w * srcBufferSample3.w
        + (g_neighborhoodSampleWeights[0].z * srcBufferSample2.w + sum9))))));
    float value10 = max(srcBufferSample8.w,
        max(srcBufferSample7.w, max(srcBufferSample6.w,
        max(srcBufferSample5.w, max(srcBufferSample4.w, max(srcBufferSample3.w, max(srcBufferSample2.w, value9)))))));
    float value11 = condition.y && condition.x
        ? tex2Dlod(g_historyBufferSampler,
        float4(min(sum, 1.0 - g_historyBufferDRRParams.zw) * g_historyBufferDRRParams.xy, 0.0, 0.0)).w : sum10;
    float product2 = value11 * 4.0;
    float value12 = min(value10, max(value8, value11));
    float sum11 = value10 - value8;
    float blended = lerp(sum10, srcBufferSample1.w, saturate(value1 * 0.5 + 1.0 / (sum11 * 16.0 + 1.0)));
    float factor1 = saturate((value1 * sum3 * 4.0 + 1.0) * (product2 * sum3) / (sum11 * 4.0 + product2));
    float value4, value5;

    if (ScalarDownsampleLevel != 0)
    {
        value4 = max(sum5, length(value * value3) * 0.5);
    }
    else
    {
        value4 = max(length(value3 * g_screen.xy) * 0.5, sum5);
        value5 = max(value4, vectorLength);
    }

    if (ScalarDownsampleLevel != 0)
    {
        value5 = max(vectorLength, value4);
    }

    float value6 = max(value5, 1.0);

    output.sv_target0 = -min(-lerp(value12, blended,
        min(max(abs(vectorLength - value4) / value6 * g_velocityFactor, factor1), g_maxFinalBlendFactor)), 0.0);

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = float4(tex2Dlod(g_srcBufferSampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).xyz, g_accAlpha);

    return output;
}

technique copyResult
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique fillInputColor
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique taaColor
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique taaColorDebug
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique taaScalar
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_stencilValueSystem) ? (g_checkStencil) ? NOTEQUAL : DISABLE : (g_checkStencil) ? EQUAL : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = (g_stencilValueSystem) ? 0 : 7;
            StencilMask = (g_stencilValueSystem) ? 248 : 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry5(g_scalarDownsampleLevel);
    }
}

technique taaScalarAlphaOnly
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_stencilValueSystem) ? (g_checkStencil) ? NOTEQUAL : DISABLE : (g_checkStencil) ? EQUAL : DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = (g_stencilValueSystem) ? 0 : 7;
            StencilMask = (g_stencilValueSystem) ? 248 : 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALPHA;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry6(g_scalarDownsampleLevel);
    }
}

technique taaStaticImage
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

