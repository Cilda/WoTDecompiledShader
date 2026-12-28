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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
};

struct CSMCascadeData
{
    float4x4 textureMat;
    float4 packedData1;
    float4 packedData2;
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
bool g_useTAA;
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
bool g_visualizeSplits;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float g_roughnessScale;
float g_sunshineGlossiness;
float g_sunshineIntensity = 1.0;
float4 g_sunshineColor;
float g_baseWaterRoughness;
float g_baseWaterRoughness2;
float g_sunshineColorMode;
float4 g_heightMapDRRParams;
float4 g_flowMap0DRRParams;
float4 g_flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
bool g_foamColored;
float4x4 g_worldToPlane;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float g_foamSoftDepth;
float g_foamLightingType;
float4 g_flowMapParameters;
float4 g_scaleParameters2;
float4 g_flowMapParameters2;
float4 g_scaleParameters;
float4x4 g_positionToTexture;
float4 g_scrollParameters;
float4 g_fogColorAndInvDepth;
float4 g_textureRotation;
float g_rampDepth;
float g_softDepth;
float4 g_outlandCorners;
float g_simpleReflectionIntensity;
float g_animationInterpolator;
float g_animationInterpolator2;
float4 g_waterBuffer0DRRParams;
float4 g_waterBuffer1DRRParams;
float4 g_waterBuffer2DRRParams;
CSMCascadeData g_csmCascadeData[4];
float4x4 g_csmInvTextureMat[4];
float4 g_csmCameraPosLS;
float4x4 g_csmLightViewSpace;
uint g_fillCascadeIdx;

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
selection int g_cloudsShadowMode < bool exposed = true; > = 0 : [0, 1, 2];
selection bool g_useWave2 = false : [true, false];
selection bool g_useFlowmap = false : [true, false];
selection bool g_useAmplitudes = false : [true, false];
selection bool g_wireFrame = false : [true, false];
selection int g_shadingQuality = 0 : [0, 1, 2, 3];
selection int g_csmNumCascades = 3 : [2, 3, 4];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D smallWavesTexture;
Texture2D g_heightMap;
Texture2D g_flowMap0;
Texture2D g_flowMap1;
Texture2D g_deformationParticles;
Texture2D g_refractionMap;
Texture2D g_reflectionMap;
Texture2D g_underWater;
TextureCube g_reflectionTexture;
Texture2D g_coastFoamMap;
Texture2D g_waterNoiseMap;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_normalMap21;
Texture2D g_normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D g_rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D g_waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;
Texture2D g_waterBuffer0;
Texture2D g_waterBuffer1;
Texture2D g_waterBuffer2;
Texture2D g_csmDepthAtlasTexture;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
};
SamplerComparisonState SS_DEPTH_ATLAS_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        ComparisonFunc = LEQUAL;
};
sampler g_afAtlasSampler3Sampler = sampler_state
{
    Texture = g_afAtlasTexture3;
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

sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_asmIndexSampler = sampler_state
{
    Texture = g_asmIndexTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
    };
};

sampler g_cloudsShadowMap0SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap0;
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

sampler g_cloudsShadowMap1SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap1;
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

