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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4x4 g_projection[3];
float4x4 g_projectionNorm[3];
float4x4 g_projectionNormInv[3];
float4 g_slope[3];
bool g_twoSided[3];
float g_weight[3];
float4 g_altitude[3];
float4 g_renderTarget0DRRParams;
float4 g_renderTarget1DRRParams;
float4 g_renderTarget2DRRParams;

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
selection int g_numLayers = 1 : [1, 2, 3];
selection bool g_useColorTintTexture = false : [true, false];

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
Texture2D g_renderTarget0;
Texture2D g_renderTarget1;
Texture2D g_renderTarget2;
Texture2D g_albedoMap0;
Texture2D g_albedoMap1;
Texture2D g_albedoMap2;
Texture2D g_normalMap0;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_colorTintMap;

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
sampler g_albedoMapSampler0Sampler = sampler_state
{
    Texture = g_albedoMap0;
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

sampler g_albedoMapSampler1Sampler = sampler_state
{
    Texture = g_albedoMap1;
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

sampler g_albedoMapSampler2Sampler = sampler_state
{
    Texture = g_albedoMap2;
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

sampler g_colorTintSampler = sampler_state
{
    Texture = g_colorTintMap;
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

sampler g_normalMapSampler0Sampler = sampler_state
{
    Texture = g_normalMap0;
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

sampler g_normalMapSampler1Sampler = sampler_state
{
    Texture = g_normalMap1;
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

sampler g_normalMapSampler2Sampler = sampler_state
{
    Texture = g_normalMap2;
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
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target4 : SV_Target4;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
    float4 sv_target4 : SV_Target4;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 1.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;

    output.sv_target0 = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target1 = g_renderTarget1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target2 = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target4 = 0.0;

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;

    output.sv_target0 = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    output.sv_target1 = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);

    return output;
}

PS_OUTPUT_2 fxo_entry3(VS_OUTPUT input, uniform int NumLayers, uniform bool UseColorTintTexture)
{
    PS_OUTPUT_2 output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 renderTarget0Sample = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 product1 = renderTarget0Sample * float4(5.0, 5.0, 5.0, 255.0);
    float value = ceil(product1.w);
    bool condition = value >= 128.0;

    if (!condition)
    {
        discard;
    }

    float value1 = condition ? value - 128.0 : value;
    bool condition1 = value1 >= 64.0;
    float value2 = condition1 ? value1 - 64.0 : value1;
    bool condition2 = value2 >= 32.0;
    float value3 = condition2 ? value2 - 32.0 : value2;
    float value4 = condition ? value3 + 128.0 : value3;
    float value5 = condition1 ? value4 + 64.0 : value4;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float2 factor = saturate((ratio.y - g_altitude[0].xz) * g_altitude[0].yw);
    float sum = 1.0 - dot(g_projection[0][2].xyz, ratio);
    float dotProduct = dot(g_projection[0][0].xyz, ratio);
    float4 albedoMap0Sample = tex2D(g_albedoMapSampler0Sampler, float2(dotProduct, sum));
    float4 normalMap0Sample = tex2D(g_normalMapSampler0Sampler, float2(dotProduct, sum));
    float product2 = albedoMap0Sample.w * g_weight[0];
    float3 power = pow(albedoMap0Sample.xyz, g_gammaCorrection.x);
    float4 renderTarget1Sample = g_renderTarget1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 renderTarget2Sample = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 sum1 = renderTarget1Sample.xyz * 2.0 - 1.0;
    float value6 = rsqrt(dot(sum1, sum1));
    float3 direction = normalize(sum1);
    float dotProduct3 = dot(g_projectionNorm[0][1].xyz, direction);
    float product3 = factor.y
        * (factor.x * (product2 * saturate(((g_twoSided[0] ? abs(dotProduct3) : dotProduct3) - g_slope[0].x)
        * g_slope[0].w)));
    float2 blended = lerp(renderTarget0Sample.xy, normalMap0Sample.xz, saturate(product3 * 2.0));
    float2 sum4 = normalMap0Sample.yw * 2.0 - 1.0;
    float value9 = sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0));
    float value10 = dotProduct3 * (g_twoSided[0] ? 1.0 : 0.0) < 0.0 ? -1.0 : 1.0;
    float3 transformed1 = mul(direction, (float3x3)g_projectionNormInv[0]);
    float2 sum5 = product3 * (normalMap0Sample.yw * 2.0 - 1.0) + 0.0 + transformed1.zx;
    float3 sum6 = product3 * (mul(float3(sum5.y, (product3 * (value10 * value9 - 1.0) + 1.0) * transformed1.y, sum5.x),
        (float3x3)g_projectionNorm[0]) - sum1 * value6) + direction;
    float3 direction1 = normalize(sum6);

    output.sv_target0.zw = float2(renderTarget0Sample.z, (condition2 ? value5 + 32.0 : value5) * 0.003921569);
    output.sv_target3 = float4(renderTarget2Sample.xy, 0.0, 0.0);
    output.sv_target4 = float4(min(pow(product1.xyz, g_gammaCorrection.x), 5.0) * 0.2, 0.0);

    float product5, sum11;
    float3 power2;
    float4 normalMap2Sample;

    if (NumLayers == 3)
    {
        float dotProduct1 = dot(g_projectionNorm[2][1].xyz, direction);
        float value7 = g_twoSided[2] ? abs(dotProduct1) : dotProduct1;
        float sum3 = 1.0 - dot(g_projection[2][2].xyz, ratio);
        float dotProduct5 = dot(g_projection[2][0].xyz, ratio);

        normalMap2Sample = tex2D(g_normalMapSampler2Sampler, float2(dotProduct5, sum3));

        float4 albedoMap2Sample = tex2D(g_albedoMapSampler2Sampler, float2(dotProduct5, sum3));

        power2 = pow(albedoMap2Sample.xyz, g_gammaCorrection.x);

        float2 factor2 = saturate((ratio.y - g_altitude[2].xz) * g_altitude[2].yw);

        product5 = factor2.y * (factor2.x
            * (albedoMap2Sample.w * g_weight[2] * saturate((value7 - g_slope[2].x) * g_slope[2].w)));

        float value14 = dotProduct1 * (g_twoSided[2] ? 1.0 : 0.0) < 0.0 ? -1.0 : 1.0;
        float2 sum10 = normalMap2Sample.yw * 2.0 - 1.0;

        sum11 = product5 * (value14 * sqrt(1.0 - min(dot(sum10.yx, sum10.yx), 1.0)) - 1.0) + 1.0;
    }

    float product4;
    float2 blended1;
    float3 power1;

    if (NumLayers != 1)
    {
        float dotProduct2 = dot(g_projectionNorm[1][1].xyz, direction);
        float value8 = g_twoSided[1] ? abs(dotProduct2) : dotProduct2;
        float sum2 = 1.0 - dot(g_projection[1][2].xyz, ratio);
        float dotProduct4 = dot(g_projection[1][0].xyz, ratio);
        float4 normalMap1Sample = tex2D(g_normalMapSampler1Sampler, float2(dotProduct4, sum2));
        float4 albedoMap1Sample = tex2D(g_albedoMapSampler1Sampler, float2(dotProduct4, sum2));

        power1 = pow(albedoMap1Sample.xyz, g_gammaCorrection.x);

        float2 factor1 = saturate((ratio.y - g_altitude[1].xz) * g_altitude[1].yw);

        product4 = factor1.y * (factor1.x
            * (albedoMap1Sample.w * g_weight[1] * saturate((value8 - g_slope[1].x) * g_slope[1].w)));
        blended1 = lerp(blended, normalMap1Sample.xz, saturate(product4 * 2.0));

        float value11 = rsqrt(dot(sum6, sum6));
        float value12 = dotProduct2 * (g_twoSided[1] ? 1.0 : 0.0) < 0.0 ? -1.0 : 1.0;
        float2 sum7 = normalMap1Sample.yw * 2.0 - 1.0;
        float value13 = sqrt(1.0 - min(dot(sum7.yx, sum7.yx), 1.0));
        float3 transformed2 = mul(direction1, (float3x3)g_projectionNormInv[1]);
        float2 sum8 = product4 * (normalMap1Sample.yw * 2.0 - 1.0) + 0.0 + transformed2.zx;
        float3 sum9 = product4 * (mul(float3(sum8.y, (product4 * (value12 * value13 - 1.0) + 1.0) * transformed2.y,
            sum8.x), (float3x3)g_projectionNorm[1]) - sum6 * value11) + direction1;

        direction1 = normalize(sum9);

        if (NumLayers == 3)
        {
            float3 transformed3 = mul(direction1, (float3x3)g_projectionNormInv[2]);
            float2 sum12 = product5 * (normalMap2Sample.yw * 2.0 - 1.0) + 0.0 + transformed3.zx;

            direction1 = normalize(product5
                * (mul(float3(sum12.y, sum11 * transformed3.y, sum12.x), (float3x3)g_projectionNorm[2]) - sum9
                * rsqrt(dot(sum9, sum9))) + direction1);
            output.sv_target0.xy = lerp(blended1, normalMap2Sample.xz, saturate(product5 * 2.0));
        }
    }
    else
    {
        output.sv_target0.xy = blended;
    }

    if (NumLayers == 2)
    {
        output.sv_target0.xy = blended1;
    }

    output.sv_target1 = float4(direction1 * 0.5 + 0.5, renderTarget1Sample.w);

    float4 colorTintMapSample;

    if (UseColorTintTexture)
    {
        float2 ratio1 = (ratio.xz - g_worldXZBounds.xy) / (g_worldXZBounds.zw - g_worldXZBounds.xy);

        colorTintMapSample = tex2Dlod(g_colorTintSampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0));
        power *= colorTintMapSample.xyz;
    }

    float3 blended2 = lerp(pow(renderTarget2Sample.xyz, g_gammaCorrection.x), power, product3);

    if (NumLayers != 1 && UseColorTintTexture)
    {
        power1 *= colorTintMapSample.xyz;
    }

    if (NumLayers != 1)
    {
        blended2 = lerp(blended2, power1, product4);

        if (NumLayers == 3)
        {
            if (UseColorTintTexture)
            {
                power2 *= colorTintMapSample.xyz;
            }

            blended2 = lerp(blended2, power2, product5);
        }
    }

    output.sv_target2 = float4(pow(blended2, g_gammaCorrection.y), renderTarget2Sample.w);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input, uniform int NumLayers, uniform bool UseColorTintTexture)
{
    PS_OUTPUT_1 output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 renderTarget0Sample = g_renderTarget0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float value = ceil(renderTarget0Sample.w * 255.0);
    bool condition = value >= 128.0;

    if (!condition)
    {
        discard;
    }

    float3 direction = normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz
        * 2.0 - 1.0);
    float dotProduct = dot(g_projectionNorm[0][1].xyz, direction);
    float value3 = g_twoSided[0] ? abs(dotProduct) : dotProduct;
    float4 renderTarget2Sample = g_renderTarget2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float sum = 1.0 - dot(g_projection[0][2].xyz, ratio);
    float dotProduct3 = dot(g_projection[0][0].xyz, ratio);
    float4 albedoMap0Sample = tex2D(g_albedoMapSampler0Sampler, float2(dotProduct3, sum));
    float3 power = pow(albedoMap0Sample.xyz, g_gammaCorrection.x);
    float2 factor = saturate((ratio.y - g_altitude[0].xz) * g_altitude[0].yw);
    float product1 = factor.y
        * (saturate((value3 - g_slope[0].x) * g_slope[0].w) * (albedoMap0Sample.w * g_weight[0]) * factor.x);
    float2 blended = lerp(renderTarget0Sample.xy, tex2D(g_normalMapSampler0Sampler, float2(dotProduct3, sum)).xz,
        saturate(product1 * 2.0));
    float value4 = condition ? value - 128.0 : value;
    bool condition1 = value4 >= 64.0;
    float value5 = condition1 ? value4 - 64.0 : value4;
    bool condition2 = value5 >= 32.0;
    float value6 = condition2 ? value5 - 32.0 : value5;
    float value7 = condition ? value6 + 128.0 : value6;
    float value8 = condition1 ? value7 + 64.0 : value7;

    output.sv_target0.zw = float2(renderTarget0Sample.z, (condition2 ? value8 + 32.0 : value8) * 0.003921569);

    float product2, sum2, dotProduct5, product3;
    float2 blended1;
    float3 power1, power2;

    if (NumLayers != 1)
    {
        float dotProduct1 = dot(g_projectionNorm[1][1].xyz, direction);
        float value2 = g_twoSided[1] ? abs(dotProduct1) : dotProduct1;
        float sum1 = 1.0 - dot(g_projection[1][2].xyz, ratio);
        float dotProduct4 = dot(g_projection[1][0].xyz, ratio);
        float4 albedoMap1Sample = tex2D(g_albedoMapSampler1Sampler, float2(dotProduct4, sum1));

        power1 = pow(albedoMap1Sample.xyz, g_gammaCorrection.x);

        float2 factor1 = saturate((ratio.y - g_altitude[1].xz) * g_altitude[1].yw);

        product2 = factor1.y * (saturate((value2 - g_slope[1].x) * g_slope[1].w) * (albedoMap1Sample.w * g_weight[1])
            * factor1.x);
        blended1 = lerp(blended, tex2D(g_normalMapSampler1Sampler, float2(dotProduct4, sum1)).xz,
            saturate(product2 * 2.0));

        if (NumLayers == 3)
        {
            float dotProduct2 = dot(g_projectionNorm[2][1].xyz, direction);
            float value1 = g_twoSided[2] ? abs(dotProduct2) : dotProduct2;

            sum2 = 1.0 - dot(g_projection[2][2].xyz, ratio);
            dotProduct5 = dot(g_projection[2][0].xyz, ratio);

            float4 albedoMap2Sample = tex2D(g_albedoMapSampler2Sampler, float2(dotProduct5, sum2));

            power2 = pow(albedoMap2Sample.xyz, g_gammaCorrection.x);

            float2 factor2 = saturate((ratio.y - g_altitude[2].xz) * g_altitude[2].yw);

            product3 = factor2.y * (factor2.x
                * (saturate((value1 - g_slope[2].x) * g_slope[2].w) * (albedoMap2Sample.w * g_weight[2])));
        }
    }

    float4 colorTintMapSample;

    if (UseColorTintTexture)
    {
        float2 ratio1 = (ratio.xz - g_worldXZBounds.xy) / (g_worldXZBounds.zw - g_worldXZBounds.xy);

        colorTintMapSample = tex2Dlod(g_colorTintSampler, float4(float2(ratio1.x, 1.0 - ratio1.y), 0.0, 0.0));
        power *= colorTintMapSample.xyz;
    }

    float3 blended2 = lerp(pow(renderTarget2Sample.xyz, g_gammaCorrection.x), power, product1);

    if (NumLayers == 1)
    {
        output.sv_target0.xy = blended;
    }
    else
    {
        if (NumLayers == 2)
        {
            output.sv_target0.xy = blended1;
        }
        else
        {
            output.sv_target0.xy = lerp(blended1, tex2D(g_normalMapSampler2Sampler, float2(dotProduct5, sum2)).xz,
                saturate(product3 * 2.0));
        }

        if (UseColorTintTexture)
        {
            power1 *= colorTintMapSample.xyz;
        }

        blended2 = lerp(blended2, power1, product2);

        if (NumLayers == 3)
        {
            if (UseColorTintTexture)
            {
                power2 *= colorTintMapSample.xyz;
            }

            blended2 = lerp(blended2, power2, product3);
        }
    }

    output.sv_target1 = float4(pow(blended2, g_gammaCorrection.y), renderTarget2Sample.w);

    return output;
}

technique COPY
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique COPY_SIMPLE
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 128;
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique MAIN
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(g_numLayers, g_useColorTintTexture);
    }
}

technique MAIN_SIMPLE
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 128;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = RED | GREEN | BLUE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4(g_numLayers, g_useColorTintTexture);
    }
}

