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
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4x4 g_vtFrustum0IndirectionTexMat;
float4x4 g_vtFrustum1IndirectionTexMat;
float4 g_vtFrustum0Params;
float4 g_vtFrustum1Params;
float4 g_vtAtlas0Params;
float4 g_vtAtlas1Params;
float4 g_vtAtlas2Params;
float4 g_vtSlowCacheAtlas0Params;
float4 g_vtSlowCacheAtlas1Params;
float4 g_vtSlowCacheAtlas2Params;
float4 g_vtParams;
float4 g_vtSpaceSize;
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
float4 g_vtAtlas3Params;
float4 g_vtSlowCacheAtlas3Params;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float g_vtDisplacementDistance;
float4 g_neighborhoodSampleOffsets[5];
float4 g_quadConstants[192];
float4 g_lightDir;
float4 g_params;
float4 g_asmCoverageOffset;
float g_asmDerivedFovBias;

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_filter = 0 : [0, 1, 2, 3, 4];
selection bool g_blendInDistantShadows = false : [true, false];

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
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtAtlas3Texture;
Texture2D g_vtSlowCacheAtlas3Texture;
Texture2D g_depthSrc;
Texture2D g_srcTexture;
Texture2D g_layerIndex;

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
sampler g_asmDemSampler = sampler_state
{
    Texture = g_asmDemTexture;
    SamplerState = SamplerState {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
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

sampler g_depthSrcSampler = sampler_state
{
    Texture = g_depthSrc;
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

sampler g_layerIndexSampler = sampler_state
{
    Texture = g_layerIndex;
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

sampler g_srcTextureSampler = sampler_state
{
    Texture = g_srcTexture;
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
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_1
{
    float sv_depth0 : SV_Depth0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint value = uint(input.position0.z) * 3u;
    uint value1 = value + 1u;

    output.sv_position0 = float4(input.position0.xy * g_quadConstants[value].xy + g_quadConstants[value].zw
        + g_params.xy, 0.0, 1.0);
    output.texcoord0 = (input.position0.xy * float2(0.5, -0.5) + 0.5) * g_quadConstants[value1].xy
        + g_quadConstants[value1].zw;
    output.texcoord1 = g_quadConstants[value + 2u];

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 srcTextureSample = tex2Dlod(g_srcTextureSampler,
        float4(input.texcoord0 + g_neighborhoodSampleOffsets[0].zw, 0.0, 0.0));
    float4 sum = input.texcoord0.xyxy + g_neighborhoodSampleOffsets[1];
    float4 srcTextureSample1 = tex2Dlod(g_srcTextureSampler, float4(sum.zw, 0.0, 0.0));
    float value = min(min(srcTextureSample.x, tex2Dlod(g_srcTextureSampler, float4(input.texcoord0, 0.0, 0.0)).x),
        tex2Dlod(g_srcTextureSampler, float4(sum.xy, 0.0, 0.0)).x);
    float4 sum1 = input.texcoord0.xyxy + g_neighborhoodSampleOffsets[2];
    float value1 = min(tex2Dlod(g_srcTextureSampler, float4(sum1.zw, 0.0, 0.0)).x,
        min(min(srcTextureSample1.x, value), tex2Dlod(g_srcTextureSampler, float4(sum1.xy, 0.0, 0.0)).x));
    float4 sum2 = input.texcoord0.xyxy + g_neighborhoodSampleOffsets[3];
    float4 srcTextureSample2 = tex2Dlod(g_srcTextureSampler, float4(sum2.xy, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTextureSampler, float4(sum2.zw, 0.0, 0.0));

    output.sv_target0 = float4(min(min(srcTextureSample3.x, min(value1, srcTextureSample2.x)),
        tex2Dlod(g_srcTextureSampler, float4(input.texcoord0 + g_neighborhoodSampleOffsets[4].xy, 0.0, 0.0)).x)
        + input.texcoord1.x, 0.0, 0.0, 0.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = float4(tex2Dlod(g_depthSrcSampler, float4(input.texcoord0, 0.0, 0.0)).x + input.texcoord1.x,
        0.0, 0.0, 0.0);

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_depth0 = saturate(tex2Dlod(g_srcTextureSampler, float4(input.texcoord0, 0.0, 0.0)).x * input.texcoord1.z
        + (tex2Dlod(g_depthSrcSampler, float4(input.texcoord0, 0.0, 0.0)).x + input.texcoord1.y));

    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input, uniform bool BlendInDistantShadows, uniform int CloudsShadowMode,
    uniform int Filter)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float value = ceil(gBufferChannel0Sample.w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
    float product1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x
        * g_farPlane.x;
    float3 sum = input.texcoord0 * product1 + g_cameraPos.xyz;
    float3 gradientX = ddx(sum);
    float3 gradientY = ddy(sum);
    float3 direction = normalize(gradientX.yzx * gradientY.zxy - gradientX.zxy * gradientY.yzx);
    bool3 condition = int(value3 - float(int(value3) / 8) * 8.0) == int3(4, 7, 3);
    float vectorLength = length(product1 * input.texcoord0);
    float value4 = min(vectorLength * 0.006666667, 1.0);
    float product2 = value4 * value4 * value4;
    float sum1 = vectorLength - 1000.0;
    float3 value5 = condition.x ? direction
        * (product2 * g_asmDerivedFovBias * 0.175 + min(max(sum1 * 0.005, 0.0), 2.0)) + sum : sum;

    if (condition.y)
    {
        value5 -= g_invViewMat[2].xyz * (gBufferChannel0Sample.x * 20.0 - 10.0);
    }

    float3 transformed = mul(float4(value5, 1.0), g_asmDistantIndexTexMat).xyz;
    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
    float3 transformed1 = mul(float4(value5, 1.0), g_asmIndexTexMat).xyz;
    float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
    bool condition1 = condition.z || asmIndexTextureSample.w == 0.0;
    float value6 = frac(abs(asmDistantIndexTextureSample.w));
    float4 value7 = condition1 ? asmDistantIndexTextureSample : asmIndexTextureSample;
    float3 value8 = condition1 ? transformed : transformed1;
    float value9 = condition1 ? value6 * 2.0 : 0.0;
    float2 sum2 = floor(abs(value7.w)) * g_asmParams.xy * value8.xy + value7.xy;
    float sum3 = value7.z + value8.z;
    float2 factor = saturate((abs((transformed.xy + g_asmCoverageOffset.xy) * g_asmCoverageOffset.z * 2.0 - 1.0)
        - 0.75) * 4.0);

    output.sv_target0.xw = 0.0;

    float asmDepthAtlasTextureSample1, asmDepthAtlasTextureSample2, asmDepthAtlasTextureSample3,
        asmDepthAtlasTextureSample4, asmDepthAtlasTextureSample5, asmDepthAtlasTextureSample6,
        asmDepthAtlasTextureSample7, asmDepthAtlasTextureSample8, product5, product4, product7, product6;
    float3 product8, product3;

    if (Filter == 1 || Filter == 2)
    {
        product3 = g_asmParams.xyx * (Filter == 1 ? float3(-0.6, -0.6, 0.6) : float3(-1.2, 1.2, 1.2));

        float3 sum4 = product3 + sum2.xyx;

        product4 = g_asmParams.y * 0.0;

        float sum5 = product4 + sum2.y;
        float value10;

        if (Filter == 2)
        {
            value10 = sum5;
        }
        else
        {
            value10 = sum4.y;
        }

        product6 = g_asmParams.x * 0.0;

        float sum7 = product6 + sum2.x;

        product7 = g_asmParams.y * (Filter == 1 ? 0.6 : -1.2);
        asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum4.x, value10), sum3);
        asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum7, product7 + sum2.y), sum3);
        asmDepthAtlasTextureSample4 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum4.z, sum5), sum3);

        if (Filter == 2)
        {
            product5 = g_asmParams.y * -0.84;

            float sum6 = product5 + sum2.y;

            asmDepthAtlasTextureSample5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum7, sum4.y), sum3);
            product8 = g_asmParams.xyx * float3(0.84, 0.84, -0.84);

            float3 sum8 = product8 + sum2.xyx;

            asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum8.x, sum6), sum3);
            asmDepthAtlasTextureSample6 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum8.xy, sum3);
            asmDepthAtlasTextureSample7 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum8.zy, sum3);
            asmDepthAtlasTextureSample8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum8.z, sum6), sum3);
        }
    }

    float asmDepthAtlasTextureSample, sum10, asmDepthAtlasTextureX;

    if (Filter != 1)
    {
        asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            sum2, sum3);

        if (Filter == 2)
        {
            float sum9 = asmDepthAtlasTextureSample * 0.120892 + asmDepthAtlasTextureSample4 * 0.110858;

            asmDepthAtlasTextureX = asmDepthAtlasTextureSample3 * 0.11105
                + (asmDepthAtlasTextureSample8 * 0.11105
                + (asmDepthAtlasTextureSample7 * 0.11105
                + (asmDepthAtlasTextureSample6 * 0.11105
                + (asmDepthAtlasTextureSample2 * 0.110858
                + (asmDepthAtlasTextureSample5 * 0.110858 + (asmDepthAtlasTextureSample1 * 0.110858 + sum9))))));
        }
    }
    else
    {
        sum10 = asmDepthAtlasTextureSample2 + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample4);
        asmDepthAtlasTextureX = sum10 * 0.33333334;
    }

    if (Filter == 0 || Filter == 3 || Filter == 4)
    {
        asmDepthAtlasTextureX = asmDepthAtlasTextureSample;
    }

    if (BlendInDistantShadows)
    {
        float value11 = frac(abs(tex2Dlod(g_asmIndexSampler, float4(value8.xy, 0.0, 3.0)).w));

        if (0.0 < value11)
        {
            float sum11 = value11 * 2.0;
            float2 sum12 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                + asmDistantIndexTextureSample.xy;
            float sum13 = transformed.z + asmDistantIndexTextureSample.z;

            if (Filter == 0 || Filter == 3 || Filter == 4)
            {
                product4 = g_asmParams.y * 0.0;
            }

            float sum15 = product4 + sum12.y;
            float2 value12;

            if (Filter != 2)
            {
                value12 = g_asmParams.x * float2(1.2, -1.2);
            }
            else
            {
                value12 = product3.xz;
            }

            float2 sum14 = value12 + sum12.x;
            float product9 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum14.x, sum15), sum13) * 0.110858;
            float product10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum14.y, sum15), sum13) * 0.110858;
            float value13;

            if (Filter != 2)
            {
                value13 = product9;
            }
            else
            {
                value13 = product10;
                product10 = product9;
            }

            float sum16 = product10 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                sum12, sum13) * 0.120892 + value13);

            if (Filter == 0 || Filter == 3 || Filter == 4)
            {
                product6 = g_asmParams.x * 0.0;
            }

            float sum17 = product6 + sum12.x;
            float value17;

            if (Filter != 2)
            {
                value17 = g_asmParams.y * -0.84;
            }
            else
            {
                value17 = product8.y;
            }

            float sum20 = value17 + sum12.y;
            float value14;
            float3 product14;

            if (Filter != 2)
            {
                float2 product11 = g_asmParams.y * float2(1.2, -1.2);

                product14 = g_asmParams.xyx * float3(0.84, 0.84, -0.84);
                product7 = product11.x;
                value14 = product11.y;
            }
            else
            {
                value14 = product3.y;
            }

            float product12 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum17, product7 + sum12.y), sum13) * 0.110858;
            float product13 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum17, value14 + sum12.y), sum13) * 0.110858;

            if (Filter != 2)
            {
                product5 = product14.y;
            }

            float sum19 = product5 + sum12.y;
            float2 value15;

            if (Filter != 2)
            {
                value15 = product14.xz;
            }
            else
            {
                value15 = product8.zx;
            }

            float2 sum18 = value15 + sum12.x;
            float product15 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum18.x, sum19), sum13) * 0.11105;
            float product16 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum18.y, sum19), sum13) * 0.11105;
            float value16;

            if (Filter != 2)
            {
                value16 = product16 + (product15 + (product13 + (product12 + sum16)));
            }
            else
            {
                value16 = product12 + (product13 + sum16);
            }

            float sum21 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum18.x, sum20), sum13) * 0.11105
                + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum18.y, sum20), sum13) * 0.11105 + value16);

            if (Filter == 0 || Filter == 3 || Filter == 4)
            {
                asmDepthAtlasTextureX = lerp(asmDepthAtlasTextureSample, sum21, sum11);
            }
            else if (Filter == 1)
            {
                asmDepthAtlasTextureX += sum11 * (sum21 - sum10 * 0.33333334);
            }
            else
            {
                asmDepthAtlasTextureX = lerp(asmDepthAtlasTextureX, product16 + (product15 + sum21), sum11);
            }
        }
    }

    float value18;

    if (BlendInDistantShadows || Filter != 1)
    {
        value18 = lerp(asmDepthAtlasTextureX, 1.0, value9);
    }
    else
    {
        value18 = value9 * (1.0 - sum10 * 0.33333334) + asmDepthAtlasTextureX;
    }

    float sum22 = (asmDistantIndexTextureSample.w != 0.0 ? -value18 : -1.0) + (1.0 - max(factor.y, factor.x));

    if (BlendInDistantShadows || Filter == 2)
    {
        output.sv_target0.z = saturate(sum22);
    }
    else
    {
        output.sv_target0.z = max(sum22, 0.0);
    }

    float product17;

    if (CloudsShadowMode != 0)
    {
        product17 = tex2D(g_cloudsShadowMap0SmlSampler, mul(float4(value5, 1.0), g_cloudsShadowProjMat0).xy).w
            * g_cloudsShadowParams.x;
    }
    else
    {
        output.sv_target0.y = 0.0;
    }

    if (CloudsShadowMode == 1)
    {
        output.sv_target0.y = saturate(product17);
    }
    else if (CloudsShadowMode == 2)
    {
        output.sv_target0.y = saturate(product17
            + tex2D(g_cloudsShadowMap1SmlSampler, mul(float4(value5, 1.0), g_cloudsShadowProjMat1).xy).w
            * g_cloudsShadowParams.y);
    }

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT_1 input, uniform bool BlendInDistantShadows, uniform int CloudsShadowMode,
    uniform int Filter)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float value = ceil(gBufferChannel0Sample.w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
    int value4 = int(value3 - float(int(value3) / 8) * 8.0);
    float product1 = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x
        * g_farPlane.x;
    float3 product2 = product1 * input.texcoord0;
    float3 sum = input.texcoord0 * product1 + g_cameraPos.xyz;
    bool2 condition = value4 == int2(4, 7);

    if (condition.x)
    {
        float3 gradientX = ddx(sum);
        float3 gradientY = ddy(sum);
        float3 direction = normalize(gradientX.yzx * gradientY.zxy - gradientX.zxy * gradientY.yzx);
        float vectorLength = length(product2);
        float value5 = min(vectorLength * 0.006666667, 1.0);
        float product3 = value5 * value5 * value5;

        sum += direction * (product3 * g_asmDerivedFovBias * 0.175
            + min(max((vectorLength - 1000.0) * 0.005, 0.0), 2.0));
    }

    if (condition.y)
    {
        sum -= g_invViewMat[2].xyz * (gBufferChannel0Sample.x * 20.0 - 10.0);
    }

    float3 transformed = mul(float4(sum, 1.0), g_asmDistantIndexTexMat).xyz;
    float3 transformed1 = mul(float4(sum, 1.0), g_asmIndexTexMat).xyz;
    float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
    float blended;

    if (value4 != 3 && asmIndexTextureSample.w != 0.0 && transformed1.z < g_params.w)
    {
        float4 asmIndexTextureSample1 = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 3.0));
        float2 sum1 = floor(abs(asmIndexTextureSample1.w)) * g_asmParams.xy * transformed1.xy
            + asmIndexTextureSample1.xy;
        float sum2 = transformed1.z + asmIndexTextureSample1.z;
        float2 product4 = g_asmParams.xy * 0.5;
        float value6 = 0.0 < asmIndexTextureSample1.w
            ? saturate(sum2 - tex2Dlod(g_asmDemSampler, float4(product4 + sum1, 0.0, 0.0)).x) : 0.0;
        float value7;

        if (Filter == 4)
        {
            float4 layerIndexSample = tex2Dlod(g_layerIndexSampler, float4(transformed1.xy, 0.0, g_params.z));
            float2 sum3 = floor(abs(layerIndexSample.w)) * g_asmParams.xy * transformed1.xy + layerIndexSample.xy;
            float sum4 = transformed1.z + layerIndexSample.z;

            value7 = 0.0 < layerIndexSample.w
                ? saturate(sum4 - tex2Dlod(g_asmDemSampler, float4(product4 + sum3, 0.0, 0.0)).x) : 0.0;
        }

        if (0.0 < value6)
        {
            float value8 = frac(abs(asmIndexTextureSample.w));
            float sum5 = value8 * 2.0;
            float value9 = max(saturate(g_params.x * value6 + g_params.y), sum5);
            float value11 = min(value9 * 10.0 + 0.5, 1.0);
            float value13 = floor(value9 * 3.0);
            float sum6 = value9 * 3.0 - value13;
            float value15;

            if (0.001 < sum6)
            {
                float4 asmIndexTextureSample2 = tex2Dlod(g_asmIndexSampler,
                    float4(transformed1.xy, 0.0, value13 + 1.0));
                float2 sum7 = floor(abs(asmIndexTextureSample2.w)) * g_asmParams.xy * transformed1.xy
                    + asmIndexTextureSample2.xy;
                float sum8 = transformed1.z + asmIndexTextureSample2.z;
                float2 product5 = value11 * g_asmParams.xy;
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7, sum8);
                float3 sum9 = product5.xyx * float3(1.2, 0.0, -1.2) + sum7.xyx;
                float sum10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.zy,
                    sum8) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892
                    + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum8)
                    * 0.110858);
                float3 sum11 = product5.xyy * float3(0.0, 1.2, -1.2) + sum7.xyy;
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum11.xy, sum8);
                float3 sum12 = product5.xyx * float3(0.84, 0.84, -0.84) + sum7.xyx;
                float sum13 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum12.xy,
                    sum8) * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    sum11.xz, sum8) * 0.110858 + (asmDepthAtlasTextureSample1 * 0.110858 + sum10));
                float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum12.zy, sum8);
                float sum14 = sum7.y - product5.y * 0.84;

                value15 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(sum12.x, sum14), sum8) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(sum12.z, sum14), sum8) * 0.11105 + (asmDepthAtlasTextureSample2 * 0.11105 + sum13));
            }
            else
            {
                value15 = 1.0;
            }

            float value16;

            if (sum6 < 0.999)
            {
                float4 asmIndexTextureSample3 = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, value13));
                float2 sum15 = floor(abs(asmIndexTextureSample3.w)) * g_asmParams.xy * transformed1.xy
                    + asmIndexTextureSample3.xy;
                float sum16 = transformed1.z + asmIndexTextureSample3.z;
                float2 product6 = value11 * g_asmParams.xy;
                float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum15, sum16);
                float3 sum17 = product6.xyx * float3(1.2, 0.0, -1.2) + sum15.xyx;
                float sum18 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum17.zy,
                    sum16) * 0.110858 + (asmDepthAtlasTextureSample3 * 0.120892
                    + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum17.xy, sum16)
                    * 0.110858);
                float3 sum19 = product6.xyy * float3(0.0, 1.2, -1.2) + sum15.xyy;
                float asmDepthAtlasTextureSample4 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum19.xy, sum16);
                float3 sum20 = product6.xyx * float3(0.84, 0.84, -0.84) + sum15.xyx;
                float sum21 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum20.xy,
                    sum16) * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    sum19.xz, sum16) * 0.110858 + (asmDepthAtlasTextureSample4 * 0.110858 + sum18));
                float asmDepthAtlasTextureSample5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum20.zy, sum16);
                float sum22 = sum15.y - product6.y * 0.84;

                value16 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(sum20.x, sum22), sum16) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(sum20.z, sum22), sum16) * 0.11105 + (asmDepthAtlasTextureSample5 * 0.11105 + sum21));
            }
            else
            {
                value16 = 1.0;
            }

            blended = lerp(value16, value15, sum6);

            if (Filter == 4)
            {
                float value10 = max(saturate(g_params.x * value7 + g_params.y), sum5);
                float value12 = min(value10 * 10.0 + 0.5, 1.0);
                float value14 = floor(value10 * 3.0);

                if (0.0 < blended * value7)
                {
                    float4 layerIndexSample1 = tex2Dlod(g_layerIndexSampler, float4(transformed1.xy, 0.0, value14));
                    float2 sum23 = floor(abs(layerIndexSample1.w)) * g_asmParams.xy * transformed1.xy
                        + layerIndexSample1.xy;
                    float sum24 = transformed1.z + layerIndexSample1.z;
                    float2 product7 = value12 * g_asmParams.xy;
                    float asmDepthAtlasTextureSample6 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum23, sum24);
                    float3 product8 = product7.xyx * float3(1.2, 0.0, -1.2);
                    float3 sum25 = product8 + sum23.xyx;
                    float sum26 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        sum25.zy, sum24) * 0.110858
                        + (asmDepthAtlasTextureSample6 * 0.120892
                        + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum25.xy,
                        sum24) * 0.110858);
                    float3 product9 = product7.xyy * float3(0.0, 1.2, -1.2);
                    float3 sum27 = product9 + sum23.xyy;
                    float asmDepthAtlasTextureSample7 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum27.xy, sum24);
                    float3 product10 = product7.xyx * float3(0.84, 0.84, -0.84);
                    float3 sum28 = product10 + sum23.xyx;
                    float sum29 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        sum28.xy, sum24) * 0.11105
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum27.xz,
                        sum24) * 0.110858 + (asmDepthAtlasTextureSample7 * 0.110858 + sum26));
                    float asmDepthAtlasTextureSample8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum28.zy, sum24);
                    float product11 = product7.y * -0.84;
                    float sum30 = product11 + sum23.y;
                    float sum31 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        float2(sum28.x, sum30), sum24) * 0.11105
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        float2(sum28.z, sum30), sum24) * 0.11105 + (asmDepthAtlasTextureSample8 * 0.11105 + sum29));
                    float4 layerIndexSample2 = tex2Dlod(g_layerIndexSampler,
                        float4(transformed1.xy, 0.0, value14 + 1.0));
                    float2 sum32 = floor(abs(layerIndexSample2.w)) * g_asmParams.xy * transformed1.xy
                        + layerIndexSample2.xy;
                    float sum33 = transformed1.z + layerIndexSample2.z;
                    float asmDepthAtlasTextureSample9 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum32, sum33);
                    float3 sum34 = product8 + sum32.xyx;
                    float sum35 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        sum34.zy, sum33) * 0.110858
                        + (asmDepthAtlasTextureSample9 * 0.120892
                        + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum34.xy,
                        sum33) * 0.110858);
                    float3 sum36 = product9 + sum32.xyy;
                    float asmDepthAtlasTextureSample10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum36.xy, sum33);
                    float3 sum37 = product10 + sum32.xyx;
                    float sum38 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        sum37.xy, sum33) * 0.11105
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum36.xz,
                        sum33) * 0.110858 + (asmDepthAtlasTextureSample10 * 0.110858 + sum35));
                    float asmDepthAtlasTextureSample11 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum37.zy, sum33);
                    float sum39 = product11 + sum32.y;
                    float asmDepthAtlasTextureSample12 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum37.z, sum39), sum33);
                    float blended1 = lerp(sum31,
                        g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        float2(sum37.x, sum39), sum33) * 0.11105
                        + (asmDepthAtlasTextureSample12 * 0.11105 + (asmDepthAtlasTextureSample11 * 0.11105 + sum38)),
                        value10 * 3.0 - value14);

                    if (CloudsShadowMode == 0)
                    {
                        blended = min(blended1, blended);
                    }
                    else
                    {
                        blended = min(blended, blended1);
                    }
                }
            }
        }
        else
        {
            blended = 1.0;
        }

        if (BlendInDistantShadows)
        {
            float value17 = frac(abs(asmIndexTextureSample1.w));
            float sum40 = value17 * 2.0;

            if (0.0 < value17)
            {
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed.xy, 0.0, 0.0));
                bool condition1 = asmDistantIndexTextureSample.w != 0.0;
                float2 sum41 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                    + asmDistantIndexTextureSample.xy;
                float sum42 = transformed.z + asmDistantIndexTextureSample.z;
                float asmDepthAtlasTextureSample13 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum41, sum42);
                float3 sum43 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum41.xyx;
                float sum44 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum43.zy,
                    sum42) * 0.110858 + (asmDepthAtlasTextureSample13 * 0.120892
                    + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum43.xy, sum42)
                    * 0.110858);
                float3 sum45 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum41.xyy;
                float asmDepthAtlasTextureSample14 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum45.xy, sum42);
                float3 sum46 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum41.xyx;
                float sum47 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum46.xy,
                    sum42) * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    sum45.xz, sum42) * 0.110858 + (asmDepthAtlasTextureSample14 * 0.110858 + sum44));
                float asmDepthAtlasTextureSample15 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum46.zy, sum42);
                float sum48 = sum41.y - g_asmParams.y * 0.84;
                float asmDepthAtlasTextureSample16 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum46.z, sum48), sum42);

                blended = condition1 ? lerp(blended,
                    g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(sum46.x, sum48), sum42) * 0.11105
                    + (asmDepthAtlasTextureSample16 * 0.11105 + (asmDepthAtlasTextureSample15 * 0.11105 + sum47)),
                    sum40) : blended;
            }
        }
    }
    else
    {
        float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));

        if (asmDistantIndexTextureSample1.w != 0.0)
        {
            float2 sum49 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed.xy
                + asmDistantIndexTextureSample1.xy;
            float sum50 = transformed.z + asmDistantIndexTextureSample1.z;
            float asmDepthAtlasTextureSample17 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum49, sum50);
            float3 sum51 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum49.xyx;
            float sum52 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum51.zy,
                sum50) * 0.110858 + (asmDepthAtlasTextureSample17 * 0.120892
                + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum51.xy, sum50)
                * 0.110858);
            float3 sum53 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum49.xyy;
            float asmDepthAtlasTextureSample18 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum53.xy, sum50);
            float3 sum54 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum49.xyx;
            float sum55 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum54.xy,
                sum50) * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                sum53.xz, sum50) * 0.110858 + (asmDepthAtlasTextureSample18 * 0.110858 + sum52));
            float asmDepthAtlasTextureSample19 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum54.zy, sum50);
            float sum56 = sum49.y - g_asmParams.y * 0.84;
            float asmDepthAtlasTextureSample20 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum54.z, sum56), sum50);
            float value18 = frac(abs(asmDistantIndexTextureSample1.w));

            blended = lerp(g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(sum54.x, sum56), sum50) * 0.11105
                + (asmDepthAtlasTextureSample20 * 0.11105 + (asmDepthAtlasTextureSample19 * 0.11105 + sum55)), 1.0,
                value18 * 2.0);
        }
        else
        {
            blended = 1.0;
        }
    }

    float2 factor = saturate((abs((transformed.xy + g_asmCoverageOffset.xy) * g_asmCoverageOffset.z * 2.0 - 1.0)
        - 0.75) * 4.0);

    output.sv_target0.xzw = float3(0.0, saturate(1.0 - max(factor.y, factor.x) - blended), 0.0);

    float product12;

    if (CloudsShadowMode != 0)
    {
        product12 = tex2D(g_cloudsShadowMap0SmlSampler, mul(float4(sum, 1.0), g_cloudsShadowProjMat0).xy).w
            * g_cloudsShadowParams.x;
    }
    else
    {
        output.sv_target0.y = 0.0;
    }

    if (CloudsShadowMode == 1)
    {
        output.sv_target0.y = saturate(product12);
    }
    else if (CloudsShadowMode == 2)
    {
        output.sv_target0.y = saturate(product12
            + tex2D(g_cloudsShadowMap1SmlSampler, mul(float4(sum, 1.0), g_cloudsShadowProjMat1).xy).w
            * g_cloudsShadowParams.y);
    }

    return output;
}

technique DEM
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique copyDEM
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
            CullMode = CW;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique copyDepth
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
            DepthFunc = ALWAYS;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = NONE;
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

technique receive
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5(g_blendInDistantShadows, g_cloudsShadowMode, g_filter);
    }
}

technique receiveMRF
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry6(g_blendInDistantShadows, g_cloudsShadowMode, g_filter);
    }
}

