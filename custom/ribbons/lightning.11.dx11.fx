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
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float4 g_startPos;
float4 g_endPos;
float4 g_startTangent;
float4 g_endTangent;
float g_step;
uint g_numSteps;
bool g_check;
float4 g_customParams[7];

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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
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
    float texcoord4 : TEXCOORD4;
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint2 value = g_numSteps + uint2(1u, 0xffffffffu);
    float ratio = 1.0 / float(value.x);
    uint value1 = uint(input.texcoord4);
    float value2 = float(value1);
    float sum = 1.0 - value2 * ratio;
    float product = sum * sum;
    float product1 = product * sum;
    float product2 = ratio * value2;
    float2 sum1 = value2 - g_customParams[4].xy;
    float product3 = product2 * 3.0;
    float product4 = product * product3;
    float product5 = product2 * product3;
    float3 sum2 = g_startTangent.xyz * g_startTangent.w + g_startPos.xyz;
    float3 sum3 = g_endTangent.xyz * g_endTangent.w + g_endPos.xyz;
    float3 sum4 = product2 * product2 * product2 * g_endPos.xyz
        + (sum * product5 * sum3 + (product1 * g_startPos.xyz + product4 * sum2));
    float4 value3 = float4(value1 + uint4(0xffffffffu, 1u, 2u, 3u));
    float4 product6 = ratio * value3;
    float4 sum5 = 1.0 - value3 * ratio;
    float2 sum6 = value3.x - g_customParams[4].xy;
    float4 product7 = product6 * 3.0;
    float4 product8 = sum5 * (product6 * product7);
    float4 product9 = sum5 * sum5;
    float4 product10 = sum5 * product9;
    float4 product11 = product7 * product9;
    float4 product12 = product6 * (product6 * product6);
    float3 sum7 = product12.y * g_endPos.xyz
        + (product8.y * sum3 + (product10.y * g_startPos.xyz + sum2 * product11.y));
    float3 sum8 = sum7 - sum4;
    float3 sum9 = sum8 * 2.0
        - (sum4 - (product12.x * g_endPos.xyz
        + (product8.x * sum3 + (product10.x * g_startPos.xyz + sum2 * product11.x))));
    float3 sum10 = product12.z * g_endPos.xyz
        + (product8.z * sum3 + (product10.z * g_startPos.xyz + sum2 * product11.z));
    float3 sum11 = sum10 - sum7;
    float3 sum12 = sum10 + sum7;
    float3 sum13 = product12.w * g_endPos.xyz
        + (product8.w * sum3 + (product10.w * g_startPos.xyz + sum2 * product11.w)) - sum10 + sum11;
    float2 value4 = value1 != 0u ? float2(0.0, -1.0) : 1.0;
    bool2 condition = input.sv_vertexid0 == uint2(1u, 2u);
    bool condition1 = condition.y || condition.x;
    float3 direction = normalize(condition1 ? lerp(sum13.yzx, sum9.yzx, value.y == value1 ? 1.0 : 0.0)
        : lerp(sum11.yzx + sum8.yzx, sum13.yzx, value4.x));
    float3 value5 = condition1 ? sum12 * 0.5 : lerp((sum4 + sum7) * 0.5, sum12 * 0.5, value4.x);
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
    float3 sum15 = sum14.xyz - g_cameraPos.xyz;
    float value8 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value7.y, value7.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum14.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum15, sum15);
    float product19 = (0.001 < abs(sum15.y) ? sum15.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio1 = (1.0 - exp2(-product19)) * g_fogParamsView.x / product19;
    float value9 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value9 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0),
        1.0, value8);
    float sum16 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product20 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition2 = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = sum14;
    output.texcoord0 = input.texcoord0;
    output.texcoord2 = sum14.w;
    output.texcoord1 = float4(condition2 ? product20 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product20, condition2 ? sum16 * g_localFogForwardParams.w : sum16);
    output.texcoord3 = value1;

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
    float ratio1 = sum / float(g_numSteps);
    float sum6 = g_customParams[2].x + 1e-06;
    float4 firstTextureSample = g_firstTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(product2.x + (sum1 * g_customParams[0].w + ratio.x), saturate(product2.y + input.texcoord0.y)));
    float4 product3 = g_fifthTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2(sum1 / sum6, input.texcoord0.y))
        * (firstTextureSample * g_secondTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(ratio1, input.texcoord0.y)));

    if (g_check)
    {
        float4 sixthTextureSample = tex2D(g_sixthTextureSampler, float2(product3.w, 0.5));

        product3 = float4(product3.xyz * sixthTextureSample.xyz, sixthTextureSample.w);
    }

    output.sv_target0 = float4(product3.w
        * (product3.xyz * g_customParams[6].x * input.texcoord1.w + input.texcoord1.xyz), product3.w);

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

