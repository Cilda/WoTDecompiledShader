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
float4 g_startPos;
float4 g_endPos;
float4 g_startTangent;
float4 g_endTangent;
float g_step;
uint g_numSteps;
bool g_check;
float4 g_customParams[7];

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
Texture2D g_firstTexture;
Texture2D g_secondTexture;
Texture2D g_thirdTexture;
Texture2D g_fourthTexture;
Texture2D g_fifthTexture;
Texture2D g_sixthTexture;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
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

sampler g_sixthTextureSampler = sampler_state
{
    Texture = g_sixthTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord2 : TEXCOORD2;
    float4 texcoord1 : TEXCOORD1;
    uint texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint sv_vertexid0 : SV_VertexID0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint2 value = g_numSteps + uint2(1u, 0xffffffffu);
    float value1 = value.y == input.sv_instanceid0 ? 1.0 : 0.0;
    float ratio = 1.0 / float(value.x);
    float value2 = float(input.sv_instanceid0);
    float sum = 1.0 - value2 * ratio;
    float product = sum * sum;
    float product1 = ratio * value2;
    float product2 = sum * product;
    float2 sum1 = value2 - g_customParams[4].xy;
    float product3 = product1 * 3.0;
    float product4 = product * product3;
    float product5 = product1 * product3;
    float3 sum2 = g_startTangent.xyz * g_startTangent.w + g_startPos.xyz;
    float3 sum3 = g_endTangent.xyz * g_endTangent.w + g_endPos.xyz;
    float3 sum4 = product1 * product1 * product1 * g_endPos.xyz
        + (sum * product5 * sum3 + (product2 * g_startPos.xyz + product4 * sum2));
    float4 value3 = float4(input.sv_instanceid0 + uint4(0xffffffffu, 1u, 2u, 3u));
    float4 product6 = ratio * value3;
    float4 sum5 = 1.0 - value3 * ratio;
    float2 sum6 = value3.x - g_customParams[4].xy;
    float4 product7 = product6 * 3.0;
    float4 product8 = sum5 * (product6 * product7);
    float4 product9 = sum5 * sum5;
    float4 product10 = sum5 * product9;
    float4 product11 = product7 * product9;
    float4 product12 = product6 * (product6 * product6);
    float3 sum7 = product12.x * g_endPos.xyz
        + (product8.x * sum3 + (product10.x * g_startPos.xyz + sum2 * product11.x));
    float3 sum8 = product12.y * g_endPos.xyz
        + (product8.y * sum3 + (product10.y * g_startPos.xyz + sum2 * product11.y));
    float3 sum9 = sum8 - sum4;
    float3 sum10 = product12.z * g_endPos.xyz
        + (product8.z * sum3 + (product10.z * g_startPos.xyz + sum2 * product11.z));
    float3 sum11 = sum10 - sum8;
    float3 sum12 = sum10 + sum8;
    float3 sum13 = product12.w * g_endPos.xyz
        + (product8.w * sum3 + (product10.w * g_startPos.xyz + sum2 * product11.w)) - sum10 + sum11;
    float2 value4 = input.sv_instanceid0 != 0u ? float2(0.0, -1.0) : 1.0;
    bool2 condition = input.sv_vertexid0 == uint2(1u, 2u);
    bool condition1 = condition.y || condition.x;
    float3 direction = normalize(condition1 ? lerp(sum13.yzx, sum9.yzx * 2.0 - (sum4.yzx - sum7.yzx), value1)
        : lerp(sum11.yzx + sum9.yzx, sum13.yzx, value4.x));
    float3 value5 = condition1 ? sum12 * 0.5 : lerp((sum4 + sum8) * 0.5, sum12 * 0.5, value4.x);
    float3 direction1 = normalize(g_cameraPos.xyz - value5);
    float3 direction2 = normalize(direction1.yzx * direction.yzx - direction * direction1.zxy);
    float3 product13 = direction2 * g_customParams[0].z;
    float3 product14 = direction1 * g_customParams[0].z;
    float3 product15 = (direction2 * direction1.yzx - direction1 * direction2.yzx) * g_customParams[0].z;
    float2 product16 = rsqrt(g_customParams[4].z * 6.283185) * g_customParams[5].xy;
    float2 product17 = exp2(sum6 * sum6 * -0.5 / g_customParams[4].z * 1.442695) * product16;
    float2 product18 = exp2(sum1 * sum1 * -0.5 / g_customParams[4].z * 1.442695) * product16;
    float value6 = condition1 ? product18.y + product18.x : product17.y + product17.x;
    float4 transformed = mul(float4(value5
        + (input.position0.z * product14
        + ((condition1 ? input.position0.x : value4.y * input.position0.x) * product15.yzx + product13
        * input.position0.y)), 1.0), g_viewMat);
    float4 sum14 = (0.0 * value6 + transformed.w) * g_projMat[3]
        + mul(float3(product15.z * value6 + transformed.x, product13.y * value6 + transformed.y, product14.y * value6
        + transformed.z), (float3x4)g_projMat);
    float4 factor = saturate((sum14.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value7 = max(factor.yw, factor.xz);
    float3 sum15 = sum14.xyz - g_fogParams.m_centerPosition.xyz;
    float value8 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value7.y, value7.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum14.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float product19 = (0.001 < abs(sum15.y) ? sum15.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product19)) * g_fogParamsView.x / product19;
    float dotProduct = dot(sum15, sum15);
    float product20 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(sum15), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(max(product20 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1)), 1.0),
        1.0, value8);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product20 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0, value8);

    output.sv_position0 = sum14;
    output.texcoord0 = input.texcoord0;
    output.texcoord2 = sum14.w;
    output.texcoord1 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor1, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord3 = input.sv_instanceid0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float sum = float(input.texcoord3) + input.texcoord0.x;
    float sum1 = g_customParams[2].w - g_customParams[2].z;
    float2 sum2 = g_customParams[1].xy + 1e-06;
    float2 ratio = sum / sum2;
    float2 product = sum1 * g_customParams[3].xy;
    float sum3 = product.x + ratio.x;
    float sum4 = product.y + input.texcoord0.y;
    float product1 = (g_thirdTexture.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
        float2(ratio.y, input.texcoord0.y / sum2.y)).x - 0.5) * 2.0;
    float sum5 = g_customParams[3].z + 1e-06;
    float2 product2 = (g_fourthTexture.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
        float2((product1 + sum3) / sum5, (product1 + sum4) / sum5)).xy - 0.5) * g_customParams[3].w;
    float4 firstTextureSample = g_firstTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(product2.x + (sum1 * g_customParams[0].w + ratio.x), saturate(product2.y + input.texcoord0.y)));
    float4 secondTextureSample = g_secondTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(sum / float(g_numSteps), input.texcoord0.y));
    float4 fifthTextureSample = g_fifthTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(sum1 / (g_customParams[2].x + 1e-06), input.texcoord0.y));
    float value = max(g_customParams[0].y, 0.0001);
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
        float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0));
    float3 product3 = fifthTextureSample.xyz * (secondTextureSample.xyz * firstTextureSample.xyz);
    float sixthTextureW = fifthTextureSample.w
        * (secondTextureSample.w
        * (firstTextureSample.w * saturate(1.0 / value
        * (hierarchicalZMapSample.x * g_farNearPlane.x - input.texcoord2))));

    if (g_check)
    {
        float4 sixthTextureSample = tex2D(g_sixthTextureSampler, float2(sixthTextureW, 0.5));

        sixthTextureW = sixthTextureSample.w;
        product3 *= sixthTextureSample.xyz;
    }

    output.sv_target0 = float4(sixthTextureW
        * (product3 * g_customParams[0].x * input.texcoord1.w + input.texcoord1.xyz), sixthTextureW);

    return output;
}

technique Main
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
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