sampler g_flowMapDirectionsSampler = sampler_state
{
    Texture = g_flowMap0;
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

sampler g_flowMapAmplitudesSampler = sampler_state
{
    Texture = g_flowMap1;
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

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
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

sampler g_waveHeightTextureSampler1Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture1;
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

sampler g_waveHeightTextureSampler2Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture2;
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

sampler g_waveHeightTextureSampler21Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture21;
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

sampler g_waveHeightTextureSampler22Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture22;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int3 value1 = value + int3(1, 2, 3);
    float3 product = g_instancingStream.Load(value1.x).xyz * input.position0.y;
    float3 sum = g_instancingStream.Load(value1.z).xyz
        + (input.position0.z * g_instancingStream.Load(value1.y).xyz
        + (input.position0.x * instancingStreamSample.xyz + product));

    output.sv_position0 = mul(float4(sum, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = sum;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int CloudsShadowMode, uniform int CsmNumCascades,
    uniform int ShadingQuality, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    PS_OUTPUT output;
    bool condition = g_asmParams.x != 0.0;

    output.sv_target0.zw = 0.0;

    float sum1, value9, product1, value10, value11, sum12, product7, product8, product13, value13, value14, sum21,
        sum19;
    float2 ratio1, sum9, product2, product3, product9, product10, ratio2;

    if (ShadingQuality <= 1)
    {
        float factor = saturate(normalize(g_cameraPos.xyz - input.texcoord0).y * 6.25);
        float sum = 1.0 - (3.0 - factor * 2.0) * (factor * factor);

        sum1 = sum * 2.0;

        float2 product = input.sv_position0.xy * g_screen.zw;
        float4 transformed2 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
        float3 ratio = transformed2.xyz / transformed2.w;

        if (condition)
        {
            float3 transformed3 = mul(float4(ratio, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                float4(transformed3.xy, 0.0, sum1));
            float2 value7;
            float3 value6;
            float4 value5;

            if (ShadingQuality == 0)
            {
                float3 transformed4 = mul(float4(ratio, 1.0), g_asmIndexTexMat).xyz;
                float4 asmIndexTextureSample1 = tex2Dlod(g_asmIndexSampler, float4(transformed4.xy, 0.0, 0.0));
                bool condition2 = asmIndexTextureSample1.w != 0.0;

                value5 = condition2 ? asmIndexTextureSample1 : asmDistantIndexTextureSample1;
                value6 = condition2 ? transformed4 : transformed3;
                value7 = floor(abs(value5.w)) * g_asmParams.xy * value6.xy + value5.xy;
            }
            else
            {
                value7 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed3.xy
                    + asmDistantIndexTextureSample1.xy;
            }

            float value8;

            if (ShadingQuality == 0)
            {
                value8 = value5.z + value6.z;
            }
            else
            {
                value8 = transformed3.z + asmDistantIndexTextureSample1.z;
            }

            value9 = asmDistantIndexTextureSample1.w != 0.0
                ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value7, value8) : 1.0;
        }
        else
        {
            value9 = 1.0;
        }

        ratio1 = 1.0 / g_scaleParameters.xz;
        product1 = ratio1.y * ratio1.x;
        product7 = g_textureRotation.y * -1.0;
        product9 = g_scrollParameters.xy * g_time.x;

        float sum13 = dot(ratio.xz, g_textureRotation.xy) * product1 + product9.x;
        float sum14 = dot(ratio.xz, float2(product7, g_textureRotation.x)) * product1 + product9.y;
        float factor3 = saturate(g_scaleParameters.w);
        float product11 = factor3 * factor3;
        float product12 = product11 * product11;
        float sum15, sum17, sum16, sum18;
        float2 sum10, factor2;

        if (UseAmplitudes || UseFlowmap)
        {
            sum9 = g_spaceBounds.zw - g_spaceBounds.xy;
            product2 = -(g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
            sum10 = product2 + ratio.xz;
            product3 = sum9 * 0.5;
            factor2 = saturate((g_flowMapParameters.xy * sum10 + product3) / sum9);

            if (UseFlowmap)
            {
                float2 product4 = (tex2D(g_flowMapDirectionsSampler, factor2).yw * 2.0 - 1.0) * g_flowMapParameters.w;

                value10 = frac(g_flowMapParameters.z * g_time.x);

                float2 sum11 = value10 + float2(0.5, -0.5);

                value11 = frac(sum11.x);

                float2 product5 = value11 * -product4;
                float2 product6 = value10 * -product4;

                sum12 = abs(sum11.y) * 2.0;
                sum15 = dot(product6.yx, g_textureRotation.xy) + sum13;
                sum16 = dot(product6.yx, float2(product7, g_textureRotation.x)) + sum14;
                sum17 = dot(product5.yx, g_textureRotation.xy) + sum13;
                sum18 = dot(product5.yx, float2(product7, g_textureRotation.x)) + sum14;

                if (UseWave2)
                {
                    value13 = frac(g_flowMapParameters2.z * g_time.x);

                    float2 sum20 = value13 + float2(0.5, -0.5);

                    value14 = frac(sum20.x);
                    sum21 = abs(sum20.y) * 2.0;
                }
            }
        }

        float sum22, sum24, product18, sum25, sum23;
        float2 factor4, product16;

        if (UseWave2)
        {
            product8 = g_textureRotation.w * -1.0;
            product10 = g_scrollParameters.zw * g_time.x;
            ratio2 = 1.0 / g_scaleParameters2.xz;
            product13 = ratio2.y * ratio2.x;
            sum22 = dot(ratio.xz, g_textureRotation.zw) * product13 + product10.x;
            sum23 = dot(ratio.xz, float2(product8, g_textureRotation.z)) * product13 + product10.y;

            float factor5 = saturate(g_scaleParameters2.w);
            float product17 = factor5 * factor5;

            product18 = product17 * product17;

            if (UseAmplitudes || UseFlowmap)
            {
                factor4 = saturate((g_flowMapParameters2.xy * sum10 + product3) / sum9);

                if (UseFlowmap)
                {
                    float2 product14 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0)
                        * g_flowMapParameters2.w;
                    float2 product15 = -product14 * value14;

                    product16 = -product14 * value13;
                    sum24 = dot(product15.yx, g_textureRotation.zw) + sum22;
                    sum25 = dot(product15.yx, float2(product8, g_textureRotation.z)) + sum23;
                }
            }
        }

        float waveHeightMapTexture1Y;

        if (UseFlowmap)
        {
            waveHeightMapTexture1Y = tex2D(g_waveHeightTextureSampler1Sampler, float2(sum15, sum16)).y;
        }
        else
        {
            waveHeightMapTexture1Y = tex2D(g_waveHeightTextureSampler1Sampler, float2(sum13, sum14)).y;
        }

        float waveHeightMapTexture2Y;

        if (UseFlowmap)
        {
            waveHeightMapTexture2Y = tex2D(g_waveHeightTextureSampler2Sampler, float2(sum15, sum16)).y;
        }
        else
        {
            waveHeightMapTexture2Y = tex2D(g_waveHeightTextureSampler2Sampler, float2(sum13, sum14)).y;
        }

        float blended = lerp(waveHeightMapTexture1Y, waveHeightMapTexture2Y, g_animationInterpolator);

        if (UseFlowmap)
        {
            blended = lerp(blended, lerp(tex2D(g_waveHeightTextureSampler1Sampler, float2(sum17, sum18)).y,
                tex2D(g_waveHeightTextureSampler2Sampler, float2(sum17, sum18)).y, g_animationInterpolator), sum12);
        }

        float value12;

        if (UseAmplitudes)
        {
            value12 = rsqrt(tex2D(g_flowMapAmplitudesSampler, factor2).x * product12);
        }
        else
        {
            value12 = rsqrt(product12);
        }

        sum19 = 1.0 / value12 * (blended - 0.15915495) + 0.15915495;

        if (UseWave2)
        {
            if (UseFlowmap)
            {
                sum22 += dot(product16.yx, g_textureRotation.zw);
                sum23 += dot(product16.yx, float2(product8, g_textureRotation.z));
            }

            float blended1 = lerp(tex2D(g_waveHeightTextureSampler21Sampler, float2(sum22, sum23)).y,
                tex2D(g_waveHeightTextureSampler22Sampler, float2(sum22, sum23)).y, g_animationInterpolator2);

            if (UseFlowmap)
            {
                blended1 = lerp(blended1,
                    lerp(tex2D(g_waveHeightTextureSampler21Sampler, float2(sum24, sum25)).y,
                    tex2D(g_waveHeightTextureSampler22Sampler, float2(sum24, sum25)).y, g_animationInterpolator2),
                    sum21);
            }

            float value15;

            if (UseAmplitudes)
            {
                value15 = rsqrt(tex2D(g_flowMapAmplitudesSampler, factor4).y * product18);
            }
            else
            {
                value15 = rsqrt(product18);
            }

            sum19 = sum19 * 0.5 + (1.0 / value15 * (blended1 - 0.15915495) + 0.15915495) * 0.5;
        }
    }

    float value4;

    if (condition)
    {
        float3 transformed = mul(float4(input.texcoord0, 1.0), g_asmDistantIndexTexMat).xyz;

        if (ShadingQuality >= 2)
        {
            float factor1 = saturate(normalize(g_cameraPos.xyz - input.texcoord0).y * 6.25);
            float sum2 = 1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1);

            sum1 = sum2 * 2.0;
        }

        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, sum1));
        float2 value2;
        float3 value1;
        float4 value;

        if (ShadingQuality == 0)
        {
            float3 transformed1 = mul(float4(input.texcoord0, 1.0), g_asmIndexTexMat).xyz;
            float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
            bool condition1 = asmIndexTextureSample.w != 0.0;

            value = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
            value1 = condition1 ? transformed1 : transformed;
            value2 = floor(abs(value.w)) * g_asmParams.xy * value1.xy + value.xy;
        }
        else
        {
            value2 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                + asmDistantIndexTextureSample.xy;
        }

        float value3;

        if (ShadingQuality == 0)
        {
            value3 = value.z + value1.z;
        }
        else
        {
            value3 = transformed.z + asmDistantIndexTextureSample.z;
        }

        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value2, value3);
        float asmDepthAtlasTextureX;

        if (ShadingQuality <= 1)
        {
            float3 sum3 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + value2.xyx;
            float sum4 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3.zy,
                value3) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892
                + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3.xy, value3)
                * 0.110858);
            float3 sum5 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + value2.xyy;
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum5.xy, value3);
            float3 sum6 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + value2.xyx;
            float sum7 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xy,
                value3) * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                sum5.xz, value3) * 0.110858 + (asmDepthAtlasTextureSample1 * 0.110858 + sum4));
            float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.zy, value3);
            float sum8 = value2.y - g_asmParams.y * 0.84;

            asmDepthAtlasTextureX = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum6.x, sum8), value3) * 0.11105
                + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum6.z, sum8), value3) * 0.11105 + (asmDepthAtlasTextureSample2 * 0.11105 + sum7));
        }
        else
        {
            asmDepthAtlasTextureX = asmDepthAtlasTextureSample;
        }

        value4 = asmDistantIndexTextureSample.w != 0.0 ? asmDepthAtlasTextureX : 1.0;
    }
    else
    {
        value4 = 1.0;
    }

    if (ShadingQuality <= 1)
    {
        output.sv_target0.x = (value9 * (0.0 + sum19 - 0.15915495) + 0.15915495) * 0.5;
    }
    else
    {
        output.sv_target0.x = 0.079577476;
    }

    if (ShadingQuality <= 1)
    {
        if (0.01 < value4)
        {
            float value16;
            float2 sum26, product20, product21;

            if (UseAmplitudes || UseFlowmap)
            {
                sum26 = product2 + input.texcoord0.xz;

                float2 factor6 = saturate((g_flowMapParameters.xy * sum26 + product3) / sum9);

                if (UseFlowmap)
                {
                    float2 product19 = (tex2D(g_flowMapDirectionsSampler, factor6).yw * 2.0 - 1.0)
                        * g_flowMapParameters.w;

                    product20 = value11 * -product19;
                    product21 = value10 * -product19;
                }

                if (UseAmplitudes)
                {
                    value16 = tex2D(g_flowMapAmplitudesSampler, factor6).x * g_scaleParameters.w;
                }
            }

            if (!UseAmplitudes)
            {
                value16 = g_scaleParameters.w;
            }

            float value17 = max(log2(0.31622776 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
            float sum27 = dot(input.texcoord0.xz, g_textureRotation.xy) * product1 + product9.x;
            float sum28 = dot(input.texcoord0.xz, float2(product7, g_textureRotation.x)) * product1 + product9.y;
            float value18;

            if (UseFlowmap)
            {
                value18 = dot(product20.yx, g_textureRotation.xy) + sum27;
            }
            else
            {
                value18 = sum27;
            }

            float value19;

            if (UseFlowmap)
            {
                value19 = dot(product20.yx, float2(product7, g_textureRotation.x)) + sum28;
            }
            else
            {
                value19 = sum28;
            }

            float blended2 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(value18, value19), 0.0, value17)).w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value18, value19), 0.0, value17)).w * 2.0
                - 1.0, g_animationInterpolator);
            float3 transformed5 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
            float2 ratio3 = transformed5.xy / transformed5.z;
            bool2 condition3 = ratio3 >= -1.0;
            bool2 condition4 = 1.0 >= ratio3;
            bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
            float2 transformed6 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
            float3 transformed7 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
            float2 ratio4 = transformed7.xy / transformed7.z;
            bool2 condition6 = ratio4 >= -1.0;
            bool2 condition7 = 1.0 >= ratio4;
            bool condition8 = condition6.y && condition6.x && condition7.y && condition7.x;
            float2 value24 = condition5 ? transformed6 : condition8
                ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
            int value25 = condition5 ? (!condition5 ? -1 : 0) : condition8 ? 1 : !condition5 ? -1 : 0;
            float value26;

            if (!(condition5 || condition8))
            {
                float3 transformed8 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
                float2 ratio5 = transformed8.xy / transformed8.z;
                float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

                if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio5)))
                {
                    value26 = 1.0;
                }
                else
                {
                    float2 factor8 = saturate((abs(ratio5) - 0.8) * 5.263158);

                    value26 = 1.0 - max(factor8.y, factor8.x);
                }

                bool2 condition9 = ratio5 >= -1.0;
                bool2 condition10 = 1.0 >= ratio5;
                bool condition11 = condition9.y && condition9.x && condition10.y && condition10.x;

                value24 = condition11 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value24;
                value25 = condition11 ? 2 : value25;
            }
            else
            {
                value26 = 1.0;
            }

            bool condition12 = value25 >= 0;
            float value27;

            if (condition12)
            {
                value27 = value26 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value24, 0.0, 0.0)).x;
            }
            else
            {
                value27 = 0.0;
            }

            float2 sum35 = 0.0 + input.texcoord0.xz;
            float3 sum38 = g_csmCascadeData[0].packedData2.xyz - g_csmCascadeData[0].packedData1.w;
            float3 sum40 = g_csmCascadeData[1].packedData2.xyz - g_csmCascadeData[1].packedData1.w;

            if (UseFlowmap)
            {
                float sum29 = dot(product21.yx, g_textureRotation.xy) + sum27;
                float sum30 = dot(product21.yx, float2(product7, g_textureRotation.x)) + sum28;
                float4 waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                    float4(float2(sum29, sum30), 0.0, value17));

                blended2 = lerp(lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum29, sum30), 0.0, value17)).w * 2.0
                    - 1.0, g_animationInterpolator), blended2, sum12);
            }

            float product25 = value16 * g_scaleParameters.y / ratio1.y * blended2;

            if (UseWave2)
            {
                float value20;
                float2 product23, product24;

                if (UseAmplitudes || UseFlowmap)
                {
                    float2 factor7 = saturate((g_flowMapParameters2.xy * sum26 + product3) / sum9);

                    if (UseFlowmap)
                    {
                        float2 product22 = (tex2D(g_flowMapDirectionsSampler, factor7).yw * 2.0 - 1.0)
                            * g_flowMapParameters2.w;

                        product23 = value14 * -product22;
                        product24 = value13 * -product22;
                    }

                    if (UseAmplitudes)
                    {
                        value20 = tex2D(g_flowMapAmplitudesSampler, factor7).y * g_scaleParameters2.w;
                    }
                }

                if (!UseAmplitudes)
                {
                    value20 = g_scaleParameters2.w;
                }

                float value21 = max(log2(0.31622776 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)),
                    0.0);
                float sum31 = dot(input.texcoord0.xz, g_textureRotation.zw) * product13 + product10.x;
                float sum32 = dot(input.texcoord0.xz, float2(product8, g_textureRotation.z)) * product13 + product10.y;
                float value22;

                if (UseFlowmap)
                {
                    value22 = dot(product23.yx, g_textureRotation.zw) + sum31;
                }
                else
                {
                    value22 = sum31;
                }

                float value23;

                if (UseFlowmap)
                {
                    value23 = dot(product23.yx, float2(product8, g_textureRotation.z)) + sum32;
                }
                else
                {
                    value23 = sum32;
                }

                float blended3 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler,
                    float4(float2(value22, value23), 0.0, value21)).w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(value22, value23), 0.0, value21)).w
                    * 2.0 - 1.0, g_animationInterpolator2);

                if (UseFlowmap)
                {
                    float sum33 = dot(product24.yx, g_textureRotation.zw) + sum31;
                    float sum34 = dot(product24.yx, float2(product8, g_textureRotation.z)) + sum32;
                    float4 waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                        float4(float2(sum33, sum34), 0.0, value21));

                    blended3 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                        tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum33, sum34), 0.0, value21)).w
                        * 2.0 - 1.0, g_animationInterpolator2), blended3, sum21);
                }

                product25 += blended3 * (value20 * g_scaleParameters2.y / ratio2.y);
            }

            float sum36 = product25 + (condition12 ? value27 : 0.0) + input.texcoord0.y;
            float3 transformed10 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0), g_csmLightViewSpace).xyz;
            float3 sum37 = transformed10 - g_csmCascadeData[0].packedData1.xyz;
            bool3 condition13 = 0.0 < g_csmCascadeData[0].packedData2.xyz - abs(sum37);
            bool condition14 = condition13.z && condition13.y && condition13.x;
            float3 factor9 = saturate((abs(sum37) - sum38) / (g_csmCascadeData[0].packedData2.xyz - sum38));
            float value28 = max(factor9.z, max(factor9.y, factor9.x));
            float value29 = condition14 ? value28 : 0.0;
            float3 sum39 = transformed10 - g_csmCascadeData[1].packedData1.xyz;
            bool3 condition15 = 0.0 < g_csmCascadeData[1].packedData2.xyz - abs(sum39);
            bool condition16 = condition15.z && condition15.y && condition15.x;
            float3 factor10 = saturate((abs(sum39) - sum40) / (g_csmCascadeData[1].packedData2.xyz - sum40));
            float value30 = max(factor10.z, max(factor10.y, factor10.x));
            int value31 = condition16 ? 1 : !condition14 ? -1 : 0;
            int value32 = condition16 ? (0.0 < value30 ? (!condition14 ? -1 : 0) : 1)
                : (condition14 ? 0.0 < value28 : true) ? -1 : 0;
            float value33 = condition16 ? value30 : value29;
            float value47;

            if (CsmNumCascades != 2)
            {
                float3 sum41 = transformed10 - g_csmCascadeData[2].packedData1.xyz;
                bool3 condition17 = 0.0 < g_csmCascadeData[2].packedData2.xyz - abs(sum41);
                bool condition18 = condition17.z && condition17.y && condition17.x;
                float3 sum42 = g_csmCascadeData[2].packedData2.xyz - g_csmCascadeData[2].packedData1.w;
                float3 factor11 = saturate((abs(sum41) - sum42) / (g_csmCascadeData[2].packedData2.xyz - sum42));
                float value34 = max(factor11.z, max(factor11.y, factor11.x));
                int value35 = condition18 ? 2 : value31;
                int value36 = condition18 ? (0.0 < value34 ? value31 : 2) : value32;
                float value37 = condition18 ? value34 : value33;

                if (CsmNumCascades == 4)
                {
                    float3 sum43 = transformed10 - g_csmCascadeData[3].packedData1.xyz;
                    bool3 condition19 = 0.0 < g_csmCascadeData[3].packedData2.xyz - abs(sum43);
                    bool condition20 = condition19.z && condition19.y && condition19.x;
                    float3 sum44 = g_csmCascadeData[3].packedData2.xyz - g_csmCascadeData[3].packedData1.w;
                    float3 factor12 = saturate((abs(sum43) - sum44) / (g_csmCascadeData[3].packedData2.xyz - sum44));
                    float value38 = max(factor12.z, max(factor12.y, factor12.x));
                    int value39 = condition20 ? 3 : value35;
                    int value40 = condition20 ? (0.0 < value38 ? value35 : 3) : value36;
                    float value41 = condition20 ? value38 : value37;
                    bool condition21 = value40 >= 0;

                    if (value39 >= 0)
                    {
                        float3 sum45 = g_csmCameraPosLS.xyz - transformed10;
                        int value42 = min(max(value39, 0), 3);
                        int value43 = condition21 ? min(max(value40, 0), 3) : value42;
                        float value44 = condition21 ? value41 : 0.0;
                        float3 transformed11 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[0].textureMat).xyz;
                        float3 transformed12 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[1].textureMat).xyz;
                        float3 transformed13 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[2].textureMat).xyz;
                        float3 transformed14 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[3].textureMat).xyz;
                        float3 value45 = value42 == 0 ? transformed11 : value42 == 1 ? transformed12 : value42 == 2
                            ? transformed13 : transformed14;
                        float csmDepthAtlasTextureSample, csmDepthAtlasTextureX;

                        if (ShadingQuality == 1)
                        {
                            csmDepthAtlasTextureSample = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value45.xy, value45.z);
                        }
                        else
                        {
                            float4 sum46 = value45.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0);
                            float csmDepthAtlasTextureSample1 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum46.xy, value45.z);
                            float csmDepthAtlasTextureSample2 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum46.zw, value45.z);

                            csmDepthAtlasTextureX = (csmDepthAtlasTextureSample1 + csmDepthAtlasTextureSample2
                                + g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value45.xy
                                + float2(0.0, 0.00013183594), value45.z)) * 0.33333334;
                        }

                        if (ShadingQuality == 1)
                        {
                            csmDepthAtlasTextureX = csmDepthAtlasTextureSample;
                        }

                        if (0.0 < value44)
                        {
                            float3 value46 = value43 == 0 ? transformed11 : value43 == 1 ? transformed12 : value43 == 2
                                ? transformed13 : transformed14;

                            if (ShadingQuality == 0)
                            {
                                float4 sum47 = value46.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0);
                                float csmDepthAtlasTextureSample3 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum47.xy, value46.z);
                                float csmDepthAtlasTextureSample4 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum47.zw, value46.z);

                                csmDepthAtlasTextureX = lerp(csmDepthAtlasTextureX,
                                    (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value46.xy
                                    + float2(0.0, 0.00013183594), value46.z)
                                    + (csmDepthAtlasTextureSample4 + csmDepthAtlasTextureSample3)) * 0.33333334,
                                    value44);
                            }
                            else
                            {
                                csmDepthAtlasTextureX = lerp(csmDepthAtlasTextureSample,
                                    g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                                    value46.xy, value46.z), value44);
                            }
                        }

                        value47 = (dot(sum45, sum45) < g_csmCameraPosLS.w * g_csmCameraPosLS.w ? 0.0
                            : (1.0 - csmDepthAtlasTextureX) * value29) + csmDepthAtlasTextureX;
                    }
                    else
                    {
                        value47 = 1.0;
                    }
                }
                else
                {
                    bool condition22 = value36 >= 0;

                    if (value35 >= 0)
                    {
                        float3 sum48 = g_csmCameraPosLS.xyz - transformed10;
                        int value48 = min(max(value35, 0), 2);
                        int value49 = condition22 ? min(max(value36, 0), 2) : value48;
                        float value50 = condition22 ? value37 : 0.0;
                        float3 transformed15 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[0].textureMat).xyz;
                        float3 transformed16 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[1].textureMat).xyz;
                        float3 transformed17 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                            g_csmCascadeData[2].textureMat).xyz;
                        float3 value51 = value48 == 0 ? transformed15 : value48 == 1 ? transformed16 : transformed17;
                        float csmDepthAtlasTextureSample5, csmDepthAtlasTextureX1;

                        if (ShadingQuality == 1)
                        {
                            csmDepthAtlasTextureSample5 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value51.xy, value51.z);
                        }
                        else
                        {
                            float4 sum49 = value51.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0);
                            float csmDepthAtlasTextureSample6 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum49.xy, value51.z);
                            float csmDepthAtlasTextureSample7 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum49.zw, value51.z);

                            csmDepthAtlasTextureX1 = (csmDepthAtlasTextureSample6 + csmDepthAtlasTextureSample7
                                + g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value51.xy
                                + float2(0.0, 0.00013183594), value51.z)) * 0.33333334;
                        }

                        if (ShadingQuality == 1)
                        {
                            csmDepthAtlasTextureX1 = csmDepthAtlasTextureSample5;
                        }

                        if (0.0 < value50)
                        {
                            float3 value52 = value49 == 0 ? transformed15 : value49 == 1 ? transformed16
                                : transformed17;

                            if (ShadingQuality == 0)
                            {
                                float4 sum50 = value52.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0);
                                float csmDepthAtlasTextureSample8 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum50.xy, value52.z);
                                float csmDepthAtlasTextureSample9 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum50.zw, value52.z);

                                csmDepthAtlasTextureX1 = lerp(csmDepthAtlasTextureX1,
                                    (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value52.xy
                                    + float2(0.0, 0.00013183594), value52.z)
                                    + (csmDepthAtlasTextureSample9 + csmDepthAtlasTextureSample8)) * 0.33333334,
                                    value50);
                            }
                            else
                            {
                                csmDepthAtlasTextureX1 = lerp(csmDepthAtlasTextureSample5,
                                    g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                                    value52.xy, value52.z), value50);
                            }
                        }

                        value47 = (dot(sum48, sum48) < g_csmCameraPosLS.w * g_csmCameraPosLS.w ? 0.0
                            : (1.0 - csmDepthAtlasTextureX1) * value29) + csmDepthAtlasTextureX1;
                    }
                    else
                    {
                        value47 = 1.0;
                    }
                }
            }
            else
            {
                bool condition23 = value32 >= 0;

                if (value31 >= 0)
                {
                    float3 sum51 = g_csmCameraPosLS.xyz - transformed10;
                    int value53 = min(max(value31, 0), 1);
                    int value54 = condition23 ? min(max(value32, 0), 1) : value53;
                    float value55 = condition23 ? value33 : 0.0;
                    float3 transformed18 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                        g_csmCascadeData[0].textureMat).xyz;
                    float3 transformed19 = mul(float4(float3(sum35.x, sum36, sum35.y), 1.0),
                        g_csmCascadeData[1].textureMat).xyz;
                    float3 value56 = value53 == 0 ? transformed18 : transformed19;
                    float csmDepthAtlasTextureSample10, csmDepthAtlasTextureX2;

                    if (ShadingQuality == 1)
                    {
                        csmDepthAtlasTextureSample10 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value56.xy, value56.z);
                    }
                    else
                    {
                        float4 sum52 = value56.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0);
                        float csmDepthAtlasTextureSample11 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum52.xy, value56.z);
                        float csmDepthAtlasTextureSample12 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum52.zw, value56.z);

                        csmDepthAtlasTextureX2 = (csmDepthAtlasTextureSample11 + csmDepthAtlasTextureSample12
                            + g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value56.xy
                            + float2(0.0, 0.00013183594), value56.z)) * 0.33333334;
                    }

                    if (ShadingQuality == 1)
                    {
                        csmDepthAtlasTextureX2 = csmDepthAtlasTextureSample10;
                    }

                    if (0.0 < value55)
                    {
                        float3 value57 = value54 == 0 ? transformed18 : transformed19;

                        if (ShadingQuality == 0)
                        {
                            float4 sum53 = value57.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0);
                            float csmDepthAtlasTextureSample13 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum53.xy, value57.z);
                            float csmDepthAtlasTextureSample14 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, sum53.zw, value57.z);

                            csmDepthAtlasTextureX2 = lerp(csmDepthAtlasTextureX2,
                                (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, value57.xy
                                + float2(0.0, 0.00013183594), value57.z)
                                + (csmDepthAtlasTextureSample14 + csmDepthAtlasTextureSample13)) * 0.33333334, value55);
                        }
                        else
                        {
                            csmDepthAtlasTextureX2 = lerp(csmDepthAtlasTextureSample10,
                                g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                                value57.xy, value57.z), value55);
                        }
                    }

                    value47 = (dot(sum51, sum51) < g_csmCameraPosLS.w * g_csmCameraPosLS.w ? 0.0
                        : (1.0 - csmDepthAtlasTextureX2) * value29) + csmDepthAtlasTextureX2;
                }
                else
                {
                    value47 = 1.0;
                }
            }

            value4 = min(value4, value47);
        }
    }

    if (CloudsShadowMode != 0)
    {
        float product26 = tex2D(g_cloudsShadowMap0SmlSampler,
            mul(float4(input.texcoord0, 1.0), g_cloudsShadowProjMat0).xy).w * g_cloudsShadowParams.x;
        float value58;

        if (CloudsShadowMode == 1)
        {
            value58 = saturate(product26);
        }
        else
        {
            value58 = saturate(product26
                + tex2D(g_cloudsShadowMap1SmlSampler, mul(float4(input.texcoord0, 1.0), g_cloudsShadowProjMat1).xy).w
                * g_cloudsShadowParams.y);
        }

        output.sv_target0.y = min(1.0 - value58, value4);
    }
    else if (ShadingQuality <= 1)
    {
        output.sv_target0.y = min(value4, 1.0);
    }
    else
    {
        output.sv_target0.y = value4;
    }

    return output;
}

technique BASE
{
    pass Pass_0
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
            DepthBias = -0.1;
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
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_cloudsShadowMode, g_csmNumCascades, g_shadingQuality, g_useAmplitudes, g_useFlowmap, g_useWave2);
    }
}

