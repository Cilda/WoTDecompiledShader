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
SpotLight g_spotLight;
float g_coneApproximationError = 0.1;
bool g_spotInstancing;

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
selection bool g_enableSSAO = false : [true, false];
selection bool g_showOverdraw = false : [false];
selection int g_shadow = 0 : [0, 1, 2, 3];
selection bool g_lowQuality = false : [false, true];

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
Texture2D g_dynamicShadowAtlas;
Texture2D g_staticShadowAtlas;
StructuredBuffer g_globalLightShadowParams;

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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    nointerpolation float4 texcoord4 : TEXCOORD4;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 product = (g_coneApproximationError + 1.0) * g_spotLight.attenuation.w * input.position0.xy;
    float product1 = g_spotLight.attenuation.y * input.position0.z;
    float2 product2 = product * g_spotLight.orientation.yz;
    float2 product3 = g_spotLight.orientation.xz * product.yx;
    float sum1 = g_spotLight.orientation.w * product1 + (product3.x - product2.x);
    float2 product4 = g_spotLight.orientation.w * product;
    float sum = product4.y + (product3.y - product1 * g_spotLight.orientation.x);
    float sum2 = product4.x + (g_spotLight.orientation.y * product1 - product2.y);
    float sum3 = g_spotLight.orientation.y * sum1 - sum * g_spotLight.orientation.z;
    float sum4 = g_spotLight.orientation.z * sum2 - sum1 * g_spotLight.orientation.x;
    float sum5 = g_spotLight.orientation.x * sum - sum2 * g_spotLight.orientation.y;

    output.sv_position0 = mul(float4(float3(sum3 * 2.0 + product.x + g_spotLight.position.x, sum4 * 2.0 + product.y
        + g_spotLight.position.y, sum5 * 2.0 + product1 + g_spotLight.position.z), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = g_spotLight.position;
    output.texcoord1 = g_spotLight.colour;
    output.texcoord2 = g_spotLight.attenuation;
    output.texcoord3 = g_spotLight.orientation;
    output.texcoord4 = g_spotLight.lightmaskParams;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool EnableSSAO, uniform bool EnableStochasticFlakes,
    uniform bool LowQuality, uniform int Shadow, uniform bool ShowOverdraw)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 direction = normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz
        * 2.0 - 1.0);
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float power1 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
    float3 sum4 = input.texcoord0.xyz - ratio;
    float vectorLength = length(sum4);
    float3 direction2 = normalize(sum4);
    float2 product5 = input.texcoord3.yz * 0.0;
    float2 product6 = input.texcoord3.xz * 0.0;
    float product7 = input.texcoord3.w * 0.0;
    float sum5 = product7 + (product6.y - input.texcoord3.x);
    float sum6 = input.texcoord3.w + (product6.x - product5.x);
    float sum7 = product7 + (input.texcoord3.y - product5.y);
    float sum8 = (input.texcoord3.y * sum6 - sum5 * input.texcoord3.z) * 2.0 + 0.0;
    float sum9 = (input.texcoord3.z * sum7 - sum6 * input.texcoord3.x) * 2.0 + 0.0;
    float sum10 = (input.texcoord3.x * sum5 - sum7 * input.texcoord3.y) * 2.0 + 1.0;
    float value6 = vectorLength < input.texcoord2.y * 0.6666667 ? 1.0 / dot(sum4, sum4) : input.texcoord2.x
        * vectorLength - input.texcoord2.y * input.texcoord2.x;
    float product8 = saturate((dot(float3(-sum8, -sum9, -sum10), direction2) - input.texcoord2.z)
        / (1.0 - input.texcoord2.z)) * saturate(value6);
    uint value7 = asuint(input.texcoord4.x) >> 16u;
    uint value8 = asuint(input.texcoord4.x) & 65535u;

    if (value7 != 65535u)
    {
        float3 sum11 = input.texcoord3.w * sum4 + (-input.texcoord3.yzx * sum4.zxy - sum4.yzx * -input.texcoord3.zxy);
        float3 direction3 = normalize((-input.texcoord3.xyz * sum11.yzx - sum11 * -input.texcoord3.yzx) * 2.0
            + sum4.zxy);
        float sum12 = 1.5707963 - abs(direction3.x) * 0.156583;
        float value9 = sqrt(1.0 - abs(direction3.x));
        bool2 condition = 0.0 < direction3.xy;
        float value10 = condition.x ? sum12 * value9 : 3.1415925 - sum12 * value9;
        bool condition1 = abs(direction3.y) < abs(direction3.z);
        float2 product9 = direction3.yz * (1.0 / direction3.zy);
        float value11 = condition1 ? product9.x : product9.y;
        float sum13 = 1.0584 - abs(value11) * 0.273;
        float2 value12 = condition.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
        float sum14 = value11 * sum13 + (direction3.z < 0.0 ? value12.x : 0.0);
        float sum15 = value12.y - value11 * sum13;

        product8 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(1.0 - value10 * 0.3183099, (condition1 ? sum14 : sum15) * 0.15915495 + 0.5, float(value7)), 0.0).x;
    }

    if (value8 != 65535u)
    {
        float product10 = input.texcoord2.w * 1.1;
        float3 sum16 = input.texcoord3.w * sum4 + (-input.texcoord3.yzx * sum4.zxy - sum4.yzx * -input.texcoord3.zxy);
        float3 sum17 = (-input.texcoord3.xyz * sum16.yzx - sum16 * -input.texcoord3.yzx) * 2.0 + sum4.zxy;
        float2 sum18 = 0.5 - 1.0 / (1.0 / input.texcoord2.y * sum17.x) * (1.0 / product10 * sum17.yz) * 0.5;
        float value13 = float(asuint(input.texcoord4.y) & 65535u);
        float product11 = sum18.x * float(asuint(input.texcoord4.y) >> 16u);

        product8 *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
            float3(product11 * 0.01 + input.texcoord4.z, sum18.y * value13 * 0.01 + input.texcoord4.w, float(value8)),
            0.0).x;
    }

    float3 direction4 = normalize(g_cameraPos.xyz - ratio);
    float value14 = ceil(gBufferChannel0Sample.w * 255.0);
    float value15 = value14 >= 128.0 ? value14 - 128.0 : value14;
    float value16 = value15 >= 64.0 ? value15 - 64.0 : value15;
    float value17 = value16 >= 32.0 ? value16 - 32.0 : value16;
    bool condition2 = value17 - float(int(value17) / 8) * 8.0 == 6.0;
    bool condition4 = condition2 && abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001;
    float value20 = condition4 ? gBufferChannel0Sample.z : 0.0;

    output.sv_target0.w = 0.0;

    float3 product1;

    if (!EnableSSAO && Shadow != 0)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;
    }

    bool condition3;
    float value19, value21, sum52, value61;
    float2 sum51;

    if (Shadow != 0)
    {
        condition3 = gBufferChannel2Sample.w == 0.007843138 && condition2;
        value19 = condition3 ? gBufferChannel0Sample.z : 0.0;
        value21 = float(condition4 ? 2 : condition3 ? 1 : 0);

        float4 transformed1 = mul(float4(ratio, 1.0), g_shadowMatrix);
        float3 ratio8 = transformed1.xyz / transformed1.w;

        sum51 = ratio8.xy * float2(0.5, -0.5) + 0.5;
        sum52 = ratio8.z - g_shadowBias;

        if (Shadow >= 2)
        {
            float2 blended = lerp(g_dynamicShadowAtlasUVRanges.xz, g_dynamicShadowAtlasUVRanges.yw, sum51);
            float factor5 = saturate(g_kernelSize.w * 0.0 + blended.y);
            float factor8 = saturate(g_kernelSize.z * 0.0 + blended.x);
            float3 factor12 = saturate(g_kernelSize.zwz
                * (LowQuality ? float3(-0.6, -0.6, 0.6) : float3(0.84, 0.84, -0.84)) + blended.xyx);
            float dynamicShadowAtlasSample2 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                factor12.xy, sum52);
            float factor14 = saturate(g_kernelSize.w * (LowQuality ? 0.6 : -0.84) + blended.y);
            float sum54, dynamicShadowAtlasSample, value58, dynamicShadowAtlasSample3, dynamicShadowAtlasSample5,
                dynamicShadowAtlasSample6;
            float2 factor9;

            if (!LowQuality)
            {
                float2 factor4 = saturate(g_kernelSize.z * float2(1.2, -1.2) + blended.x);

                sum54 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, saturate(blended), sum52)
                    * 0.120892 + g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor4.x, factor5), sum52) * 0.110858;
                factor9 = saturate(g_kernelSize.w * float2(1.2, -1.2) + blended.y);
                dynamicShadowAtlasSample = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor8, factor9.x), sum52);
                dynamicShadowAtlasSample3 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, factor12.zy,
                    sum52);
                dynamicShadowAtlasSample5 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor12.z, factor14), sum52);
                dynamicShadowAtlasSample6 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor12.x, factor14), sum52);
                value58 = factor4.y;
            }
            else
            {
                value58 = factor12.z;
            }

            float dynamicShadowAtlasSample1 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(value58, factor5), sum52);

            if (!LowQuality)
            {
                factor14 = factor9.y;
            }

            float dynamicShadowAtlasSample4 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(factor8, factor14), sum52);

            if (!LowQuality)
            {
                value61 = dynamicShadowAtlasSample6 * 0.11105
                    + (dynamicShadowAtlasSample5 * 0.11105
                    + (dynamicShadowAtlasSample3 * 0.11105
                    + (dynamicShadowAtlasSample2 * 0.11105
                    + (dynamicShadowAtlasSample4 * 0.110858
                    + (dynamicShadowAtlasSample * 0.110858 + (dynamicShadowAtlasSample1 * 0.110858 + sum54))))));
            }
            else
            {
                value61 = (dynamicShadowAtlasSample4 + (dynamicShadowAtlasSample1 + dynamicShadowAtlasSample2))
                    * 0.33333334;
            }
        }
    }

    float product2;

    if (EnableStochasticFlakes)
    {
        product2 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;

        if (g_lightingQuality == 0 && g_writeGBufferVelocityBranch)
        {
            float3 sum = g_cameraPos.xyz - ratio;
            float value1 = max(1.0 - product2 * 200.0, 0.0);
            float value2 = value1 * value1 != 0.0 ? 1.0 : 0.0;
            float sum1 = 1.0 - min(length(sum) * 0.01, 1.0);
            float3 sum2 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz * 2.0
                - 1.0;
            float2 sum3 = direction.xz + sum2.xy;
            float3 direction1 = normalize(float3(sum3.x, direction.y * sum2.z, sum3.y));
            float dotProduct = dot(direction1, normalize(normalize(sum) - normalize(ratio - input.texcoord0.xyz)));
            float value3 = max(value2 * (0.0025000002 / (1.0 - dotProduct * dotProduct * 0.9975)) - g_flakesParams.x,
                0.0);
            float value4 = value3 * value3 != 0.0 ? 1.0 : 0.0;

            product2 = lerp(product2, g_flakesParams.z * sum1, value4);
            direction = lerp(lerp(direction, direction1, value4), direction1, value2 * (sum1 * g_flakesParams.w));
        }
    }

    float value;
    float3 product3, product4;

    if (EnableSSAO)
    {
        value = min(g_SSAOParams[0].z
            * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0) + 1.0, 1.0);

        if (Shadow == 0)
        {
            product3 = value * power;
            product4 = value * product3;
        }
    }
    else if (Shadow == 0)
    {
        product4 = power.xzy;
    }

    float value53, value57, product42, product44, sum57, value63, sum58, sum59;
    float2 value5;
    float3 direction7, value56;

    if (Shadow == 0)
    {
        if (EnableSSAO)
        {
            value5 = product4.yz;
        }
        else
        {
            value5 = power.yz;
        }

        direction7 = normalize(direction2 + direction4);

        float dotProduct5 = dot(direction2, direction7);
        float value51;

        if (EnableStochasticFlakes)
        {
            value51 = -product2;
        }
        else
        {
            value51 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
        }

        float sum47 = value51 + 1.0;
        float value52;

        if (EnableStochasticFlakes)
        {
            value52 = sqrt(product2);
        }
        else
        {
            value52 = abs(gBufferChannel0Sample.y);
        }

        value53 = min(power1 * power1 * 3.2, 1.0);

        float value54 = exp2(dotProduct5 * (dotProduct5 * -5.55473 - 6.98316));

        if (EnableSSAO)
        {
            power = product3 * value;
        }

        float3 sum48 = value53 * (product4 / (power.x + 0.004) - 1.0) + 1.0;
        float3 sum49 = (1.0 - power1 * sum48) * value54 + sum48 * power1;
        float2 value55;

        if (!EnableSSAO)
        {
            value55 = sum49.yz;
        }
        else
        {
            value55 = sum49.zy;
        }

        value56 = condition4 ? lerp(lerp(power1, power, power1), 1.0, value54) : float3(sum49.x, value55.yx);
        value57 = min(power1 * 50.0, 1.0);

        float sum55 = sum47 * sum47 + max(0.3 - value52 * 1.3, 0.0);
        float value62 = max(sum55, 0.01597927);
        float product41 = value62 * value62;

        product42 = product41 * product41;

        float product43 = sum55 * sum55;

        product44 = product43 * 0.5;
        sum57 = 1.0 - product43 * 0.5;
        value63 = max(1.0 - sum55 * sum55, 0.001);
        sum58 = value63 * 4.0 + 1.0;
        sum59 = sum55 * (dotProduct5 * dotProduct5) * 2.5 - 1.0;
    }

    float dotProduct1 = dot(direction, direction2);
    float dotProduct2 = dot(direction, direction4);
    float value60, value65;
    float3 product45, value50;

    if (Shadow == 0)
    {
        float factor = saturate(dotProduct1);
        float factor3 = saturate(dot(direction, direction7));
        float sum50 = 1.0001 - factor3 * factor3;
        float product40 = sum50 * sum50;
        float ratio7 = 1.0 / ((abs(dotProduct2) + factor - factor * abs(dotProduct2)) * 4.0);
        float sum56 = (factor3 * product42 - factor3) * factor3 + 1.0;
        float ratio9 = product42 / (sum56 * sum56 * 3.1415925);
        float ratio10 = 0.25 / ((abs(dotProduct2) * sum57 + product44) * (factor * sum57 + product44) + 1.1755e-38);
        float ratio11 = -(factor3 * factor3 / sum50) / value63;
        float blended2 = lerp(ratio9, (exp2(ratio11 * 1.442695) * 4.0 / product40 + 1.0) / sum58, value20);
        float sum60 = sum59 * exp2(factor * (factor * -5.55473 - 6.98316)) + 1.0;
        float sum61 = sum59 * exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316)) + 1.0;
        float value64;

        if (!EnableStochasticFlakes)
        {
            value64 = sum61;
        }
        else
        {
            value64 = sum60;
            sum60 = sum61;
        }

        value65 = max(factor * ((1.0 - (condition4 ? power1 : value53)) * (value64 * sum60 * 0.3183099)), 0.0);
        product45 = factor * (value57
            * ((condition4 ? lerp(ratio10, ratio7, value20) : ratio10) * (condition4 ? blended2 : ratio9)) * value56);
    }
    else
    {
        float value18;
        float3 product12, product13;

        if (EnableSSAO)
        {
            value18 = condition3 ? 1.0 : value;
            product12 = power * value18;
            product13 = value18 * product12;
        }
        else
        {
            product13 = power.zxy;
        }

        if (EnableSSAO)
        {
            power = product13;
        }

        if (value21 == 1.0)
        {
            float sum25, product16;

            if (!EnableStochasticFlakes)
            {
                float value22 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);

                product16 = value22 * value22;
                sum25 = product16 * 2.0;
            }

            float dotProduct3 = dot(direction4, direction2);
            float sum19 = 1.5707963 - abs(dotProduct2) * 0.156583;
            float value24 = sqrt(1.0 - abs(dotProduct2));
            float value25 = dotProduct2 >= 0.0 ? value24 * sum19 : 3.1415925 - sum19 * value24;
            float sum20 = 1.5707963 - abs(dotProduct1) * 0.156583;
            float sum21 = 1.0 - abs(dotProduct1);
            float value26 = sqrt(sum21);
            float product14 = sum20 * value26;
            bool condition5 = dotProduct1 >= 0.0;
            float value27 = cos(abs(1.5707963 - value25
                - (1.5707963 - (condition5 ? product14 : 3.1415925 - sum20 * value26))) * 0.5);
            float3 sum22 = direction2 - dotProduct1 * direction;
            float3 sum23 = direction4 - dotProduct2 * direction;
            float product15 = dot(sum22, sum23) * rsqrt(dot(sum22, sum22) * dot(sum23, sum23) + 0.0001);
            float3 sum24 = product15 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
            float value28 = sqrt(saturate(sum24.x));
            float3 sum27 = dotProduct2 + dotProduct1 + float3(0.07, -0.035, -0.14);
            float3 product17 = sum27 * sum27 * -0.5;
            float sum28 = 1.0 - sqrt(saturate(dotProduct3 * 0.5 + 0.5));
            float product19 = sum28 * sum28;
            float product20 = sum28 * (product19 * product19);
            float2 ratio1 = float2(1.19, 0.8) / value27;
            float ratio2 = 1.0 / (value27 * 0.36 + ratio1.x);
            float product22 = (ratio2 * (0.6 - product15 * 0.8) + 1.0) * value28;
            float sum29 = 1.0 - value27 * sqrt(1.0 - product22 * product22);
            float product24 = sum29 * sum29;
            float product25 = ratio2 * product22;
            float ratio3 = sqrt(1.0 - product25 * product25) * 0.5 / value27;
            float3 value31;

            if (EnableSSAO)
            {
                value31 = pow(product13, ratio3);
            }
            else
            {
                value31 = exp2(product1 * ratio3);
            }

            float2 value32 = exp2(sum24.yz * 1.442695);
            float sum30 = 1.0 - (sum29 * (product24 * product24) * 0.9534794 + 0.04652057);
            float product26 = sum30 * sum30;
            float sum32 = 1.0 - value27 * 0.25;
            float product28 = sum32 * sum32;
            float sum33 = sum32 * (product28 * product28) * 0.9534794 + 0.04652057;
            float sum34 = 1.0 - sum33;
            float product29 = sum34 * sum34;
            float3 direction5 = normalize(sum23);
            float3 value37;

            if (EnableSSAO)
            {
                value37 = sqrt(product13);
            }
            else
            {
                value37 = sqrt(power);
            }

            float3 product31 = value37
                * (power1 * (lerp(saturate((dot(direction5, direction2) + 1.0) * 0.25), sum21, 0.33) * 0.3183099));
            float sum26;

            if (EnableStochasticFlakes)
            {
                float value23 = min(max(1.0 - product2, 0.003921569), 1.0);

                product16 = value23 * value23;
                sum26 = product16 * 2.0;
            }

            float value30 = product16 * product16;
            float4 product18 = product16 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
            float product21 = value28 * (exp2(product17.x / value30 * 1.442695) / product18.y)
                * (product20 * 0.9534794 + 0.04652057);
            float product23 = product18.x * product18.x;
            float3 product27 = value32.x
                * (exp2(product17.y / product23 * 1.442695) / product18.z * (value31 * product26));
            float value33;

            if (EnableStochasticFlakes)
            {
                value33 = sum26 * sum26;
            }
            else
            {
                value33 = sum25 * sum25;
            }

            if (Shadow == 1)
            {
                float value29 = condition3 ? saturate(dotProduct3 + 1.0) : 1.0;

                product21 *= value29;
                product27 *= value29 * value29;
            }

            float3 sum31 = product21 * 0.25 + value19 * product27;
            float3 value34, value35;

            if (!EnableSSAO)
            {
                value34 = exp2(product1 * ratio1.y);
            }
            else
            {
                float3 power2 = pow(product13, ratio1.y);

                value35 = power2 * power2;
            }

            if (!EnableSSAO)
            {
                value35 = value34.zyx * value34.zyx;
            }

            float3 product30 = exp2(product17.z / value33 * 1.442695) / product18.w * (sum33 * product29 * value35)
                * value32.y;
            float2 value36;

            if (EnableSSAO)
            {
                value36 = product30.xz;
            }
            else
            {
                value36 = product30.zx;
            }

            float2 value38 = min(-(product31.xz + (value36 + sum31.xz)), 0.0);

            value50 = float3(-value38.x, -min(-(product31.y + (product30.y + sum31.y)), 0.0), -value38.y);
        }
        else
        {
            float3 direction6 = normalize(direction2 + direction4);
            float factor1 = saturate(dotProduct1);
            float factor2 = saturate(dot(direction, direction6));
            float dotProduct4 = dot(direction2, direction6);
            float value39;

            if (EnableStochasticFlakes)
            {
                value39 = -product2;
            }
            else
            {
                value39 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
            }

            float sum35 = value39 + 1.0;
            float value40;

            if (EnableStochasticFlakes)
            {
                value40 = sqrt(product2);
            }
            else
            {
                value40 = abs(gBufferChannel0Sample.y);
            }

            float value41 = min(power1 * power1 * 3.2, 1.0);
            float value43 = exp2(dotProduct4 * (dotProduct4 * -5.55473 - 6.98316));
            bool condition6 = value21 == 2.0;
            float3 value42;

            if (EnableSSAO)
            {
                value42 = product12 * value18;
            }
            else
            {
                value42 = power;
            }

            float3 sum36 = value41 * (product13 / (value42.x + 0.004) - 1.0) + 1.0;
            float3 sum37 = (1.0 - power1 * sum36) * value43 + sum36 * power1;
            float value45;
            float2 value44;

            if (!EnableSSAO)
            {
                value45 = sum37.z;
            }
            else
            {
                value45 = sum37.y;
                value44 = sum37.xz;
            }

            if (!EnableSSAO)
            {
                value44 = sum37.yx;
            }

            float product32 = factor2 * factor2;
            float sum38 = 1.0001 - factor2 * factor2;
            float product33 = sum38 * sum38;
            float ratio4 = 1.0 / ((abs(dotProduct2) + factor1 - factor1 * abs(dotProduct2)) * 4.0);
            float value46 = min(power1 * 50.0, 1.0);
            float sum39 = sum35 * sum35 + max(0.3 - value40 * 1.3, 0.0);
            float value47 = max(sum39, 0.01597927);
            float product34 = value47 * value47;
            float product35 = product34 * product34;
            float sum40 = (factor2 * product35 - factor2) * factor2 + 1.0;
            float ratio5 = product35 / (sum40 * sum40 * 3.1415925);
            float product36 = sum39 * sum39;
            float product37 = product36 * 0.5;
            float sum41 = 1.0 - product36 * 0.5;
            float ratio6 = 0.25 / ((abs(dotProduct2) * sum41 + product37) * (factor1 * sum41 + product37) + 1.1755e-38);
            float value48 = max(1.0 - sum39 * sum39, 0.001);
            float sum42 = exp2(-(product32 / sum38) / value48 * 1.442695) * 4.0 / product33 + 1.0;
            float sum43 = value48 * 4.0 + 1.0;
            float sum44 = sum39 * (dotProduct4 * dotProduct4) * 2.5 - 1.0;
            float sum45 = sum44 * exp2(factor1 * (factor1 * -5.55473 - 6.98316)) + 1.0;
            float sum46 = sum44 * exp2(abs(dotProduct2) * (abs(dotProduct2) * -5.55473 - 6.98316)) + 1.0;
            float value49;

            if (!EnableStochasticFlakes)
            {
                value49 = sum46;
            }
            else
            {
                value49 = sum45;
                sum45 = sum46;
            }

            float product38 = value46
                * ((condition6 ? lerp(ratio6, ratio4, value20) : ratio6)
                * (condition6 ? lerp(ratio5, sum42 / sum43, value20) : ratio5));
            float product39 = factor1 * ((1.0 - (condition6 ? power1 : value41)) * (value49 * sum45 * 0.3183099));

            if (EnableSSAO)
            {
                value18 = 1.0;
            }

            value50 = power * max(product39, 0.0) + factor1
                * (product38 * (condition6 ? lerp(lerp(power1, value42, power1), 1.0, value43)
                : float3(value44.x, value45, value44.y)));
        }

        if (Shadow == 1 || Shadow == 3)
        {
            float2 blended1 = lerp(g_staticShadowAtlasUVRanges.xz, g_staticShadowAtlasUVRanges.yw, sum51);
            float factor7 = saturate(g_kernelSize.y * 0.0 + blended1.y);
            float factor10 = saturate(g_kernelSize.x * 0.0 + blended1.x);
            float3 factor13 = saturate(g_kernelSize.xyx
                * (LowQuality ? float3(-0.6, -0.6, 0.6) : float3(-0.84, -0.84, 0.84)) + blended1.xyx);
            float staticShadowAtlasSample3 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, factor13.xy,
                sum52);
            float factor15 = saturate(g_kernelSize.y * (LowQuality ? 0.6 : 0.84) + blended1.y);
            float sum53, staticShadowAtlasSample, value59, staticShadowAtlasSample2, staticShadowAtlasSample5,
                staticShadowAtlasSample6;
            float2 factor11;

            if (!LowQuality)
            {
                float2 factor6 = saturate(g_kernelSize.x * float2(1.2, -1.2) + blended1.x);

                sum53 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, saturate(blended1), sum52)
                    * 0.120892 + g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor6.x, factor7), sum52) * 0.110858;
                factor11 = saturate(g_kernelSize.y * float2(1.2, -1.2) + blended1.y);
                staticShadowAtlasSample = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor10, factor11.x), sum52);
                staticShadowAtlasSample2 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, factor13.zy,
                    sum52);
                staticShadowAtlasSample5 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor13.x, factor15), sum52);
                staticShadowAtlasSample6 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor13.z, factor15), sum52);
                value59 = factor6.y;
            }
            else
            {
                value59 = factor13.z;
            }

            float staticShadowAtlasSample1 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(value59, factor7), sum52);

            if (!LowQuality)
            {
                factor15 = factor11.y;
            }

            float staticShadowAtlasSample4 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(factor10, factor15), sum52);

            if (!LowQuality)
            {
                value60 = staticShadowAtlasSample2 * 0.11105
                    + (staticShadowAtlasSample3 * 0.11105
                    + (staticShadowAtlasSample5 * 0.11105
                    + (staticShadowAtlasSample6 * 0.11105
                    + (staticShadowAtlasSample4 * 0.110858
                    + (staticShadowAtlasSample * 0.110858 + (staticShadowAtlasSample1 * 0.110858 + sum53))))));
            }
            else
            {
                value60 = (staticShadowAtlasSample4 + (staticShadowAtlasSample1 + staticShadowAtlasSample3))
                    * 0.33333334;
            }
        }

        if (EnableSSAO)
        {
            product8 *= value18;
        }
    }

    float value66;

    if (Shadow == 0)
    {
        value66 = product4.x * value65 + product45.x;
    }
    else
    {
        value66 = value50.x;
    }

    float2 value67;

    if (Shadow == 0)
    {
        value67 = value5 * value65 + product45.yz;
    }
    else
    {
        value67 = value50.yz;
    }

    float product46 = product8 * (value66 * input.texcoord1.x);
    float product47 = product8 * (value67.x * input.texcoord1.y);
    float product48 = product8 * (value67.y * input.texcoord1.z);

    if (Shadow == 1 || Shadow == 3)
    {
        product46 *= value60;
        product47 *= value60;
        product48 *= value60;
    }

    if (Shadow <= 1)
    {
        output.sv_target0.xyz = float3(product46, product47, product48);
    }
    else
    {
        output.sv_target0.xyz = float3(value61 * product46, value61 * product47, value61 * product48);
    }

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float2 product = (g_coneApproximationError + 1.0) * input.texcoord7.w * input.position0.xy;
    float product1 = input.texcoord7.y * input.position0.z;
    float2 product2 = product * input.texcoord8.yz;
    float2 product3 = input.texcoord8.xz * product.yx;
    float sum1 = input.texcoord8.w * product1 + (product3.x - product2.x);
    float2 product4 = input.texcoord8.w * product;
    float sum = product4.y + (product3.y - product1 * input.texcoord8.x);
    float sum2 = product4.x + (input.texcoord8.y * product1 - product2.y);
    float sum3 = input.texcoord8.y * sum1 - sum * input.texcoord8.z;
    float sum4 = input.texcoord8.z * sum2 - sum1 * input.texcoord8.x;
    float sum5 = input.texcoord8.x * sum - sum2 * input.texcoord8.y;

    output.sv_position0 = mul(float4(float3(sum3 * 2.0 + product.x + input.texcoord5.x, sum4 * 2.0 + product.y
        + input.texcoord5.y, sum5 * 2.0 + product1 + input.texcoord5.z), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord5;
    output.texcoord1 = input.texcoord6;
    output.texcoord2 = input.texcoord7;
    output.texcoord3 = input.texcoord8;
    output.texcoord4 = input.texcoord9;

    return output;
}

technique SPOT
{
    pass CLEAR_STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = REPLACE;
            StencilDepthFail = REPLACE;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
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
    pass STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? LEQUAL : GEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = INCR;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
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
    pass MAIN_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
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
        PixelShader = compile ps_4_0 fxo_entry2(g_enableSSAO, g_enableStochasticFlakes, g_lowQuality, g_shadow, g_showOverdraw);
    }
}

technique SPOT_FALLBACK
{
    pass FALLBACK_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? LEQUAL : GEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry2(g_enableSSAO, g_enableStochasticFlakes, g_lowQuality, g_shadow, g_showOverdraw);
    }
}

technique SPOT_INSTANCING
{
    pass CLEAR_STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = ALWAYS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = REPLACE;
            StencilDepthFail = REPLACE;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass STENCIL_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? LEQUAL : GEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = INCR;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass MAIN_PASS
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = DECRSAT;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry2(g_enableSSAO, g_enableStochasticFlakes, g_lowQuality, g_shadow, g_showOverdraw);
    }
}

