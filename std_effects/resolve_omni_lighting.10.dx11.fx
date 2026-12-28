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
PointLight g_omniLight;
float g_sphereApproximationError = 0.05;
bool g_omniInstancing;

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
    nointerpolation float4 texcoord2 : TEXCOORD2;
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
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float product = (g_sphereApproximationError + 1.0) * g_omniLight.colour.w;

    output.sv_position0 = mul(float4(float3(dot(float2(input.position0.x, 1.0),
        float2(product, g_omniLight.position.x)),
        dot(float2(input.position0.y, 1.0), float2(product, g_omniLight.position.y)),
        dot(float2(input.position0.z, 1.0), float2(product, g_omniLight.position.z))), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = g_omniLight.position;
    output.texcoord1 = g_omniLight.colour;
    output.texcoord2 = g_omniLight.lightmaskParams;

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
    float dotProduct1 = dot(sum4.yxz, sum4.yxz);
    float vectorLength = length(sum4.yxz);
    float3 direction2 = normalize(sum4.yxz);
    float factor = saturate(vectorLength < input.texcoord1.w * 0.6666667 ? 1.0 / dotProduct1 : input.texcoord0.w
        * vectorLength - input.texcoord0.w * input.texcoord1.w);
    uint value6 = asuint(input.texcoord2.x) >> 16u;
    uint value7 = asuint(input.texcoord2.x) & 65535u;

    if (value6 != 65535u)
    {
        float sum5 = 1.5707963 - abs(direction2.x) * 0.156583;
        float value8 = sqrt(1.0 - abs(direction2.x));
        bool2 condition = 0.0 < direction2.xz;
        float value9 = condition.x ? sum5 * value8 : 3.1415925 - sum5 * value8;
        bool condition1 = abs(direction2.z) < abs(direction2.y);
        float2 product4 = direction2.yz * (1.0 / direction2.zy);
        float value10 = condition1 ? product4.y : product4.x;
        float sum6 = 1.0584 - abs(value10) * 0.273;
        float2 value11 = condition.y ? float2(3.1415925, 1.5707963) : float2(-3.1415925, -1.5707963);
        float sum7 = value10 * sum6 + (direction2.y < 0.0 ? value11.x : 0.0);
        float sum8 = value11.y - value10 * sum6;

        factor *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(value9 * 0.3183099, (condition1 ? sum7 : sum8) * 0.15915495 + 0.5, float(value6)), 0.0).x;
    }

    if (value7 != 65535u)
    {
        bool4 condition2 = abs(sum4.xxyy) >= abs(sum4.yzxz);
        float3 ratio1 = 1.0 / abs(sum4);
        bool2 condition3 = condition2.yw && condition2.xz;
        float4 product5 = sum4.zyxz * ratio1.xxyy;
        float2 sum9 = (condition3.x ? product5.xy : condition3.y ? product5.zw : sum4.xy * ratio1.z) * 0.5 + 0.5;
        float value12 = float(asuint(input.texcoord2.y) & 65535u);
        float product6 = sum9.x * float(asuint(input.texcoord2.y) >> 16u);

        factor *= g_lightMaskTexture2DArray.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
            float3(product6 * 0.01 + input.texcoord2.z, sum9.y * value12 * 0.01 + input.texcoord2.w, float(value7)),
            0.0).x;
    }

    float3 direction3 = normalize(g_cameraPos.xyz - ratio);
    float value13 = ceil(gBufferChannel0Sample.w * 255.0);
    float value14 = value13 >= 128.0 ? value13 - 128.0 : value13;
    float value15 = value14 >= 64.0 ? value14 - 64.0 : value14;
    float value16 = value15 >= 32.0 ? value15 - 32.0 : value15;
    bool condition4 = value16 - float(int(value16) / 8) * 8.0 == 6.0;
    bool condition6 = condition4 && abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001;
    float value19 = condition6 ? gBufferChannel0Sample.z : 0.0;

    output.sv_target0.w = 0.0;

    float3 product1;

    if (!EnableSSAO && Shadow != 0)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;
    }

    bool condition5;
    float value18, value20, sum44, value57;
    float2 sum43;

    if (Shadow != 0)
    {
        condition5 = gBufferChannel2Sample.w == 0.007843138 && condition4;
        value18 = condition5 ? gBufferChannel0Sample.z : 0.0;
        value20 = float(condition6 ? 2 : condition5 ? 1 : 0);

        float4 transformed1 = mul(float4(ratio, 1.0), g_shadowMatrix);
        float3 ratio8 = transformed1.xyz / transformed1.w;

        sum43 = ratio8.xy * float2(0.5, -0.5) + 0.5;
        sum44 = ratio8.z - g_shadowBias;

        if (Shadow >= 2)
        {
            float2 blended = lerp(g_dynamicShadowAtlasUVRanges.xz, g_dynamicShadowAtlasUVRanges.yw, sum43);
            float factor6 = saturate(g_kernelSize.w * 0.0 + blended.y);
            float factor9 = saturate(g_kernelSize.z * 0.0 + blended.x);
            float3 factor13 = saturate(g_kernelSize.zwz
                * (LowQuality ? float3(-0.6, -0.6, 0.6) : float3(0.84, 0.84, -0.84)) + blended.xyx);
            float dynamicShadowAtlasSample2 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                factor13.xy, sum44);
            float factor15 = saturate(g_kernelSize.w * (LowQuality ? 0.6 : -0.84) + blended.y);
            float sum46, dynamicShadowAtlasSample, value54, dynamicShadowAtlasSample3, dynamicShadowAtlasSample5,
                dynamicShadowAtlasSample6;
            float2 factor10;

            if (!LowQuality)
            {
                float2 factor5 = saturate(g_kernelSize.z * float2(1.2, -1.2) + blended.x);

                sum46 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, saturate(blended), sum44)
                    * 0.120892 + g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor5.x, factor6), sum44) * 0.110858;
                factor10 = saturate(g_kernelSize.w * float2(1.2, -1.2) + blended.y);
                dynamicShadowAtlasSample = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor9, factor10.x), sum44);
                dynamicShadowAtlasSample3 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, factor13.zy,
                    sum44);
                dynamicShadowAtlasSample5 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor13.z, factor15), sum44);
                dynamicShadowAtlasSample6 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor13.x, factor15), sum44);
                value54 = factor5.y;
            }
            else
            {
                value54 = factor13.z;
            }

            float dynamicShadowAtlasSample1 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(value54, factor6), sum44);

            if (!LowQuality)
            {
                factor15 = factor10.y;
            }

            float dynamicShadowAtlasSample4 = g_dynamicShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(factor9, factor15), sum44);

            if (!LowQuality)
            {
                value57 = dynamicShadowAtlasSample6 * 0.11105
                    + (dynamicShadowAtlasSample5 * 0.11105
                    + (dynamicShadowAtlasSample3 * 0.11105
                    + (dynamicShadowAtlasSample2 * 0.11105
                    + (dynamicShadowAtlasSample4 * 0.110858
                    + (dynamicShadowAtlasSample * 0.110858 + (dynamicShadowAtlasSample1 * 0.110858 + sum46))))));
            }
            else
            {
                value57 = (dynamicShadowAtlasSample4 + (dynamicShadowAtlasSample1 + dynamicShadowAtlasSample2))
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

    float value, product3;
    float3 value5;

    if (EnableSSAO)
    {
        value = min(g_SSAOParams[0].z
            * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0) + 1.0, 1.0);

        if (Shadow == 0)
        {
            product3 = value * value;
            value5 = product3 * power;
        }
    }
    else if (Shadow == 0)
    {
        value5 = power;
    }

    float value50, value53, product37, product39, sum49, value59, sum50, sum51;
    float3 direction6, value52;

    if (Shadow == 0)
    {
        direction6 = normalize(direction2.yxz + direction3);

        float dotProduct6 = dot(direction2.yxz, direction6);
        float value48;

        if (EnableStochasticFlakes)
        {
            value48 = -product2;
        }
        else
        {
            value48 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
        }

        float sum40 = value48 + 1.0;
        float value49;

        if (EnableStochasticFlakes)
        {
            value49 = sqrt(product2);
        }
        else
        {
            value49 = abs(gBufferChannel0Sample.y);
        }

        value50 = min(power1 * power1 * 3.2, 1.0);

        float value51 = exp2(dotProduct6 * (dotProduct6 * -5.55473 - 6.98316));

        if (EnableSSAO)
        {
            power *= product3;
        }

        float3 sum41 = value50 * (value5 / (power.x + 0.004) - 1.0) + 1.0;

        value52 = condition6 ? lerp(lerp(power1, power, power1), 1.0, value51) : (1.0 - power1 * sum41) * value51
            + sum41 * power1;
        value53 = min(power1 * 50.0, 1.0);

        float sum47 = sum40 * sum40 + max(0.3 - value49 * 1.3, 0.0);
        float value58 = max(sum47, 0.01597927);
        float product36 = value58 * value58;

        product37 = product36 * product36;

        float product38 = sum47 * sum47;

        product39 = product38 * 0.5;
        sum49 = 1.0 - product38 * 0.5;
        value59 = max(1.0 - sum47 * sum47, 0.001);
        sum50 = value59 * 4.0 + 1.0;
        sum51 = sum47 * (dotProduct6 * dotProduct6) * 2.5 - 1.0;
    }

    float dotProduct2 = dot(direction, direction2.yxz);
    float dotProduct3 = dot(direction, direction3);
    float factor1, value56, product41, value60, value61;
    float3 value47;

    if (Shadow == 0)
    {
        factor1 = saturate(dotProduct2);

        float factor4 = saturate(dot(direction, direction6));
        float sum42 = 1.0001 - factor4 * factor4;
        float product35 = sum42 * sum42;
        float sum48 = (factor4 * product37 - factor4) * factor4 + 1.0;
        float ratio9 = product37 / (sum48 * sum48 * 3.1415925);
        float ratio10 = 0.25 / ((abs(dotProduct3) * sum49 + product39) * (factor1 * sum49 + product39) + 1.1755e-38);
        float product40 = -(factor4 * factor4 / sum42) / value59 * 1.442695;

        value60 = condition6 ? lerp(ratio9, (exp2(product40) * 4.0 / product35 + 1.0) / sum50, value19) : ratio9;
        value61 = condition6 ? lerp(ratio10, 1.0 / ((abs(dotProduct3) + factor1 - factor1 * abs(dotProduct3)) * 4.0),
            value19) : ratio10;

        float sum52 = sum51 * exp2(factor1 * (factor1 * -5.55473 - 6.98316)) + 1.0;
        float sum53 = sum51 * exp2(abs(dotProduct3) * (abs(dotProduct3) * -5.55473 - 6.98316)) + 1.0;
        float value62;

        if (!EnableStochasticFlakes)
        {
            value62 = sum53;
        }
        else
        {
            value62 = sum52;
            sum52 = sum53;
        }

        product41 = (1.0 - (condition6 ? power1 : value50)) * (value62 * sum52 * 0.3183099);
    }
    else
    {
        float product7, value17;
        float3 product8;

        if (EnableSSAO)
        {
            value17 = condition5 ? 1.0 : value;
            product7 = value17 * value17;
            product8 = product7 * power;
        }
        else
        {
            product8 = power;
        }

        if (value20 == 1.0)
        {
            float sum17, product11;

            if (!EnableStochasticFlakes)
            {
                float value21 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);

                product11 = value21 * value21;
                sum17 = product11 * 2.0;
            }

            float dotProduct4 = dot(direction3, direction2.yxz);
            float sum10 = 1.5707963 - abs(dotProduct3) * 0.156583;
            float value23 = sqrt(1.0 - abs(dotProduct3));
            float sum11 = 1.5707963 - (dotProduct3 >= 0.0 ? sum10 * value23 : 3.1415925 - sum10 * value23);
            float sum12 = 1.5707963 - abs(dotProduct2) * 0.156583;
            float sum13 = 1.0 - abs(dotProduct2);
            float value24 = sqrt(sum13);
            float product9 = sum12 * value24;
            float value25 = cos(abs(sum11
                - (1.5707963 - (dotProduct2 >= 0.0 ? product9 : 3.1415925 - sum12 * value24))) * 0.5);
            float3 sum14 = direction2.yxz - dotProduct2 * direction;
            float3 sum15 = direction3 - dotProduct3 * direction;
            float product10 = dot(sum14, sum15) * rsqrt(dot(sum14, sum14) * dot(sum15, sum15) + 0.0001);
            float3 sum16 = product10 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
            float value26 = sqrt(saturate(sum16.x));
            float3 sum19 = dotProduct3 + dotProduct2 + float3(0.07, -0.035, -0.14);
            float3 product12 = sum19 * sum19 * -0.5;
            float sum20 = 1.0 - sqrt(saturate(dotProduct4 * 0.5 + 0.5));
            float product14 = sum20 * sum20;
            float product15 = sum20 * (product14 * product14);
            float2 ratio2 = float2(1.19, 0.8) / value25;
            float ratio3 = 1.0 / (value25 * 0.36 + ratio2.x);
            float product17 = (ratio3 * (0.6 - product10 * 0.8) + 1.0) * value26;
            float sum21 = 1.0 - value25 * sqrt(1.0 - product17 * product17);
            float product19 = sum21 * sum21;
            float product20 = ratio3 * product17;
            float ratio4 = sqrt(1.0 - product20 * product20) * 0.5 / value25;
            float3 value29;

            if (EnableSSAO)
            {
                value29 = pow(product8, ratio4);
            }
            else
            {
                value29 = exp2(product1 * ratio4);
            }

            float2 value30 = exp2(sum16.yz * 1.442695);
            float sum22 = 1.0 - (sum21 * (product19 * product19) * 0.9534794 + 0.04652057);
            float product21 = sum22 * sum22;
            float sum24 = 1.0 - value25 * 0.25;
            float product23 = sum24 * sum24;
            float sum25 = sum24 * (product23 * product23) * 0.9534794 + 0.04652057;
            float sum26 = 1.0 - sum25;
            float product24 = sum26 * sum26;
            float3 direction4 = normalize(sum15);
            float3 value36;

            if (EnableSSAO)
            {
                value36 = sqrt(product8);
            }
            else
            {
                value36 = sqrt(power);
            }

            float3 product26 = value36
                * (power1 * (lerp(saturate((dot(direction4, direction2.yxz) + 1.0) * 0.25), sum13, 0.33) * 0.3183099));
            float sum18;

            if (EnableStochasticFlakes)
            {
                float value22 = min(max(1.0 - product2, 0.003921569), 1.0);

                product11 = value22 * value22;
                sum18 = product11 * 2.0;
            }

            float value28 = product11 * product11;
            float4 product13 = product11 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
            float product16 = value26 * (exp2(product12.x / value28 * 1.442695) / product13.y)
                * (product15 * 0.9534794 + 0.04652057);
            float product18 = product13.x * product13.x;
            float3 product22 = value30.x
                * (exp2(product12.y / product18 * 1.442695) / product13.z * (value29 * product21));
            float value32;

            if (EnableStochasticFlakes)
            {
                value32 = sum18 * sum18;
            }
            else
            {
                value32 = sum17 * sum17;
            }

            float3 value31;

            if (Shadow == 1)
            {
                float value27 = condition5 ? saturate(dotProduct4 + 1.0) : 1.0;

                product16 *= value27;
                value31 = value27 * value27 * product22;
            }
            else
            {
                value31 = product22.zyx;
            }

            float3 sum23 = product16 * 0.25 + value18 * value31;
            float3 value33, value34;

            if (!EnableSSAO)
            {
                value33 = exp2(product1 * ratio2.y);
            }
            else
            {
                float3 power2 = pow(product8, ratio2.y);

                value34 = power2 * power2;
            }

            if (!EnableSSAO)
            {
                value34 = value33.zyx * value33.zyx;
            }

            float3 product25 = exp2(product12.z / value32 * 1.442695) / product13.w * (sum25 * product24 * value34)
                * value30.y;
            float2 value35;

            if (EnableSSAO && Shadow >= 2 || !EnableSSAO && Shadow == 1)
            {
                value35 = product25.xz;
            }
            else
            {
                value35 = product25.zx;
            }

            float2 sum27 = value35 + sum23.zx;

            if (Shadow == 1)
            {
                sum27 = sum27.yx;
            }

            float2 value37 = min(-(product26.xz + sum27), 0.0);

            value47 = float3(-value37.x, -min(-(product26.y + (product25.y + sum23.y)), 0.0), -value37.y);
        }
        else
        {
            float3 direction5 = normalize(direction2.yxz + direction3);
            float factor2 = saturate(dotProduct2);
            float factor3 = saturate(dot(direction, direction5));
            float dotProduct5 = dot(direction2.yxz, direction5);
            float value38;

            if (EnableStochasticFlakes)
            {
                value38 = -product2;
            }
            else
            {
                value38 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
            }

            float sum28 = value38 + 1.0;
            float value39;

            if (EnableStochasticFlakes)
            {
                value39 = sqrt(product2);
            }
            else
            {
                value39 = abs(gBufferChannel0Sample.y);
            }

            float value40 = min(power1 * power1 * 3.2, 1.0);
            float value41 = exp2(dotProduct5 * (dotProduct5 * -5.55473 - 6.98316));
            bool condition7 = value20 == 2.0;

            if (EnableSSAO)
            {
                power *= product7;
            }

            float3 sum29 = value40 * (product8 / (power.x + 0.004) - 1.0) + 1.0;
            float3 product27 = power1 * sum29;
            float3 sum30 = 1.0 - power1 * sum29;
            float product28 = factor3 * factor3;
            float sum31 = 1.0001 - factor3 * factor3;
            float product29 = sum31 * sum31;
            float ratio5 = 1.0 / ((abs(dotProduct3) + factor2 - factor2 * abs(dotProduct3)) * 4.0);
            float value42 = min(power1 * 50.0, 1.0);
            float sum32 = sum28 * sum28 + max(0.3 - value39 * 1.3, 0.0);
            float value43 = max(sum32, 0.01597927);
            float product30 = value43 * value43;
            float product31 = product30 * product30;
            float sum33 = (factor3 * product31 - factor3) * factor3 + 1.0;
            float ratio6 = product31 / (sum33 * sum33 * 3.1415925);
            float product32 = sum32 * sum32;
            float product33 = product32 * 0.5;
            float sum34 = 1.0 - product32 * 0.5;
            float ratio7 = 0.25 / ((abs(dotProduct3) * sum34 + product33) * (factor2 * sum34 + product33) + 1.1755e-38);
            float value44 = max(1.0 - sum32 * sum32, 0.001);
            float sum35 = exp2(-(product28 / sum31) / value44 * 1.442695) * 4.0 / product29 + 1.0;
            float sum36 = value44 * 4.0 + 1.0;
            float sum37 = sum32 * (dotProduct5 * dotProduct5) * 2.5 - 1.0;
            float sum38 = sum37 * exp2(factor2 * (factor2 * -5.55473 - 6.98316)) + 1.0;
            float sum39 = sum37 * exp2(abs(dotProduct3) * (abs(dotProduct3) * -5.55473 - 6.98316)) + 1.0;
            float value45;

            if (!EnableStochasticFlakes)
            {
                value45 = sum39;
            }
            else
            {
                value45 = sum38;
                sum38 = sum39;
            }

            float product34 = value42
                * ((condition7 ? lerp(ratio7, ratio5, value19) : ratio7)
                * (condition7 ? lerp(ratio6, sum35 / sum36, value19) : ratio6));
            float value46 = max(factor2 * (value45 * sum38 * 0.3183099 * (1.0 - (condition7 ? power1 : value40))), 0.0);

            if (EnableSSAO)
            {
                value17 = 1.0;
            }

            value47 = product8 * value46 + factor2
                * ((condition7 ? lerp(lerp(power1, power, power1), 1.0, value41) : sum30 * value41 + product27)
                * product34);
        }

        if (Shadow == 1 || Shadow == 3)
        {
            float2 blended1 = lerp(g_staticShadowAtlasUVRanges.xz, g_staticShadowAtlasUVRanges.yw, sum43);
            float factor8 = saturate(g_kernelSize.y * 0.0 + blended1.y);
            float factor11 = saturate(g_kernelSize.x * 0.0 + blended1.x);
            float3 factor14 = saturate(g_kernelSize.xyx
                * (LowQuality ? float3(-0.6, -0.6, 0.6) : float3(-0.84, -0.84, 0.84)) + blended1.xyx);
            float staticShadowAtlasSample3 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, factor14.xy,
                sum44);
            float factor16 = saturate(g_kernelSize.y * (LowQuality ? 0.6 : 0.84) + blended1.y);
            float sum45, staticShadowAtlasSample, value55, staticShadowAtlasSample2, staticShadowAtlasSample5,
                staticShadowAtlasSample6;
            float2 factor12;

            if (!LowQuality)
            {
                float2 factor7 = saturate(g_kernelSize.x * float2(1.2, -1.2) + blended1.x);

                sum45 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, saturate(blended1), sum44)
                    * 0.120892 + g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor7.x, factor8), sum44) * 0.110858;
                factor12 = saturate(g_kernelSize.y * float2(1.2, -1.2) + blended1.y);
                staticShadowAtlasSample = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor11, factor12.x), sum44);
                staticShadowAtlasSample2 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared, factor14.zy,
                    sum44);
                staticShadowAtlasSample5 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor14.x, factor16), sum44);
                staticShadowAtlasSample6 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                    float2(factor14.z, factor16), sum44);
                value55 = factor7.y;
            }
            else
            {
                value55 = factor14.z;
            }

            float staticShadowAtlasSample1 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(value55, factor8), sum44);

            if (!LowQuality)
            {
                factor16 = factor12.y;
            }

            float staticShadowAtlasSample4 = g_staticShadowAtlas.SampleCmpLevelZero(SS_SHADOW_MAP_shared,
                float2(factor11, factor16), sum44);

            if (!LowQuality)
            {
                value56 = staticShadowAtlasSample2 * 0.11105
                    + (staticShadowAtlasSample3 * 0.11105
                    + (staticShadowAtlasSample5 * 0.11105
                    + (staticShadowAtlasSample6 * 0.11105
                    + (staticShadowAtlasSample4 * 0.110858
                    + (staticShadowAtlasSample * 0.110858 + (staticShadowAtlasSample1 * 0.110858 + sum45))))));
            }
            else
            {
                value56 = (staticShadowAtlasSample4 + (staticShadowAtlasSample1 + staticShadowAtlasSample3))
                    * 0.33333334;
            }
        }

        if (EnableSSAO)
        {
            factor *= value17;
        }
    }

    if (Shadow == 0)
    {
        value47 = value5 * max(factor1 * product41, 0.0) + factor1 * (value53 * (value61 * value60) * value52);
    }

    float product42 = factor * (value47.x * input.texcoord1.x);
    float product43 = factor * (value47.y * input.texcoord1.y);
    float product44 = factor * (value47.z * input.texcoord1.z);

    if (Shadow == 1 || Shadow == 3)
    {
        product42 *= value56;
        product43 *= value56;
        product44 *= value56;
    }

    if (Shadow <= 1)
    {
        output.sv_target0.xyz = float3(product42, product43, product44);
    }
    else
    {
        output.sv_target0.xyz = float3(value57 * product42, value57 * product43, value57 * product44);
    }

    return output;
}

VS_OUTPUT fxo_entry3(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float product = (g_sphereApproximationError + 1.0) * input.texcoord4.w;

    output.sv_position0 = mul(float4(float3(dot(float2(input.position0.x, 1.0), float2(product, input.texcoord3.x)),
        dot(float2(input.position0.y, 1.0), float2(product, input.texcoord3.y)),
        dot(float2(input.position0.z, 1.0), float2(product, input.texcoord3.z))), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord3;
    output.texcoord1 = input.texcoord4;
    output.texcoord2 = input.texcoord5;

    return output;
}

technique OMNI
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

technique OMNI_FALLBACK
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

technique OMNI_INSTANCING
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

