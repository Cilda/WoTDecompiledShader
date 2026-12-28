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
bool g_visualizeSplits;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
int g_globalOmniLightStaticShadowMasks[4];
int g_globalOmniLightDynamicShadowMasks[4];
int g_globalSpotLightStaticShadowMasks[4];
int g_globalSpotLightDynamicShadowMasks[4];
float4 g_kernelSize;
float4 g_dynamicShadowAtlasUVRanges;
float4 g_staticShadowAtlasUVRanges;
float4x4 g_shadowMatrix;
float g_shadowBias;
float g_sssWidthBackPass;
float g_backShrinkerPosBias;
float4 g_smAtlasSize;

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
shared selection bool g_enableStochasticFlakes : StochasticFlakesEnabled = false : [true, false];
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
selection bool g_showOverdraw = false : [false];
selection bool g_lowShadowsQuality = false : [false, true];
selection bool g_separateSpecular = true : [false, true];
selection int g_lightingQualityClustered = 0 : [0, 1, 2];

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
shared Texture3D<uint4> g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer<uint> g_lightIndexList : LightIndexList;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
shared Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
shared Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D g_dynamicShadowAtlas;
Texture2D g_staticShadowAtlas;
struct fxo_structured_element_96 { uint words[24]; };
StructuredBuffer<fxo_structured_element_96> g_globalLightShadowParams;
Texture2D<uint4> g_lightCountList;
shared Texture2D g_IceLut : IceLut;

SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_LINEAR_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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
SamplerComparisonState SS_SHADOW_MAP_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        ComparisonFunc = LESS;
};
sampler iceLUTMapSampler = sampler_state
{
    Texture = g_IceLut;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_depthBasedEffectsTextureLinearSmlSampler = sampler_state
{
    Texture = g_depthBasedEffectsTexture;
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

sampler g_shadowBlockerMapSmlSampler = sampler_state
{
    Texture = g_dynamicShadowAtlas;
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

sampler g_normalsGGXRoughSampler = sampler_state
{
    Texture = g_normalsGGXRough;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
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
    float sum = input.texcoord1.y - 0.5;

    if (sum < 0.0 || 0.03125 < sum || 1.0 < input.texcoord1.x)
    {
        discard;
    }

    uint lightIndexList = g_lightIndexList[uint(input.texcoord1.x * 8192.0)];
    float product = float(lightIndexList) * 0.03125;
    float value = 1000u < lightIndexList ? 0.0 : product * product;
    uint4 lightCountListSample = g_lightCountList.Load(int3(0, 0, 0));
    bool condition = 0.015625 < sum;
    bool4 condition1 = uint4(100u, 1000u, 2000u, 8000u) < lightCountListSample.x;
    float value1 = condition1.x ? 0.1 : lightCountListSample.x != 0u ? 0.0 : 1.0;
    bool3 condition2 = uint3(16384u, 32000u, 64000u) < lightCountListSample.x;

    output.sv_target0 = float4(condition
        ? (condition2.z ? 10.0 : condition2.y ? 5.0 : condition2.x ? float3(1.0, 0.0, 0.0) : condition1.w
        ? float3(1.0, 1.0, 0.0) : condition1.z ? float3(0.0, 1.0, 0.0) : condition1.y ? 0.4 : value1) : value, 1.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool EnableStochasticFlakes, uniform int LightingQualityClustered,
    uniform bool LowShadowsQuality, uniform bool SeparateSpecular, uniform bool ShowOverdraw)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float product1 = abs(hierarchicalZMapSample.x) * g_farPlane.x;
    float sum = g_clusterShadingParams.z * 0.06 + 1.0;
    float product2 = log2(product1 * 0.06 + 1.0) * rcp(log2(sum) * 0.6931472) * 0.6931472;
    uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(input.texcoord1 * g_clusterShadingParams.xy),
        int(uint(saturate(product2) * 16.0)), 0));
    uint value = localLightsFrustumSample.x >> 18u & 127u;
    uint value1 = localLightsFrustumSample.x >> 25u;

    if (value1 == 0u && value == 0u)
    {
        discard;
    }

    uint value2 = localLightsFrustumSample.x & 0x3ffffu;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 direction = normalize(gBufferChannel1Sample.xyz * 2.0 - 1.0);
    float value3 = ceil(gBufferChannel0Sample.w * 255.0);
    float value4 = value3 >= 128.0 ? value3 - 128.0 : value3;
    float value5 = value4 >= 64.0 ? value4 - 64.0 : value4;
    float value6 = value5 >= 32.0 ? value5 - 32.0 : value5;
    bool2 condition = value6 - float(int(value6) / 8) * 8.0 == float2(6.0, 0.0);
    float product3 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(hierarchicalZMapSample.x)), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float power1 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
    float value7 = min(g_SSAOParams[0].z
        * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0) + 1.0, 1.0);
    bool condition2 = condition.x && gBufferChannel2Sample.w == 0.007843138;
    bool condition3 = abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition.x;
    float3 value8 = condition2 ? power : value7 * value7 * power;
    float value9 = condition2 ? gBufferChannel0Sample.z : 0.0;
    float value10 = condition2 ? 1.0 - gBufferChannel1Sample.w : value7;
    float value11 = condition2 ? 0.0 : condition3 ? gBufferChannel0Sample.z : 0.0;
    float value12;
    float3 value13, product4;

    if (condition.y)
    {
        float sum1 = 1.0 - gBufferChannel0Sample.z;
        float3 power2 = pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum1, 0.0), 0.0, 0.0)).xyz, g_gammaCorrection.x);

        product4 = gBufferChannel0Sample.z * power2;
        value12 = gBufferChannel0Sample.y * ((1.0 - power2.x * gBufferChannel0Sample.z) * 0.281 + 0.143);
        value13 = product4 * (sum1 * (1.0 - gBufferChannel2Sample.w)) * 0.079577476;
    }
    else
    {
        value12 = 0.0;
        value13 = 0.0;
        product4 = 0.0;
    }

    uint value22 = value1 + value;
    float3 direction1 = normalize(g_cameraPos.xyz - ratio);
    float3 value23 = sqrt(value8);
    float3 ratio1 = value8 / (value8.x + 0.004);
    bool2 condition6 = float(condition2 ? 1 : condition3 ? 2 : 0) == float2(1.0, 2.0);
    float3 blended = lerp(power1, value8, power1);
    float value25 = min(power1 * 50.0, 1.0);
    float3 direction2 = normalize(ratio - g_cameraPos.xyz);
    float value27 = max(value12, 0.01597927);
    float product9 = value27 * value27;
    float product10 = product9 * product9;
    bool condition1;
    float value26;

    if (LightingQualityClustered == 0 || SeparateSpecular)
    {
        condition1 = condition.x && gBufferChannel2Sample.w == 0.003921569;

        if (SeparateSpecular)
        {
            value26 = condition1 ? 0.0 : 1.0;
        }
    }

    bool condition5;
    float value16, value17, value15, value21, product6, sum5;
    float3 value18, value20;

    if (EnableStochasticFlakes)
    {
        bool condition4 = g_writeGBufferVelocityBranch && g_lightingQuality == 0;
        float value19;

        if (condition4)
        {
            float3 sum2 = g_cameraPos.xyz - ratio;
            float value14 = max(1.0 - product3 * 200.0, 0.0);

            value15 = value14 * value14 != 0.0 ? 1.0 : 0.0;

            float3 sum3 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz * 2.0
                - 1.0;
            float2 sum4 = direction.xz + sum3.xy;
            float2 product5 = (1.0 - min(length(sum2) * 0.01, 1.0)) * g_flakesParams.zw;

            value16 = value15 * product5.y;
            value17 = g_flakesParams.x;
            value19 = 0.05;
            value21 = product5.x;
            value18 = normalize(float3(sum4.x, direction.y * sum3.z, sum4.y));
            value20 = normalize(sum2);
        }
        else
        {
            value16 = 0.0;
            value17 = 0.0;
            value19 = 0.0;
            value15 = 0.0;
            value21 = 0.0;
            value18 = 0.0;
            value20 = 0.0;
        }

        condition5 = condition4 && 0.001 < value15;
        product6 = value19 * value19;
        sum5 = value19 * value19 - 1.0;
    }

    float value24, ratio2, product8;
    float3 product7, sum8, sum9;

    if (LightingQualityClustered != 2)
    {
        value24 = min(power1 * power1 * 3.2, 1.0);

        float3 sum6 = value24 * (ratio1 - 1.0) + 1.0;

        product7 = power1 * sum6;
        sum9 = 1.0 - power1 * sum6;

        if (LightingQualityClustered == 0)
        {
            ratio2 = (1.0 - gBufferChannel0Sample.z) * 8.25 / (g_sssWidthBackPass * 0.004);
        }
    }
    else
    {
        float sum7 = 1.0 - power1;

        sum8 = ratio1 * power1 + sum7;
        product8 = sum7 * 0.3183099;
    }

    bool condition7 = true;
    uint index = 0u;
    float3 value29;

    if (EnableStochasticFlakes)
    {
        value29 = direction;
    }

    float3 sum10 = 0.0;
    float value28;

    if (EnableStochasticFlakes)
    {
        value28 = product3;
    }

    [loop]
    while (index < value22)
    {
        bool condition8 = index >= value;
        uint lightIndexList = g_lightIndexList[value2 + index];
        bool value49, value50;
        float product14;
        float3 value51, direction3;

        if (condition8)
        {
            float3 sum11 = g_globalSpotLights[lightIndexList].position.xyz - ratio;
            float vectorLength = length(sum11);

            direction3 = normalize(sum11);

            float3 orientation = g_globalSpotLights[lightIndexList].orientation.xyz;
            float2 product11 = 0.0 * orientation.yz;
            float2 product12 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList].orientation.w;
            float product13 = orientation1 * 0.0;
            float sum12 = product13 + (product12.y - orientation.x);
            float sum13 = orientation1 + (product12.x - product11.x);
            float sum14 = product13 + (orientation.y - product11.y);
            float sum15 = (orientation.y * sum13 - sum12 * orientation.z) * 2.0 + 0.0;
            float sum16 = (orientation.z * sum14 - sum13 * orientation.x) * 2.0 + 0.0;
            float sum17 = (orientation.x * sum12 - sum14 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList].attenuation.x;
            float value30 = vectorLength < 0.6666667 * attenuation ? 1.0 / dot(sum11, sum11) : attenuation1
                * vectorLength - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList].attenuation.z;

            product14 = saturate((dot(float3(-sum15, -sum16, -sum17), direction3) - attenuation2)
                / (1.0 - attenuation2)) * saturate(value30);

            float lightmaskParams = g_globalSpotLights[lightIndexList].lightmaskParams.x;
            uint value31 = asuint(lightmaskParams) >> 16u;
            uint value32 = 65535u & asuint(lightmaskParams);

            if (value31 != 65535u)
            {
                float3 sum18 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 direction4 = normalize((-orientation * sum18.yzx - sum18 * -orientation.yzx) * 2.0 + sum11.zxy);
                float sum19 = 1.5707963 - abs(direction4.x) * 0.156583;
                float value33 = sqrt(1.0 - abs(direction4.x));
                bool2 condition9 = 0.0 < direction4.xy;
                float value34 = condition9.x ? sum19 * value33 : 3.1415925 - sum19 * value33;
                bool condition10 = abs(direction4.y) < abs(direction4.z);
                float2 product15 = direction4.yz * rcp(direction4.zy);
                float value35 = condition10 ? product15.x : product15.y;
                float sum20 = 1.0584 - abs(value35) * 0.273;
                float2 value36 = condition9.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum21 = value35 * sum20 + (direction4.z < 0.0 ? value36.x : 0.0);
                float sum22 = value36.y - value35 * sum20;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value34 * 0.3183099, (condition10 ? sum21 : sum22) * 0.15915495 + 0.5,
                    float(value31)), 0.0).x;
            }

            if (value32 != 65535u)
            {
                float product16 = 1.1 * g_globalSpotLights[lightIndexList].attenuation.w;
                float3 sum23 = orientation1 * sum11 + (-orientation.yzx * sum11.zxy - sum11.yzx * -orientation.zxy);
                float3 sum24 = (-orientation * sum23.yzx - sum23 * -orientation.yzx) * 2.0 + sum11.zxy;
                float2 sum25 = 0.5 - rcp(rcp(attenuation) * sum24.x) * (rcp(product16) * sum24.yz) * 0.5;
                float lightmaskParams1 = g_globalSpotLights[lightIndexList].lightmaskParams.y;
                float value37 = float(65535u & asuint(lightmaskParams1));
                float product17 = sum25.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalSpotLights[lightIndexList].lightmaskParams.zw;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product17 * 0.01 + lightmaskParams2.x, sum25.y * value37 * 0.01 + lightmaskParams2.y,
                    float(value32)), 0.0).x;
            }

            if (0.00001 >= saturate(product14))
            {
                index += 1u;
                continue;
            }

            int value38 = int(lightIndexList) / 32;
            int value39 = 1 << int(lightIndexList) % 32;

            value49 = (value39 & g_globalSpotLightDynamicShadowMasks[value38]) != 0;
            value50 = (value39 & g_globalSpotLightStaticShadowMasks[value38]) != 0;
            value51 = g_globalSpotLights[lightIndexList].colour.xyz;
        }
        else
        {
            float3 sum26 = g_globalOmniLights[lightIndexList].position.xyz - ratio;
            float dotProduct = dot(sum26.yxz, sum26.yxz);
            float vectorLength1 = length(sum26.yxz);
            float3 direction5 = normalize(sum26.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;

            product14 = saturate(vectorLength1 < 0.6666667 * colour ? 1.0 / dotProduct : position * vectorLength1
                - position * colour);

            float lightmaskParams3 = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value40 = asuint(lightmaskParams3) >> 16u;
            uint value41 = 65535u & asuint(lightmaskParams3);

            if (value40 != 65535u)
            {
                float sum27 = 1.5707963 - abs(direction5.x) * 0.156583;
                float value42 = sqrt(1.0 - abs(direction5.x));
                bool2 condition11 = 0.0 < direction5.xz;
                float value43 = condition11.x ? sum27 * value42 : 3.1415925 - sum27 * value42;
                bool condition12 = abs(direction5.z) < abs(direction5.y);
                float2 product18 = direction5.yz * rcp(direction5.zy);
                float value44 = condition12 ? product18.y : product18.x;
                float sum28 = 1.0584 - abs(value44) * 0.273;
                float2 value45 = condition11.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum29 = value44 * sum28 + (direction5.y < 0.0 ? value45.x : 0.0);
                float sum30 = value45.y - value44 * sum28;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value43 * 0.3183099, (condition12 ? sum29 : sum30) * 0.15915495 + 0.5, float(value40)),
                    0.0).x;
            }

            if (value41 != 65535u)
            {
                bool4 condition13 = abs(sum26.xxyy) >= abs(sum26.yzxz);
                float3 ratio3 = rcp(abs(sum26));
                bool2 condition14 = condition13.yw && condition13.xz;
                float4 product19 = sum26.zyxz * ratio3.xxyy;
                float2 sum31 = (condition14.x ? product19.xy : condition14.y ? product19.zw : sum26.xy * ratio3.z)
                    * 0.5 + 0.5;
                float lightmaskParams4 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value46 = float(65535u & asuint(lightmaskParams4));
                float product20 = sum31.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product20 * 0.01 + lightmaskParams5.x, sum31.y * value46 * 0.01 + lightmaskParams5.y,
                    float(value41)), 0.0).x;
            }

            if (0.00001 >= saturate(product14))
            {
                index += 1u;
                continue;
            }

            int value47 = int(lightIndexList) / 32;
            int value48 = 1 << int(lightIndexList) % 32;

            value49 = (value48 & g_globalOmniLightDynamicShadowMasks[value47]) != 0;
            value50 = (value48 & g_globalOmniLightStaticShadowMasks[value47]) != 0;
            value51 = g_globalOmniLights[lightIndexList].colour.xyz;
            direction3 = direction5.yxz;
        }

        condition7 = condition6.x ? value49 : condition7;

        uint value52;

        if (LightingQualityClustered == 0)
        {
            value52 = lightIndexList + (condition8 ? 0u : 128u);
        }

        float value54;

        if (value49 || value50)
        {
            if (LightingQualityClustered != 0)
            {
                value52 = (condition8 ? 0u : 128u) + lightIndexList;
            }

            uint words = g_globalLightShadowParams[value52].words[16];
            uint words1 = g_globalLightShadowParams[value52].words[17];
            uint words2 = g_globalLightShadowParams[value52].words[18];
            uint words3 = g_globalLightShadowParams[value52].words[19];
            uint words4 = g_globalLightShadowParams[value52].words[20];
            uint words5 = g_globalLightShadowParams[value52].words[21];
            float dotProduct1 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[12]),
                asfloat(g_globalLightShadowParams[value52].words[13]),
                asfloat(g_globalLightShadowParams[value52].words[14]),
                asfloat(g_globalLightShadowParams[value52].words[15])), float4(ratio, 1.0));
            float sum32 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[0]),
                asfloat(g_globalLightShadowParams[value52].words[1]),
                asfloat(g_globalLightShadowParams[value52].words[2]),
                asfloat(g_globalLightShadowParams[value52].words[3])), float4(ratio, 1.0)) / dotProduct1 * 0.5 + 0.5;
            float sum33 = 0.5 - dot(float4(asfloat(g_globalLightShadowParams[value52].words[4]),
                asfloat(g_globalLightShadowParams[value52].words[5]),
                asfloat(g_globalLightShadowParams[value52].words[6]),
                asfloat(g_globalLightShadowParams[value52].words[7])), float4(ratio, 1.0)) / dotProduct1 * 0.5;
            float sum34 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[8]),
                asfloat(g_globalLightShadowParams[value52].words[9]),
                asfloat(g_globalLightShadowParams[value52].words[10]),
                asfloat(g_globalLightShadowParams[value52].words[11])), float4(ratio, 1.0)) / dotProduct1
                - asfloat(g_globalLightShadowParams[value52].words[22]);

            if (value50)
            {
                float sum35 = sum32 * asfloat(words4) + asfloat(words);
                float sum36 = sum33 * asfloat(words4) + asfloat(words1);
                float factor2 = saturate(g_kernelSize.y * 0.0 + sum36);
                float factor3 = saturate(g_kernelSize.x * 0.0 + sum35);
                float3 product21 = g_kernelSize.xyx
                    * (LowShadowsQuality ? float3(0.6, -0.6, -0.6) : float3(0.84, 0.84, -0.84));
                float factor6 = saturate(product21.y + sum36);
                float2 factor5 = saturate(product21.xz + sum35);
                float staticShadowAtlasSample2 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor5.y, factor6), sum34);
                float factor7 = saturate(g_kernelSize.y * (LowShadowsQuality ? 0.6 : -0.84) + sum36);
                float sum37, staticShadowAtlasSample, value53, staticShadowAtlasSample3, staticShadowAtlasSample5,
                    staticShadowAtlasSample6;
                float2 factor4;

                if (!LowShadowsQuality)
                {
                    float factor = saturate(sum35);
                    float2 factor1 = saturate(g_kernelSize.x * float2(1.2, -1.2) + sum35);

                    sum37 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor, saturate(sum36)), sum34) * 0.120892
                        + g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, float2(factor1.x, factor2),
                        sum34) * 0.110858;
                    factor4 = saturate(g_kernelSize.y * float2(1.2, -1.2) + sum36);
                    staticShadowAtlasSample = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor3, factor4.x), sum34);
                    staticShadowAtlasSample3 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor5.x, factor6), sum34);
                    staticShadowAtlasSample5 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor5.y, factor7), sum34);
                    staticShadowAtlasSample6 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor5.x, factor7), sum34);
                    value53 = factor1.y;
                }
                else
                {
                    value53 = factor5.x;
                }

                float staticShadowAtlasSample1 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(value53, factor2), sum34);

                if (!LowShadowsQuality)
                {
                    factor7 = factor4.y;
                }

                float staticShadowAtlasSample4 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor3, factor7), sum34);

                if (!LowShadowsQuality)
                {
                    value54 = staticShadowAtlasSample6 * 0.11105
                        + (staticShadowAtlasSample5 * 0.11105
                        + (staticShadowAtlasSample2 * 0.11105
                        + (staticShadowAtlasSample3 * 0.11105
                        + (staticShadowAtlasSample4 * 0.110858
                        + (staticShadowAtlasSample * 0.110858 + (staticShadowAtlasSample1 * 0.110858 + sum37))))));
                }
                else
                {
                    value54 = (staticShadowAtlasSample2 + staticShadowAtlasSample1 + staticShadowAtlasSample4)
                        * 0.33333334;
                }
            }
            else
            {
                value54 = 1.0;
            }

            if (value49)
            {
                float sum38 = sum32 * asfloat(words5) + asfloat(words2);
                float sum39 = sum33 * asfloat(words5) + asfloat(words3);
                float factor9 = saturate(g_kernelSize.w * 0.0 + sum39);
                float2 factor8 = saturate(g_kernelSize.z * (LowShadowsQuality ? float2(0.6, -0.6) : float2(1.2, -1.2))
                    + sum38);
                float dynamicShadowAtlasSample1 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor8.x, factor9), sum34);
                float factor10 = saturate(g_kernelSize.z * 0.0 + sum38);
                float2 factor11 = saturate(g_kernelSize.w * (LowShadowsQuality ? float2(0.6, -0.6) : float2(1.2, -1.2))
                    + sum39);

                if (LowShadowsQuality)
                {
                    factor9 = factor11.y;
                }

                float dynamicShadowAtlasSample2 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor10, factor11.x), sum34);
                float dynamicShadowAtlasSample4 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor8.y, factor9), sum34);
                float value55;

                if (!LowShadowsQuality)
                {
                    float dynamicShadowAtlasSample = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(saturate(sum38), saturate(sum39)), sum34);
                    float product22 = dynamicShadowAtlasSample1 * 0.110858;
                    float dynamicShadowAtlasSample3 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor10, factor11.y), sum34);
                    float3 product23 = g_kernelSize.zwz * float3(0.84, 0.84, -0.84);
                    float factor13 = saturate(product23.y + sum39);
                    float2 factor12 = saturate(product23.xz + sum38);
                    float sum40 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor12.x, factor13), sum34) * 0.11105
                        + (dynamicShadowAtlasSample3 * 0.110858
                        + (dynamicShadowAtlasSample2 * 0.110858
                        + (dynamicShadowAtlasSample4 * 0.110858 + (dynamicShadowAtlasSample * 0.120892 + product22))));
                    float dynamicShadowAtlasSample5 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor12.y, factor13), sum34);
                    float factor14 = saturate(sum39 - g_kernelSize.w * 0.84);

                    value55 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor12.x, factor14), sum34) * 0.11105
                        + (g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, float2(factor12.y, factor14),
                        sum34) * 0.11105 + (dynamicShadowAtlasSample5 * 0.11105 + sum40));
                }
                else
                {
                    value55 = (dynamicShadowAtlasSample4 + dynamicShadowAtlasSample1 + dynamicShadowAtlasSample2)
                        * 0.33333334;
                }

                value54 *= value55;
            }
        }
        else
        {
            value54 = 1.0;
        }

        float value57, value58;
        float3 value83;

        if (EnableStochasticFlakes)
        {
            float dotProduct2 = dot(value18, normalize(value20 + direction3));
            float value56 = max(value15 * (product6 / (dotProduct2 * dotProduct2 * sum5 + 1.0)) - value17, 0.0);

            value57 = value56 * value56 != 0.0 ? 1.0 : 0.0;
            value58 = condition5 ? lerp(value28, value21, value57) : value28;
            value83 = condition5 ? direction : value29;
        }
        else
        {
            value58 = product3;
        }

        float3 value59;

        if (EnableStochasticFlakes)
        {
            value59 = condition5 ? lerp(lerp(value29, value18, value57), value18, value16) : value29;
        }
        else
        {
            value59 = direction;
        }

        float dotProduct3 = dot(value59, direction3);
        float dotProduct4 = dot(value59, direction1);
        float value81;
        float3 value82;

        if (condition6.x)
        {
            float dotProduct5 = dot(direction1, direction3);
            float value62 = abs(dotProduct4);
            float sum41 = 1.5707963 - value62 * 0.156583;
            bool condition15 = dotProduct4 >= 0.0;
            float sum42 = 1.5707963 - abs(dotProduct3) * 0.156583;
            float sum43 = 1.0 - abs(dotProduct3);
            float value63 = sqrt(sum43);
            float sum44 = 1.5707963 - (dotProduct3 >= 0.0 ? sum42 * value63 : 3.1415925 - sum42 * value63);
            float3 sum45 = direction3 - dotProduct3 * value59;
            float3 sum46 = direction1 - dotProduct4 * value59;
            float product24 = dot(sum45, sum46) * rsqrt(dot(sum45, sum45) * dot(sum46, sum46) + 0.0001);
            float3 sum47 = product24 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
            float value64 = sqrt(saturate(sum47.x));
            float value65 = condition7 ? 1.0 : saturate(dotProduct5 + 1.0);
            float3 sum50 = dotProduct4 + dotProduct3 + float3(0.07, -0.035, -0.14);
            float3 product26 = sum50 * sum50 * -0.5;
            float sum51 = 1.0 - sqrt(saturate(dotProduct5 * 0.5 + 0.5));
            float product28 = sum51 * sum51;
            float sum52 = sum51 * (product28 * product28) * 0.9534794 + 0.04652057;
            float2 value67 = exp2(sum47.yz * 1.442695);
            float product30 = value65 * value65;
            float3 direction6 = normalize(sum46);
            float product31 = power1
                * (lerp(saturate((dot(direction6, direction3) + 1.0) * 0.25), sum43, 0.33) * 0.3183099);
            float value69 = sqrt(1.0 - value62);
            float value70 = cos(abs(1.5707963 - (condition15 ? sum41 * value69 : 3.1415925 - sum41 * value69) - sum44)
                * 0.5);
            float2 ratio5 = float2(1.19, 0.8) / value70;
            float ratio6 = 1.0 / (value70 * 0.36 + ratio5.x);
            float product32 = (ratio6 * (0.6 - product24 * 0.8) + 1.0) * value64;
            float sum53 = 1.0 - value70 * sqrt(1.0 - product32 * product32);
            float product33 = sum53 * sum53;
            float product34 = ratio6 * product32;
            float sum54 = 1.0 - (sum53 * (product33 * product33) * 0.9534794 + 0.04652057);
            float3 product35 = pow(value8, sqrt(1.0 - product34 * product34) * 0.5 / value70) * (sum54 * sum54);
            float sum55 = 1.0 - value70 * 0.25;
            float product37 = sum55 * sum55;
            float sum56 = sum55 * (product37 * product37) * 0.9534794 + 0.04652057;
            float3 power3 = pow(value8, ratio5.y);
            float sum57 = 1.0 - sum56;
            float3 product38 = sum56 * (sum57 * sum57) * (power3 * power3);
            float sum48, product25, sum49;

            if (!EnableStochasticFlakes)
            {
                float value60 = max(1.0 - product3, 0.003921569);

                product25 = value60 * value60;
                sum48 = product25 * 2.0;
            }
            else
            {
                float value61 = min(max(1.0 - value58, 0.003921569), 1.0);

                product25 = value61 * value61;
                sum49 = product25 * 2.0;
            }

            float value66 = product25 * product25;
            float4 product27 = product25 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
            float product29 = value65 * (value64 * (exp2(product26.x / value66 * 1.442695) / product27.y) * sum52);
            float value68;

            if (EnableStochasticFlakes)
            {
                value68 = sum49 * sum49;
            }
            else
            {
                value68 = sum48 * sum48;
            }

            float ratio4 = exp2(product26.z / value68 * 1.442695) / product27.w;
            float3 product36 = value67.x
                * (exp2(product26.y / (product27.x * product27.x) * 1.442695) / product27.z * product35);

            value81 = value10;
            value82 = -min(-(value23 * product31
                + (ratio4 * product38 * value67.y + (product29 * 0.25 + value9 * (product30 * product36)))), 0.0);
        }
        else
        {
            float3 direction7 = normalize(direction1 + direction3);
            float factor15 = saturate(dotProduct3);
            float factor16 = saturate(dot(value59, direction7));
            float dotProduct6 = dot(direction3, direction7);
            float value71;

            if (EnableStochasticFlakes)
            {
                value71 = sqrt(value58);
            }
            else
            {
                value71 = sqrt(product3);
            }

            float value72 = abs(dotProduct4);
            float value73 = exp2(dotProduct6 * (dotProduct6 * -5.55473 - 6.98316));
            float3 value74;

            if (LightingQualityClustered != 2)
            {
                value74 = sum9 * value73 + product7;
            }
            else
            {
                value74 = sum8 * lerp(power1, 1.0, value73);
            }

            float sum58 = 1.0001 - factor16 * factor16;
            float product39 = sum58 * sum58;
            float3 blended1 = lerp(blended, 1.0, value73);
            float ratio7 = 1.0 / ((value72 + factor15 - factor15 * value72) * 4.0);
            float sum59 = 1.0 - value58;
            float sum60 = sum59 * sum59 + max(0.3 - value71 * 1.3, 0.0);
            float value75 = max(sum60, 0.01597927);
            float product40 = value75 * value75;
            float product41 = product40 * product40;
            float sum61 = (factor16 * product41 - factor16) * factor16 + 1.0;
            float ratio8 = product41 / (sum61 * sum61 * 3.1415925);
            float value77 = max(1.0 - sum60 * sum60, 0.001);
            float value78 = exp2(-(factor16 * factor16 / sum58) / value77 * 1.442695);
            float value79 = condition6.y
                ? lerp(ratio8, (value78 * 4.0 / product39 + 1.0) / (value77 * 4.0 + 1.0), value11) : ratio8;
            float value76, value80, sum64;

            if (LightingQualityClustered != 2)
            {
                float product42 = sum60 * sum60;
                float product43 = product42 * 0.5;
                float sum62 = 1.0 - product42 * 0.5;
                float sum63 = sum60 * (dotProduct6 * dotProduct6) * 2.5 - 1.0;

                sum64 = sum63 * exp2(factor15 * (factor15 * -5.55473 - 6.98316)) + 1.0;

                float sum65 = sum63 * exp2(abs(dotProduct4) * (abs(dotProduct4) * -5.55473 - 6.98316)) + 1.0;

                if (!EnableStochasticFlakes)
                {
                    value80 = sum65;
                }
                else
                {
                    value80 = sum64;
                    sum64 = sum65;
                }

                value76 = (abs(dotProduct4) * sum62 + product43) * (factor15 * sum62 + product43) + 1.1755e-38;
            }
            else
            {
                value76 = max(abs(dotProduct4), factor15);
            }

            float ratio9 = 0.25 / value76;

            if (LightingQualityClustered != 2)
            {
                product8 = (1.0 - (condition6.y ? power1 : value24)) * (value80 * sum64 * 0.3183099);
            }

            float3 product44 = factor15
                * (value25 * ((condition6.y ? lerp(ratio9, ratio7, value11) : ratio9) * value79)
                * (condition6.y ? blended1 : value74));

            if (SeparateSpecular)
            {
                product44 *= value26;
            }

            value81 = 1.0;
            value82 = value8 * max(factor15 * product8, 0.0) + product44;
        }

        float3 product45 = value81 * product14 * (value51 * value82);

        if (!EnableStochasticFlakes)
        {
            value83 = direction;
        }

        if (condition.y)
        {
            float dotProduct7 = dot(direction2, value83);
            float sum66 = 1.0 - (1.0 - dotProduct7 * dotProduct7) * 0.56532305;
            float3 value84 = sum66 >= 0.0 ? direction2 * 0.7518797 - value83 * (dotProduct7 * 0.7518797 + sqrt(sum66))
                : 0.0;
            float3 sum67 = value51 * (value13 * product14) + product45;
            float dotProduct8 = dot(-direction3, value83);
            float sum68 = 1.0 - (1.0 - dotProduct8 * dotProduct8) * 1.7689002;
            float sum69 = dotProduct8 * 1.33 + sqrt(sum68);
            float dotProduct9 = dot(-value83,
                normalize((sum68 >= 0.0 ? direction3 * -1.33 - value83 * sum69 : 0.0) + value84));
            float sum70 = (dotProduct9 * product10 - dotProduct9) * dotProduct9 + 1.0;
            float ratio10 = product10 / (sum70 * sum70 * 3.1415925);

            product45 = max(value51 * (product4 * (product14 * (dotProduct8 * ratio10) * 0.15915495)), 0.0) + sum67;
        }

        sum10 += product45 * value54;

        if (LightingQualityClustered == 0)
        {
            if (condition1 && condition8)
            {
                uint words6 = g_globalLightShadowParams[value52].words[21];
                float3 sum71 = g_globalSpotLights[lightIndexList].position.xyz - ratio;
                float3 direction8 = normalize(sum71);
                float3 sum72 = direction8 * g_backShrinkerPosBias * 0.0007 + ratio;
                float dotProduct10 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[12]),
                    asfloat(g_globalLightShadowParams[value52].words[13]),
                    asfloat(g_globalLightShadowParams[value52].words[14]),
                    asfloat(g_globalLightShadowParams[value52].words[15])), float4(sum72, 1.0));
                float2 product46 = -g_smAtlasSize.zw * 0.5;
                float sum73 = product46.x
                    + ((dot(float4(asfloat(g_globalLightShadowParams[value52].words[0]),
                    asfloat(g_globalLightShadowParams[value52].words[1]),
                    asfloat(g_globalLightShadowParams[value52].words[2]),
                    asfloat(g_globalLightShadowParams[value52].words[3])), float4(sum72, 1.0)) / dotProduct10 * 0.5
                    + 0.5) * asfloat(words6) + asfloat(g_globalLightShadowParams[value52].words[18]));
                float sum74 = product46.y
                    + ((0.5 - dot(float4(asfloat(g_globalLightShadowParams[value52].words[4]),
                    asfloat(g_globalLightShadowParams[value52].words[5]),
                    asfloat(g_globalLightShadowParams[value52].words[6]),
                    asfloat(g_globalLightShadowParams[value52].words[7])), float4(sum72, 1.0)) / dotProduct10 * 0.5)
                    * asfloat(words6) + asfloat(g_globalLightShadowParams[value52].words[19]));
                float attenuation3 = g_globalSpotLights[lightIndexList].attenuation.y;
                float2 product47 = float2(0.2, 0.6666667) * attenuation3;
                float attenuation4 = g_globalSpotLights[lightIndexList].attenuation.z;
                float sum75 = 1.0 - attenuation4;
                float ratio11 = product47.x
                    / lerp(attenuation3, 0.2,
                    dot(float4(asfloat(g_globalLightShadowParams[value52].words[8]),
                    asfloat(g_globalLightShadowParams[value52].words[9]),
                    asfloat(g_globalLightShadowParams[value52].words[10]),
                    asfloat(g_globalLightShadowParams[value52].words[11])), float4(sum72, 1.0)) / dotProduct10);
                float sum76 = g_smAtlasSize.w + sum74;
                float sum77 = g_smAtlasSize.z + sum73;
                float ratio12 = product47.x
                    / lerp(attenuation3, 0.2,
                    tex2Dlod(g_shadowBlockerMapSmlSampler, float4(float2(0.0 + sum73, sum76), 0.0, 0.0)).x);
                float ratio13 = product47.x
                    / lerp(attenuation3, 0.2,
                    tex2Dlod(g_shadowBlockerMapSmlSampler, float4(float2(sum77, sum76), 0.0, 0.0)).x);
                float ratio14 = product47.x
                    / lerp(attenuation3, 0.2,
                    tex2Dlod(g_shadowBlockerMapSmlSampler, float4(float2(sum77, 0.0 + sum74), 0.0, 0.0)).x);
                float ratio15 = product47.x
                    / lerp(attenuation3, 0.2,
                    tex2Dlod(g_shadowBlockerMapSmlSampler, float4(float2(sum73, sum74), 0.0, 0.0)).x);
                float value85 = abs(ratio11 - ratio12) < 0.25 ? 1.0 : 0.0;
                float value86 = abs(ratio11 - ratio13) < 0.25 ? 1.0 : 0.0;
                float value87 = abs(ratio11 - ratio14) < 0.25 ? 1.0 : 0.0;
                float value88 = abs(ratio11 - ratio15) < 0.25 ? 1.0 : 0.0;
                float sum78 = frac(sum73 * g_smAtlasSize.x) - 1.0;
                float sum79 = frac(sum74 * g_smAtlasSize.y) - 1.0;
                float blended2 = lerp(ratio12, ratio13, value85 * value86 * sum78 + value86);
                float blended3 = lerp(ratio15, ratio14, value88 * value87 * sum78 + value87);
                float sum80 = value87 + value88;
                float value89 = min(value86 + value85, 1.0);
                float product48 = ratio2
                    * max(ratio11 - lerp(blended3, blended2, min(sum80, 1.0) * value89 * sum79 + value89), 0.015);
                float product49 = product48 * -product48;
                float4 value90 = exp2(product49 * float4(225.4211, 29.807749, 7.7149463, 2.5444357));
                float2 value91 = exp2(product49 * float2(0.7249724, 0.1946957));
                float3 sum81 = value91.y * float3(0.078, 0.0, 0.0)
                    + (value91.x * float3(0.358, 0.004, 0.0)
                    + (value90.w * float3(0.113, 0.007, 0.007)
                    + (value90.z * float3(0.118, 0.198, 0.0)
                    + (value90.x * float3(0.233, 0.455, 0.649) + value90.y * float3(0.1, 0.336, 0.344)))));
                float vectorLength2 = length(sum71);
                float3 orientation2 = g_globalSpotLights[lightIndexList].orientation.xyz;
                float2 product50 = 0.0 * orientation2.yz;
                float2 product51 = orientation2.xz * 0.0;
                float orientation3 = g_globalSpotLights[lightIndexList].orientation.w;
                float product52 = orientation3 * 0.0;
                float sum82 = product52 + (product51.y - orientation2.x);
                float sum83 = orientation3 + (product51.x - product50.x);
                float sum84 = product52 + (orientation2.y - product50.y);
                float sum85 = (orientation2.y * sum83 - sum82 * orientation2.z) * 2.0 + 0.0;
                float sum86 = (orientation2.z * sum84 - sum83 * orientation2.x) * 2.0 + 0.0;
                float sum87 = (orientation2.x * sum82 - sum84 * orientation2.y) * 2.0 + 1.0;
                float ratio16 = 1.0 / dot(sum71, sum71);
                float attenuation5 = g_globalSpotLights[lightIndexList].attenuation.x;
                float sum88 = attenuation5 * vectorLength2 - attenuation3 * attenuation5;
                bool condition16 = vectorLength2 < product47.y;
                float product53 = saturate(condition16 ? ratio16 : sum88)
                    * saturate((dot(float3(-sum85, -sum86, -sum87), direction8) - attenuation4) / sum75);
                float lightmaskParams6 = g_globalSpotLights[lightIndexList].lightmaskParams.x;
                uint value92 = asuint(lightmaskParams6) >> 16u;
                uint value93 = 65535u & asuint(lightmaskParams6);

                if (value92 != 65535u)
                {
                    float3 sum89 = orientation3 * sum71
                        + (-orientation2.yzx * sum71.zxy - sum71.yzx * -orientation2.zxy);
                    float3 direction9 = normalize((-orientation2 * sum89.yzx - sum89 * -orientation2.yzx) * 2.0
                        + sum71.zxy);
                    float sum90 = 1.5707963 - abs(direction9.x) * 0.156583;
                    float value94 = sqrt(1.0 - abs(direction9.x));
                    bool2 condition17 = 0.0 < direction9.xy;
                    float value95 = condition17.x ? sum90 * value94 : 3.1415925 - sum90 * value94;
                    bool condition18 = abs(direction9.y) < abs(direction9.z);
                    float2 product54 = direction9.yz * rcp(direction9.zy);
                    float value96 = condition18 ? product54.x : product54.y;
                    float sum91 = 1.0584 - abs(value96) * 0.273;
                    float2 value97 = condition17.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                    float sum92 = value96 * sum91 + (direction9.z < 0.0 ? value97.x : 0.0);
                    float sum93 = value97.y - value96 * sum91;

                    product53 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float3(1.0 - value95 * 0.3183099, (condition18 ? sum92 : sum93) * 0.15915495 + 0.5,
                        float(value92)), 0.0).x;
                }

                if (value93 != 65535u)
                {
                    float product55 = 1.1 * g_globalSpotLights[lightIndexList].attenuation.w;
                    float3 sum94 = orientation3 * sum71
                        + (-orientation2.yzx * sum71.zxy - sum71.yzx * -orientation2.zxy);
                    float3 sum95 = (-orientation2 * sum94.yzx - sum94 * -orientation2.yzx) * 2.0 + sum71.zxy;
                    float2 sum96 = 0.5 - rcp(rcp(attenuation3) * sum95.x) * (rcp(product55) * sum95.yz) * 0.5;
                    float lightmaskParams7 = g_globalSpotLights[lightIndexList].lightmaskParams.y;
                    float value98 = float(65535u & asuint(lightmaskParams7));
                    float product56 = sum96.x * float(asuint(lightmaskParams7) >> 16u);
                    float2 lightmaskParams8 = g_globalSpotLights[lightIndexList].lightmaskParams.zw;

                    product53 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                        float3(product56 * 0.01 + lightmaskParams8.x, sum96.y * value98 * 0.01 + lightmaskParams8.y,
                        float(value93)), 0.0).x;
                }

                float factor17 = saturate(dot(direction8, -value83) + 0.3);

                sum10 += min(max(product53 * (value8 * (factor17 * sum81))
                    * g_globalSpotLights[lightIndexList].colour.xyz, 0.0), 65535.0);
            }
        }

        index += 1u;

        if (EnableStochasticFlakes)
        {
            value29 = value83;
            value28 = condition5 ? product3 : value28;
        }
    }

    output.sv_target0 = float4(sum10, 0.0);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform bool EnableStochasticFlakes, uniform int LightingQualityClustered,
    uniform bool LowShadowsQuality, uniform bool ShowOverdraw)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 hierarchicalZMapSample = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float product1 = abs(hierarchicalZMapSample.x) * g_farPlane.x;
    float sum = g_clusterShadingParams.z * 0.06 + 1.0;
    float product2 = log2(product1 * 0.06 + 1.0) * rcp(log2(sum) * 0.6931472) * 0.6931472;
    uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(input.texcoord1 * g_clusterShadingParams.xy),
        int(uint(saturate(product2) * 16.0)), 0));
    uint value = localLightsFrustumSample.x >> 18u & 127u;
    uint value1 = localLightsFrustumSample.x >> 25u;

    if (value1 == 0u && value == 0u)
    {
        discard;
    }

    uint value2 = localLightsFrustumSample.x & 0x3ffffu;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 direction = normalize(gBufferChannel1Sample.xyz * 2.0 - 1.0);
    float value3 = ceil(gBufferChannel0Sample.w * 255.0);
    float value4 = value3 >= 128.0 ? value3 - 128.0 : value3;
    float value5 = value4 >= 64.0 ? value4 - 64.0 : value4;
    float value6 = value5 >= 32.0 ? value5 - 32.0 : value5;
    bool2 condition = value6 - float(int(value6) / 8) * 8.0 == float2(6.0, 0.0);
    float product3 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(hierarchicalZMapSample.x)), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float power1 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
    float value7 = min(g_SSAOParams[0].z
        * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0) + 1.0, 1.0);
    bool2 condition1 = condition.x && gBufferChannel2Sample.w == float2(0.003921569, 0.007843138);
    bool condition2 = abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition.x;
    float3 value8 = condition1.y ? power : value7 * value7 * power;
    float value9 = condition1.y ? gBufferChannel0Sample.z : 0.0;
    float value10 = condition1.y ? 1.0 - gBufferChannel1Sample.w : value7;
    float value12;
    float3 value13, product4;

    if (condition.y)
    {
        float sum1 = 1.0 - gBufferChannel0Sample.z;
        float3 power2 = pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum1, 0.0), 0.0, 0.0)).xyz, g_gammaCorrection.x);

        product4 = gBufferChannel0Sample.z * power2;
        value12 = gBufferChannel0Sample.y * ((1.0 - power2.x * gBufferChannel0Sample.z) * 0.281 + 0.143);
        value13 = product4 * (sum1 * (1.0 - gBufferChannel2Sample.w)) * 0.079577476;
    }
    else
    {
        value12 = 0.0;
        value13 = 0.0;
        product4 = 0.0;
    }

    uint value22 = value1 + value;
    float3 direction1 = normalize(g_cameraPos.xyz - ratio);
    float3 value23 = sqrt(value8);
    float3 ratio1 = value8 / (value8.x + 0.004);
    bool2 condition5 = float(condition1.y ? 1 : condition2 ? 2 : 0) == float2(1.0, 2.0);
    float3 blended = lerp(power1, value8, power1);
    float value25 = min(power1 * 50.0, 1.0);
    float2 value11 = condition1 ? 0.0 : float2(1.0, condition2 ? gBufferChannel0Sample.z : 0.0);
    float3 direction2 = normalize(ratio - g_cameraPos.xyz);
    float value26 = max(value12, 0.01597927);
    float product9 = value26 * value26;
    float product10 = product9 * product9;
    bool condition4;
    float value16, value15, value21, product6, sum5, value17;
    float3 value20, value18;

    if (EnableStochasticFlakes)
    {
        bool condition3 = g_writeGBufferVelocityBranch && g_lightingQuality == 0;
        float value19;

        if (condition3)
        {
            float3 sum2 = g_cameraPos.xyz - ratio;
            float value14 = max(1.0 - product3 * 200.0, 0.0);

            value15 = value14 * value14 != 0.0 ? 1.0 : 0.0;

            float3 sum3 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz * 2.0
                - 1.0;
            float2 sum4 = direction.xz + sum3.xy;
            float2 product5 = (1.0 - min(length(sum2) * 0.01, 1.0)) * g_flakesParams.zw;

            value16 = value15 * product5.y;
            value19 = 0.05;
            value20 = normalize(sum2);
            value21 = product5.x;
            value17 = g_flakesParams.x;
            value18 = normalize(float3(sum4.x, direction.y * sum3.z, sum4.y));
        }
        else
        {
            value16 = 0.0;
            value15 = 0.0;
            value19 = 0.0;
            value20 = 0.0;
            value21 = 0.0;
            value17 = 0.0;
            value18 = 0.0;
        }

        condition4 = condition3 && 0.001 < value15;
        product6 = value19 * value19;
        sum5 = value19 * value19 - 1.0;
    }

    float value24, product8;
    float3 product7, sum8, sum9;

    if (LightingQualityClustered != 2)
    {
        value24 = min(power1 * power1 * 3.2, 1.0);

        float3 sum6 = value24 * (ratio1 - 1.0) + 1.0;

        product7 = power1 * sum6;
        sum9 = 1.0 - power1 * sum6;
    }
    else
    {
        float sum7 = 1.0 - power1;

        sum8 = ratio1 * power1 + sum7;
        product8 = sum7 * 0.3183099;
    }

    bool condition6 = true;
    uint index = 0u;
    float3 value28;

    if (EnableStochasticFlakes)
    {
        value28 = direction;
    }

    float3 value29 = 0.0;
    float value27;

    if (EnableStochasticFlakes)
    {
        value27 = product3;
    }

    [loop]
    while (index < value22)
    {
        bool condition7 = index >= value;
        uint lightIndexList = g_lightIndexList[value2 + index];
        bool value49, value50;
        float product14;
        float3 value51, direction3;

        if (condition7)
        {
            float3 sum10 = g_globalSpotLights[lightIndexList].position.xyz - ratio;
            float vectorLength = length(sum10);

            direction3 = normalize(sum10);

            float3 orientation = g_globalSpotLights[lightIndexList].orientation.xyz;
            float2 product11 = 0.0 * orientation.yz;
            float2 product12 = orientation.xz * 0.0;
            float orientation1 = g_globalSpotLights[lightIndexList].orientation.w;
            float product13 = orientation1 * 0.0;
            float sum11 = product13 + (product12.y - orientation.x);
            float sum12 = orientation1 + (product12.x - product11.x);
            float sum13 = product13 + (orientation.y - product11.y);
            float sum14 = (orientation.y * sum12 - sum11 * orientation.z) * 2.0 + 0.0;
            float sum15 = (orientation.z * sum13 - sum12 * orientation.x) * 2.0 + 0.0;
            float sum16 = (orientation.x * sum11 - sum13 * orientation.y) * 2.0 + 1.0;
            float attenuation = g_globalSpotLights[lightIndexList].attenuation.y;
            float attenuation1 = g_globalSpotLights[lightIndexList].attenuation.x;
            float value30 = vectorLength < 0.6666667 * attenuation ? 1.0 / dot(sum10, sum10) : attenuation1
                * vectorLength - attenuation * attenuation1;
            float attenuation2 = g_globalSpotLights[lightIndexList].attenuation.z;

            product14 = saturate(value30)
                * saturate((dot(float3(-sum14, -sum15, -sum16), direction3) - attenuation2) / (1.0 - attenuation2));

            float lightmaskParams = g_globalSpotLights[lightIndexList].lightmaskParams.x;
            uint value31 = asuint(lightmaskParams) >> 16u;
            uint value32 = 65535u & asuint(lightmaskParams);

            if (value31 != 65535u)
            {
                float3 sum17 = orientation1 * sum10 + (-orientation.yzx * sum10.zxy - sum10.yzx * -orientation.zxy);
                float3 direction4 = normalize((-orientation * sum17.yzx - sum17 * -orientation.yzx) * 2.0 + sum10.zxy);
                float sum18 = 1.5707963 - abs(direction4.x) * 0.156583;
                float value33 = sqrt(1.0 - abs(direction4.x));
                bool2 condition8 = 0.0 < direction4.xy;
                float value34 = condition8.x ? sum18 * value33 : 3.1415925 - sum18 * value33;
                bool condition9 = abs(direction4.y) < abs(direction4.z);
                float2 product15 = direction4.yz * rcp(direction4.zy);
                float value35 = condition9 ? product15.x : product15.y;
                float sum19 = 1.0584 - abs(value35) * 0.273;
                float2 value36 = condition8.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum20 = value35 * sum19 + (direction4.z < 0.0 ? value36.x : 0.0);
                float sum21 = value36.y - value35 * sum19;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(1.0 - value34 * 0.3183099, (condition9 ? sum20 : sum21) * 0.15915495 + 0.5, float(value31)),
                    0.0).x;
            }

            if (value32 != 65535u)
            {
                float product16 = 1.1 * g_globalSpotLights[lightIndexList].attenuation.w;
                float3 sum22 = orientation1 * sum10 + (-orientation.yzx * sum10.zxy - sum10.yzx * -orientation.zxy);
                float3 sum23 = (-orientation * sum22.yzx - sum22 * -orientation.yzx) * 2.0 + sum10.zxy;
                float2 sum24 = 0.5 - rcp(rcp(attenuation) * sum23.x) * (rcp(product16) * sum23.yz) * 0.5;
                float lightmaskParams1 = g_globalSpotLights[lightIndexList].lightmaskParams.y;
                float value37 = float(65535u & asuint(lightmaskParams1));
                float product17 = sum24.x * float(asuint(lightmaskParams1) >> 16u);
                float2 lightmaskParams2 = g_globalSpotLights[lightIndexList].lightmaskParams.zw;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product17 * 0.01 + lightmaskParams2.x, sum24.y * value37 * 0.01 + lightmaskParams2.y,
                    float(value32)), 0.0).x;
            }

            if (0.00001 >= saturate(product14))
            {
                index += 1u;
                continue;
            }

            int value38 = int(lightIndexList) / 32;
            int value39 = 1 << int(lightIndexList) % 32;

            value49 = (value39 & g_globalSpotLightDynamicShadowMasks[value38]) != 0;
            value50 = (value39 & g_globalSpotLightStaticShadowMasks[value38]) != 0;
            value51 = g_globalSpotLights[lightIndexList].colour.xyz;
        }
        else
        {
            float3 sum25 = g_globalOmniLights[lightIndexList].position.xyz - ratio;
            float dotProduct = dot(sum25.yxz, sum25.yxz);
            float vectorLength1 = length(sum25.yxz);
            float3 direction5 = normalize(sum25.yxz);
            float colour = g_globalOmniLights[lightIndexList].colour.w;
            float position = g_globalOmniLights[lightIndexList].position.w;

            product14 = saturate(vectorLength1 < 0.6666667 * colour ? 1.0 / dotProduct : position * vectorLength1
                - position * colour);

            float lightmaskParams3 = g_globalOmniLights[lightIndexList].lightmaskParams.x;
            uint value40 = asuint(lightmaskParams3) >> 16u;
            uint value41 = 65535u & asuint(lightmaskParams3);

            if (value40 != 65535u)
            {
                float sum26 = 1.5707963 - abs(direction5.x) * 0.156583;
                float value42 = sqrt(1.0 - abs(direction5.x));
                bool2 condition10 = 0.0 < direction5.xz;
                float value43 = condition10.x ? sum26 * value42 : 3.1415925 - sum26 * value42;
                bool condition11 = abs(direction5.z) < abs(direction5.y);
                float2 product18 = direction5.yz * rcp(direction5.zy);
                float value44 = condition11 ? product18.y : product18.x;
                float sum27 = 1.0584 - abs(value44) * 0.273;
                float2 value45 = condition10.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
                float sum28 = value44 * sum27 + (direction5.y < 0.0 ? value45.x : 0.0);
                float sum29 = value45.y - value44 * sum27;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(value43 * 0.3183099, (condition11 ? sum28 : sum29) * 0.15915495 + 0.5, float(value40)),
                    0.0).x;
            }

            if (value41 != 65535u)
            {
                bool4 condition12 = abs(sum25.xxyy) >= abs(sum25.yzxz);
                float3 ratio2 = rcp(abs(sum25));
                bool2 condition13 = condition12.yw && condition12.xz;
                float4 product19 = sum25.zyxz * ratio2.xxyy;
                float2 sum30 = (condition13.x ? product19.xy : condition13.y ? product19.zw : sum25.xy * ratio2.z)
                    * 0.5 + 0.5;
                float lightmaskParams4 = g_globalOmniLights[lightIndexList].lightmaskParams.y;
                float value46 = float(65535u & asuint(lightmaskParams4));
                float product20 = sum30.x * float(asuint(lightmaskParams4) >> 16u);
                float2 lightmaskParams5 = g_globalOmniLights[lightIndexList].lightmaskParams.zw;

                product14 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float3(product20 * 0.01 + lightmaskParams5.x, sum30.y * value46 * 0.01 + lightmaskParams5.y,
                    float(value41)), 0.0).x;
            }

            if (0.00001 >= saturate(product14))
            {
                index += 1u;
                continue;
            }

            int value47 = int(lightIndexList) / 32;
            int value48 = 1 << int(lightIndexList) % 32;

            value49 = (value48 & g_globalOmniLightDynamicShadowMasks[value47]) != 0;
            value50 = (value48 & g_globalOmniLightStaticShadowMasks[value47]) != 0;
            value51 = g_globalOmniLights[lightIndexList].colour.xyz;
            direction3 = direction5.yxz;
        }

        condition6 = condition5.x ? value49 : condition6;

        float value54;

        if (value49 || value50)
        {
            uint value52 = (condition7 ? 0u : 128u) + lightIndexList;
            uint words = g_globalLightShadowParams[value52].words[16];
            uint words1 = g_globalLightShadowParams[value52].words[17];
            uint words2 = g_globalLightShadowParams[value52].words[18];
            uint words3 = g_globalLightShadowParams[value52].words[19];
            uint words4 = g_globalLightShadowParams[value52].words[20];
            uint words5 = g_globalLightShadowParams[value52].words[21];
            float dotProduct1 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[12]),
                asfloat(g_globalLightShadowParams[value52].words[13]),
                asfloat(g_globalLightShadowParams[value52].words[14]),
                asfloat(g_globalLightShadowParams[value52].words[15])), float4(ratio, 1.0));
            float sum31 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[0]),
                asfloat(g_globalLightShadowParams[value52].words[1]),
                asfloat(g_globalLightShadowParams[value52].words[2]),
                asfloat(g_globalLightShadowParams[value52].words[3])), float4(ratio, 1.0)) / dotProduct1 * 0.5 + 0.5;
            float sum32 = 0.5 - dot(float4(asfloat(g_globalLightShadowParams[value52].words[4]),
                asfloat(g_globalLightShadowParams[value52].words[5]),
                asfloat(g_globalLightShadowParams[value52].words[6]),
                asfloat(g_globalLightShadowParams[value52].words[7])), float4(ratio, 1.0)) / dotProduct1 * 0.5;
            float sum33 = dot(float4(asfloat(g_globalLightShadowParams[value52].words[8]),
                asfloat(g_globalLightShadowParams[value52].words[9]),
                asfloat(g_globalLightShadowParams[value52].words[10]),
                asfloat(g_globalLightShadowParams[value52].words[11])), float4(ratio, 1.0)) / dotProduct1
                - asfloat(g_globalLightShadowParams[value52].words[22]);

            if (value50)
            {
                float sum34 = sum31 * asfloat(words4) + asfloat(words);
                float sum35 = sum32 * asfloat(words4) + asfloat(words1);
                float factor2 = saturate(g_kernelSize.y * 0.0 + sum35);
                float factor3 = saturate(g_kernelSize.x * 0.0 + sum34);
                float3 product21 = g_kernelSize.xyx
                    * (LowShadowsQuality ? float3(0.6, -0.6, -0.6) : float3(0.84, 0.84, -0.84));
                float factor6 = saturate(product21.y + sum35);
                float2 factor5 = saturate(product21.xz + sum34);
                float staticShadowAtlasSample3 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor5.y, factor6), sum33);
                float factor7 = saturate(g_kernelSize.y * (LowShadowsQuality ? 0.6 : -0.84) + sum35);
                float sum36, staticShadowAtlasSample, value53, staticShadowAtlasSample2, staticShadowAtlasSample5,
                    staticShadowAtlasSample6;
                float2 factor4;

                if (!LowShadowsQuality)
                {
                    float factor = saturate(sum34);
                    float2 factor1 = saturate(g_kernelSize.x * float2(1.2, -1.2) + sum34);

                    sum36 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor, saturate(sum35)), sum33) * 0.120892
                        + g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, float2(factor1.x, factor2),
                        sum33) * 0.110858;
                    factor4 = saturate(g_kernelSize.y * float2(1.2, -1.2) + sum35);
                    staticShadowAtlasSample = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor3, factor4.x), sum33);
                    staticShadowAtlasSample2 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor5.x, factor6), sum33);
                    staticShadowAtlasSample5 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor5.y, factor7), sum33);
                    staticShadowAtlasSample6 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor5.x, factor7), sum33);
                    value53 = factor1.y;
                }
                else
                {
                    value53 = factor5.x;
                }

                float staticShadowAtlasSample1 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(value53, factor2), sum33);

                if (!LowShadowsQuality)
                {
                    factor7 = factor4.y;
                }

                float staticShadowAtlasSample4 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor3, factor7), sum33);

                if (!LowShadowsQuality)
                {
                    value54 = staticShadowAtlasSample6 * 0.11105
                        + (staticShadowAtlasSample5 * 0.11105
                        + (staticShadowAtlasSample3 * 0.11105
                        + (staticShadowAtlasSample2 * 0.11105
                        + (staticShadowAtlasSample4 * 0.110858
                        + (staticShadowAtlasSample * 0.110858 + (staticShadowAtlasSample1 * 0.110858 + sum36))))));
                }
                else
                {
                    value54 = (staticShadowAtlasSample3 + staticShadowAtlasSample1 + staticShadowAtlasSample4)
                        * 0.33333334;
                }
            }
            else
            {
                value54 = 1.0;
            }

            if (value49)
            {
                float sum37 = sum31 * asfloat(words5) + asfloat(words2);
                float sum38 = sum32 * asfloat(words5) + asfloat(words3);
                float factor9 = saturate(g_kernelSize.w * 0.0 + sum38);
                float2 factor8 = saturate(g_kernelSize.z * (LowShadowsQuality ? float2(0.6, -0.6) : float2(-1.2, 1.2))
                    + sum37);
                float dynamicShadowAtlasSample1 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor8.x, factor9), sum33);
                float factor10 = saturate(g_kernelSize.z * 0.0 + sum37);
                float2 factor11 = saturate(g_kernelSize.w * (LowShadowsQuality ? float2(0.6, -0.6) : float2(1.2, -1.2))
                    + sum38);

                if (LowShadowsQuality)
                {
                    factor9 = factor11.y;
                }

                float dynamicShadowAtlasSample2 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor10, factor11.x), sum33);
                float dynamicShadowAtlasSample4 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor8.y, factor9), sum33);
                float value56;

                if (!LowShadowsQuality)
                {
                    float dynamicShadowAtlasSample = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(saturate(sum37), saturate(sum38)), sum33);
                    float dynamicShadowAtlasSample3 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor10, factor11.y), sum33);
                    float3 product22 = g_kernelSize.zwz * float3(0.84, 0.84, -0.84);
                    float factor13 = saturate(product22.y + sum38);
                    float2 factor12 = saturate(product22.xz + sum37);
                    float dynamicShadowAtlasX;

                    if (!EnableStochasticFlakes)
                    {
                        dynamicShadowAtlasX = dynamicShadowAtlasSample1;
                    }
                    else
                    {
                        dynamicShadowAtlasX = dynamicShadowAtlasSample4;
                    }

                    float dynamicShadowAtlasX1;

                    if (!EnableStochasticFlakes)
                    {
                        dynamicShadowAtlasX1 = dynamicShadowAtlasSample4;
                    }
                    else
                    {
                        dynamicShadowAtlasX1 = dynamicShadowAtlasSample1;
                    }

                    float product23 = dynamicShadowAtlasX * 0.110858;
                    float product24 = dynamicShadowAtlasX1 * 0.110858;
                    float value55;

                    if (EnableStochasticFlakes)
                    {
                        value55 = product23;
                    }
                    else
                    {
                        value55 = product24;
                        product24 = product23;
                    }

                    float sum39 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor12.x, factor13), sum33) * 0.11105
                        + (dynamicShadowAtlasSample3 * 0.110858
                        + (dynamicShadowAtlasSample2 * 0.110858
                        + (product24 + (dynamicShadowAtlasSample * 0.120892 + value55))));
                    float dynamicShadowAtlasSample5 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor12.y, factor13), sum33);
                    float factor14 = saturate(sum38 - g_kernelSize.w * 0.84);

                    value56 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                        float2(factor12.x, factor14), sum33) * 0.11105
                        + (g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, float2(factor12.y, factor14),
                        sum33) * 0.11105 + (dynamicShadowAtlasSample5 * 0.11105 + sum39));
                }
                else
                {
                    value56 = (dynamicShadowAtlasSample2 + (dynamicShadowAtlasSample4 + dynamicShadowAtlasSample1))
                        * 0.33333334;
                }

                value54 *= value56;
            }
        }
        else
        {
            value54 = 1.0;
        }

        float value58, value59;
        float3 value83;

        if (EnableStochasticFlakes)
        {
            float dotProduct2 = dot(value18, normalize(value20 + direction3));
            float value57 = max(value15 * (product6 / (dotProduct2 * dotProduct2 * sum5 + 1.0)) - value17, 0.0);

            value58 = value57 * value57 != 0.0 ? 1.0 : 0.0;
            value59 = condition4 ? lerp(value27, value21, value58) : value27;
            value83 = condition4 ? direction : value28;
        }
        else
        {
            value59 = product3;
        }

        float3 value60;

        if (EnableStochasticFlakes)
        {
            value60 = condition4 ? lerp(lerp(value28, value18, value58), value18, value16) : value28;
        }
        else
        {
            value60 = direction;
        }

        float dotProduct3 = dot(value60, direction3);
        float dotProduct4 = dot(value60, direction1);
        float value81;
        float3 value82;

        if (condition5.x)
        {
            float dotProduct5 = dot(direction1, direction3);
            float value63 = abs(dotProduct4);
            float sum40 = 1.5707963 - value63 * 0.156583;
            bool condition14 = dotProduct4 >= 0.0;
            float sum41 = 1.5707963 - abs(dotProduct3) * 0.156583;
            float sum42 = 1.0 - abs(dotProduct3);
            float value64 = sqrt(sum42);
            float sum43 = 1.5707963 - (dotProduct3 >= 0.0 ? sum41 * value64 : 3.1415925 - sum41 * value64);
            float3 sum44 = direction3 - dotProduct3 * value60;
            float3 sum45 = direction1 - dotProduct4 * value60;
            float product25 = dot(sum44, sum45) * rsqrt(dot(sum44, sum44) * dot(sum45, sum45) + 0.0001);
            float3 sum46 = product25 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
            float value65 = sqrt(saturate(sum46.x));
            float value66 = condition6 ? 1.0 : saturate(dotProduct5 + 1.0);
            float3 sum49 = dotProduct4 + dotProduct3 + float3(0.07, -0.035, -0.14);
            float3 product27 = sum49 * sum49 * -0.5;
            float sum50 = 1.0 - sqrt(saturate(dotProduct5 * 0.5 + 0.5));
            float product29 = sum50 * sum50;
            float sum51 = sum50 * (product29 * product29) * 0.9534794 + 0.04652057;
            float2 value68 = exp2(sum46.yz * 1.442695);
            float product31 = value66 * value66;
            float3 direction6 = normalize(sum45);
            float product32 = power1
                * (lerp(saturate((dot(direction6, direction3) + 1.0) * 0.25), sum42, 0.33) * 0.3183099);
            float value70 = sqrt(1.0 - value63);
            float value71 = cos(abs(1.5707963 - (condition14 ? sum40 * value70 : 3.1415925 - sum40 * value70) - sum43)
                * 0.5);
            float2 ratio4 = float2(1.19, 0.8) / value71;
            float ratio5 = 1.0 / (value71 * 0.36 + ratio4.x);
            float product33 = (ratio5 * (0.6 - product25 * 0.8) + 1.0) * value65;
            float sum52 = 1.0 - value71 * sqrt(1.0 - product33 * product33);
            float product34 = sum52 * sum52;
            float product35 = ratio5 * product33;
            float sum53 = 1.0 - (sum52 * (product34 * product34) * 0.9534794 + 0.04652057);
            float3 product36 = pow(value8, sqrt(1.0 - product35 * product35) * 0.5 / value71) * (sum53 * sum53);
            float sum54 = 1.0 - value71 * 0.25;
            float product38 = sum54 * sum54;
            float sum55 = sum54 * (product38 * product38) * 0.9534794 + 0.04652057;
            float3 power3 = pow(value8, ratio4.y);
            float sum56 = 1.0 - sum55;
            float3 product39 = sum55 * (sum56 * sum56) * (power3 * power3);
            float sum47, product26, sum48;

            if (!EnableStochasticFlakes)
            {
                float value61 = max(1.0 - product3, 0.003921569);

                product26 = value61 * value61;
                sum47 = product26 * 2.0;
            }
            else
            {
                float value62 = min(max(1.0 - value59, 0.003921569), 1.0);

                product26 = value62 * value62;
                sum48 = product26 * 2.0;
            }

            float value67 = product26 * product26;
            float4 product28 = product26 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
            float product30 = value66 * (value65 * (exp2(product27.x / value67 * 1.442695) / product28.y) * sum51);
            float value69;

            if (EnableStochasticFlakes)
            {
                value69 = sum48 * sum48;
            }
            else
            {
                value69 = sum47 * sum47;
            }

            float ratio3 = exp2(product27.z / value69 * 1.442695) / product28.w;
            float3 product37 = value68.x
                * (exp2(product27.y / (product28.x * product28.x) * 1.442695) / product28.z * product36);

            value81 = value10;
            value82 = -min(-(value23 * product32
                + (ratio3 * product39 * value68.y + (product30 * 0.25 + value9 * (product31 * product37)))), 0.0);
        }
        else
        {
            float3 direction7 = normalize(direction1 + direction3);
            float factor15 = saturate(dotProduct3);
            float factor16 = saturate(dot(value60, direction7));
            float dotProduct6 = dot(direction3, direction7);
            float value72;

            if (EnableStochasticFlakes)
            {
                value72 = sqrt(value59);
            }
            else
            {
                value72 = sqrt(product3);
            }

            float value73 = abs(dotProduct4);
            float value74 = exp2(dotProduct6 * (dotProduct6 * -5.55473 - 6.98316));
            float3 value75;

            if (LightingQualityClustered != 2)
            {
                value75 = sum9 * value74 + product7;
            }
            else
            {
                value75 = sum8 * lerp(power1, 1.0, value74);
            }

            float product40 = factor16 * factor16;
            float sum57 = 1.0001 - factor16 * factor16;
            float product41 = sum57 * sum57;
            float ratio6 = 1.0 / ((value73 + factor15 - factor15 * value73) * 4.0);
            float3 value76 = condition5.y ? lerp(blended, 1.0, value74) : value75;
            float sum58 = 1.0 - value59;
            float sum59 = sum58 * sum58 + max(0.3 - value72 * 1.3, 0.0);
            float value77 = max(sum59, 0.01597927);
            float product42 = value77 * value77;
            float product43 = product42 * product42;
            float sum60 = (factor16 * product43 - factor16) * factor16 + 1.0;
            float ratio7 = product43 / (sum60 * sum60 * 3.1415925);
            float value79 = max(1.0 - sum59 * sum59, 0.001);
            float sum62 = exp2(-(product40 / sum57) / value79 * 1.442695) * 4.0 / product41 + 1.0;
            float value78, value80, sum64;

            if (LightingQualityClustered != 2)
            {
                float product44 = sum59 * sum59;
                float product45 = product44 * 0.5;
                float sum61 = 1.0 - product44 * 0.5;
                float sum63 = sum59 * (dotProduct6 * dotProduct6) * 2.5 - 1.0;

                sum64 = sum63 * exp2(factor15 * (factor15 * -5.55473 - 6.98316)) + 1.0;

                float sum65 = sum63 * exp2(abs(dotProduct4) * (abs(dotProduct4) * -5.55473 - 6.98316)) + 1.0;

                if (!EnableStochasticFlakes)
                {
                    value80 = sum65;
                }
                else
                {
                    value80 = sum64;
                    sum64 = sum65;
                }

                value78 = (abs(dotProduct4) * sum61 + product45) * (factor15 * sum61 + product45) + 1.1755e-38;
            }
            else
            {
                value78 = max(abs(dotProduct4), factor15);
            }

            float ratio8 = 0.25 / value78;

            if (LightingQualityClustered != 2)
            {
                product8 = (1.0 - (condition5.y ? power1 : value24)) * (value80 * sum64 * 0.3183099);
            }

            float product46 = (condition5.y ? lerp(ratio8, ratio6, value11.y) : ratio8)
                * (condition5.y ? lerp(ratio7, sum62 / (value79 * 4.0 + 1.0), value11.y) : ratio7);

            value81 = 1.0;
            value82 = value8 * max(factor15 * product8, 0.0) * value11.x + factor15 * (value25 * product46 * value76);
        }

        float3 product47 = value81 * product14 * (value51 * value82);

        if (!EnableStochasticFlakes)
        {
            value83 = direction;
        }

        if (condition.y)
        {
            float dotProduct7 = dot(direction2, value83);
            float sum66 = 1.0 - (1.0 - dotProduct7 * dotProduct7) * 0.56532305;
            float3 value84 = sum66 >= 0.0 ? direction2 * 0.7518797 - value83 * (dotProduct7 * 0.7518797 + sqrt(sum66))
                : 0.0;
            float3 sum67 = value51 * (value13 * product14) + product47;
            float dotProduct8 = dot(-direction3, value83);
            float sum68 = 1.0 - (1.0 - dotProduct8 * dotProduct8) * 1.7689002;
            float sum69 = dotProduct8 * 1.33 + sqrt(sum68);
            float dotProduct9 = dot(-value83,
                normalize((sum68 >= 0.0 ? direction3 * -1.33 - value83 * sum69 : 0.0) + value84));
            float sum70 = (dotProduct9 * product10 - dotProduct9) * dotProduct9 + 1.0;
            float ratio9 = product10 / (sum70 * sum70 * 3.1415925);

            product47 = max(value51 * (product4 * (product14 * (dotProduct8 * ratio9) * 0.15915495)), 0.0) + sum67;
        }

        index += 1u;

        if (EnableStochasticFlakes)
        {
            value28 = value83;
        }

        value29 += product47 * value54;

        if (EnableStochasticFlakes)
        {
            value27 = condition4 ? product3 : value27;
        }
    }

    output.sv_target0 = float4(value29, 0.0);

    return output;
}

technique CopyResult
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique ResolveClustered
{
    pass Pass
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
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 240;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry3(g_enableStochasticFlakes, g_lightingQualityClustered, g_lowShadowsQuality, g_separateSpecular, g_showOverdraw);
    }
}

technique ResolveClusteredSkinSpecular
{
    pass Pass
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
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry4(g_enableStochasticFlakes, g_lightingQualityClustered, g_lowShadowsQuality, g_showOverdraw);
    }
}

