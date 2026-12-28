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
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
bool g_visualizeSplits;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
bool g_enableSSAO;
bool g_enableSSshadows;
bool g_enableSSR;
bool g_taaEnabled;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_transmissionType : TransmissionType = 1 : [1, 2];
shared selection bool g_enableShadows : IsShadowsEnabled = true : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_useWireFrame : UseWireFrame = false : [true, false];
shared selection bool g_enableLocalShadows : EnableLocalShadows = false : [true, false];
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
selection int g_cloudsShadowMode = 0 : [0, 1, 2];
selection bool g_separateSpecular = true : [false, true];
selection bool g_simplifiedDeferred = false : [false, true];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared TextureCube g_PMREM : PMREM;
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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
shared Texture2D g_IceLut : IceLut;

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
SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState g_SH3DSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler g_GBufferChannel0Sampler = sampler_state
{
    Texture = g_GBufferChannel0;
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

sampler g_SSRtextureSmlSampler = sampler_state
{
    Texture = g_SSRMap;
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

sampler g_depthBasedEffectsTextureSmlSampler = sampler_state
{
    Texture = g_depthBasedEffectsTexture;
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

sampler g_speedTreePropertiesSampler = sampler_state
{
    Texture = g_speedTreePropertyAtlas;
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

sampler g_ssShadowMapSmlSampler = sampler_state
{
    Texture = g_ssShadowMap;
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

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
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

PS_OUTPUT fxo_entry1(PS_INPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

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

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float value = ceil(tex2Dlod(g_GBufferChannel0Sampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;
    bool2 condition = value3 - float(int(value3) / 8) * 8.0 == float2(6.0, 0.0);

    if (!(condition.y || condition.x))
    {
        discard;
    }

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform int CloudsShadowMode, uniform bool EnableLocalShadows,
    uniform bool EnableShadows, uniform bool SeparateSpecular, uniform int ShGridQuality,
    uniform bool SimplifiedDeferred, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 sum = gBufferChannel1Sample.xyz * 2.0 - 1.0;
    float value1 = ceil(gBufferChannel0Sample.w * 255.0);
    float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
    float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
    float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
    float value5 = float(int(value4) / 8);
    float sum1 = value4 - value5 * 8.0;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool4 condition = sum1 == float4(1.0, 2.0, 3.0, 7.0);
    bool condition1 = condition.w || condition.z || condition.y;
    float value11 = condition.w ? 0.23137255 : gBufferChannel0Sample.x;

    if (SimplifiedDeferred)
    {
        value11 *= g_simplifiedDeferredParams.vegetationMetallicMult;
    }

    float4 speedTreePropertyAtlasSample = tex2Dlod(g_speedTreePropertiesSampler,
        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
    float sum6 = max(max(power.z, power.y), power.x) + 0.00001;
    float value13 = condition1 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
    float value14 = condition1 ? value11 : gBufferChannel0Sample.x;
    bool3 condition2 = sum1 == float3(4.0, 5.0, 6.0);
    bool condition3 = condition2.z || condition2.y || condition2.x;
    bool condition4 = g_lightingQuality < 2;
    bool condition5 = value5 == 1.0;
    float value15 = condition5 ? 0.0 : gBufferChannel0Sample.z;
    bool condition6 = condition4 && 0.01 < value15;
    bool condition7 = condition1 || condition3;
    float3 value16 = condition7 ? power / sum6 : 0.0;
    float value17 = condition7 ? sum6 : 0.0;
    bool condition8 = condition3 ? condition6 : condition1;
    float value18 = condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.w : 0.0;
    float value20 = condition3 ? value15 : condition1 ? gBufferChannel0Sample.z : 0.0;
    float value21 = condition3 ? (condition5 ? 1.0 - gBufferChannel0Sample.z : 1.0) : condition.x
        ? gBufferChannel2Sample.w : 1.0;
    float3 direction3 = normalize(g_cameraPos.xyz - ratio);
    float3 ratio1 = power / (power.x + 0.004);
    float value52 = condition8 ? 1.0 : 0.0;
    bool condition13 = (condition3 ? (condition6 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition1
        ? (TransmissionType == 1 ? 1 : 2) : 0) == (TransmissionType == 1 ? 1 : 2);
    float3 product26 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz * 5.0,
        g_gammaCorrection.x) * g_envLumMultipliers.w;
    float4 factor6 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value61 = max(factor6.yw, factor6.xz);
    float value62 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value61.y, value61.x) : 0.0;
    float3 sum27 = ratio - g_cameraPos.xyz;
    float dotProduct14 = dot(sum27, sum27);
    float product27 = (0.001 < abs(sum27.y) ? sum27.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product27)) * g_fogParamsView.x / product27;
    float product28 = dotProduct14 * rsqrt(dotProduct14);
    float3 product29 = pow(saturate(dot(normalize(sum27), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product30 = max(product28 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
    float blended5 = lerp(1.0
        - min(exp2(-(max(product28 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0, value62);
    float3 product31 = (g_fogParams.m_colorEdgeFog.xyz * blended5
        + lerp(1.0 - min(exp2(-product30), 1.0), 1.0, value62) * product29) * g_fogParams.m_scatterStartEnabled.y;
    float sum28 = 1.0 - blended5 * g_fogParams.m_scatterStartEnabled.y;
    bool condition14 = 0.0 != g_localFogForwardEnable.x;
    float3 value63 = condition14 ? product31 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product31;
    float value64 = condition14 ? sum28 * g_localFogForwardParams.w : sum28;
    bool condition9;
    float value, gBufferChannel0Y, product3, value25, sum9, dotProduct1, dotProduct3, dotProduct4, product16, factor2;
    float3 direction;

    if (ShGridQuality == 3 || !SimplifiedDeferred)
    {
        direction = normalize(sum);

        if (!SimplifiedDeferred)
        {
            if (g_writeGBufferVelocityBranch && g_lightingQuality == 0 && g_taaEnabled)
            {
                float3 sum2 = g_cameraPos.xyz - ratio;
                float value7 = max(1.0 - gBufferChannel0Sample.y * 200.0, 0.0);
                float value8 = value7 * value7 != 0.0 ? 1.0 : 0.0;
                float sum3 = 1.0 - min(length(sum2) * 0.01, 1.0);
                float3 sum4 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz
                    * 2.0 - 1.0;
                float2 sum5 = direction.xz + sum4.xy;
                float3 direction2 = normalize(float3(sum5.x, direction.y * sum4.z, sum5.y));
                float dotProduct = dot(direction2, normalize(normalize(sum2) - g_sunLight.m_dir));
                float value9 = max(value8 * (0.0025000002 / (1.0 - dotProduct * dotProduct * 0.9975))
                    - g_flakesParams.x, 0.0);
                float value10 = value9 * value9 != 0.0 ? 1.0 : 0.0;

                gBufferChannel0Y = lerp(gBufferChannel0Sample.y, g_flakesParams.z * sum3, value10);
                direction = lerp(lerp(direction, direction2, value10), direction2, value8 * (sum3 * g_flakesParams.w));
            }
            else
            {
                gBufferChannel0Y = gBufferChannel0Sample.y;
            }

            condition9 = gBufferChannel2Sample.w == 0.003921569 && condition2.z;

            float value23 = condition9 ? g_SSAOParams[2].x : condition3 ? g_SSAOParams[2].x : condition1
                ? g_SSAOParams[0].x : condition.x ? g_SSAOParams[1].x : 0.0;

            product3 = gBufferChannel0Y * gBufferChannel0Y;

            if (g_enableSSAO)
            {
                sum9 = min(1.0 - value13, value23
                    * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0) + 1.0);
            }
            else
            {
                sum9 = 1.0 - value13;
            }

            dotProduct3 = dot(-direction3, direction);
            product16 = sum9 * sum9;

            float value45 = condition1 ? product16 : sum9;

            factor2 = saturate(value45 * 2.0);

            if (!EnableShadows)
            {
                value25 = min(value21, 1.0);
            }
        }

        dotProduct4 = dot(direction3, direction);

        if (SimplifiedDeferred)
        {
            dotProduct1 = dot(-direction3, direction);
        }
    }
    else
    {
        value = rsqrt(dot(sum.yzx, sum.yzx));
    }

    float product1, value24, sum8, product4, value30, sum13, dotProduct5, value44, dotProduct6, dotProduct7;
    float3 direction1, value29, product6;
    float4 product5;

    if (SimplifiedDeferred)
    {
        if (ShGridQuality == 3)
        {
            value = rsqrt(dot(sum, sum));
        }

        product1 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
        sum8 = 1.0 - saturate(value13 * g_simplifiedDeferredParams.bakedAOToShadowsMult);
        product4 = value20 * g_simplifiedDeferredParams.transmissionMult;
        sum9 = 1.0 - min(pow(value13, g_simplifiedDeferredParams.bakedAOPower), 1.0);
        product16 = sum9 * sum9;

        float value43 = condition1 ? product16 : sum9;

        value44 = min(value43 * 2.0, 1.0);

        float dotProduct2;

        if (ShGridQuality != 3)
        {
            direction1 = normalize(sum.yzx);
            dotProduct2 = dot(-direction3.yzx, direction1);
            dotProduct4 = dot(direction3.yzx, direction1);

            if (ShGridQuality <= 1)
            {
                dotProduct5 = dot(g_sh9[0], float4(1.0, direction1));
                dotProduct6 = dot(g_sh9[1], float4(1.0, direction1));
                dotProduct7 = dot(g_sh9[2], float4(1.0, direction1));

                if (ShGridQuality == 0)
                {
                    product5 = direction1.xyyz * direction1.zxyy;
                    sum13 = direction1.z * direction1.z - direction1.x * direction1.x;
                    product6 = g_sh9[6].xyz * sum13;
                }
            }
        }
        else
        {
            direction1 = direction.yzx;
        }

        if (ShGridQuality != 3)
        {
            value29 = direction1 * -(dotProduct2 * 2.0);
        }
        else
        {
            value29 = direction.yzx * -(dotProduct1 * 2.0);
        }

        value30 = abs(dotProduct4);

        if (CloudsShadowMode != 0 && !EnableShadows)
        {
            float product2 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;

            if (CloudsShadowMode == 1)
            {
                value24 = saturate(product2);
            }
            else
            {
                value24 = saturate(product2
                    + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                    float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w * g_cloudsShadowParams.y);
            }
        }
    }

    float value65, product32;

    if (EnableShadows)
    {
        float value6 = g_enableSSshadows ? 1.0 : 0.0;
        float value12 = condition1 ? (condition.w ? 0.0 : value6) : value6;
        int value19 = condition3 ? 1 : condition1 ? (condition.y ? 0 : 1) : 0;
        float value22 = condition3 ? (condition4 ? saturate(1.0 - value15) * value12 : value12) : value12;

        if (!SimplifiedDeferred)
        {
            value19 = condition9 ? 1 : value19;
        }

        float4 ssShadowMapSample = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
        float factor = saturate((condition1 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0) * ssShadowMapSample.z);
        float2 factor1 = saturate(ssShadowMapSample.xy);
        float value26 = value19 != 0 ? max(factor, factor1.x) : min(factor + factor1.x, 1.0);
        float sum7 = value22 - tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0)).z * value22;
        float value27;

        if (!SimplifiedDeferred)
        {
            value27 = max(value26, sum7);
        }
        else
        {
            value27 = max(sum7, value26);
        }

        product32 = (1.0 - value27) * (1.0 - factor1.y);

        if (!SimplifiedDeferred)
        {
            value65 = min(value21, product32);
        }
    }

    float factor3;

    if (!SimplifiedDeferred)
    {
        factor3 = saturate(factor2 + pow(factor2 + abs(dotProduct4), exp2(product3 * 8.0 - 1.0)) - 1.0);

        if (ShGridQuality <= 1)
        {
            dotProduct5 = dot(g_sh9[0].wyzx, float4(direction, 1.0));
            dotProduct6 = dot(g_sh9[1].wyzx, float4(direction, 1.0));
            dotProduct7 = dot(g_sh9[2].wyzx, float4(direction, 1.0));
        }
    }

    float blended, dotProduct8, dotProduct9, dotProduct10, blended1;
    float2 sum12;
    float4 shGrid3DSample, shGrid3DSample1;

    if (ShGridQuality != 3)
    {
        sum12 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
        shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.8125), 0.0);

        bool2 condition10 = sum12 < 0.0;
        bool condition11 = condition10.y || condition10.x;
        bool2 condition12 = 1.0 < sum12;

        blended = lerp(saturate((ratio.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition11 || condition12.y
            || condition12.x ? 1.0 : 0.0);

        if (ShGridQuality == 0 || ShGridQuality == 2)
        {
            shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                float3(sum12, ShGridQuality == 0 ? 0.5625 : 0.9375), 0.0);

            if (ShGridQuality == 2)
            {
                float value33;

                if (!SimplifiedDeferred)
                {
                    value33 = dot(shGrid3DSample1.wyzx, float4(direction, 1.0));
                }
                else
                {
                    value33 = dot(shGrid3DSample1, float4(1.0, direction1));
                }

                blended1 = lerp(value33, 1.0, blended);

                if (SimplifiedDeferred)
                {
                    dotProduct8 = dot(g_sh9[0].yzw, direction1);
                    dotProduct9 = dot(g_sh9[1].yzw, direction1);
                    dotProduct10 = dot(g_sh9[2].yzw, direction1);
                }
            }
        }
    }

    if (!SimplifiedDeferred)
    {
        value14 = condition9 ? 0.23137255 : value14;
    }

    float power1 = pow(value14, g_gammaCorrection.x);
    float value31;

    if (!SimplifiedDeferred)
    {
        product4 = value20;
        value31 = -gBufferChannel0Y * gBufferChannel0Y;
    }
    else
    {
        value31 = -gBufferChannel0Sample.y * gBufferChannel0Sample.y;
    }

    float sum10 = value31 + 1.0;
    float value32 = min(power1 * power1 * 3.2, 1.0);
    float3 sum11 = value32 * (ratio1 - 1.0) + 1.0;
    float value40 = abs(dotProduct4) * 2.0;
    float value41 = min(value40, 1.0);
    float3 value42;

    if (!SimplifiedDeferred)
    {
        value42 = lerp(direction, direction * -(dotProduct3 * 2.0) - direction3, saturate(gBufferChannel0Y * 1.35));
    }
    else
    {
        value42 = saturate(gBufferChannel0Sample.y * 1.35) * (value29.zxy - direction3 - sum * value) + direction1.zxy;
    }

    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, value42, (value41 * 0.5 + 0.5)
        * max(sum10 * sum10 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
    float3 product15 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
    float value59 = min(power1 * 50.0, 1.0);
    float3 product25 = product4 * (min(value17 * 1.5, 1.0) * value16);

    if (TransmissionType == 2)
    {
        product25 *= value18 * (value16 - 1.0) + 1.0;
    }

    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum10, abs(dotProduct4)), 0.0, 0.0));
    float blended6 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float factor7 = saturate(envBRDFLutSample.z - value32);
    float value28, factor8, value112;

    if (SimplifiedDeferred)
    {
        if (CloudsShadowMode == 0 && !EnableShadows)
        {
            value28 = min(value21, sum8);
        }

        factor8 = saturate(value44 + pow(value44 + abs(dotProduct4), exp2(product1 * 8.0 - 1.0)) - 1.0);

        if (CloudsShadowMode != 0 && !EnableShadows)
        {
            product32 = 1.0 - value24;
        }

        if (CloudsShadowMode != 0 || EnableShadows)
        {
            value112 = min(value21, min(sum8, product32));
        }
    }

    float sum14, sum15, sum16;

    if (ShGridQuality == 0 && !SimplifiedDeferred || ShGridQuality == 3)
    {
        product5 = direction.yzzx * direction.xyzz;
        sum13 = direction.x * direction.x - direction.y * direction.y;

        float3 product7 = g_sh9[6].xyz * sum13;

        sum14 = product7.x + dot(g_sh9[3], product5);
        sum15 = product7.y + dot(g_sh9[4], product5);
        sum16 = product7.z + dot(g_sh9[5], product5);
    }

    float sum20, sum21, sum22;

    if (ShGridQuality == 0)
    {
        float3 product8 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended) * sum13;

        sum20 = product8.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.4375), 0.0), g_sh9[3],
            blended), product5);
        sum21 = product8.y + dot(lerp(shGrid3DSample1, g_sh9[4], blended), product5);
        sum22 = product8.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.6875), 0.0), g_sh9[5],
            blended), product5);

        if (!SimplifiedDeferred)
        {
            dotProduct5 += sum14;
        }
        else
        {
            dotProduct5 += product6.x + dot(g_sh9[3], product5);
        }

        if (!SimplifiedDeferred)
        {
            dotProduct6 += sum15;
        }
        else
        {
            dotProduct6 += product6.y + dot(g_sh9[4], product5);
        }

        if (!SimplifiedDeferred)
        {
            dotProduct7 += sum16;
        }
        else
        {
            dotProduct7 += product6.z + dot(g_sh9[5], product5);
        }
    }

    float sum18, sum24, sum31, sum19, sum17, sum25, sum23, sum32, sum29;

    if (ShGridQuality <= 1)
    {
        float4 blended2 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.0625), 0.0), g_sh9[0], blended);
        float4 blended3 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.1875), 0.0), g_sh9[1], blended);
        float4 blended4 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.3125), 0.0), g_sh9[2], blended);
        float value34;

        if (!SimplifiedDeferred)
        {
            value34 = dot(blended2.wyz, direction);
        }
        else
        {
            value34 = dot(blended2.yzw, direction1);
        }

        float value35;

        if (!SimplifiedDeferred)
        {
            value35 = dot(blended3.wyz, direction);
        }
        else
        {
            value35 = dot(blended3.yzw, direction1);
        }

        float value36;

        if (!SimplifiedDeferred)
        {
            value36 = dot(blended4.wyz, direction);
        }
        else
        {
            value36 = dot(blended4.yzw, direction1);
        }

        sum17 = value34 + blended2.x;
        sum18 = value35 + blended3.x;
        sum19 = value36 + blended4.x;
        sum29 = blended2.x - value34;
        sum31 = blended3.x - value35;
        sum32 = blended4.x - value36;
    }
    else if (ShGridQuality != 2 || !SimplifiedDeferred)
    {
        float dotProduct11 = dot(g_sh9[0].wyz, direction);
        float dotProduct12 = dot(g_sh9[1].wyz, direction);
        float dotProduct13 = dot(g_sh9[2].wyz, direction);

        sum17 = dotProduct11 + g_sh9[0].x;
        sum18 = dotProduct12 + g_sh9[1].x;
        sum19 = dotProduct13 + g_sh9[2].x;
        sum23 = g_sh9[0].x - dotProduct11;
        sum24 = g_sh9[1].x - dotProduct12;
        sum25 = g_sh9[2].x - dotProduct13;
    }

    if (ShGridQuality == 0)
    {
        sum17 += sum20;
    }
    else if (ShGridQuality == 3)
    {
        sum17 += sum14;
    }
    else if (ShGridQuality == 2 && SimplifiedDeferred)
    {
        sum17 = dotProduct8 + g_sh9[0].x;
    }

    if (ShGridQuality == 0)
    {
        sum18 += sum21;
    }
    else if (ShGridQuality == 3)
    {
        sum18 += sum15;
    }
    else if (ShGridQuality == 2 && SimplifiedDeferred)
    {
        sum18 = dotProduct9 + g_sh9[1].x;
    }

    if (ShGridQuality == 0)
    {
        sum19 += sum22;
    }
    else if (ShGridQuality == 3)
    {
        sum19 += sum16;
    }
    else if (ShGridQuality == 2 && SimplifiedDeferred)
    {
        sum19 = dotProduct10 + g_sh9[2].x;
    }

    float value37 = max(sum17, 0.0001);
    float value38 = max(sum18, 0.0001);
    float value39 = max(sum19, 0.0001);
    float product9 = sum9 * value37;
    float product10 = sum9 * value38;
    float product11 = sum9 * value39;

    if (ShGridQuality == 2)
    {
        product9 *= blended1;
        product10 *= blended1;
        product11 *= blended1;
    }

    float product12 = product9 * g_sunLight.m_ambientTint.x;
    float product13 = product10 * g_sunLight.m_ambientTint.y;
    float product14 = product11 * g_sunLight.m_ambientTint.z;
    float product19 = power.x * product12;
    float product20 = power.y * product13;
    float product21 = power.z * product14;
    float value46;

    if (ShGridQuality == 2 && SimplifiedDeferred)
    {
        sum23 = g_sh9[0].x - dotProduct8;
        sum24 = g_sh9[1].x - dotProduct9;
        sum25 = g_sh9[2].x - dotProduct10;
    }
    else if (ShGridQuality <= 1)
    {
        blended1 = min(value37 / max(dotProduct5, 0.0001), 1.0);
        value46 = min(value38 / max(dotProduct6, 0.0001), 1.0);
    }

    float value48;

    if (ShGridQuality == 2)
    {
        value46 = blended1;
    }
    else if (ShGridQuality <= 1)
    {
        value48 = min(value39 / max(dotProduct7, 0.0001), 1.0);
    }

    if (ShGridQuality == 2)
    {
        value48 = blended1;
    }

    float value47;

    if (ShGridQuality == 3 || !SimplifiedDeferred)
    {
        value47 = product15.y;
    }
    else
    {
        value47 = product15.y * value46;
    }

    float product17 = value47 * 0.125;
    float value49;

    if (ShGridQuality == 3 || !SimplifiedDeferred)
    {
        value49 = product15.z;
    }
    else
    {
        value49 = product15.z * value48;
    }

    float product18 = value49 * 0.125;
    float value53;

    if (ShGridQuality == 3 || !SimplifiedDeferred)
    {
        value53 = product15.x;
    }
    else
    {
        value53 = product15.x * blended1;
    }

    float product22 = value53 * 0.125;
    float value50, value60, value51, value54;

    if (!SimplifiedDeferred)
    {
        if (ShGridQuality != 3)
        {
            value50 = product17 * value46;
        }
        else
        {
            value50 = product17;
        }

        if (ShGridQuality != 3)
        {
            value51 = product18 * value48;
        }
        else
        {
            value51 = product18;
        }

        if (ShGridQuality != 3)
        {
            value54 = product22 * blended1;
        }
        else
        {
            value54 = product22;
        }

        float sum26;

        if (g_enableSSR)
        {
            float value55 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
            float4 sSRMapSample = tex2Dlod(g_SSRtextureSmlSampler,
                float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value55 * g_SSRparams.y));
            float factor4 = saturate(sSRMapSample.w / (sSRMapSample.w + 0.033333335));
            float product23 = factor4 * factor4;

            sum26 = product23 * product23 * 1.13 - value55 * min(abs(dotProduct4) * abs(dotProduct4), 1.0);

            float factor5 = saturate(sum26);
            float value56;
            float3 product24;

            if (ShGridQuality == 3)
            {
                product24 = -product15 * 0.125;
            }
            else
            {
                value56 = -product22 * blended1;
            }

            float value57;

            if (ShGridQuality == 3)
            {
                value56 = product24.x;
            }
            else
            {
                value57 = -product17 * value46;
            }

            float value58;

            if (ShGridQuality == 3)
            {
                value57 = product24.y;
            }
            else
            {
                value58 = -product18 * value48;
            }

            if (ShGridQuality == 3)
            {
                value58 = product24.z;
            }

            value50 += factor5 * (value57 + sSRMapSample.y);
            value51 += factor5 * (value58 + sSRMapSample.z);
            value54 += factor5 * (value56 + sSRMapSample.x);
        }
        else
        {
            sum26 = 0.0;
        }

        if (SeparateSpecular)
        {
            value60 = condition9 ? 0.0 : 1.0;
        }

        value52 *= 1.0 - sum26;
    }

    float blended7 = lerp(blended6, min(blended6, 0.045), value52);
    float value70;

    if (!SimplifiedDeferred)
    {
        value70 = factor3 * (value50 - product13 * power.y) + product20;
    }
    else
    {
        value70 = lerp(product20, product17, factor8);
    }

    float value71;

    if (!SimplifiedDeferred)
    {
        value71 = sum11.z * (factor3 * (value51 - product14 * power.z) + product21);
    }
    else
    {
        value71 = sum11.x * lerp(product19, product22, factor8);
    }

    float value72;

    if (!SimplifiedDeferred)
    {
        value72 = sum11.x * (factor3 * (value54 - product12 * power.x) + product19);
    }
    else
    {
        value72 = sum11.z * lerp(product21, product18, factor8);
    }

    float product33 = blended7 * value72 * value59;

    if (SeparateSpecular && !SimplifiedDeferred)
    {
        product33 *= value60;
    }

    float product34 = blended7 * (sum11.y * value70) * value59;

    if (SeparateSpecular && !SimplifiedDeferred)
    {
        product34 *= value60;
    }

    float product35 = blended7 * value71 * value59;

    if (SeparateSpecular && !SimplifiedDeferred)
    {
        product35 *= value60;
    }

    if (ShGridQuality == 0)
    {
        sum29 += sum20;
    }
    else if (ShGridQuality == 3)
    {
        sum29 = sum14 + sum23;
    }

    if (ShGridQuality == 0)
    {
        sum31 += sum21;
    }
    else if (ShGridQuality == 3)
    {
        sum31 = sum15 + sum24;
    }

    if (ShGridQuality == 0)
    {
        sum32 += sum22;
    }
    else if (ShGridQuality == 3)
    {
        sum32 = sum16 + sum25;
    }

    float value66;

    if (ShGridQuality != 2)
    {
        value66 = max(sum29, 0.0001);
    }
    else
    {
        value66 = blended1 * max(sum23, 0.0001);
    }

    float sum30 = product19 * factor7 + (condition8 ? (condition13 ? product16 * (product25.x * value66) : 0.0) : 0.0);
    float value67;

    if (ShGridQuality != 2)
    {
        value67 = max(sum31, 0.0001);
    }
    else
    {
        value67 = blended1 * max(sum24, 0.0001);
    }

    float value68;

    if (ShGridQuality != 2)
    {
        value68 = max(sum32, 0.0001);
    }
    else
    {
        value68 = blended1 * max(sum25, 0.0001);
    }

    float sum33 = product21 * factor7 + (condition8 ? (condition13 ? product16 * (product25.z * value68) : 0.0) : 0.0);
    float value69;

    if (SimplifiedDeferred)
    {
        value69 = sum33;
    }
    else
    {
        value69 = sum30;
        sum30 = sum33;
    }

    float sum34 = product33 + value69;
    float sum35 = product34 + (product20 * factor7
        + (condition8 ? (condition13 ? product16 * (product25.y * value67) : 0.0) : 0.0));
    float sum36 = product35 + sum30;

    if (!EnableShadows)
    {
        if (CloudsShadowMode == 0 && SimplifiedDeferred)
        {
            if (0.0 < value28)
            {
                float3 product36 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction4 = normalize(direction3 - g_sunLight.m_dir);
                float dotProduct15 = dot(direction1.zxy, -g_sunLight.m_dir);
                float factor9 = saturate(dotProduct15);
                float factor10 = saturate(dot(direction1.zxy, direction4));
                float dotProduct16 = dot(-g_sunLight.m_dir, direction4);
                bool condition15 = g_lightingQuality >= 2;
                float sum37 = sum10 * sum10 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                float3 value73 = condition15 ? ratio1 * power1 + (1.0 - power1) : sum11;
                float value74 = condition15 ? power1 : value32;
                float value75 = max(sum37, 0.01597927);
                float product37 = value75 * value75;
                float product38 = product37 * product37;
                float sum38 = (factor10 * product38 - factor10) * factor10 + 1.0;
                float ratio3 = product38 / (sum38 * sum38 * 3.1415925);
                float product39 = sum37 * sum37;
                float product40 = product39 * 0.5;
                float sum39 = 1.0 - product39 * 0.5;
                float value76 = condition15 ? 0.25 / max(value30, factor9) : 0.25
                    / ((value30 * sum39 + product40) * (factor9 * sum39 + product40) + 1.1755e-38);
                float value77 = exp2(dotProduct16 * (dotProduct16 * -5.55473 - 6.98316));
                float3 value78 = condition15 ? value73 * lerp(power1, 1.0, value77) : (1.0 - power1 * value73)
                    * value77 + value73 * power1;
                float sum40 = sum37 * (dotProduct16 * dotProduct16) * 2.5 - 1.0;
                float value79 = exp2(value30 * (value30 * -5.55473 - 6.98316));
                float value80 = exp2(factor9 * (factor9 * -5.55473 - 6.98316));
                float product41 = (condition15 ? 0.3183099 : (sum40 * value80 + 1.0) * (sum40 * value79 + 1.0)
                    * 0.3183099) * (1.0 - value74);
                float value86;
                float2 value87;

                if (condition8)
                {
                    float factor11 = saturate(dot(direction3, g_sunLight.m_dir));
                    float3 product42 = (value18
                        * (value16 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0) - 1.0)
                        + 1.0) * value16;
                    float3 product43 = product4 * product42;
                    float sum43 = 1.0 - value20 * g_simplifiedDeferredParams.transmissionMult;
                    float product46, sum45, value81;
                    float3 product49;

                    if (TransmissionType == 2)
                    {
                        float sum41 = dotProduct15 * 0.5 + 0.5;
                        float3 sum42 = 1.0 - product42 * product4;
                        float3 product44 = sum42 * 4.0;
                        float sum44 = sum43 * 0.2 + 0.8;
                        float product45 = sum44 * sum44;

                        product46 = product45 * product45;
                        sum45 = (factor11 * product46 - factor11) * factor11 + 1.0;
                        product49 = (factor9 * sum42 + product43)
                            * (min(sum41 * sum41 + 0.75, 1.0) * product44 - product44 + 1.0);
                    }
                    else
                    {
                        value81 = factor11 * factor11;
                    }

                    if (TransmissionType == 2)
                    {
                        value81 = product46 / (sum45 * sum45 * 3.1415925);
                    }

                    float3 product47 = saturate(-dotProduct15) * (value81 * product43);
                    float value83;

                    if (TransmissionType == 1)
                    {
                        value83 = factor9 * sum43 + product4;
                    }
                    else
                    {
                        value83 = product49.x;
                    }

                    float product51 = value17 * (value83 - factor9);
                    float value82;
                    float3 product48, product50;

                    if (TransmissionType == 1)
                    {
                        product48 = product47 * 0.47746485;
                        product50 = product42 * 0.3183099;
                        value82 = product48.x;
                    }
                    else
                    {
                        value82 = product47.x;
                    }

                    float value84;

                    if (TransmissionType == 1)
                    {
                        value84 = product50.x;
                    }
                    else
                    {
                        value84 = 0.3183099;
                    }

                    float2 value85;

                    if (TransmissionType == 1)
                    {
                        value85 = (product51 + product48.yz) * product50.yz;
                    }
                    else
                    {
                        value85 = (value17 * (product49.yz - factor9) + product47.yz) * 0.3183099;
                    }

                    value87 = condition13 ? value85 : 0.0;
                    value86 = condition13 ? (product51 + value82) * value84 : 0.0;
                }
                else
                {
                    value87 = 0.0;
                    value86 = 0.0;
                }

                float3 sum46 = power * max(factor9 * product41, 0.0) + factor9
                    * (value59 * (ratio3 * value76) * value78);
                float2 product52 = product36.yz * (value87 + sum46.yz) * value28;

                sum36 += product36.x * (value86 + sum46.x) * value28;
                sum35 += product52.x;
                sum34 += product52.y;
            }
        }
        else if (!SimplifiedDeferred)
        {
            if (0.0 < value25)
            {
                float3 product53 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction5 = normalize(direction3 - g_sunLight.m_dir);
                float dotProduct17 = dot(direction, -g_sunLight.m_dir);
                float factor12 = saturate(dotProduct17);
                float factor13 = saturate(dot(direction, direction5));
                float dotProduct18 = dot(-g_sunLight.m_dir, direction5);
                bool condition16 = g_lightingQuality >= 2;
                float sum47 = sum10 * sum10 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                float3 value88 = condition16 ? ratio1 * power1 + (1.0 - power1) : sum11;
                float value89 = condition16 ? power1 : value32;
                float value90 = max(sum47, 0.01597927);
                float product54 = value90 * value90;
                float product55 = product54 * product54;
                float sum48 = (factor13 * product55 - factor13) * factor13 + 1.0;
                float ratio4 = product55 / (sum48 * sum48 * 3.1415925);
                float product56 = sum47 * sum47;
                float product57 = product56 * 0.5;
                float sum49 = 1.0 - product56 * 0.5;
                float value91 = condition16 ? 0.25 / max(abs(dotProduct4), factor12) : 0.25
                    / ((abs(dotProduct4) * sum49 + product57) * (factor12 * sum49 + product57) + 1.1755e-38);
                float value92 = exp2(dotProduct18 * (dotProduct18 * -5.55473 - 6.98316));
                float3 product58 = value88 * lerp(power1, 1.0, value92);
                float3 product59 = power1 * value88;
                float sum50 = sum47 * (dotProduct18 * dotProduct18) * 2.5 - 1.0;
                float sum51 = abs(dotProduct4) * -5.55473 - 6.98316;
                float sum52 = factor12 * -5.55473 - 6.98316;
                float product60 = (sum50 * exp2(factor12 * sum52) + 1.0)
                    * (sum50 * exp2(abs(dotProduct4) * sum51) + 1.0);
                float value98;
                float2 value99;

                if (condition8)
                {
                    float factor14 = saturate(dot(direction3, g_sunLight.m_dir));
                    float3 product61 = (value18
                        * (value16 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0) - 1.0)
                        + 1.0) * value16;
                    float3 product62 = value20 * product61;
                    float product64, sum54, value93;
                    float3 product68;

                    if (TransmissionType == 2)
                    {
                        float sum53 = (1.0 - value20) * 0.2 + 0.8;
                        float product63 = sum53 * sum53;

                        product64 = product63 * product63;
                        sum54 = (factor14 * product64 - factor14) * factor14 + 1.0;

                        float sum55 = dotProduct17 * 0.5 + 0.5;
                        float3 sum56 = 1.0 - product61 * value20;
                        float3 product66 = sum56 * 4.0;

                        product68 = (factor12 * sum56 + product62)
                            * (min(sum55 * sum55 + 0.75, 1.0) * product66 - product66 + 1.0);
                    }
                    else
                    {
                        value93 = factor14 * factor14;
                    }

                    if (TransmissionType == 2)
                    {
                        value93 = product64 / (sum54 * sum54 * 3.1415925);
                    }

                    float3 product65 = saturate(-dotProduct17) * (value93 * product62);
                    float value95;

                    if (TransmissionType == 1)
                    {
                        value95 = lerp(value20, 1.0, factor12);
                    }
                    else
                    {
                        value95 = product68.x;
                    }

                    float product70 = value17 * (value95 - factor12);
                    float value94;
                    float3 product67, product69;

                    if (TransmissionType == 1)
                    {
                        product67 = product65 * 0.47746485;
                        product69 = product61 * 0.3183099;
                        value94 = product67.x;
                    }
                    else
                    {
                        value94 = product65.x;
                    }

                    float value96;

                    if (TransmissionType == 1)
                    {
                        value96 = product69.x;
                    }
                    else
                    {
                        value96 = 0.3183099;
                    }

                    float2 value97;

                    if (TransmissionType == 1)
                    {
                        value97 = (product70 + product67.yz) * product69.yz;
                    }
                    else
                    {
                        value97 = (value17 * (product68.yz - factor12) + product65.yz) * 0.3183099;
                    }

                    value99 = condition13 ? value97 : 0.0;
                    value98 = condition13 ? (product70 + value94) * value96 : 0.0;
                }
                else
                {
                    value99 = 0.0;
                    value98 = 0.0;
                }

                float3 product71 = factor12
                    * (value59 * (ratio4 * value91)
                    * (condition16 ? product58 : (1.0 - power1 * value88) * value92 + product59));

                if (SeparateSpecular)
                {
                    product71 *= value60;
                }

                float3 sum57 = power * max(factor12
                    * ((condition16 ? 0.3183099 : product60 * 0.3183099) * (1.0 - value89)), 0.0) + product71;
                float2 product72 = product53.yz * (value99 + sum57.yz) * value25;

                sum34 += product53.x * (value98 + sum57.x) * value25;
                sum35 += product72.x;
                sum36 += product72.y;
            }
        }
    }
    else if (!SimplifiedDeferred)
    {
        if (0.0 < value65)
        {
            float3 product73 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction6 = normalize(direction3 - g_sunLight.m_dir);
            float dotProduct19 = dot(direction, -g_sunLight.m_dir);
            float factor15 = saturate(dotProduct19);
            float factor16 = saturate(dot(direction, direction6));
            float dotProduct20 = dot(-g_sunLight.m_dir, direction6);
            bool condition17 = g_lightingQuality >= 2;
            float sum58 = sum10 * sum10 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
            float3 value100 = condition17 ? ratio1 * power1 + (1.0 - power1) : sum11;
            float value101 = condition17 ? power1 : value32;
            float value102 = max(sum58, 0.01597927);
            float product74 = value102 * value102;
            float product75 = product74 * product74;
            float sum59 = (factor16 * product75 - factor16) * factor16 + 1.0;
            float ratio5 = product75 / (sum59 * sum59 * 3.1415925);
            float product76 = sum58 * sum58;
            float product77 = product76 * 0.5;
            float sum60 = 1.0 - product76 * 0.5;
            float value103 = condition17 ? 0.25 / max(abs(dotProduct4), factor15) : 0.25
                / ((abs(dotProduct4) * sum60 + product77) * (factor15 * sum60 + product77) + 1.1755e-38);
            float value104 = exp2(dotProduct20 * (dotProduct20 * -5.55473 - 6.98316));
            float3 product78 = value100 * lerp(power1, 1.0, value104);
            float3 product79 = value100 * power1;
            float sum61 = sum58 * (dotProduct20 * dotProduct20) * 2.5 - 1.0;
            float sum62 = abs(dotProduct4) * -5.55473 - 6.98316;
            float sum63 = factor15 * -5.55473 - 6.98316;
            float product80 = (sum61 * exp2(factor15 * sum63) + 1.0) * (sum61 * exp2(abs(dotProduct4) * sum62) + 1.0);
            float value110;
            float2 value111;

            if (condition8)
            {
                float factor17 = saturate(dot(direction3, g_sunLight.m_dir));
                float3 product81 = (value18
                    * (value16 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0) - 1.0) + 1.0)
                    * value16;
                float3 product82 = value20 * product81;
                float product84, sum65, value105;
                float3 product88;

                if (TransmissionType == 2)
                {
                    float sum64 = (1.0 - value20) * 0.2 + 0.8;
                    float product83 = sum64 * sum64;

                    product84 = product83 * product83;
                    sum65 = (factor17 * product84 - factor17) * factor17 + 1.0;

                    float sum66 = dotProduct19 * 0.5 + 0.5;
                    float3 sum67 = 1.0 - product81 * value20;
                    float3 product86 = sum67 * 4.0;

                    product88 = (factor15 * sum67 + product82)
                        * (min(sum66 * sum66 + 0.75, 1.0) * product86 - product86 + 1.0);
                }
                else
                {
                    value105 = factor17 * factor17;
                }

                if (TransmissionType == 2)
                {
                    value105 = product84 / (sum65 * sum65 * 3.1415925);
                }

                float3 product85 = saturate(-dotProduct19) * (value105 * product82);
                float value107;

                if (TransmissionType == 1)
                {
                    value107 = lerp(value20, 1.0, factor15);
                }
                else
                {
                    value107 = product88.x;
                }

                float product90 = value17 * (value107 - factor15);
                float value106;
                float3 product87, product89;

                if (TransmissionType == 1)
                {
                    product87 = product85 * 0.47746485;
                    product89 = product81 * 0.3183099;
                    value106 = product87.x;
                }
                else
                {
                    value106 = product85.x;
                }

                float value108;

                if (TransmissionType == 1)
                {
                    value108 = product89.x;
                }
                else
                {
                    value108 = 0.3183099;
                }

                float2 value109;

                if (TransmissionType == 1)
                {
                    value109 = (product90 + product87.yz) * product89.yz;
                }
                else
                {
                    value109 = (value17 * (product88.yz - factor15) + product85.yz) * 0.3183099;
                }

                value111 = condition13 ? value109 : 0.0;
                value110 = condition13 ? (product90 + value106) * value108 : 0.0;
            }
            else
            {
                value111 = 0.0;
                value110 = 0.0;
            }

            float3 product91 = factor15
                * (value59 * (ratio5 * value103)
                * (condition17 ? product78 : (1.0 - power1 * value100) * value104 + product79));

            if (SeparateSpecular)
            {
                product91 *= value60;
            }

            float3 sum68 = power * max(factor15
                * ((condition17 ? 0.3183099 : product80 * 0.3183099) * (1.0 - value101)), 0.0) + product91;
            float2 product92 = product73.yz * (value111 + sum68.yz) * value65;

            sum34 += product73.x * (value110 + sum68.x) * value65;
            sum35 += product92.x;
            sum36 += product92.y;
        }
    }

    float value131;

    if (SimplifiedDeferred && (CloudsShadowMode != 0 || EnableShadows))
    {
        if (0.0 < value112)
        {
            float3 product93 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction7 = normalize(direction3 - g_sunLight.m_dir);
            float dotProduct21 = dot(direction1.zxy, -g_sunLight.m_dir);
            float factor18 = saturate(dotProduct21);
            float factor19 = saturate(dot(direction1.zxy, direction7));
            float dotProduct22 = dot(-g_sunLight.m_dir, direction7);
            bool condition18 = g_lightingQuality >= 2;
            float sum69 = sum10 * sum10 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
            float3 value113 = condition18 ? ratio1 * power1 + (1.0 - power1) : sum11;
            float value114 = condition18 ? power1 : value32;
            float value115 = max(sum69, 0.01597927);
            float product94 = value115 * value115;
            float product95 = product94 * product94;
            float sum70 = (factor19 * product95 - factor19) * factor19 + 1.0;
            float ratio6 = product95 / (sum70 * sum70 * 3.1415925);
            float product96 = sum69 * sum69;
            float product97 = product96 * 0.5;
            float sum71 = 1.0 - product96 * 0.5;
            float value116 = condition18 ? 0.25 / max(value30, factor18) : 0.25
                / ((value30 * sum71 + product97) * (factor18 * sum71 + product97) + 1.1755e-38);
            float value117 = exp2(dotProduct22 * (dotProduct22 * -5.55473 - 6.98316));
            float3 value118 = condition18 ? value113 * lerp(power1, 1.0, value117) : (1.0 - power1 * value113)
                * value117 + value113 * power1;
            float sum72 = sum69 * (dotProduct22 * dotProduct22) * 2.5 - 1.0;
            float value119 = exp2(value30 * (value30 * -5.55473 - 6.98316));
            float value120 = exp2(factor18 * (factor18 * -5.55473 - 6.98316));
            float product98 = (1.0 - value114)
                * (condition18 ? 0.3183099 : (sum72 * value120 + 1.0) * (sum72 * value119 + 1.0) * 0.3183099);
            float value129, value128, value127;

            if (condition8)
            {
                float factor20 = saturate(dot(direction3, g_sunLight.m_dir));
                float3 product99 = (value18
                    * (value16 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0) - 1.0) + 1.0)
                    * value16;
                float3 product100 = product4 * product99;
                float sum75 = 1.0 - value20 * g_simplifiedDeferredParams.transmissionMult;
                float product103, sum77, value121;
                float3 product106;

                if (TransmissionType == 2)
                {
                    float sum73 = dotProduct21 * 0.5 + 0.5;
                    float3 sum74 = 1.0 - product99 * product4;
                    float3 product101 = sum74 * 4.0;
                    float sum76 = sum75 * 0.2 + 0.8;
                    float product102 = sum76 * sum76;

                    product103 = product102 * product102;
                    sum77 = (factor20 * product103 - factor20) * factor20 + 1.0;
                    product106 = (factor18 * sum74 + product100)
                        * (min(sum73 * sum73 + 0.75, 1.0) * product101 - product101 + 1.0);
                }
                else
                {
                    value121 = factor20 * factor20;
                }

                if (TransmissionType == 2)
                {
                    value121 = product103 / (sum77 * sum77 * 3.1415925);
                }

                float3 product104 = saturate(-dotProduct21) * (value121 * product100);
                float value123;

                if (TransmissionType == 1)
                {
                    value123 = factor18 * sum75 + product4;
                }
                else
                {
                    value123 = product106.z;
                }

                float product108 = value17 * (value123 - factor18);
                float value122;
                float2 product110;
                float3 product105, product107;

                if (TransmissionType == 1)
                {
                    product105 = product104 * 0.47746485;
                    product107 = product99 * 0.3183099;
                    product110 = (product108 + product105.yz) * product107.yz;
                }
                else
                {
                    value122 = product104.z;
                }

                float value124;

                if (TransmissionType == 1)
                {
                    value122 = product105.x;
                }
                else
                {
                    value124 = 0.3183099;
                }

                float2 product109;

                if (TransmissionType == 1)
                {
                    value124 = product107.x;
                }
                else
                {
                    product109 = (value17 * (product106.xy - factor18) + product104.xy) * 0.3183099;
                }

                float value125, value126;

                if (TransmissionType == 1)
                {
                    value125 = product110.x;
                }
                else
                {
                    value125 = product109.y;
                    value126 = product109.x;
                }

                if (TransmissionType == 1)
                {
                    value126 = product110.y;
                }

                value129 = condition13 ? (product108 + value122) * value124 : 0.0;
                value128 = condition13 ? value125 : 0.0;
                value127 = condition13 ? value126 : 0.0;
            }
            else
            {
                value129 = 0.0;
                value128 = 0.0;
                value127 = 0.0;
            }

            float value130;

            if (TransmissionType == 2)
            {
                value130 = value127;
            }
            else
            {
                value130 = value129;
                value129 = value127;
            }

            float3 sum78 = power * max(factor18 * product98, 0.0) + factor18
                * (value59 * (ratio6 * value116) * value118);

            sum34 += product93.z * (value129 + sum78.z) * value112;
            sum35 += product93.y * (value128 + sum78.y) * value112;
            sum36 += product93.x * (value130 + sum78.x) * value112;
        }
    }
    else if (!SimplifiedDeferred)
    {
        value131 = sum34;
    }

    if (SimplifiedDeferred)
    {
        value131 = sum36;
        sum36 = sum34;
    }

    output.sv_target0 = float4((product26.x + value131) * value64 + value63.x, (product26.y + sum35) * value64
        + value63.y, (product26.z + sum36) * value64 + value63.z, 0.0);

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform int CloudsShadowMode, uniform bool EnableLocalShadows,
    uniform bool EnableShadows, uniform bool SeparateSpecular, uniform int ShGridQuality,
    uniform bool SimplifiedDeferred, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 sum = gBufferChannel1Sample.xyz * 2.0 - 1.0;
    float value1 = ceil(gBufferChannel0Sample.w * 255.0);
    float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
    float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
    float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
    float value5 = float(int(value4) / 8);
    float sum1 = value4 - value5 * 8.0;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool condition3 = sum1 == 6.0;

    output.sv_target0.w = 0.0;

    float3 product1;

    if (EnableLocalShadows && !SimplifiedDeferred)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;
    }

    float gBufferChannel0Y, value11, product4, value12;
    float3 direction;

    if (ShGridQuality == 3 || !SimplifiedDeferred)
    {
        direction = normalize(sum);

        if (!EnableLocalShadows && !SimplifiedDeferred)
        {
            if (g_taaEnabled && g_lightingQuality == 0 && g_writeGBufferVelocityBranch)
            {
                float3 sum2 = g_cameraPos.xyz - ratio;
                float value7 = max(1.0 - gBufferChannel0Sample.y * 200.0, 0.0);
                float value8 = value7 * value7 != 0.0 ? 1.0 : 0.0;
                float sum3 = 1.0 - min(length(sum2) * 0.01, 1.0);
                float3 sum4 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz
                    * 2.0 - 1.0;
                float2 sum5 = direction.xz + sum4.xy;
                float3 direction2 = normalize(float3(sum5.x, direction.y * sum4.z, sum5.y));
                float dotProduct = dot(direction2, normalize(normalize(sum2) - g_sunLight.m_dir));
                float value9 = max(value8 * (0.0025000002 / (1.0 - dotProduct * dotProduct * 0.9975))
                    - g_flakesParams.x, 0.0);
                float value10 = value9 * value9 != 0.0 ? 1.0 : 0.0;

                gBufferChannel0Y = lerp(gBufferChannel0Sample.y, g_flakesParams.z * sum3, value10);
                direction = lerp(lerp(direction, direction2, value10), direction2, value8 * (sum3 * g_flakesParams.w));
            }
            else
            {
                gBufferChannel0Y = gBufferChannel0Sample.y;
            }

            if (ShGridQuality != 3)
            {
                value11 = 1.0;
            }
            else
            {
                value11 = direction.x;
            }

            if (ShGridQuality != 3)
            {
                value12 = direction.x;
            }
            else
            {
                value12 = 1.0;
            }

            product4 = gBufferChannel0Y * gBufferChannel0Y;
        }
    }

    bool condition1, condition4, condition7, condition9, condition14;
    bool4 condition;
    float value, value15, value17, sum7, value20, value22, value23, power1, product2, value26, factor, sum8, sum9,
        product5, value32, sum10, dotProduct2, dotProduct3, sum12, value35, blended, dotProduct7, sum19, sum22, sum25,
        value40, factor2, product15, value42, value48, value16, value25, dotProduct8, dotProduct9, sum20, sum21,
        value55, sum23, sum24, sum26, sum27;
    float2 factor1;
    float3 direction1, direction3, ratio1, sum13, product9, product19, product20, value54, value19;
    float4 speedTreePropertyAtlasSample, product8, shGrid3DSample1;
    int value24, value21;

    if (!EnableLocalShadows || SimplifiedDeferred)
    {
        condition = sum1 == float4(1.0, 2.0, 3.0, 7.0);
        condition1 = condition.w || condition.z || condition.y;

        float value13 = condition.w ? 0.23137255 : gBufferChannel0Sample.x;

        if (SimplifiedDeferred)
        {
            value13 *= g_simplifiedDeferredParams.vegetationMetallicMult;
        }

        value15 = condition1 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
        value17 = condition1 ? value13 : gBufferChannel0Sample.x;

        bool2 condition2 = sum1 == float2(4.0, 5.0);

        condition4 = condition3 || condition2.y || condition2.x;

        bool condition5 = g_lightingQuality < 2;
        bool condition6 = value5 == 1.0;
        float value18 = condition6 ? 0.0 : gBufferChannel0Sample.z;

        condition7 = condition5 && 0.01 < value18;
        sum7 = 1.0 - gBufferChannel0Sample.z;
        value23 = condition4 ? value18 : condition1 ? gBufferChannel0Sample.z : 0.0;
        value24 = condition4 ? (condition7 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition1
            ? (TransmissionType == 1 ? 1 : 2) : 0;
        value25 = condition4 ? (condition6 ? sum7 : 1.0) : condition.x ? gBufferChannel2Sample.w : 1.0;

        if (SimplifiedDeferred)
        {
            if (ShGridQuality != 3)
            {
                value = rsqrt(dot(sum.yzx, sum.yzx));
            }
            else
            {
                value = rsqrt(dot(sum, sum));
            }

            float sum6 = max(max(power.z, power.y), power.x) + 0.00001;
            bool condition8 = condition1 || condition4;

            value19 = condition8 ? power / sum6 : 0.0;
            value20 = condition8 ? sum6 : 0.0;
            condition9 = condition4 ? condition7 : condition1;
            power1 = pow(value17, g_gammaCorrection.x);
            product2 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
            sum9 = 1.0 - saturate(value15 * g_simplifiedDeferredParams.bakedAOToShadowsMult);
            product5 = value23 * g_simplifiedDeferredParams.transmissionMult;
            sum10 = 1.0 - min(pow(value15, g_simplifiedDeferredParams.bakedAOPower), 1.0);
            direction3 = normalize(g_cameraPos.xyz - ratio);
            sum12 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
            value35 = min(power1 * power1 * 3.2, 1.0);
            ratio1 = power / (power.x + 0.004);
            sum13 = value35 * (ratio1 - 1.0) + 1.0;
            value40 = max(sum12 * sum12 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
            factor2 = saturate(gBufferChannel0Sample.y * 1.35);
            product15 = sum10 * sum10;

            float value41 = condition1 ? product15 : sum10;

            value42 = min(value41 * 2.0, 1.0);
            value48 = min(power1 * 50.0, 1.0);
            condition14 = value24 == (TransmissionType == 1 ? 1 : 2);
            product19 = product5 * (min(value20 * 1.5, 1.0) * value19);
            product20 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz
                * 5.0, g_gammaCorrection.x) * g_envLumMultipliers.w;

            float4 factor3 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value52 = max(factor3.yw, factor3.xz);
            float value53 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value52.y, value52.x) : 0.0;
            float3 sum28 = ratio - g_cameraPos.xyz;
            float dotProduct16 = dot(sum28, sum28);
            float product21 = (0.001 < abs(sum28.y) ? sum28.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio2 = (1.0 - exp2(-product21)) * g_fogParamsView.x / product21;
            float product22 = dotProduct16 * rsqrt(dotProduct16);
            float3 product23 = pow(saturate(dot(normalize(sum28), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product24 = max(product22 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
            float blended5 = lerp(1.0
                - min(exp2(-(max(product22 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0,
                value53);
            float3 product25 = (g_fogParams.m_colorEdgeFog.xyz * blended5
                + lerp(1.0 - min(exp2(-product24), 1.0), 1.0, value53) * product23)
                * g_fogParams.m_scatterStartEnabled.y;
            float sum29 = 1.0 - blended5 * g_fogParams.m_scatterStartEnabled.y;
            bool condition15 = 0.0 != g_localFogForwardEnable.x;

            value54 = condition15 ? product25 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product25;
            value55 = condition15 ? sum29 * g_localFogForwardParams.w : sum29;

            if (ShGridQuality != 3)
            {
                direction1 = normalize(sum.yzx);
                dotProduct2 = dot(-direction3.yzx, direction1);
                dotProduct3 = dot(direction3.yzx, direction1);

                float2 sum17 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum17, 0.8125), 0.0);
                bool2 condition11 = sum17 < 0.0;
                bool condition12 = condition11.y || condition11.x;
                bool2 condition13 = 1.0 < sum17;

                blended = lerp(saturate((ratio.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition13.y
                    || condition13.x || condition12 ? 1.0 : 0.0);
                shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                    float3(sum17, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);

                if (ShGridQuality <= 1)
                {
                    dotProduct7 = dot(g_sh9[0], float4(1.0, direction1));
                    dotProduct8 = dot(g_sh9[1], float4(1.0, direction1));
                    dotProduct9 = dot(g_sh9[2], float4(1.0, direction1));

                    float4 blended2 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum17, 0.0625), 0.0),
                        g_sh9[0], blended);
                    float4 blended3 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum17, 0.1875), 0.0),
                        g_sh9[1], blended);
                    float4 blended4 = lerp(shGrid3DSample1, g_sh9[2], blended);
                    float dotProduct13 = dot(blended2.yzw, direction1);
                    float dotProduct14 = dot(blended3.yzw, direction1);
                    float dotProduct15 = dot(blended4.yzw, direction1);

                    sum22 = dotProduct13 + blended2.x;
                    sum23 = dotProduct14 + blended3.x;
                    sum24 = dotProduct15 + blended4.x;
                    sum25 = blended2.x - dotProduct13;
                    sum26 = blended3.x - dotProduct14;
                    sum27 = blended4.x - dotProduct15;

                    if (ShGridQuality == 0)
                    {
                        product8 = direction1.xyyz * direction1.zxyy;

                        float sum18 = direction1.z * direction1.z - direction1.x * direction1.x;

                        product9 = g_sh9[6].xyz * sum18;

                        float3 product10 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended) * sum18;

                        sum19 = product10.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum17, 0.4375),
                            0.0), g_sh9[3], blended), product8);
                        sum20 = product10.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum17, 0.5625),
                            0.0), g_sh9[4], blended), product8);
                        sum21 = product10.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum17, 0.6875),
                            0.0), g_sh9[5], blended), product8);
                    }
                }
            }
            else
            {
                direction1 = direction.yzx;
            }

            if (CloudsShadowMode != 0 && !EnableShadows)
            {
                float product3 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                    float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;

                if (CloudsShadowMode == 1)
                {
                    value26 = saturate(product3);
                }
                else
                {
                    value26 = saturate(product3
                        + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                        float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                        * g_cloudsShadowParams.y);
                }
            }
        }

        if (!EnableShadows || SimplifiedDeferred)
        {
            speedTreePropertyAtlasSample = tex2Dlod(g_speedTreePropertiesSampler,
                float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
            value16 = condition1 ? speedTreePropertyAtlasSample.w : 0.0;

            if (SimplifiedDeferred)
            {
                value22 = condition4 ? 1.0 : value16;

                if (TransmissionType == 2)
                {
                    product19 *= value22 * (value19 - 1.0) + 1.0;
                }

                if (CloudsShadowMode == 0 && !EnableShadows)
                {
                    value32 = min(value25, sum9);
                }
            }
        }

        if (EnableShadows)
        {
            float value6 = g_enableSSshadows ? 1.0 : 0.0;
            float value14 = condition1 ? (condition.w ? 0.0 : value6) : value6;

            value21 = condition4 ? 1 : condition1 ? (condition.y ? 0 : 1) : 0;

            float value27 = condition4 ? (condition5 ? saturate(1.0 - value18) * value14 : value14) : value14;
            float4 ssShadowMapSample = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));

            factor = saturate((condition1 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0) * ssShadowMapSample.z);
            factor1 = saturate(ssShadowMapSample.xy);
            sum8 = value27 - tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0)).z * value27;
        }
    }

    bool condition10;
    float power2, value29, value56;

    if (!SimplifiedDeferred)
    {
        condition10 = condition3 && gBufferChannel2Sample.w == (EnableLocalShadows ? 0.007843138 : 0.003921569);

        if (!EnableLocalShadows)
        {
            float value28 = condition10 ? g_SSAOParams[2].x : condition4 ? g_SSAOParams[2].x : condition1
                ? g_SSAOParams[0].x : condition.x ? g_SSAOParams[1].x : 0.0;

            power2 = pow(condition10 ? 0.23137255 : value17, g_gammaCorrection.x);

            if (g_enableSSAO)
            {
                float sum30 = value28 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler,
                    float4(product, 0.0, 0.0)).x - 1.0) + 1.0;
                float sum31 = 1.0 - value15;

                if (EnableShadows)
                {
                    value56 = min(sum31, sum30);
                }
                else
                {
                    value56 = min(sum30, sum31);
                }
            }
            else
            {
                value56 = 1.0 - value15;
            }

            if (!EnableShadows)
            {
                value29 = min(value25, 1.0);
            }
            else
            {
                value21 = condition10 ? 1 : value21;
            }
        }
    }

    float value216, product208;

    if (EnableShadows && (!EnableLocalShadows || SimplifiedDeferred))
    {
        float value30 = value21 != 0 ? max(factor, factor1.x) : min(factor + factor1.x, 1.0);
        float value31;

        if (!SimplifiedDeferred)
        {
            value31 = max(value30, sum8);
        }
        else
        {
            value31 = max(sum8, value30);
        }

        product208 = (1.0 - value31) * (1.0 - factor1.y);

        if (!SimplifiedDeferred)
        {
            value216 = min(value25, product208);
        }
    }

    float value334, value335, value336;

    if (!EnableLocalShadows && !SimplifiedDeferred)
    {
        if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition3)
        {
            float3 product209 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction13 = normalize(g_cameraPos.xyz - ratio);
            float3 direction14 = normalize(direction13 - g_sunLight.m_dir);
            float factor33 = saturate(dot(direction, -g_sunLight.m_dir));
            float factor34 = saturate(dot(direction, direction14));
            float dotProduct66 = dot(-g_sunLight.m_dir, direction14);
            float sum167 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
            float sum168 = power2 * 0.96 + 0.04;
            float3 blended32 = lerp(sum168, power, power2);
            float product210 = sum167 * sum167;
            float value220 = max(1.0 - product210 * product210, 0.001);
            float sum170 = value220 * 4.0 + 1.0;
            float value226 = max(product210 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
            float factor35 = saturate(gBufferChannel0Y * 1.35);
            float value227 = condition1 ? value56 * value56 : value56;
            float factor36 = saturate(value227 * 2.0);
            float4 factor37 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value231 = max(factor37.yw, factor37.xz);
            float value232 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value231.y, value231.x) : 0.0;
            float3 sum179 = ratio - g_cameraPos.xyz;
            float dotProduct70 = dot(sum179, sum179);
            float product225 = (0.001 < abs(sum179.y) ? sum179.y : 0.001)
                * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio20 = (1.0 - exp2(-product225)) * g_fogParamsView.x / product225;
            float product226 = dotProduct70 * rsqrt(dotProduct70);
            float3 product227 = pow(saturate(dot(normalize(sum179), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product228 = max(product226 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio20;
            float blended38 = lerp(1.0
                - min(exp2(-(max(product226 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio20)), 1.0),
                1.0, value232);
            float3 product229 = (g_fogParams.m_colorEdgeFog.xyz * blended38
                + lerp(1.0 - min(exp2(-product228), 1.0), 1.0, value232) * product227)
                * g_fogParams.m_scatterStartEnabled.y;
            float sum180 = 1.0 - blended38 * g_fogParams.m_scatterStartEnabled.y;
            bool condition45 = 0.0 != g_localFogForwardEnable.x;
            float3 value233 = condition45 ? product229 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
                : product229;
            float value234 = condition45 ? sum180 * g_localFogForwardParams.w : sum180;
            float dotProduct63, dotProduct65;

            if (ShGridQuality == 3)
            {
                dotProduct63 = dot(-direction13, direction);
                dotProduct65 = dot(direction13, direction);
            }

            float sum172, sum173, sum174, sum175;
            float4 product213;

            if (ShGridQuality == 0 || ShGridQuality == 3)
            {
                product213 = direction.yzzx * direction.xyzz;
                sum172 = direction.x * direction.x - direction.y * direction.y;

                float3 product214 = g_sh9[6].xyz * sum172;

                sum173 = product214.x + dot(g_sh9[3], product213);
                sum174 = product214.y + dot(g_sh9[4], product213);
                sum175 = product214.z + dot(g_sh9[5], product213);
            }

            float value217, blended33, dotProduct67, sum176, dotProduct68, dotProduct69, sum177, sum178;
            float2 sum171;
            float3 product215;
            float4 shGrid3DSample9;

            if (ShGridQuality != 3)
            {
                float dotProduct64 = dot(-direction13.yzx, direction.yzx);

                dotProduct65 = dot(direction13.yzx, direction.yzx);
                sum171 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;

                float4 shGrid3DSample8 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum171, 0.8125), 0.0);
                bool2 condition42 = sum171 < 0.0;
                bool condition43 = condition42.y || condition42.x;
                bool2 condition44 = 1.0 < sum171;

                blended33 = lerp(saturate((ratio.y - shGrid3DSample8.w) * g_shGridFade), 1.0, condition43
                    || condition44.y || condition44.x ? 1.0 : 0.0);
                shGrid3DSample9 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                    float3(sum171, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);

                if (ShGridQuality <= 1)
                {
                    dotProduct67 = dot(g_sh9[0], float4(1.0, direction.yzx));
                    dotProduct68 = dot(g_sh9[1], float4(1.0, direction.yzx));
                    dotProduct69 = dot(g_sh9[2], float4(1.0, direction.yzx));

                    if (ShGridQuality == 0)
                    {
                        dotProduct67 += sum173;
                        dotProduct68 += sum174;
                        dotProduct69 += sum175;
                    }

                    float4 blended35 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum171, 0.0625), 0.0),
                        g_sh9[0], blended33);
                    float4 blended36 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum171, 0.1875), 0.0),
                        g_sh9[1], blended33);
                    float4 blended37 = lerp(shGrid3DSample9, g_sh9[2], blended33);

                    sum176 = dot(blended35.yzw, direction.yzx) + blended35.x;
                    sum177 = dot(blended36.yzw, direction.yzx) + blended36.x;
                    sum178 = dot(blended37.yzw, direction.yzx) + blended37.x;

                    if (ShGridQuality == 0)
                    {
                        product215 = lerp(shGrid3DSample8.xyz, g_sh9[6].xyz, blended33) * sum172;
                    }
                }

                value217 = dotProduct64 * 2.0;
            }
            else
            {
                value217 = dotProduct63 * 2.0;
            }

            float value218 = abs(dotProduct65);
            float value219 = abs(dotProduct65) * abs(dotProduct65);
            float value221 = -abs(dotProduct65) * abs(dotProduct65);
            float sum169 = value221 + 1.0001;
            float product211 = sum169 * sum169;
            float product212 = -(value219 / sum169) / value220 * 1.442695;

            if (ShGridQuality == 0)
            {
                sum176 += product215.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum171, 0.4375),
                    0.0), g_sh9[3], blended33), product213);
            }
            else if (ShGridQuality == 2)
            {
                sum176 = dot(g_sh9[0].yzw, direction.yzx) + g_sh9[0].x;
            }
            else if (ShGridQuality == 3)
            {
                sum176 = sum173 + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x);
            }

            if (ShGridQuality == 0)
            {
                sum177 += product215.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum171, 0.5625),
                    0.0), g_sh9[4], blended33), product213);
            }
            else if (ShGridQuality == 2)
            {
                sum177 = dot(g_sh9[1].yzw, direction.yzx) + g_sh9[1].x;
            }
            else if (ShGridQuality == 3)
            {
                sum177 = sum174 + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x);
            }

            if (ShGridQuality == 0)
            {
                sum178 += product215.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum171, 0.6875),
                    0.0), g_sh9[5], blended33), product213);
            }
            else if (ShGridQuality == 2)
            {
                sum178 = dot(g_sh9[2].yzw, direction.yzx) + g_sh9[2].x;
            }
            else if (ShGridQuality == 3)
            {
                sum178 = sum175 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x);
            }

            float value222 = max(sum176, 0.0001);
            float value223 = max(sum177, 0.0001);
            float value224 = max(sum178, 0.0001);
            float product216 = value56 * value222;
            float product217 = value56 * value223;
            float product218 = value56 * value224;
            float value225 = abs(dotProduct65) * 2.0;
            float4 pMREMSample5 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                lerp(direction, direction * -value217 - direction13, factor35), (min(value225, 1.0) * 0.5 + 0.5)
                * value226);
            float3 product230 = exp2(pMREMSample5.w * 9.0) * (pMREMSample5.xyz * pMREMSample5.xyz);
            float3 product231 = product230 * 0.125;
            float4 envBRDFLutSample3 = tex2Dlod(g_EnvBRDFLutSampler,
                float4(float2(sum167, abs(dotProduct65)), 0.0, 0.0));
            float blended39 = lerp(lerp(envBRDFLutSample3.y, envBRDFLutSample3.x, power2),
                (exp2(product212) * 4.0 / product211 + 1.0) / sum170 * envBRDFLutSample3.x, value23);
            float factor40 = saturate(envBRDFLutSample3.z - sum168);
            float factor41 = saturate(factor36 + pow(factor36 + abs(dotProduct65), exp2(product4 * 8.0 - 1.0)) - 1.0);
            float blended34;

            if (ShGridQuality == 2)
            {
                blended34 = lerp(dot(shGrid3DSample9, float4(1.0, direction.yzx)), 1.0, blended33);
                product216 *= blended34;
                product217 *= blended34;
                product218 *= blended34;
            }

            float product219 = product216 * g_sunLight.m_ambientTint.x;
            float product220 = product217 * g_sunLight.m_ambientTint.y;
            float product221 = product218 * g_sunLight.m_ambientTint.z;
            float product222 = power.x * product219;
            float product223 = power.y * product220;
            float product224 = power.z * product221;
            float value228;

            if (ShGridQuality <= 1)
            {
                blended34 = min(value222 / max(dotProduct67, 0.0001), 1.0);
                value228 = min(value223 / max(dotProduct68, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value228 = blended34;
            }

            float value229;

            if (ShGridQuality <= 1)
            {
                value229 = min(value224 / max(dotProduct69, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value229 = blended34;
            }

            float value235;

            if (ShGridQuality != 3)
            {
                value235 = blended34 * product231.x;
            }
            else
            {
                value235 = product231.x;
            }

            float value236;

            if (ShGridQuality != 3)
            {
                value236 = value228 * product231.y;
            }
            else
            {
                value236 = product231.y;
            }

            float value237;

            if (ShGridQuality != 3)
            {
                value237 = value229 * product231.z;
            }
            else
            {
                value237 = product231.z;
            }

            if (g_enableSSR)
            {
                float value238 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                float4 sSRMapSample3 = tex2Dlod(g_SSRtextureSmlSampler,
                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value238 * g_SSRparams.y));
                float factor38 = saturate(sSRMapSample3.w / (sSRMapSample3.w + 0.033333335));
                float product232 = factor38 * factor38;
                float factor39 = saturate(product232 * product232 * 1.13 - value238 * min(value219, 1.0));
                float value239;
                float3 product233;

                if (ShGridQuality == 3)
                {
                    product233 = -product230 * 0.125;
                }
                else
                {
                    value239 = -product231.x * blended34;
                }

                float value240;

                if (ShGridQuality == 3)
                {
                    value239 = product233.x;
                }
                else
                {
                    value240 = -product231.y * value228;
                }

                float value241;

                if (ShGridQuality == 3)
                {
                    value240 = product233.y;
                }
                else
                {
                    value241 = -product231.z * value229;
                }

                if (ShGridQuality == 3)
                {
                    value241 = product233.z;
                }

                value235 += factor39 * (value239 + sSRMapSample3.x);
                value236 += factor39 * (value240 + sSRMapSample3.y);
                value237 += factor39 * (value241 + sSRMapSample3.z);
            }

            float product234 = blended39 * (blended32.x * (factor41 * (value235 - product219 * power.x) + product222));
            float product235 = blended39 * (blended32.y * (factor41 * (value236 - product220 * power.y) + product223));
            float product236 = blended39 * (blended32.z * (factor41 * (value237 - product221 * power.z) + product224));
            float value230;

            if (SeparateSpecular)
            {
                value230 = condition10 ? 0.0 : 1.0;
                product234 *= value230;
                product235 *= value230;
                product236 *= value230;
            }

            float sum181 = product222 * factor40 + product234;
            float sum182 = product223 * factor40 + product235;
            float sum183 = product224 * factor40 + product236;

            if (!EnableShadows)
            {
                if (0.0 < value29)
                {
                    bool condition46 = g_lightingQuality >= 2;
                    float sum184 = sum167 * sum167 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                    float value242 = max(sum184, 0.01597927);
                    float product237 = value242 * value242;
                    float product238 = product237 * product237;
                    float sum185 = (factor34 * product238 - factor34) * factor34 + 1.0;
                    float ratio21 = product238 / (sum185 * sum185 * 3.1415925);
                    float product239 = sum184 * sum184;
                    float product240 = product239 * 0.5;
                    float sum186 = 1.0 - product239 * 0.5;
                    float value243 = condition46 ? 0.25 / max(value218, factor33) : 0.25
                        / ((value218 * sum186 + product240) * (factor33 * sum186 + product240) + 1.1755e-38);
                    float value244 = max(1.0 - sum184 * sum184, 0.001);
                    float sum187 = 1.0001 - factor34 * factor34;
                    float product241 = sum187 * sum187;
                    float product242 = -(factor34 * factor34 / sum187) / value244 * 1.442695;
                    float blended40 = lerp(ratio21, (exp2(product242) * 4.0 / product241 + 1.0)
                        / (value244 * 4.0 + 1.0), value23);
                    float3 blended41 = lerp(lerp(power2, power, power2), 1.0,
                        exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316)));
                    float ratio22 = 1.0 / ((value218 + factor33 - factor33 * value218) * 4.0);
                    float sum188 = sum184 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                    float sum189 = factor33 * -5.55473 - 6.98316;
                    float product243 = value218 * (value218 * -5.55473 - 6.98316);
                    float product244 = (sum188 * exp2(factor33 * sum189) + 1.0) * (sum188 * exp2(product243) + 1.0)
                        * 0.3183099;
                    float3 product245 = factor33
                        * (lerp(value243, ratio22, value23) * blended40 * min(power2 * 50.0, 1.0) * blended41);

                    if (SeparateSpecular)
                    {
                        product245 *= value230;
                    }

                    float3 product246 = product209
                        * (power * max(factor33 * ((condition46 ? 0.3183099 : product244) * (1.0 - power2)), 0.0)
                        + product245) * value29;

                    sum181 += product246.x;
                    sum182 += product246.y;
                    sum183 += product246.z;
                }
            }
            else if (0.0 < value216)
            {
                bool condition47 = g_lightingQuality >= 2;
                float sum190 = sum167 * sum167 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                float value245 = max(sum190, 0.01597927);
                float product247 = value245 * value245;
                float product248 = product247 * product247;
                float sum191 = (factor34 * product248 - factor34) * factor34 + 1.0;
                float ratio23 = product248 / (sum191 * sum191 * 3.1415925);
                float product249 = sum190 * sum190;
                float product250 = product249 * 0.5;
                float sum192 = 1.0 - product249 * 0.5;
                float value246 = condition47 ? 0.25 / max(value218, factor33) : 0.25
                    / ((value218 * sum192 + product250) * (factor33 * sum192 + product250) + 1.1755e-38);
                float value247 = max(1.0 - sum190 * sum190, 0.001);
                float sum193 = 1.0001 - factor34 * factor34;
                float product251 = sum193 * sum193;
                float product252 = -(factor34 * factor34 / sum193) / value247 * 1.442695;
                float blended42 = lerp(ratio23, (exp2(product252) * 4.0 / product251 + 1.0) / (value247 * 4.0 + 1.0),
                    value23);
                float3 blended43 = lerp(lerp(power2, power, power2), 1.0,
                    exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316)));
                float ratio24 = 1.0 / ((value218 + factor33 - factor33 * value218) * 4.0);
                float sum194 = sum190 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                float sum195 = factor33 * -5.55473 - 6.98316;
                float product253 = value218 * (value218 * -5.55473 - 6.98316);
                float product254 = (sum194 * exp2(factor33 * sum195) + 1.0) * (sum194 * exp2(product253) + 1.0)
                    * 0.3183099;
                float3 product255 = factor33
                    * (blended42 * lerp(value246, ratio24, value23) * min(power2 * 50.0, 1.0) * blended43);

                if (SeparateSpecular)
                {
                    product255 *= value230;
                }

                float3 product256 = product209
                    * (power * max(factor33 * ((1.0 - power2) * (condition47 ? 0.3183099 : product254)), 0.0)
                    + product255) * value216;

                sum181 += product256.x;
                sum182 += product256.y;
                sum183 += product256.z;
            }

            value334 = sum181 * value234 + value233.x;
            value335 = sum182 * value234 + value233.y;
            value336 = sum183 * value234 + value233.z;
        }
        else
        {
            float sum214, sum215, sum216;

            if (sum1 != 0.0)
            {
                float4 speedTreePropertyAtlasSample3;

                if (EnableShadows)
                {
                    speedTreePropertyAtlasSample3 = tex2Dlod(g_speedTreePropertiesSampler,
                        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                    value16 = condition1 ? speedTreePropertyAtlasSample3.w : 0.0;
                }

                float sum196 = max(max(power.z, power.y), power.x) + 0.00001;
                bool condition48 = condition1 || condition4;
                float3 value248 = condition48 ? power / sum196 : 0.0;
                float value249 = condition48 ? sum196 : 0.0;
                bool condition49 = condition4 ? condition7 : condition1;
                float value250 = condition4 ? 1.0 : value16;
                float3 product257 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction15 = normalize(g_cameraPos.xyz - ratio);
                float3 direction16 = normalize(direction15 - g_sunLight.m_dir);
                float dotProduct74 = dot(direction, -g_sunLight.m_dir);
                float factor42 = saturate(dotProduct74);
                float factor43 = saturate(dot(direction, direction16));
                float dotProduct75 = dot(-g_sunLight.m_dir, direction16);
                float sum197 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                float value253 = min(power2 * power2 * 3.2, 1.0);
                float3 ratio25 = power / (power.x + 0.004);
                float3 sum198 = value253 * (ratio25 - 1.0) + 1.0;
                float value258 = max(sum197 * sum197 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                float factor44 = saturate(gBufferChannel0Y * 1.35);
                float product267 = value56 * value56;
                float value259 = condition1 ? product267 : value56;
                float factor45 = saturate(value259 * 2.0);
                float value265 = min(power2 * 50.0, 1.0);
                bool condition53 = value24 == (TransmissionType == 1 ? 1 : 2);
                float3 product271 = value23 * (min(value249 * 1.5, 1.0) * value248);

                if (TransmissionType == 2)
                {
                    product271 *= value250 * (value248 - 1.0) + 1.0;
                }

                float dotProduct71, dotProduct73, dotProduct76, dotProduct77, dotProduct78;

                if (ShGridQuality == 3)
                {
                    dotProduct71 = dot(-direction15, direction);
                    dotProduct73 = dot(direction15, direction);
                    dotProduct76 = dot(g_sh9[0].wyz, direction);
                    dotProduct77 = dot(g_sh9[1].wyz, direction);
                    dotProduct78 = dot(g_sh9[2].wyz, direction);
                }

                float sum200, sum201, sum202, sum203;
                float4 product258;

                if (ShGridQuality == 0 || ShGridQuality == 3)
                {
                    product258 = direction.yzzx * direction.xyzz;
                    sum200 = direction.x * direction.x - direction.y * direction.y;

                    float3 product259 = g_sh9[6].xyz * sum200;

                    sum201 = product259.x + dot(g_sh9[3], product258);
                    sum202 = product259.y + dot(g_sh9[4], product258);
                    sum203 = product259.z + dot(g_sh9[5], product258);
                }

                float value251, blended44, dotProduct79, sum204, sum207, sum210, dotProduct80, dotProduct81, sum205,
                    sum206, sum208, sum209, sum211, sum212;
                float4 shGrid3DSample11;

                if (ShGridQuality != 3)
                {
                    float dotProduct72 = dot(-direction15.yzx, direction.yzx);

                    dotProduct73 = dot(direction15.yzx, direction.yzx);

                    float2 sum199 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                    float4 shGrid3DSample10 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum199, 0.8125), 0.0);
                    bool2 condition50 = sum199 < 0.0;
                    bool condition51 = condition50.y || condition50.x;
                    bool2 condition52 = 1.0 < sum199;

                    blended44 = lerp(saturate((ratio.y - shGrid3DSample10.w) * g_shGridFade), 1.0, condition51
                        || condition52.y || condition52.x ? 1.0 : 0.0);
                    shGrid3DSample11 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                        float3(sum199, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);

                    if (ShGridQuality <= 1)
                    {
                        dotProduct79 = dot(g_sh9[0], float4(1.0, direction.yzx));
                        dotProduct80 = dot(g_sh9[1], float4(1.0, direction.yzx));
                        dotProduct81 = dot(g_sh9[2], float4(1.0, direction.yzx));

                        if (ShGridQuality == 0)
                        {
                            dotProduct79 += sum201;
                            dotProduct80 += sum202;
                            dotProduct81 += sum203;
                        }

                        float4 blended46 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum199, 0.0625), 0.0),
                            g_sh9[0], blended44);
                        float4 blended47 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum199, 0.1875), 0.0),
                            g_sh9[1], blended44);
                        float4 blended48 = lerp(shGrid3DSample11, g_sh9[2], blended44);
                        float dotProduct85 = dot(blended46.yzw, direction.yzx);
                        float dotProduct86 = dot(blended47.yzw, direction.yzx);
                        float dotProduct87 = dot(blended48.yzw, direction.yzx);

                        sum207 = dotProduct85 + blended46.x;
                        sum208 = dotProduct86 + blended47.x;
                        sum209 = dotProduct87 + blended48.x;
                        sum210 = blended46.x - dotProduct85;
                        sum211 = blended47.x - dotProduct86;
                        sum212 = blended48.x - dotProduct87;

                        if (ShGridQuality == 0)
                        {
                            float3 product260 = lerp(shGrid3DSample10.xyz, g_sh9[6].xyz, blended44) * sum200;

                            sum204 = product260.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum199, 0.4375), 0.0), g_sh9[3], blended44), product258);
                            sum205 = product260.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum199, 0.5625), 0.0), g_sh9[4], blended44), product258);
                            sum206 = product260.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum199, 0.6875), 0.0), g_sh9[5], blended44), product258);
                        }
                    }

                    value251 = dotProduct72 * 2.0;
                }
                else
                {
                    value251 = dotProduct71 * 2.0;
                }

                float value252 = abs(dotProduct73);
                float value257 = abs(dotProduct73) * 2.0;
                float4 pMREMSample6 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                    lerp(direction, direction * -value251 - direction15, factor44), (min(value257, 1.0) * 0.5 + 0.5)
                    * value258);
                float3 product272 = exp2(pMREMSample6.w * 9.0) * (pMREMSample6.xyz * pMREMSample6.xyz);
                float3 product273 = product272 * 0.125;
                float4 envBRDFLutSample4 = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum197, abs(dotProduct73)), 0.0, 0.0));
                float blended49 = lerp(envBRDFLutSample4.y, envBRDFLutSample4.x, power2);
                float factor48 = saturate(envBRDFLutSample4.z - value253);
                float factor49 = saturate(factor45 + pow(factor45 + abs(dotProduct73), exp2(product4 * 8.0 - 1.0))
                    - 1.0);
                float dotProduct82, dotProduct83, dotProduct84, blended45;

                if (ShGridQuality == 2)
                {
                    blended45 = lerp(dot(shGrid3DSample11, float4(1.0, direction.yzx)), 1.0, blended44);
                    dotProduct82 = dot(g_sh9[0].yzw, direction.yzx);
                    dotProduct83 = dot(g_sh9[1].yzw, direction.yzx);
                    dotProduct84 = dot(g_sh9[2].yzw, direction.yzx);
                }
                else if (ShGridQuality == 0)
                {
                    sum207 += sum204;
                }

                if (ShGridQuality == 2)
                {
                    sum207 = dotProduct82 + g_sh9[0].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum207 = sum201 + (dotProduct76 + g_sh9[0].x);
                }
                else if (ShGridQuality == 0)
                {
                    sum208 += sum205;
                }

                if (ShGridQuality == 2)
                {
                    sum208 = dotProduct83 + g_sh9[1].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum208 = sum202 + (dotProduct77 + g_sh9[1].x);
                }
                else if (ShGridQuality == 0)
                {
                    sum209 += sum206;
                }

                if (ShGridQuality == 2)
                {
                    sum209 = dotProduct84 + g_sh9[2].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum209 = sum203 + (dotProduct78 + g_sh9[2].x);
                }

                float value254 = max(sum207, 0.0001);
                float value255 = max(sum208, 0.0001);
                float value256 = max(sum209, 0.0001);
                float product261 = value56 * value254;
                float product262 = value56 * value255;
                float product263 = value56 * value256;

                if (ShGridQuality == 2)
                {
                    product261 *= blended45;
                    product262 *= blended45;
                    product263 *= blended45;
                }

                float product264 = product261 * g_sunLight.m_ambientTint.x;
                float product265 = product262 * g_sunLight.m_ambientTint.y;
                float product266 = product263 * g_sunLight.m_ambientTint.z;
                float product268 = power.x * product264;
                float product269 = power.y * product265;
                float product270 = power.z * product266;

                if (ShGridQuality == 0)
                {
                    sum210 += sum204;
                }
                else if (ShGridQuality == 3)
                {
                    sum210 = sum201 + (g_sh9[0].x - dotProduct76);
                }

                if (ShGridQuality == 0)
                {
                    sum211 += sum205;
                }
                else if (ShGridQuality == 3)
                {
                    sum211 = sum202 + (g_sh9[1].x - dotProduct77);
                }

                if (ShGridQuality == 0)
                {
                    sum212 += sum206;
                }
                else if (ShGridQuality == 3)
                {
                    sum212 = sum203 + (g_sh9[2].x - dotProduct78);
                }

                float value262;

                if (ShGridQuality != 2)
                {
                    value262 = max(sum210, 0.0001);
                }
                else
                {
                    value262 = blended45 * max(g_sh9[0].x - dotProduct82, 0.0001);
                }

                float value263;

                if (ShGridQuality != 2)
                {
                    value263 = max(sum211, 0.0001);
                }
                else
                {
                    value263 = blended45 * max(g_sh9[1].x - dotProduct83, 0.0001);
                }

                float value264;

                if (ShGridQuality != 2)
                {
                    value264 = max(sum212, 0.0001);
                }
                else
                {
                    value264 = blended45 * max(g_sh9[2].x - dotProduct84, 0.0001);
                }

                float value260;

                if (ShGridQuality <= 1)
                {
                    blended45 = min(value254 / max(dotProduct79, 0.0001), 1.0);
                    value260 = min(value255 / max(dotProduct80, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value260 = blended45;
                }

                float value261;

                if (ShGridQuality <= 1)
                {
                    value261 = min(value256 / max(dotProduct81, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value261 = blended45;
                }

                float value267;

                if (ShGridQuality != 3)
                {
                    value267 = product273.x * blended45;
                }
                else
                {
                    value267 = product273.x;
                }

                float value268;

                if (ShGridQuality != 3)
                {
                    value268 = product273.y * value260;
                }
                else
                {
                    value268 = product273.y;
                }

                float value269;

                if (ShGridQuality != 3)
                {
                    value269 = product273.z * value261;
                }
                else
                {
                    value269 = product273.z;
                }

                float sum213;

                if (g_enableSSR)
                {
                    float value270 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                    float4 sSRMapSample4 = tex2Dlod(g_SSRtextureSmlSampler,
                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value270 * g_SSRparams.y));
                    float factor46 = saturate(sSRMapSample4.w / (sSRMapSample4.w + 0.033333335));
                    float product274 = factor46 * factor46;
                    float value271 = abs(dotProduct73) * abs(dotProduct73);

                    sum213 = product274 * product274 * 1.13 - value270 * min(value271, 1.0);

                    float factor47 = saturate(sum213);
                    float value272;
                    float3 product275;

                    if (ShGridQuality == 3)
                    {
                        product275 = -product272 * 0.125;
                    }
                    else
                    {
                        value272 = -product273.x * blended45;
                    }

                    float value273;

                    if (ShGridQuality == 3)
                    {
                        value272 = product275.x;
                    }
                    else
                    {
                        value273 = -product273.y * value260;
                    }

                    float value274;

                    if (ShGridQuality == 3)
                    {
                        value273 = product275.y;
                    }
                    else
                    {
                        value274 = -product273.z * value261;
                    }

                    if (ShGridQuality == 3)
                    {
                        value274 = product275.z;
                    }

                    value267 += factor47 * (value272 + sSRMapSample4.x);
                    value268 += factor47 * (value273 + sSRMapSample4.y);
                    value269 += factor47 * (value274 + sSRMapSample4.z);
                }
                else
                {
                    sum213 = 0.0;
                }

                float blended50 = lerp(blended49, min(blended49, 0.045), (1.0 - sum213) * (condition49 ? 1.0 : 0.0));
                float product276 = blended50 * (sum198.x * (factor49 * (value267 - product264 * power.x) + product268))
                    * value265;
                float product277 = blended50 * (sum198.y * (factor49 * (value268 - product265 * power.y) + product269))
                    * value265;
                float product278 = blended50 * (sum198.z * (factor49 * (value269 - product266 * power.z) + product270))
                    * value265;
                float value266;

                if (SeparateSpecular)
                {
                    value266 = condition10 ? 0.0 : 1.0;
                    product276 *= value266;
                }

                sum214 = product276 + (product268 * factor48
                    + (condition49 ? (condition53 ? product267 * (value262 * product271.x) : 0.0) : 0.0));

                if (SeparateSpecular)
                {
                    product277 *= value266;
                }

                sum215 = product277 + (product269 * factor48
                    + (condition49 ? (condition53 ? product267 * (value263 * product271.y) : 0.0) : 0.0));

                if (SeparateSpecular)
                {
                    product278 *= value266;
                }

                sum216 = product278 + (product270 * factor48
                    + (condition49 ? (condition53 ? product267 * (value264 * product271.z) : 0.0) : 0.0));

                if (!EnableShadows)
                {
                    if (0.0 < value29)
                    {
                        bool condition54 = g_lightingQuality >= 2;
                        float sum217 = sum197 * sum197 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                        float3 value275 = condition54 ? ratio25 * power2 + (1.0 - power2) : sum198;
                        float value276 = condition54 ? power2 : value253;
                        float value277 = max(sum217, 0.01597927);
                        float product279 = value277 * value277;
                        float product280 = product279 * product279;
                        float sum218 = (factor43 * product280 - factor43) * factor43 + 1.0;
                        float ratio26 = product280 / (sum218 * sum218 * 3.1415925);
                        float product281 = sum217 * sum217;
                        float product282 = product281 * 0.5;
                        float sum219 = 1.0 - product281 * 0.5;
                        float value278 = condition54 ? 0.25 / max(value252, factor42) : 0.25
                            / ((value252 * sum219 + product282) * (factor42 * sum219 + product282) + 1.1755e-38);
                        float value279 = exp2(dotProduct75 * (dotProduct75 * -5.55473 - 6.98316));
                        float3 product283 = value275 * lerp(power2, 1.0, value279);
                        float3 product284 = value275 * power2;
                        float sum220 = sum217 * (dotProduct75 * dotProduct75) * 2.5 - 1.0;
                        float sum221 = value252 * -5.55473 - 6.98316;
                        float sum222 = factor42 * -5.55473 - 6.98316;
                        float product285 = (sum220 * exp2(factor42 * sum222) + 1.0)
                            * (sum220 * exp2(value252 * sum221) + 1.0);
                        float value285;
                        float2 value286;

                        if (condition49)
                        {
                            float factor50 = saturate(dot(direction15, g_sunLight.m_dir));
                            float3 product286 = (value250
                                * (value248 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0)
                                - 1.0) + 1.0) * value248;
                            float3 product287 = value23 * product286;
                            float product289, sum224, value280;
                            float3 product293;

                            if (TransmissionType == 2)
                            {
                                float sum223 = (1.0 - value23) * 0.2 + 0.8;
                                float product288 = sum223 * sum223;

                                product289 = product288 * product288;
                                sum224 = (factor50 * product289 - factor50) * factor50 + 1.0;

                                float sum225 = dotProduct74 * 0.5 + 0.5;
                                float3 sum226 = 1.0 - product286 * value23;
                                float3 product291 = sum226 * 4.0;

                                product293 = (factor42 * sum226 + product287)
                                    * (min(sum225 * sum225 + 0.75, 1.0) * product291 - product291 + 1.0);
                            }
                            else
                            {
                                value280 = factor50 * factor50;
                            }

                            if (TransmissionType == 2)
                            {
                                value280 = product289 / (sum224 * sum224 * 3.1415925);
                            }

                            float3 product290 = saturate(-dotProduct74) * (value280 * product287);
                            float value282;

                            if (TransmissionType == 1)
                            {
                                value282 = lerp(value23, 1.0, factor42);
                            }
                            else
                            {
                                value282 = product293.x;
                            }

                            float product295 = value249 * (value282 - factor42);
                            float value281;
                            float3 product292, product294;

                            if (TransmissionType == 1)
                            {
                                product292 = product290 * 0.47746485;
                                product294 = product286 * 0.3183099;
                                value281 = product292.x;
                            }
                            else
                            {
                                value281 = product290.x;
                            }

                            float value283;

                            if (TransmissionType == 1)
                            {
                                value283 = product294.x;
                            }
                            else
                            {
                                value283 = 0.3183099;
                            }

                            float2 value284;

                            if (TransmissionType == 1)
                            {
                                value284 = product294.yz * (product295 + product292.yz);
                            }
                            else
                            {
                                value284 = (value249 * (product293.yz - factor42) + product290.yz) * 0.3183099;
                            }

                            value285 = condition53 ? value283 * (product295 + value281) : 0.0;
                            value286 = condition53 ? value284 : 0.0;
                        }
                        else
                        {
                            value285 = 0.0;
                            value286 = 0.0;
                        }

                        float3 product296 = factor42
                            * (value265 * (ratio26 * value278)
                            * (condition54 ? product283 : (1.0 - power2 * value275) * value279 + product284));

                        if (SeparateSpecular)
                        {
                            product296 *= value266;
                        }

                        float3 sum227 = power * max(factor42
                            * ((condition54 ? 0.3183099 : product285 * 0.3183099) * (1.0 - value276)), 0.0)
                            + product296;
                        float2 product297 = product257.yz * (value286 + sum227.yz) * value29;

                        sum214 += product257.x * (value285 + sum227.x) * value29;
                        sum215 += product297.x;
                        sum216 += product297.y;
                    }
                }
                else if (0.0 < value216)
                {
                    bool condition55 = g_lightingQuality >= 2;
                    float sum228 = sum197 * sum197 + max(0.3 - abs(gBufferChannel0Y) * 1.3, 0.0);
                    float3 value287 = condition55 ? ratio25 * power2 + (1.0 - power2) : sum198;
                    float value288 = condition55 ? power2 : value253;
                    float value289 = max(sum228, 0.01597927);
                    float product298 = value289 * value289;
                    float product299 = product298 * product298;
                    float sum229 = (factor43 * product299 - factor43) * factor43 + 1.0;
                    float ratio27 = product299 / (sum229 * sum229 * 3.1415925);
                    float product300 = sum228 * sum228;
                    float product301 = product300 * 0.5;
                    float sum230 = 1.0 - product300 * 0.5;
                    float value290 = condition55 ? 0.25 / max(value252, factor42) : 0.25
                        / ((value252 * sum230 + product301) * (factor42 * sum230 + product301) + 1.1755e-38);
                    float value291 = exp2(dotProduct75 * (dotProduct75 * -5.55473 - 6.98316));
                    float3 product302 = value287 * lerp(power2, 1.0, value291);
                    float3 product303 = power2 * value287;
                    float sum231 = sum228 * (dotProduct75 * dotProduct75) * 2.5 - 1.0;
                    float sum232 = value252 * -5.55473 - 6.98316;
                    float sum233 = factor42 * -5.55473 - 6.98316;
                    float product304 = (sum231 * exp2(factor42 * sum233) + 1.0)
                        * (sum231 * exp2(value252 * sum232) + 1.0);
                    float value297;
                    float2 value298;

                    if (condition49)
                    {
                        float factor51 = saturate(dot(direction15, g_sunLight.m_dir));
                        float3 product305 = (value250
                            * (value248 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample3.xyz : 0.0)
                            - 1.0) + 1.0) * value248;
                        float3 product306 = value23 * product305;
                        float product308, sum235, value292;
                        float3 product312;

                        if (TransmissionType == 2)
                        {
                            float sum234 = (1.0 - value23) * 0.2 + 0.8;
                            float product307 = sum234 * sum234;

                            product308 = product307 * product307;
                            sum235 = (factor51 * product308 - factor51) * factor51 + 1.0;

                            float sum236 = dotProduct74 * 0.5 + 0.5;
                            float3 sum237 = 1.0 - product305 * value23;
                            float3 product310 = sum237 * 4.0;

                            product312 = (factor42 * sum237 + product306)
                                * (min(sum236 * sum236 + 0.75, 1.0) * product310 - product310 + 1.0);
                        }
                        else
                        {
                            value292 = factor51 * factor51;
                        }

                        if (TransmissionType == 2)
                        {
                            value292 = product308 / (sum235 * sum235 * 3.1415925);
                        }

                        float3 product309 = saturate(-dotProduct74) * (value292 * product306);
                        float value294;

                        if (TransmissionType == 1)
                        {
                            value294 = lerp(value23, 1.0, factor42);
                        }
                        else
                        {
                            value294 = product312.x;
                        }

                        float product314 = value249 * (value294 - factor42);
                        float value293;
                        float3 product311, product313;

                        if (TransmissionType == 1)
                        {
                            product311 = product309 * 0.47746485;
                            product313 = product305 * 0.3183099;
                            value293 = product311.x;
                        }
                        else
                        {
                            value293 = product309.x;
                        }

                        float value295;

                        if (TransmissionType == 1)
                        {
                            value295 = product313.x;
                        }
                        else
                        {
                            value295 = 0.3183099;
                        }

                        float2 value296;

                        if (TransmissionType == 1)
                        {
                            value296 = product313.yz * (product314 + product311.yz);
                        }
                        else
                        {
                            value296 = (value249 * (product312.yz - factor42) + product309.yz) * 0.3183099;
                        }

                        value297 = condition53 ? value295 * (product314 + value293) : 0.0;
                        value298 = condition53 ? value296 : 0.0;
                    }
                    else
                    {
                        value297 = 0.0;
                        value298 = 0.0;
                    }

                    float3 product315 = factor42
                        * (value265 * (ratio27 * value290)
                        * (condition55 ? product302 : (1.0 - power2 * value287) * value291 + product303));

                    if (SeparateSpecular)
                    {
                        product315 *= value266;
                    }

                    float3 sum238 = power * max(factor42
                        * ((condition55 ? 0.3183099 : product304 * 0.3183099) * (1.0 - value288)), 0.0) + product315;
                    float2 product316 = product257.yz * (value298 + sum238.yz) * value216;

                    sum214 += product257.x * (value297 + sum238.x) * value216;
                    sum215 += product316.x;
                    sum216 += product316.y;
                }
            }
            else
            {
                float3 direction17 = normalize(g_cameraPos.xyz - ratio);
                float sum239 = 1.0 - gBufferChannel0Y * gBufferChannel0Y;
                float value300 = min(power2 * power2 * 3.2, 1.0);
                float3 sum240 = value300 * (power / (power.x + 0.004) - 1.0) + 1.0;
                float dotProduct90 = dot(float4(ShGridQuality != 3 ? g_sh9[0].x : g_sh9[0].w, g_sh9[0].yz,
                    ShGridQuality != 3 ? g_sh9[0].w : g_sh9[0].x), float4(value11, direction.yz, value12));
                float dotProduct91 = dot(float4(ShGridQuality != 3 ? g_sh9[1].x : g_sh9[1].w, g_sh9[1].yz,
                    ShGridQuality != 3 ? g_sh9[1].w : g_sh9[1].x), float4(value11, direction.yz, value12));
                float dotProduct92 = dot(float4(ShGridQuality != 3 ? g_sh9[2].x : g_sh9[2].w, g_sh9[2].yz,
                    ShGridQuality != 3 ? g_sh9[2].w : g_sh9[2].x), float4(value11, direction.yz, value12));
                float value311 = max(sum239 * sum239 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                float factor52 = saturate(value56 * 2.0);
                float value314 = min(power2 * 50.0, 1.0);
                float sum247 = 1.0 - gBufferChannel0Y;
                float3 product327 = gBufferChannel0Sample.z
                    * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum7, 0.0), 0.0, 0.0)).xyz, g_gammaCorrection.x);
                float value320 = max(gBufferChannel0Y * (0.424 - product327.x * 0.281), 0.01597927);
                float product329 = value320 * value320;
                float product330 = product329 * product329;
                float3 product332 = product327 * g_sunLight.m_color.xyz;
                float dotProduct88, dotProduct89, dotProduct97;

                if (ShGridQuality == 3)
                {
                    dotProduct88 = dot(-direction17, direction);
                    dotProduct89 = dot(direction17, direction);
                    dotProduct97 = dot(g_sunLight.m_dir, direction);
                }

                float sum242;
                float4 product317;

                if (ShGridQuality == 0 || ShGridQuality == 3)
                {
                    product317 = direction.yzzx * direction.xyzz;
                    sum242 = direction.x * direction.x - direction.y * direction.y;

                    float3 product318 = g_sh9[6].xyz * sum242;

                    dotProduct90 += product318.x + dot(g_sh9[3], product317);
                    dotProduct91 += product318.y + dot(g_sh9[4], product317);
                    dotProduct92 += product318.z + dot(g_sh9[5], product317);
                }

                float value301 = max(dotProduct90, 0.0001);
                float value302 = max(dotProduct91, 0.0001);
                float value303 = max(dotProduct92, 0.0001);
                float blended51, product319, blended52;
                float2 sum241;
                float4 shGrid3DSample12, shGrid3DSample13;

                if (ShGridQuality != 3)
                {
                    dotProduct88 = dot(-direction17.yzx, direction.yzx);
                    dotProduct89 = dot(direction17.yzx, direction.yzx);
                    sum241 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                    shGrid3DSample12 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum241, 0.8125), 0.0);

                    bool2 condition56 = sum241 < 0.0;
                    bool condition57 = condition56.y || condition56.x;
                    bool2 condition58 = 1.0 < sum241;

                    blended51 = lerp(saturate((ratio.y - shGrid3DSample12.w) * g_shGridFade), 1.0, condition57
                        || condition58.y || condition58.x ? 1.0 : 0.0);
                    shGrid3DSample13 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                        float3(sum241, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);
                    dotProduct97 = dot(g_sunLight.m_dir.yzx, direction.yzx);

                    if (ShGridQuality == 2)
                    {
                        blended52 = lerp(dot(shGrid3DSample13, float4(1.0, direction.yzx)), 1.0, blended51);
                        product319 = blended52 * value56;
                    }
                }

                float value299 = dotProduct88 * 2.0;
                float value310 = abs(dotProduct89) * 2.0;
                float sum243 = min(value310, 1.0) * 0.5 + 0.5;
                float value315 = -dotProduct88 * dotProduct88;
                float sum244 = 1.0 - (value315 + 1.0) * 0.56532305;
                float3 value316 = sum244 >= 0.0 ? direction17 * -0.7518797 - direction
                    * (dotProduct88 * 0.7518797 + sqrt(sum244)) : 0.0;
                float value317;

                if (ShGridQuality != 3)
                {
                    value317 = dot(value316.yzx, -direction.yzx);
                }
                else
                {
                    value317 = dot(value316, -direction);
                }

                float3 sum245 = ratio - direction - (value316 * 2.0 * value317 + ratio);
                float3 direction18 = normalize(gBufferChannel2Sample.w * 0.8
                    * (direction - sum245 * rsqrt(dot(sum245, sum245))) + normalize(sum245));
                float dotProduct96 = dot(value316, direction18);
                float sum246 = 1.0 - (1.0 - dotProduct96 * dotProduct96) * 1.7689002;
                float3 value318 = sum246 >= 0.0 ? value316 * 1.33 - direction18 * (dotProduct96 * 1.33 + sqrt(sum246))
                    : 0.0;
                float4 pMREMSample7 = g_PMREM.SampleLevel(g_PMREMSml_shared, value318, sum243
                    * max(sum247 * sum247 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
                float3 product328 = exp2(pMREMSample7.w * 9.0) * (pMREMSample7.xyz * pMREMSample7.xyz) * product327
                    * 0.125;
                float value319 = -dotProduct97 * dotProduct97;
                float sum248 = 1.0 - (value319 + 1.0) * 0.56532305;
                float sum249 = dotProduct97 * 0.7518797 + sqrt(sum248);
                float dotProduct98 = dot(-direction,
                    normalize(value318 + (sum248 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction * sum249 : 0.0)));
                float sum250 = (dotProduct98 * product330 - dotProduct98) * dotProduct98 + 1.0;
                float product331 = sum250 * sum250;
                float3 value321 = max(dotProduct97 * (product330 / (product331 * 3.1415925)) * g_HDRParams.y
                    * 0.063661985 * product332, 0.0);
                float4 pMREMSample8 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                    lerp(direction, direction * -value299 - direction17, saturate(gBufferChannel0Y * 1.35)), sum243
                    * value311);
                float3 product333 = exp2(pMREMSample8.w * 9.0) * (pMREMSample8.xyz * pMREMSample8.xyz);
                float3 product334 = product333 * 0.125;
                float4 envBRDFLutSample5 = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum239, abs(dotProduct89)), 0.0, 0.0));
                float blended56 = lerp(envBRDFLutSample5.y, envBRDFLutSample5.x, power2);
                float factor55 = saturate(envBRDFLutSample5.z - value300);
                float factor56 = saturate(factor52 + pow(factor52 + abs(dotProduct89), exp2(product4 * 8.0 - 1.0))
                    - 1.0);
                float value304, value305, value306;

                if (ShGridQuality <= 1)
                {
                    float dotProduct93 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum241, 0.0625),
                        0.0), g_sh9[0], blended51), float4(1.0, direction.yzx));
                    float dotProduct94 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum241, 0.1875),
                        0.0), g_sh9[1], blended51), float4(1.0, direction.yzx));
                    float dotProduct95 = dot(lerp(shGrid3DSample13, g_sh9[2], blended51), float4(1.0, direction.yzx));

                    if (ShGridQuality == 0)
                    {
                        float3 product320 = lerp(shGrid3DSample12.xyz, g_sh9[6].xyz, blended51) * sum242;

                        dotProduct93 += product320.x
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum241, 0.4375), 0.0), g_sh9[3],
                            blended51), product317);
                        dotProduct94 += product320.y
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum241, 0.5625), 0.0), g_sh9[4],
                            blended51), product317);
                        dotProduct95 += product320.z
                            + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum241, 0.6875), 0.0), g_sh9[5],
                            blended51), product317);
                    }

                    value304 = max(dotProduct93, 0.0001);
                    value305 = max(dotProduct94, 0.0001);
                    value306 = max(dotProduct95, 0.0001);
                }
                else if (ShGridQuality == 3)
                {
                    value304 = value301;
                    value305 = value302;
                    value306 = value303;
                }

                float value307;

                if (ShGridQuality != 2)
                {
                    value307 = value56 * value304;
                }
                else
                {
                    value307 = product319 * value301;
                }

                float value308;

                if (ShGridQuality != 2)
                {
                    value308 = value56 * value305;
                }
                else
                {
                    value308 = product319 * value302;
                }

                float value309;

                if (ShGridQuality != 2)
                {
                    value309 = value56 * value306;
                }
                else
                {
                    value309 = product319 * value303;
                }

                float product321 = value307 * g_sunLight.m_ambientTint.x;
                float product322 = value308 * g_sunLight.m_ambientTint.y;
                float product323 = value309 * g_sunLight.m_ambientTint.z;
                float product324 = power.x * product321;
                float product325 = power.y * product322;
                float product326 = power.z * product323;
                float blended53 = lerp(product328.x, product321 * power.x, gBufferChannel2Sample.w);
                float blended54 = lerp(product328.y, product322 * power.y, gBufferChannel2Sample.w);
                float blended55 = lerp(product328.z, product323 * power.z, gBufferChannel2Sample.w);
                float value312;

                if (ShGridQuality <= 1)
                {
                    blended52 = min(value304 / value301, 1.0);
                    value312 = min(value305 / value302, 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value312 = blended52;
                }

                float value313;

                if (ShGridQuality <= 1)
                {
                    value313 = min(value306 / value303, 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value313 = blended52;
                }

                float value322;

                if (ShGridQuality != 3)
                {
                    value322 = blended52 * product334.x;
                }
                else
                {
                    value322 = product334.x;
                }

                float value323;

                if (ShGridQuality != 3)
                {
                    value323 = value312 * product334.y;
                }
                else
                {
                    value323 = product334.y;
                }

                float value324;

                if (ShGridQuality != 3)
                {
                    value324 = value313 * product334.z;
                }
                else
                {
                    value324 = product334.z;
                }

                if (g_enableSSR)
                {
                    float value325 = min(pow(1.0 - gBufferChannel0Y, 2.27) * 7.6625, 1.0);
                    float4 sSRMapSample5 = tex2Dlod(g_SSRtextureSmlSampler,
                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value325 * g_SSRparams.y));
                    float factor53 = saturate(sSRMapSample5.w / (sSRMapSample5.w + 0.033333335));
                    float product335 = factor53 * factor53;
                    float value326 = abs(dotProduct89) * abs(dotProduct89);
                    float factor54 = saturate(product335 * product335 * 1.13 - value325 * min(value326, 1.0));
                    float value327;
                    float3 product336;

                    if (ShGridQuality == 3)
                    {
                        product336 = -product333 * 0.125;
                    }
                    else
                    {
                        value327 = -product334.x * blended52;
                    }

                    float value328;

                    if (ShGridQuality == 3)
                    {
                        value327 = product336.x;
                    }
                    else
                    {
                        value328 = -product334.y * value312;
                    }

                    float value329;

                    if (ShGridQuality == 3)
                    {
                        value328 = product336.y;
                    }
                    else
                    {
                        value329 = -product334.z * value313;
                    }

                    if (ShGridQuality == 3)
                    {
                        value329 = product336.z;
                    }

                    value322 += factor54 * (value327 + sSRMapSample5.x);
                    value323 += factor54 * (value328 + sSRMapSample5.y);
                    value324 += factor54 * (value329 + sSRMapSample5.z);
                }

                sum214 = value321.x + (blended53 * factor55 + value314
                    * (blended56 * (sum240.x * (factor56 * (value322 - product321 * power.x) + product324))));
                sum215 = value321.y + (blended54 * factor55 + value314
                    * (blended56 * (sum240.y * (factor56 * (value323 - product322 * power.y) + product325))));
                sum216 = value321.z + (blended55 * factor55 + value314
                    * (blended56 * (sum240.z * (factor56 * (value324 - product323 * power.z) + product326))));
            }

            float3 product337 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
                0.0).xyz * 5.0, g_gammaCorrection.x) * g_envLumMultipliers.w;
            float4 factor57 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value330 = max(factor57.yw, factor57.xz);
            float value331 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value330.y, value330.x) : 0.0;
            float3 sum251 = ratio - g_cameraPos.xyz;
            float dotProduct99 = dot(sum251, sum251);
            float product338 = (0.001 < abs(sum251.y) ? sum251.y : 0.001)
                * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio28 = (1.0 - exp2(-product338)) * g_fogParamsView.x / product338;
            float product339 = dotProduct99 * rsqrt(dotProduct99);
            float3 product340 = pow(saturate(dot(normalize(sum251), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product341 = max(product339 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio28;
            float blended57 = lerp(1.0
                - min(exp2(-(max(product339 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio28)), 1.0),
                1.0, value331);
            float3 product342 = (g_fogParams.m_colorEdgeFog.xyz * blended57
                + lerp(1.0 - min(exp2(-product341), 1.0), 1.0, value331) * product340)
                * g_fogParams.m_scatterStartEnabled.y;
            float sum252 = 1.0 - blended57 * g_fogParams.m_scatterStartEnabled.y;
            bool condition59 = 0.0 != g_localFogForwardEnable.x;
            float3 value332 = condition59 ? product342 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
                : product342;
            float value333 = condition59 ? sum252 * g_localFogForwardParams.w : sum252;

            value334 = (product337.x + sum214) * value333 + value332.x;
            value335 = (product337.y + sum215) * value333 + value332.y;
            value336 = (product337.z + sum216) * value333 + value332.z;
        }
    }
    else
    {
        float value34, product57, sum254, sum253, product58, product59, sum255;

        if (SimplifiedDeferred)
        {
            float dotProduct1, dotProduct4, dotProduct5, dotProduct6, sum14, sum15, sum16;
            float3 value33;

            if (ShGridQuality == 3)
            {
                dotProduct1 = dot(-direction3, direction);
                dotProduct3 = dot(direction3, direction);
                dotProduct4 = dot(g_sh9[0].wyz, direction);
                dotProduct5 = dot(g_sh9[1].wyz, direction);
                dotProduct6 = dot(g_sh9[2].wyz, direction);

                float4 product6 = direction.yzzx * direction.xyzz;
                float3 product7 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

                sum14 = product7.x + dot(g_sh9[3], product6);
                sum15 = product7.y + dot(g_sh9[4], product6);
                sum16 = product7.z + dot(g_sh9[5], product6);
            }
            else
            {
                value33 = direction1 * -(dotProduct2 * 2.0);
            }

            if (ShGridQuality == 3)
            {
                value33 = direction.yzx * -(dotProduct1 * 2.0);
            }

            float3 sum11 = value33 - direction3.yzx;

            value34 = abs(dotProduct3);

            float value39 = abs(dotProduct3) * 2.0;
            float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, factor2 * (sum11.zxy - sum * value)
                + direction1.zxy, (min(value39, 1.0) * 0.5 + 0.5) * value40);
            float3 product14 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
            float4 envBRDFLutSample6 = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum12, abs(dotProduct3)), 0.0, 0.0));
            float blended58 = lerp(envBRDFLutSample6.y, envBRDFLutSample6.x, power1);
            float blended59 = lerp(blended58, min(blended58, 0.045), condition9 ? 1.0 : 0.0);
            float factor58 = saturate(envBRDFLutSample6.z - value35);
            float factor59 = saturate(value42 + pow(value42 + abs(dotProduct3), exp2(product2 * 8.0 - 1.0)) - 1.0);

            if (ShGridQuality == 0)
            {
                dotProduct7 += product9.x + dot(g_sh9[3], product8);
                dotProduct8 += product9.y + dot(g_sh9[4], product8);
                dotProduct9 += product9.z + dot(g_sh9[5], product8);
                sum25 += sum19;
            }
            else if (ShGridQuality == 3)
            {
                sum25 = sum14 + (g_sh9[0].x - dotProduct4);
            }

            if (ShGridQuality == 0)
            {
                sum26 += sum20;
            }
            else if (ShGridQuality == 3)
            {
                sum26 = sum15 + (g_sh9[1].x - dotProduct5);
            }

            float dotProduct10, dotProduct11, dotProduct12, blended1;

            if (ShGridQuality == 0)
            {
                sum27 += sum21;
            }
            else if (ShGridQuality == 3)
            {
                sum27 = sum16 + (g_sh9[2].x - dotProduct6);
            }
            else if (ShGridQuality == 2)
            {
                blended1 = lerp(dot(shGrid3DSample1, float4(1.0, direction1)), 1.0, blended);
                dotProduct10 = dot(g_sh9[0].yzw, direction1);
                dotProduct11 = dot(g_sh9[1].yzw, direction1);
                dotProduct12 = dot(g_sh9[2].yzw, direction1);
            }

            if (ShGridQuality == 0)
            {
                sum22 += sum19;
            }
            else if (ShGridQuality == 2)
            {
                sum22 = dotProduct10 + g_sh9[0].x;
            }
            else if (ShGridQuality == 3)
            {
                sum22 = sum14 + (dotProduct4 + g_sh9[0].x);
            }

            if (ShGridQuality == 0)
            {
                sum23 += sum20;
            }
            else if (ShGridQuality == 2)
            {
                sum23 = dotProduct11 + g_sh9[1].x;
            }
            else if (ShGridQuality == 3)
            {
                sum23 = sum15 + (dotProduct5 + g_sh9[1].x);
            }

            if (ShGridQuality == 0)
            {
                sum24 += sum21;
            }
            else if (ShGridQuality == 2)
            {
                sum24 = dotProduct12 + g_sh9[2].x;
            }
            else if (ShGridQuality == 3)
            {
                sum24 = sum16 + (dotProduct6 + g_sh9[2].x);
            }

            float value36 = max(sum22, 0.0001);
            float value37 = max(sum23, 0.0001);
            float value38 = max(sum24, 0.0001);
            float product11 = sum10 * value36;
            float product12 = sum10 * value37;
            float product13 = sum10 * value38;

            if (ShGridQuality == 2)
            {
                product11 *= blended1;
                product12 *= blended1;
                product13 *= blended1;
            }

            float product16 = power.x * (product11 * g_sunLight.m_ambientTint.x);
            float product17 = power.y * (product12 * g_sunLight.m_ambientTint.y);
            float product18 = power.z * (product13 * g_sunLight.m_ambientTint.z);
            float value49;

            if (ShGridQuality != 2)
            {
                value49 = max(sum25, 0.0001);
            }
            else
            {
                value49 = blended1 * max(g_sh9[0].x - dotProduct10, 0.0001);
            }

            float value50;

            if (ShGridQuality != 2)
            {
                value50 = max(sum26, 0.0001);
            }
            else
            {
                value50 = blended1 * max(g_sh9[1].x - dotProduct11, 0.0001);
            }

            float value51;

            if (ShGridQuality != 2)
            {
                value51 = max(sum27, 0.0001);
            }
            else
            {
                value51 = blended1 * max(g_sh9[2].x - dotProduct12, 0.0001);
            }

            float value43;

            if (ShGridQuality <= 1)
            {
                blended1 = min(value36 / max(dotProduct7, 0.0001), 1.0);
                value43 = min(value37 / max(dotProduct8, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value43 = blended1;
            }

            float value44;

            if (ShGridQuality <= 1)
            {
                value44 = min(value38 / max(dotProduct9, 0.0001), 1.0);
            }
            else if (ShGridQuality == 2)
            {
                value44 = blended1;
            }

            float value45;

            if (ShGridQuality != 3)
            {
                value45 = product14.x * blended1;
            }
            else
            {
                value45 = product14.x;
            }

            float value46;

            if (ShGridQuality != 3)
            {
                value46 = product14.y * value43;
            }
            else
            {
                value46 = product14.y;
            }

            float value47;

            if (ShGridQuality != 3)
            {
                value47 = product14.z * value44;
            }
            else
            {
                value47 = product14.z;
            }

            float product343 = sum13.x * lerp(product16, value45 * 0.125, factor59);
            float product344 = sum13.y * lerp(product17, value46 * 0.125, factor59);
            float product345 = sum13.z * lerp(product18, value47 * 0.125, factor59);

            sum253 = blended59 * product343 * value48
                + (product16 * factor58 + (condition9 ? (condition14 ? product15 * (product19.x * value49) : 0.0)
                : 0.0));
            sum254 = blended59 * product344 * value48
                + (product17 * factor58 + (condition9 ? (condition14 ? product15 * (product19.y * value50) : 0.0)
                : 0.0));
            sum255 = blended59 * product345 * value48
                + (product18 * factor58 + (condition9 ? (condition14 ? product15 * (product19.z * value51) : 0.0)
                : 0.0));

            if (CloudsShadowMode == 0 && !EnableShadows)
            {
                if (0.0 < value32)
                {
                    float3 product346 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction19 = normalize(direction3 - g_sunLight.m_dir);
                    float dotProduct100 = dot(direction1.zxy, -g_sunLight.m_dir);
                    float factor60 = saturate(dotProduct100);
                    float factor61 = saturate(dot(direction1.zxy, direction19));
                    float dotProduct101 = dot(-g_sunLight.m_dir, direction19);
                    bool condition60 = g_lightingQuality >= 2;
                    float sum256 = sum12 * sum12 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                    float3 value337 = condition60 ? ratio1 * power1 + (1.0 - power1) : sum13;
                    float value338 = condition60 ? power1 : value35;
                    float value339 = max(sum256, 0.01597927);
                    float product347 = value339 * value339;
                    float product348 = product347 * product347;
                    float sum257 = (factor61 * product348 - factor61) * factor61 + 1.0;
                    float ratio29 = product348 / (sum257 * sum257 * 3.1415925);
                    float product349 = sum256 * sum256;
                    float product350 = product349 * 0.5;
                    float sum258 = 1.0 - product349 * 0.5;
                    float value340 = condition60 ? 0.25 / max(value34, factor60) : 0.25
                        / ((value34 * sum258 + product350) * (factor60 * sum258 + product350) + 1.1755e-38);
                    float value341 = exp2(dotProduct101 * (dotProduct101 * -5.55473 - 6.98316));
                    float3 value342 = condition60 ? value337 * lerp(power1, 1.0, value341) : (1.0 - power1 * value337)
                        * value341 + value337 * power1;
                    float sum259 = sum256 * (dotProduct101 * dotProduct101) * 2.5 - 1.0;
                    float value343 = exp2(value34 * (value34 * -5.55473 - 6.98316));
                    float value344 = exp2(factor60 * (factor60 * -5.55473 - 6.98316));
                    float product351 = (condition60 ? 0.3183099 : (sum259 * value344 + 1.0) * (sum259 * value343 + 1.0)
                        * 0.3183099) * (1.0 - value338);
                    float value350;
                    float2 value351;

                    if (condition9)
                    {
                        float factor62 = saturate(dot(direction3, g_sunLight.m_dir));
                        float3 product352 = (value22
                            * (value19 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0)
                            - 1.0) + 1.0) * value19;
                        float3 product353 = product5 * product352;
                        float sum262 = 1.0 - value23 * g_simplifiedDeferredParams.transmissionMult;
                        float product356, sum264, value345;
                        float3 product359;

                        if (TransmissionType == 2)
                        {
                            float sum260 = dotProduct100 * 0.5 + 0.5;
                            float3 sum261 = 1.0 - product352 * product5;
                            float3 product354 = sum261 * 4.0;
                            float sum263 = sum262 * 0.2 + 0.8;
                            float product355 = sum263 * sum263;

                            product356 = product355 * product355;
                            sum264 = (factor62 * product356 - factor62) * factor62 + 1.0;
                            product359 = (factor60 * sum261 + product353)
                                * (min(sum260 * sum260 + 0.75, 1.0) * product354 - product354 + 1.0);
                        }
                        else
                        {
                            value345 = factor62 * factor62;
                        }

                        if (TransmissionType == 2)
                        {
                            value345 = product356 / (sum264 * sum264 * 3.1415925);
                        }

                        float3 product357 = saturate(-dotProduct100) * (value345 * product353);
                        float value347;

                        if (TransmissionType == 1)
                        {
                            value347 = factor60 * sum262 + product5;
                        }
                        else
                        {
                            value347 = product359.x;
                        }

                        float product361 = value20 * (value347 - factor60);
                        float value346;
                        float3 product358, product360;

                        if (TransmissionType == 1)
                        {
                            product358 = product357 * 0.47746485;
                            product360 = product352 * 0.3183099;
                            value346 = product358.x;
                        }
                        else
                        {
                            value346 = product357.x;
                        }

                        float value348;

                        if (TransmissionType == 1)
                        {
                            value348 = product360.x;
                        }
                        else
                        {
                            value348 = 0.3183099;
                        }

                        float2 value349;

                        if (TransmissionType == 1)
                        {
                            value349 = (product361 + product358.yz) * product360.yz;
                        }
                        else
                        {
                            value349 = (value20 * (product359.yz - factor60) + product357.yz) * 0.3183099;
                        }

                        value350 = condition14 ? (product361 + value346) * value348 : 0.0;
                        value351 = condition14 ? value349 : 0.0;
                    }
                    else
                    {
                        value350 = 0.0;
                        value351 = 0.0;
                    }

                    float3 sum265 = power * max(factor60 * product351, 0.0) + factor60
                        * (value48 * (ratio29 * value340) * value342);
                    float2 product362 = product346.yz * (value351 + sum265.yz) * value32;

                    sum253 += product346.x * (value350 + sum265.x) * value32;
                    sum254 += product362.x;
                    sum255 += product362.y;
                }
            }
        }
        else if (condition10)
        {
            float power3 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
            float sum32 = 1.0 - gBufferChannel1Sample.w;
            float3 product27 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction4 = normalize(g_cameraPos.xyz - ratio);
            float value57;

            if (ShGridQuality != 3)
            {
                value57 = dot(direction4.yzx, direction.yzx);
            }
            else
            {
                value57 = dot(direction4, direction);
            }

            float3 sum33 = direction4 - direction * value57;
            float dotProduct17 = dot(sum33, sum33);
            float3 direction5 = normalize(sum33);
            float value58 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);
            float dotProduct18 = dot(direction, direction5);
            float sum34 = 1.5707963 - abs(dotProduct18) * 0.156583;
            float sum35 = 1.0 - abs(dotProduct18);
            float value59 = sqrt(sum35);
            float product28 = value59 * sum34;
            float3 sum36 = direction5 - dotProduct18 * direction;
            float2 sum37 = rsqrt(dot(sum36, sum36) * dotProduct17 + 0.0001) * dot(sum36, sum33) * float2(0.5, 17.0)
                + float2(0.5, -16.78);
            float value60 = sqrt(saturate(sum37.x));
            float product29 = value58 * value58;
            float sum38 = value58 * value58 + 0.2;
            float sum39 = product29 * 2.0;
            float sum40 = product29 * 2.0 + 0.2;
            float2 sum41 = value57 + dotProduct18 + float2(0.07, -0.14);
            float2 product30 = sum41 * sum41 * -0.5;
            float product31 = product30.x / (sum38 * sum38) * 1.442695;
            float product32 = sum38 * 2.5066283;
            float sum42 = 1.0 - sqrt(saturate(dot(direction4, direction5) * 0.5 + 0.5));
            float product33 = sum42 * sum42;
            float product34 = value60 * (exp2(product31) / product32)
                * (sum42 * (product33 * product33) * 0.9534794 + 0.04652057);
            float ratio3 = exp2(product30.y / (sum40 * sum40) * 1.442695) / (sum40 * 2.5066283);
            float value61 = exp2(sum37.y * 1.442695);
            float dotProduct19 = dot(direction5, direction5);
            float3 value62 = sqrt(power);
            float3 product35 = power3 * (lerp(min((dotProduct19 + 1.0) * 0.25, 1.0), sum35, 0.33) * 0.3183099)
                * value62;
            float dotProduct20 = dot(g_sh9[0].wyz, direction5);
            float dotProduct21 = dot(g_sh9[1].wyz, direction5);
            float dotProduct22 = dot(g_sh9[2].wyz, direction5);
            float4 product36 = direction5.yzzx * direction5.xyzz;
            float3 product37 = g_sh9[6].xyz * (direction5.x * direction5.x - direction5.y * direction5.y);
            float sum49 = 1.5707963 - abs(value57) * 0.156583;
            float value66 = sqrt(1.0 - abs(value57));
            float sum50 = 1.5707963 - (value57 >= 0.0 ? sum49 * value66 : 3.1415925 - sum49 * value66);
            float value67 = cos(abs(sum50
                - (1.5707963 - (dotProduct18 >= 0.0 ? product28 : 3.1415925 - sum34 * value59))) * 0.5);
            float sum51 = 1.0 - value67 * 0.25;
            float product46 = sum51 * sum51;
            float sum52 = sum51 * (product46 * product46) * 0.9534794 + 0.04652057;
            float3 value68 = exp2(product1 * (0.8 / value67));
            float sum53 = 1.0 - sum52;
            float3 product47 = sum52 * (sum53 * sum53) * (value68 * value68);
            float3 product48 = min(-(product35 * 1.25 + (product34 * 0.0875 + value61 * (ratio3 * product47) * 0.35)),
                0.0) * -3.1415925;

            product57 = product48.x * (sum32
                * max(product37.x + dot(g_sh9[3], product36) + (dotProduct20 + g_sh9[0].x), 0.0001));
            product58 = product48.y * (sum32
                * max(product37.y + dot(g_sh9[4], product36) + (dotProduct21 + g_sh9[1].x), 0.0001));
            product59 = product48.z * (sum32
                * max(product37.z + dot(g_sh9[5], product36) + (dotProduct22 + g_sh9[2].x), 0.0001));

            if (EnableShadows)
            {
                float3 factor4 = saturate(tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0)).xyz);
                float product26 = (1.0 - min(factor4.z + factor4.x, 1.0)) * (1.0 - factor4.y);

                if (0.0 < product26)
                {
                    float dotProduct24 = dot(direction, -g_sunLight.m_dir);
                    float sum60 = 1.5707963 - abs(dotProduct24) * 0.156583;
                    float sum61 = 1.0 - abs(dotProduct24);
                    float value71 = sqrt(sum61);
                    float product60 = value71 * sum60;
                    float value72 = cos(abs(sum50
                        - (1.5707963 - (dotProduct24 >= 0.0 ? product60 : 3.1415925 - sum60 * value71))) * 0.5);
                    float3 sum62 = -dotProduct24 * direction - g_sunLight.m_dir;
                    float product61 = rsqrt(dot(sum62, sum62) * dotProduct17 + 0.0001) * dot(sum62, sum33);
                    float3 sum63 = product61 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                    float value73 = sqrt(saturate(sum63.x));
                    float3 sum64 = value57 + dotProduct24 + float3(0.07, -0.035, -0.14);
                    float3 product62 = sum64 * sum64 * -0.5;
                    float product63 = product62.x / (product29 * product29) * 1.442695;
                    float4 product64 = product29 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
                    float sum65 = 1.0 - sqrt(saturate(dot(direction4, -g_sunLight.m_dir) * 0.5 + 0.5));
                    float product65 = sum65 * sum65;
                    float product66 = value73 * (exp2(product63) / product64.y)
                        * (sum65 * (product65 * product65) * 0.9534794 + 0.04652057);
                    float2 ratio8 = float2(1.19, 0.8) / value72;
                    float ratio9 = 1.0 / (value72 * 0.36 + ratio8.x);
                    float product67 = (ratio9 * (0.6 - product61 * 0.8) + 1.0) * value73;
                    float ratio10 = exp2(product62.y / (product64.x * product64.x) * 1.442695) / product64.z;
                    float sum66 = 1.0 - value72 * sqrt(1.0 - product67 * product67);
                    float product68 = sum66 * sum66;
                    float product69 = ratio9 * product67;
                    float3 product70 = product1 * (sqrt(1.0 - product69 * product69) * 0.5 / value72);
                    float2 value74 = exp2(sum63.yz * 1.442695);
                    float sum67 = 1.0 - (sum66 * (product68 * product68) * 0.9534794 + 0.04652057);
                    float3 sum68 = product66 * 0.25 + gBufferChannel0Sample.z
                        * (value74.x * (ratio10 * (exp2(product70) * (sum67 * sum67))));
                    float value75 = exp2(product62.z / (sum39 * sum39) * 1.442695);
                    float sum69 = 1.0 - value72 * 0.25;
                    float product71 = sum69 * sum69;
                    float sum70 = sum69 * (product71 * product71) * 0.9534794 + 0.04652057;
                    float3 value76 = exp2(product1 * ratio8.y);
                    float sum71 = 1.0 - sum70;
                    float3 sum72 = sum70 * (sum71 * sum71) * (value76 * value76) * (value75 / product64.w) * value74.y
                        + sum68;
                    float factor5 = saturate((dot(direction5, -g_sunLight.m_dir) + 1.0) * 0.25);
                    float3 product72 = product27
                        * -min(-(value62 * (power3 * (lerp(factor5, sum61, 0.33) * 0.3183099)) + sum72), 0.0)
                        * (sum32 * product26);

                    product59 += product72.z;
                    product57 += product72.x;
                    product58 += product72.y;
                }
            }
            else
            {
                float dotProduct23 = dot(direction, -g_sunLight.m_dir);
                float sum43 = 1.5707963 - abs(dotProduct23) * 0.156583;
                float sum44 = 1.0 - abs(dotProduct23);
                float value63 = sqrt(sum44);
                float product38 = value63 * sum43;
                float3 sum45 = -dotProduct23 * direction - g_sunLight.m_dir;
                float product39 = rsqrt(dot(sum45, sum45) * dotProduct17 + 0.0001) * dot(sum45, sum33);
                float3 sum46 = product39 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                float value64 = sqrt(saturate(sum46.x));
                float3 sum47 = value57 + dotProduct23 + float3(0.07, -0.035, -0.14);
                float3 product40 = sum47 * sum47 * -0.5;
                float product41 = product40.x / (product29 * product29) * 1.442695;
                float4 product42 = product29 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
                float sum48 = 1.0 - sqrt(saturate(dot(direction4, -g_sunLight.m_dir) * 0.5 + 0.5));
                float product43 = sum48 * sum48;
                float product44 = value64 * (exp2(product41) / product42.y)
                    * (sum48 * (product43 * product43) * 0.9534794 + 0.04652057);
                float ratio4 = exp2(product40.y / (product42.x * product42.x) * 1.442695) / product42.z;
                float2 value65 = exp2(sum46.yz * 1.442695);
                float ratio5 = exp2(product40.z / (sum39 * sum39) * 1.442695) / product42.w;
                float product45 = power3
                    * (lerp(saturate((dot(direction5, -g_sunLight.m_dir) + 1.0) * 0.25), sum44, 0.33) * 0.3183099);
                float value69 = cos(abs(sum50
                    - (1.5707963 - (dotProduct23 >= 0.0 ? product38 : 3.1415925 - sum43 * value63))) * 0.5);
                float2 ratio6 = float2(1.19, 0.8) / value69;
                float ratio7 = 1.0 / (value69 * 0.36 + ratio6.x);
                float product49 = (ratio7 * (0.6 - product39 * 0.8) + 1.0) * value64;
                float sum54 = 1.0 - value69 * sqrt(1.0 - product49 * product49);
                float product50 = sum54 * sum54;
                float product51 = ratio7 * product49;
                float3 product52 = product1 * (sqrt(1.0 - product51 * product51) * 0.5 / value69);
                float sum55 = 1.0 - (sum54 * (product50 * product50) * 0.9534794 + 0.04652057);
                float3 sum56 = product44 * 0.25 + gBufferChannel0Sample.z
                    * (value65.x * (ratio4 * (exp2(product52) * (sum55 * sum55))));
                float sum57 = 1.0 - value69 * 0.25;
                float product53 = sum57 * sum57;
                float sum58 = sum57 * (product53 * product53) * 0.9534794 + 0.04652057;
                float3 value70 = exp2(product1 * ratio6.y);
                float sum59 = 1.0 - sum58;
                float product54 = sum58 * (sum59 * sum59);
                float3 product55 = value70 * value70;
                float3 product56 = sum32
                    * (product27 * -min(-(value62 * product45 + (product54 * product55 * ratio5 * value65.y + sum56)),
                    0.0));

                product57 += product56.x;
                product58 += product56.y;
                product59 += product56.z;
            }
        }
        else
        {
            float value77, sum78;
            float2 factor7;
            float4 ssShadowMapSample1, depthBasedEffectsTextureSample;

            if (EnableShadows)
            {
                value77 = g_enableSSshadows ? 1.0 : 0.0;
                ssShadowMapSample1 = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
                depthBasedEffectsTextureSample = tex2Dlod(g_depthBasedEffectsTextureSmlSampler,
                    float4(product, 0.0, 0.0));
                factor7 = saturate(ssShadowMapSample1.xy);
                sum78 = 1.0 - factor7.y;
            }

            float gBufferChannel0Y1;

            if (g_taaEnabled && g_lightingQuality == 0 && g_writeGBufferVelocityBranch)
            {
                float3 sum73 = g_cameraPos.xyz - ratio;
                float value78 = max(1.0 - gBufferChannel0Sample.y * 200.0, 0.0);
                float value79 = value78 * value78 != 0.0 ? 1.0 : 0.0;
                float sum74 = 1.0 - min(length(sum73) * 0.01, 1.0);
                float3 sum75 = tex2Dlod(g_normalsGGXRoughSampler, float4(ratio.xz * g_flakesParams.y, 0.0, 0.0)).xyz
                    * 2.0 - 1.0;
                float2 sum76 = direction.xz + sum75.xy;
                float3 direction6 = normalize(float3(sum76.x, direction.y * sum75.z, sum76.y));
                float dotProduct25 = dot(direction6, normalize(normalize(sum73) - g_sunLight.m_dir));
                float value80 = max(value79 * (0.0025000002 / (1.0 - dotProduct25 * dotProduct25 * 0.9975))
                    - g_flakesParams.x, 0.0);
                float value81 = value80 * value80 != 0.0 ? 1.0 : 0.0;

                gBufferChannel0Y1 = lerp(gBufferChannel0Sample.y, g_flakesParams.z * sum74, value81);
                direction = lerp(lerp(direction, direction6, value81), direction6, value79
                    * (sum74 * g_flakesParams.w));
            }
            else
            {
                gBufferChannel0Y1 = gBufferChannel0Sample.y;
            }

            float value82;

            if (ShGridQuality != 3)
            {
                value82 = 1.0;
            }
            else
            {
                value82 = direction.x;
            }

            float value83;

            if (ShGridQuality != 3)
            {
                value83 = direction.x;
            }
            else
            {
                value83 = 1.0;
            }

            bool4 condition16 = sum1 == float4(1.0, 2.0, 3.0, 7.0);
            bool condition17 = condition16.w || condition16.z || condition16.y;
            float value85 = condition17 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
            bool2 condition18 = sum1 == float2(4.0, 5.0);
            bool condition19 = condition3 || condition18.y || condition18.x;
            bool condition20 = g_lightingQuality < 2;
            bool condition21 = value5 == 1.0;
            float value87 = condition21 ? 0.0 : gBufferChannel0Sample.z;
            bool condition22 = condition20 && 0.01 < value87;
            float sum77 = 1.0 - gBufferChannel0Sample.z;
            float value88 = condition19 ? value87 : condition17 ? gBufferChannel0Sample.z : 0.0;
            int value89 = condition19 ? (condition22 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition17
                ? (TransmissionType == 1 ? 1 : 2) : 0;
            float value90 = condition19 ? (condition21 ? sum77 : 1.0) : condition16.x ? gBufferChannel2Sample.w : 1.0;
            bool condition23 = gBufferChannel2Sample.w == 0.003921569 && condition3;
            float value92 = condition23 ? g_SSAOParams[2].x : condition19 ? g_SSAOParams[2].x : condition17
                ? g_SSAOParams[0].x : condition16.x ? g_SSAOParams[1].x : 0.0;
            float power4 = pow(condition23 ? 0.23137255 : condition17
                ? (condition16.w ? 0.23137255 : gBufferChannel0Sample.x) : gBufferChannel0Sample.x,
                g_gammaCorrection.x);
            float product73 = gBufferChannel0Y1 * gBufferChannel0Y1;
            float value98;

            if (g_enableSSAO)
            {
                float sum79 = value92 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler,
                    float4(product, 0.0, 0.0)).x - 1.0) + 1.0;
                float sum80 = 1.0 - value85;

                if (EnableShadows || SeparateSpecular)
                {
                    value98 = min(sum80, sum79);
                }
                else
                {
                    value98 = min(sum79, sum80);
                }
            }
            else
            {
                value98 = 1.0 - value85;
            }

            float value94, value97, value86;
            float4 speedTreePropertyAtlasSample1;

            if (!EnableShadows)
            {
                speedTreePropertyAtlasSample1 = tex2Dlod(g_speedTreePropertiesSampler,
                    float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                value86 = condition17 ? speedTreePropertyAtlasSample1.w : 0.0;
                value94 = min(value90, 1.0);
            }
            else
            {
                float value84 = condition17 ? (condition16.w ? 0.0 : value77) : value77;
                float value91 = condition19 ? (condition20 ? saturate(1.0 - value87) * value84 : value84) : value84;
                int value93 = condition23 ? 1 : condition19 ? 1 : condition17 ? (condition16.y ? 0 : 1) : 0;
                float factor6 = saturate((condition17 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0)
                    * ssShadowMapSample1.z);
                float value95 = min(factor6 + factor7.x, 1.0);
                float value96 = max(factor6, factor7.x);

                value97 = min(value90, (1.0
                    - max(value93 != 0 ? value96 : value95, value91 - depthBasedEffectsTextureSample.z * value91))
                    * sum78);
            }

            if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition3)
            {
                float3 product74 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction7 = normalize(g_cameraPos.xyz - ratio);
                float3 direction8 = normalize(direction7 - g_sunLight.m_dir);
                float factor8 = saturate(dot(direction, -g_sunLight.m_dir));
                float factor9 = saturate(dot(direction, direction8));
                float dotProduct29 = dot(-g_sunLight.m_dir, direction8);
                float sum81 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                float sum82 = power4 * 0.96 + 0.04;
                float3 blended6 = lerp(sum82, power, power4);
                float product75 = sum81 * sum81;
                float value102 = max(1.0 - product75 * product75, 0.001);
                float sum84 = value102 * 4.0 + 1.0;
                float value108 = max(product75 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                float factor10 = saturate(gBufferChannel0Y1 * 1.35);
                float value109 = condition17 ? value98 * value98 : value98;
                float factor11 = saturate(value109 * 2.0);
                float4 factor12 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                float2 value113 = max(factor12.yw, factor12.xz);
                float value114 = 0.0 != g_fogParams.m_colorEdgeFog.w
                    ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                    * g_fogParams.m_scatterStartEnabled.w) * max(value113.y, value113.x) : 0.0;
                float3 sum93 = ratio - g_cameraPos.xyz;
                float dotProduct33 = dot(sum93, sum93);
                float product90 = (0.001 < abs(sum93.y) ? sum93.y : 0.001)
                    * g_fogParams.m_densityHeightFalloffDistance.y;
                float ratio11 = (1.0 - exp2(-product90)) * g_fogParamsView.x / product90;
                float product91 = dotProduct33 * rsqrt(dotProduct33);
                float3 product92 = pow(saturate(dot(normalize(sum93), -g_sunLight.m_dir)),
                    max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                float product93 = max(product91 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio11;
                float blended12 = lerp(1.0
                    - min(exp2(-(max(product91 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio11)), 1.0),
                    1.0, value114);
                float3 product94 = (g_fogParams.m_colorEdgeFog.xyz * blended12
                    + lerp(1.0 - min(exp2(-product93), 1.0), 1.0, value114) * product92)
                    * g_fogParams.m_scatterStartEnabled.y;
                float sum94 = 1.0 - blended12 * g_fogParams.m_scatterStartEnabled.y;
                bool condition27 = 0.0 != g_localFogForwardEnable.x;
                float3 value115 = condition27 ? product94 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
                    : product94;
                float value116 = condition27 ? sum94 * g_localFogForwardParams.w : sum94;
                float dotProduct26, dotProduct28;

                if (ShGridQuality == 3)
                {
                    dotProduct26 = dot(-direction7, direction);
                    dotProduct28 = dot(direction7, direction);
                }

                float sum86, sum87, sum88, sum89;
                float4 product78;

                if (ShGridQuality == 0 || ShGridQuality == 3)
                {
                    product78 = direction.yzzx * direction.xyzz;
                    sum86 = direction.x * direction.x - direction.y * direction.y;

                    float3 product79 = g_sh9[6].xyz * sum86;

                    sum87 = product79.x + dot(g_sh9[3], product78);
                    sum88 = product79.y + dot(g_sh9[4], product78);
                    sum89 = product79.z + dot(g_sh9[5], product78);
                }

                float value99, blended7, dotProduct31, sum90, dotProduct32, dotProduct30, sum91, sum92;
                float2 sum85;
                float3 product80;
                float4 shGrid3DSample3;

                if (ShGridQuality != 3)
                {
                    float dotProduct27 = dot(-direction7.yzx, direction.yzx);

                    dotProduct28 = dot(direction7.yzx, direction.yzx);
                    sum85 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;

                    float4 shGrid3DSample2 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum85, 0.8125), 0.0);
                    bool2 condition24 = sum85 < 0.0;
                    bool condition25 = condition24.y || condition24.x;
                    bool2 condition26 = 1.0 < sum85;

                    blended7 = lerp(saturate((ratio.y - shGrid3DSample2.w) * g_shGridFade), 1.0, condition25
                        || condition26.y || condition26.x ? 1.0 : 0.0);
                    shGrid3DSample3 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                        float3(sum85, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);

                    if (ShGridQuality <= 1)
                    {
                        dotProduct30 = dot(g_sh9[0], float4(1.0, direction.yzx));
                        dotProduct31 = dot(g_sh9[1], float4(1.0, direction.yzx));
                        dotProduct32 = dot(g_sh9[2], float4(1.0, direction.yzx));

                        if (ShGridQuality == 0)
                        {
                            dotProduct30 += sum87;
                            dotProduct31 += sum88;
                            dotProduct32 += sum89;
                        }

                        float4 blended9 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum85, 0.0625), 0.0),
                            g_sh9[0], blended7);
                        float4 blended10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum85, 0.1875), 0.0),
                            g_sh9[1], blended7);
                        float4 blended11 = lerp(shGrid3DSample3, g_sh9[2], blended7);

                        sum90 = dot(blended9.yzw, direction.yzx) + blended9.x;
                        sum91 = dot(blended10.yzw, direction.yzx) + blended10.x;
                        sum92 = dot(blended11.yzw, direction.yzx) + blended11.x;

                        if (ShGridQuality == 0)
                        {
                            product80 = lerp(shGrid3DSample2.xyz, g_sh9[6].xyz, blended7) * sum86;
                        }
                    }

                    value99 = dotProduct27 * 2.0;
                }
                else
                {
                    value99 = dotProduct26 * 2.0;
                }

                float value100 = abs(dotProduct28);
                float value101 = abs(dotProduct28) * abs(dotProduct28);
                float value103 = -abs(dotProduct28) * abs(dotProduct28);
                float sum83 = value103 + 1.0001;
                float product76 = sum83 * sum83;
                float product77 = -(value101 / sum83) / value102 * 1.442695;

                if (ShGridQuality == 0)
                {
                    sum90 += product80.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum85, 0.4375),
                        0.0), g_sh9[3], blended7), product78);
                }
                else if (ShGridQuality == 2)
                {
                    sum90 = dot(g_sh9[0].yzw, direction.yzx) + g_sh9[0].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum90 = sum87 + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x);
                }

                if (ShGridQuality == 0)
                {
                    sum91 += product80.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum85, 0.5625),
                        0.0), g_sh9[4], blended7), product78);
                }
                else if (ShGridQuality == 2)
                {
                    sum91 = dot(g_sh9[1].yzw, direction.yzx) + g_sh9[1].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum91 = sum88 + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x);
                }

                if (ShGridQuality == 0)
                {
                    sum92 += product80.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum85, 0.6875),
                        0.0), g_sh9[5], blended7), product78);
                }
                else if (ShGridQuality == 2)
                {
                    sum92 = dot(g_sh9[2].yzw, direction.yzx) + g_sh9[2].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum92 = sum89 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x);
                }

                float value104 = max(sum90, 0.0001);
                float value105 = max(sum91, 0.0001);
                float value106 = max(sum92, 0.0001);
                float product81 = value98 * value104;
                float product82 = value98 * value105;
                float product83 = value98 * value106;
                float value107 = abs(dotProduct28) * 2.0;
                float4 pMREMSample1 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                    lerp(direction, direction * -value99 - direction7, factor10), (min(value107, 1.0) * 0.5 + 0.5)
                    * value108);
                float3 product95 = exp2(pMREMSample1.w * 9.0) * (pMREMSample1.xyz * pMREMSample1.xyz);
                float3 product96 = product95 * 0.125;
                float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum81, abs(dotProduct28)), 0.0, 0.0));
                float blended13 = lerp(lerp(envBRDFLutSample.y, envBRDFLutSample.x, power4),
                    (exp2(product77) * 4.0 / product76 + 1.0) / sum84 * envBRDFLutSample.x, value88);
                float factor15 = saturate(envBRDFLutSample.z - sum82);
                float factor16 = saturate(factor11 + pow(factor11 + abs(dotProduct28), exp2(product73 * 8.0 - 1.0))
                    - 1.0);
                float blended8;

                if (ShGridQuality == 2)
                {
                    blended8 = lerp(dot(shGrid3DSample3, float4(1.0, direction.yzx)), 1.0, blended7);
                    product81 *= blended8;
                    product82 *= blended8;
                    product83 *= blended8;
                }

                float product84 = product81 * g_sunLight.m_ambientTint.x;
                float product85 = product82 * g_sunLight.m_ambientTint.y;
                float product86 = product83 * g_sunLight.m_ambientTint.z;
                float product87 = power.x * product84;
                float product88 = power.y * product85;
                float product89 = power.z * product86;
                float value110;

                if (ShGridQuality <= 1)
                {
                    blended8 = min(value104 / max(dotProduct30, 0.0001), 1.0);
                    value110 = min(value105 / max(dotProduct31, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value110 = blended8;
                }

                float value111;

                if (ShGridQuality <= 1)
                {
                    value111 = min(value106 / max(dotProduct32, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value111 = blended8;
                }

                float value117;

                if (ShGridQuality != 3)
                {
                    value117 = product96.x * blended8;
                }
                else
                {
                    value117 = product96.x;
                }

                float value118;

                if (ShGridQuality != 3)
                {
                    value118 = product96.y * value110;
                }
                else
                {
                    value118 = product96.y;
                }

                float value119;

                if (ShGridQuality != 3)
                {
                    value119 = product96.z * value111;
                }
                else
                {
                    value119 = product96.z;
                }

                if (g_enableSSR)
                {
                    float value120 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                    float4 sSRMapSample = tex2Dlod(g_SSRtextureSmlSampler,
                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value120 * g_SSRparams.y));
                    float factor13 = saturate(sSRMapSample.w / (sSRMapSample.w + 0.033333335));
                    float product97 = factor13 * factor13;
                    float factor14 = saturate(product97 * product97 * 1.13 - value120 * min(value101, 1.0));
                    float value121;
                    float3 product98;

                    if (ShGridQuality == 3)
                    {
                        product98 = -product95 * 0.125;
                    }
                    else
                    {
                        value121 = -product96.x * blended8;
                    }

                    float value122;

                    if (ShGridQuality == 3)
                    {
                        value121 = product98.x;
                    }
                    else
                    {
                        value122 = -product96.y * value110;
                    }

                    float value123;

                    if (ShGridQuality == 3)
                    {
                        value122 = product98.y;
                    }
                    else
                    {
                        value123 = -product96.z * value111;
                    }

                    if (ShGridQuality == 3)
                    {
                        value123 = product98.z;
                    }

                    value118 += factor14 * (value122 + sSRMapSample.y);
                    value119 += factor14 * (value123 + sSRMapSample.z);
                    value117 += factor14 * (value121 + sSRMapSample.x);
                }

                float product99 = blended13 * (blended6.x * (factor16 * (value117 - product84 * power.x) + product87));
                float product100 = blended13 * (blended6.y * (factor16 * (value118 - product85 * power.y) + product88));
                float product101 = blended13 * (blended6.z * (factor16 * (value119 - product86 * power.z) + product89));
                float value112;

                if (SeparateSpecular)
                {
                    value112 = condition23 ? 0.0 : 1.0;
                    product99 *= value112;
                    product100 *= value112;
                    product101 *= value112;
                }

                float sum95 = product87 * factor15 + product99;
                float sum96 = product88 * factor15 + product100;
                float sum97 = product89 * factor15 + product101;

                if (!EnableShadows)
                {
                    if (0.0 < value94)
                    {
                        bool condition28 = g_lightingQuality >= 2;
                        float sum98 = sum81 * sum81 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                        float value124 = max(sum98, 0.01597927);
                        float product102 = value124 * value124;
                        float product103 = product102 * product102;
                        float sum99 = (factor9 * product103 - factor9) * factor9 + 1.0;
                        float ratio12 = product103 / (sum99 * sum99 * 3.1415925);
                        float product104 = sum98 * sum98;
                        float product105 = product104 * 0.5;
                        float sum100 = 1.0 - product104 * 0.5;
                        float value125 = condition28 ? 0.25 / max(value100, factor8) : 0.25
                            / ((value100 * sum100 + product105) * (factor8 * sum100 + product105) + 1.1755e-38);
                        float value126 = max(1.0 - sum98 * sum98, 0.001);
                        float sum101 = 1.0001 - factor9 * factor9;
                        float product106 = sum101 * sum101;
                        float product107 = -(factor9 * factor9 / sum101) / value126 * 1.442695;
                        float blended14 = lerp(ratio12, (exp2(product107) * 4.0 / product106 + 1.0)
                            / (value126 * 4.0 + 1.0), value88);
                        float3 blended15 = lerp(lerp(power4, power, power4), 1.0,
                            exp2(dotProduct29 * (dotProduct29 * -5.55473 - 6.98316)));
                        float ratio13 = 1.0 / ((value100 + factor8 - factor8 * value100) * 4.0);
                        float sum102 = sum98 * (dotProduct29 * dotProduct29) * 2.5 - 1.0;
                        float sum103 = factor8 * -5.55473 - 6.98316;
                        float product108 = value100 * (value100 * -5.55473 - 6.98316);
                        float product109 = (sum102 * exp2(factor8 * sum103) + 1.0) * (sum102 * exp2(product108) + 1.0)
                            * 0.3183099;
                        float3 product110 = factor8
                            * (blended14 * lerp(value125, ratio13, value88) * min(power4 * 50.0, 1.0) * blended15);

                        if (SeparateSpecular)
                        {
                            product110 *= value112;
                        }

                        float3 product111 = product74
                            * (power * max(factor8 * ((1.0 - power4) * (condition28 ? 0.3183099 : product109)), 0.0)
                            + product110) * value94;

                        sum95 += product111.x;
                        sum96 += product111.y;
                        sum97 += product111.z;
                    }
                }
                else if (0.0 < value97)
                {
                    bool condition29 = g_lightingQuality >= 2;
                    float sum104 = sum81 * sum81 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                    float value127 = max(sum104, 0.01597927);
                    float product112 = value127 * value127;
                    float product113 = product112 * product112;
                    float sum105 = (factor9 * product113 - factor9) * factor9 + 1.0;
                    float ratio14 = product113 / (sum105 * sum105 * 3.1415925);
                    float product114 = sum104 * sum104;
                    float product115 = product114 * 0.5;
                    float sum106 = 1.0 - product114 * 0.5;
                    float value128 = condition29 ? 0.25 / max(value100, factor8) : 0.25
                        / ((value100 * sum106 + product115) * (factor8 * sum106 + product115) + 1.1755e-38);
                    float value129 = max(1.0 - sum104 * sum104, 0.001);
                    float sum107 = 1.0001 - factor9 * factor9;
                    float product116 = sum107 * sum107;
                    float product117 = -(factor9 * factor9 / sum107) / value129 * 1.442695;
                    float blended16 = lerp(ratio14, (exp2(product117) * 4.0 / product116 + 1.0)
                        / (value129 * 4.0 + 1.0), value88);
                    float3 blended17 = lerp(lerp(power4, power, power4), 1.0,
                        exp2(dotProduct29 * (dotProduct29 * -5.55473 - 6.98316)));
                    float ratio15 = 1.0 / ((value100 + factor8 - factor8 * value100) * 4.0);
                    float sum108 = sum104 * (dotProduct29 * dotProduct29) * 2.5 - 1.0;
                    float sum109 = factor8 * -5.55473 - 6.98316;
                    float product118 = value100 * (value100 * -5.55473 - 6.98316);
                    float product119 = (sum108 * exp2(factor8 * sum109) + 1.0) * (sum108 * exp2(product118) + 1.0)
                        * 0.3183099;
                    float3 product120 = factor8
                        * (blended16 * lerp(value128, ratio15, value88) * min(power4 * 50.0, 1.0) * blended17);

                    if (SeparateSpecular)
                    {
                        product120 *= value112;
                    }

                    float3 product121 = product74
                        * (power * max(factor8 * ((1.0 - power4) * (condition29 ? 0.3183099 : product119)), 0.0)
                        + product120) * value97;

                    sum95 += product121.x;
                    sum96 += product121.y;
                    sum97 += product121.z;
                }

                product57 = sum95 * value116 + value115.x;
                product58 = sum96 * value116 + value115.y;
                product59 = sum97 * value116 + value115.z;
            }
            else
            {
                float sum128, sum129, sum130;

                if (sum1 != 0.0)
                {
                    float4 speedTreePropertyAtlasSample2;

                    if (EnableShadows)
                    {
                        speedTreePropertyAtlasSample2 = tex2Dlod(g_speedTreePropertiesSampler,
                            float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                        value86 = condition17 ? speedTreePropertyAtlasSample2.w : 0.0;
                    }

                    float sum110 = max(max(power.z, power.y), power.x) + 0.00001;
                    bool condition30 = condition17 || condition19;
                    float3 value130 = condition30 ? power / sum110 : 0.0;
                    float value131 = condition30 ? sum110 : 0.0;
                    bool condition31 = condition19 ? condition22 : condition17;
                    float value132 = condition19 ? 1.0 : value86;
                    float3 product122 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction9 = normalize(g_cameraPos.xyz - ratio);
                    float3 direction10 = normalize(direction9 - g_sunLight.m_dir);
                    float dotProduct37 = dot(direction, -g_sunLight.m_dir);
                    float factor17 = saturate(dotProduct37);
                    float factor18 = saturate(dot(direction, direction10));
                    float dotProduct38 = dot(-g_sunLight.m_dir, direction10);
                    float sum111 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                    float value135 = min(power4 * power4 * 3.2, 1.0);
                    float3 ratio16 = power / (power.x + 0.004);
                    float3 sum112 = value135 * (ratio16 - 1.0) + 1.0;
                    float value140 = max(sum111 * sum111 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                    float factor19 = saturate(gBufferChannel0Y1 * 1.35);
                    float product132 = value98 * value98;
                    float value141 = condition17 ? product132 : value98;
                    float factor20 = saturate(value141 * 2.0);
                    float value144 = min(power4 * 50.0, 1.0);
                    bool condition35 = value89 == (TransmissionType == 1 ? 1 : 2);
                    float3 product136 = value88 * (min(value131 * 1.5, 1.0) * value130);

                    if (TransmissionType == 2)
                    {
                        product136 *= value132 * (value130 - 1.0) + 1.0;
                    }

                    float dotProduct34, dotProduct36, dotProduct39, dotProduct40, dotProduct41;

                    if (ShGridQuality == 3)
                    {
                        dotProduct34 = dot(-direction9, direction);
                        dotProduct36 = dot(direction9, direction);
                        dotProduct39 = dot(g_sh9[0].wyz, direction);
                        dotProduct40 = dot(g_sh9[1].wyz, direction);
                        dotProduct41 = dot(g_sh9[2].wyz, direction);
                    }

                    float sum114, sum115, sum116, sum117;
                    float4 product123;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product123 = direction.yzzx * direction.xyzz;
                        sum114 = direction.x * direction.x - direction.y * direction.y;

                        float3 product124 = g_sh9[6].xyz * sum114;

                        sum115 = product124.x + dot(g_sh9[3], product123);
                        sum116 = product124.y + dot(g_sh9[4], product123);
                        sum117 = product124.z + dot(g_sh9[5], product123);
                    }

                    float value133, blended18, dotProduct42, sum118, sum121, sum124, dotProduct43, dotProduct44,
                        sum119, sum120, sum122, sum123, sum125, sum126;
                    float4 shGrid3DSample5;

                    if (ShGridQuality != 3)
                    {
                        float dotProduct35 = dot(-direction9.yzx, direction.yzx);

                        dotProduct36 = dot(direction9.yzx, direction.yzx);

                        float2 sum113 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        float4 shGrid3DSample4 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum113, 0.8125), 0.0);
                        bool2 condition32 = sum113 < 0.0;
                        bool condition33 = condition32.y || condition32.x;
                        bool2 condition34 = 1.0 < sum113;

                        blended18 = lerp(saturate((ratio.y - shGrid3DSample4.w) * g_shGridFade), 1.0, condition33
                            || condition34.y || condition34.x ? 1.0 : 0.0);
                        shGrid3DSample5 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum113, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct42 = dot(g_sh9[0], float4(1.0, direction.yzx));
                            dotProduct43 = dot(g_sh9[1], float4(1.0, direction.yzx));
                            dotProduct44 = dot(g_sh9[2], float4(1.0, direction.yzx));

                            if (ShGridQuality == 0)
                            {
                                dotProduct42 += sum115;
                                dotProduct43 += sum116;
                                dotProduct44 += sum117;
                            }

                            float4 blended20 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum113, 0.0625),
                                0.0), g_sh9[0], blended18);
                            float4 blended21 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum113, 0.1875),
                                0.0), g_sh9[1], blended18);
                            float4 blended22 = lerp(shGrid3DSample5, g_sh9[2], blended18);
                            float dotProduct48 = dot(blended20.yzw, direction.yzx);
                            float dotProduct49 = dot(blended21.yzw, direction.yzx);
                            float dotProduct50 = dot(blended22.yzw, direction.yzx);

                            sum121 = dotProduct48 + blended20.x;
                            sum122 = dotProduct49 + blended21.x;
                            sum123 = dotProduct50 + blended22.x;
                            sum124 = blended20.x - dotProduct48;
                            sum125 = blended21.x - dotProduct49;
                            sum126 = blended22.x - dotProduct50;

                            if (ShGridQuality == 0)
                            {
                                float3 product125 = lerp(shGrid3DSample4.xyz, g_sh9[6].xyz, blended18) * sum114;

                                sum118 = product125.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum113, 0.4375), 0.0), g_sh9[3], blended18), product123);
                                sum119 = product125.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum113, 0.5625), 0.0), g_sh9[4], blended18), product123);
                                sum120 = product125.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum113, 0.6875), 0.0), g_sh9[5], blended18), product123);
                            }
                        }

                        value133 = dotProduct35 * 2.0;
                    }
                    else
                    {
                        value133 = dotProduct34 * 2.0;
                    }

                    float value134 = abs(dotProduct36);
                    float value139 = abs(dotProduct36) * 2.0;
                    float4 pMREMSample2 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        lerp(direction, direction * -value133 - direction9, factor19), (min(value139, 1.0) * 0.5 + 0.5)
                        * value140);
                    float3 product137 = exp2(pMREMSample2.w * 9.0) * (pMREMSample2.xyz * pMREMSample2.xyz);
                    float3 product138 = product137 * 0.125;
                    float4 envBRDFLutSample1 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum111, abs(dotProduct36)), 0.0, 0.0));
                    float blended23 = lerp(envBRDFLutSample1.y, envBRDFLutSample1.x, power4);
                    float factor23 = saturate(envBRDFLutSample1.z - value135);
                    float factor24 = saturate(factor20 + pow(factor20 + abs(dotProduct36), exp2(product73 * 8.0 - 1.0))
                        - 1.0);
                    float dotProduct45, dotProduct46, dotProduct47, blended19;

                    if (ShGridQuality == 2)
                    {
                        blended19 = lerp(dot(shGrid3DSample5, float4(1.0, direction.yzx)), 1.0, blended18);
                        dotProduct45 = dot(g_sh9[0].yzw, direction.yzx);
                        dotProduct46 = dot(g_sh9[1].yzw, direction.yzx);
                        dotProduct47 = dot(g_sh9[2].yzw, direction.yzx);
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum121 += sum118;
                    }

                    if (ShGridQuality == 2)
                    {
                        sum121 = dotProduct45 + g_sh9[0].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum121 = sum115 + (dotProduct39 + g_sh9[0].x);
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum122 += sum119;
                    }

                    if (ShGridQuality == 2)
                    {
                        sum122 = dotProduct46 + g_sh9[1].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum122 = sum116 + (dotProduct40 + g_sh9[1].x);
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum123 += sum120;
                    }

                    if (ShGridQuality == 2)
                    {
                        sum123 = dotProduct47 + g_sh9[2].x;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum123 = sum117 + (dotProduct41 + g_sh9[2].x);
                    }

                    float value136 = max(sum121, 0.0001);
                    float value137 = max(sum122, 0.0001);
                    float value138 = max(sum123, 0.0001);
                    float product126 = value98 * value136;
                    float product127 = value98 * value137;
                    float product128 = value98 * value138;

                    if (ShGridQuality == 2)
                    {
                        product126 *= blended19;
                        product127 *= blended19;
                        product128 *= blended19;
                    }

                    float product129 = product126 * g_sunLight.m_ambientTint.x;
                    float product130 = product127 * g_sunLight.m_ambientTint.y;
                    float product131 = product128 * g_sunLight.m_ambientTint.z;
                    float product133 = power.x * product129;
                    float product134 = power.y * product130;
                    float product135 = power.z * product131;

                    if (ShGridQuality == 0)
                    {
                        sum124 += sum118;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum124 = sum115 + (g_sh9[0].x - dotProduct39);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum125 += sum119;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum125 = sum116 + (g_sh9[1].x - dotProduct40);
                    }

                    if (ShGridQuality == 0)
                    {
                        sum126 += sum120;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum126 = sum117 + (g_sh9[2].x - dotProduct41);
                    }

                    float value145;

                    if (ShGridQuality != 2)
                    {
                        value145 = max(sum124, 0.0001);
                    }
                    else
                    {
                        value145 = blended19 * max(g_sh9[0].x - dotProduct45, 0.0001);
                    }

                    float value146;

                    if (ShGridQuality != 2)
                    {
                        value146 = max(sum125, 0.0001);
                    }
                    else
                    {
                        value146 = blended19 * max(g_sh9[1].x - dotProduct46, 0.0001);
                    }

                    float value147;

                    if (ShGridQuality != 2)
                    {
                        value147 = max(sum126, 0.0001);
                    }
                    else
                    {
                        value147 = blended19 * max(g_sh9[2].x - dotProduct47, 0.0001);
                    }

                    float value142;

                    if (ShGridQuality <= 1)
                    {
                        blended19 = min(value136 / max(dotProduct42, 0.0001), 1.0);
                        value142 = min(value137 / max(dotProduct43, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value142 = blended19;
                    }

                    float value143;

                    if (ShGridQuality <= 1)
                    {
                        value143 = min(value138 / max(dotProduct44, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value143 = blended19;
                    }

                    float value149;

                    if (ShGridQuality != 3)
                    {
                        value149 = product138.x * blended19;
                    }
                    else
                    {
                        value149 = product138.x;
                    }

                    float value150;

                    if (ShGridQuality != 3)
                    {
                        value150 = product138.y * value142;
                    }
                    else
                    {
                        value150 = product138.y;
                    }

                    float value151;

                    if (ShGridQuality != 3)
                    {
                        value151 = product138.z * value143;
                    }
                    else
                    {
                        value151 = product138.z;
                    }

                    float sum127;

                    if (g_enableSSR)
                    {
                        float value152 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample1 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value152 * g_SSRparams.y));
                        float factor21 = saturate(sSRMapSample1.w / (sSRMapSample1.w + 0.033333335));
                        float product139 = factor21 * factor21;
                        float value153 = abs(dotProduct36) * abs(dotProduct36);

                        sum127 = product139 * product139 * 1.13 - value152 * min(value153, 1.0);

                        float factor22 = saturate(sum127);
                        float value154;
                        float3 product140;

                        if (ShGridQuality == 3)
                        {
                            product140 = -product137 * 0.125;
                        }
                        else
                        {
                            value154 = -product138.x * blended19;
                        }

                        float value155;

                        if (ShGridQuality == 3)
                        {
                            value154 = product140.x;
                        }
                        else
                        {
                            value155 = -product138.y * value142;
                        }

                        float value156;

                        if (ShGridQuality == 3)
                        {
                            value155 = product140.y;
                        }
                        else
                        {
                            value156 = -product138.z * value143;
                        }

                        if (ShGridQuality == 3)
                        {
                            value156 = product140.z;
                        }

                        value149 += factor22 * (value154 + sSRMapSample1.x);
                        value150 += factor22 * (value155 + sSRMapSample1.y);
                        value151 += factor22 * (value156 + sSRMapSample1.z);
                    }
                    else
                    {
                        sum127 = 0.0;
                    }

                    float blended24 = lerp(blended23, min(blended23, 0.045), (1.0 - sum127)
                        * (condition31 ? 1.0 : 0.0));
                    float product141 = blended24
                        * (sum112.x * (factor24 * (value149 - product129 * power.x) + product133)) * value144;
                    float product142 = blended24
                        * (sum112.y * (factor24 * (value150 - product130 * power.y) + product134)) * value144;
                    float product143 = blended24
                        * (sum112.z * (factor24 * (value151 - product131 * power.z) + product135)) * value144;
                    float value148;

                    if (SeparateSpecular)
                    {
                        value148 = condition23 ? 0.0 : 1.0;
                        product141 *= value148;
                    }

                    sum128 = product141 + (product133 * factor23
                        + (condition31 ? (condition35 ? product132 * (value145 * product136.x) : 0.0) : 0.0));

                    if (SeparateSpecular)
                    {
                        product142 *= value148;
                    }

                    sum129 = product142 + (product134 * factor23
                        + (condition31 ? (condition35 ? product132 * (value146 * product136.y) : 0.0) : 0.0));

                    if (SeparateSpecular)
                    {
                        product143 *= value148;
                    }

                    sum130 = product143 + (product135 * factor23
                        + (condition31 ? (condition35 ? product132 * (value147 * product136.z) : 0.0) : 0.0));

                    if (!EnableShadows)
                    {
                        if (0.0 < value94)
                        {
                            bool condition36 = g_lightingQuality >= 2;
                            float sum131 = sum111 * sum111 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                            float3 value157 = condition36 ? ratio16 * power4 + (1.0 - power4) : sum112;
                            float value158 = condition36 ? power4 : value135;
                            float value159 = max(sum131, 0.01597927);
                            float product144 = value159 * value159;
                            float product145 = product144 * product144;
                            float sum132 = (factor18 * product145 - factor18) * factor18 + 1.0;
                            float ratio17 = product145 / (sum132 * sum132 * 3.1415925);
                            float product146 = sum131 * sum131;
                            float product147 = product146 * 0.5;
                            float sum133 = 1.0 - product146 * 0.5;
                            float value160 = condition36 ? 0.25 / max(value134, factor17) : 0.25
                                / ((value134 * sum133 + product147) * (factor17 * sum133 + product147) + 1.1755e-38);
                            float value161 = exp2(dotProduct38 * (dotProduct38 * -5.55473 - 6.98316));
                            float3 product148 = value157 * lerp(power4, 1.0, value161);
                            float3 product149 = value157 * power4;
                            float sum134 = sum131 * (dotProduct38 * dotProduct38) * 2.5 - 1.0;
                            float sum135 = value134 * -5.55473 - 6.98316;
                            float sum136 = factor17 * -5.55473 - 6.98316;
                            float product150 = (sum134 * exp2(factor17 * sum136) + 1.0)
                                * (sum134 * exp2(value134 * sum135) + 1.0);
                            float value167;
                            float2 value168;

                            if (condition31)
                            {
                                float factor25 = saturate(dot(direction9, g_sunLight.m_dir));
                                float3 product151 = (value132
                                    * (value130 * (condition19 ? 1.0 : condition17 ? speedTreePropertyAtlasSample1.xyz
                                    : 0.0) - 1.0) + 1.0) * value130;
                                float3 product152 = value88 * product151;
                                float product154, sum138, value162;
                                float3 product158;

                                if (TransmissionType == 2)
                                {
                                    float sum137 = (1.0 - value88) * 0.2 + 0.8;
                                    float product153 = sum137 * sum137;

                                    product154 = product153 * product153;
                                    sum138 = (factor25 * product154 - factor25) * factor25 + 1.0;

                                    float sum139 = dotProduct37 * 0.5 + 0.5;
                                    float3 sum140 = 1.0 - product151 * value88;
                                    float3 product156 = sum140 * 4.0;

                                    product158 = (factor17 * sum140 + product152)
                                        * (min(sum139 * sum139 + 0.75, 1.0) * product156 - product156 + 1.0);
                                }
                                else
                                {
                                    value162 = factor25 * factor25;
                                }

                                if (TransmissionType == 2)
                                {
                                    value162 = product154 / (sum138 * sum138 * 3.1415925);
                                }

                                float3 product155 = saturate(-dotProduct37) * (value162 * product152);
                                float value164;

                                if (TransmissionType == 1)
                                {
                                    value164 = lerp(value88, 1.0, factor17);
                                }
                                else
                                {
                                    value164 = product158.x;
                                }

                                float product160 = value131 * (value164 - factor17);
                                float value163;
                                float3 product157, product159;

                                if (TransmissionType == 1)
                                {
                                    product157 = product155 * 0.47746485;
                                    product159 = product151 * 0.3183099;
                                    value163 = product157.x;
                                }
                                else
                                {
                                    value163 = product155.x;
                                }

                                float value165;

                                if (TransmissionType == 1)
                                {
                                    value165 = product159.x;
                                }
                                else
                                {
                                    value165 = 0.3183099;
                                }

                                float2 value166;

                                if (TransmissionType == 1)
                                {
                                    value166 = product159.yz * (product160 + product157.yz);
                                }
                                else
                                {
                                    value166 = (value131 * (product158.yz - factor17) + product155.yz) * 0.3183099;
                                }

                                value167 = condition35 ? value165 * (product160 + value163) : 0.0;
                                value168 = condition35 ? value166 : 0.0;
                            }
                            else
                            {
                                value167 = 0.0;
                                value168 = 0.0;
                            }

                            float3 product161 = factor17
                                * (value144 * (ratio17 * value160)
                                * (condition36 ? product148 : (1.0 - power4 * value157) * value161 + product149));

                            if (SeparateSpecular)
                            {
                                product161 *= value148;
                            }

                            float3 sum141 = power * max(factor17
                                * ((condition36 ? 0.3183099 : product150 * 0.3183099) * (1.0 - value158)), 0.0)
                                + product161;
                            float2 product162 = product122.yz * (value168 + sum141.yz) * value94;

                            sum128 += product122.x * (value167 + sum141.x) * value94;
                            sum129 += product162.x;
                            sum130 += product162.y;
                        }
                    }
                    else if (0.0 < value97)
                    {
                        bool condition37 = g_lightingQuality >= 2;
                        float sum142 = sum111 * sum111 + max(0.3 - abs(gBufferChannel0Y1) * 1.3, 0.0);
                        float3 value169 = condition37 ? ratio16 * power4 + (1.0 - power4) : sum112;
                        float value170 = condition37 ? power4 : value135;
                        float value171 = max(sum142, 0.01597927);
                        float product163 = value171 * value171;
                        float product164 = product163 * product163;
                        float sum143 = (factor18 * product164 - factor18) * factor18 + 1.0;
                        float ratio18 = product164 / (sum143 * sum143 * 3.1415925);
                        float product165 = sum142 * sum142;
                        float product166 = product165 * 0.5;
                        float sum144 = 1.0 - product165 * 0.5;
                        float value172 = condition37 ? 0.25 / max(value134, factor17) : 0.25
                            / ((value134 * sum144 + product166) * (factor17 * sum144 + product166) + 1.1755e-38);
                        float value173 = exp2(dotProduct38 * (dotProduct38 * -5.55473 - 6.98316));
                        float3 product167 = value169 * lerp(power4, 1.0, value173);
                        float3 product168 = power4 * value169;
                        float sum145 = sum142 * (dotProduct38 * dotProduct38) * 2.5 - 1.0;
                        float sum146 = value134 * -5.55473 - 6.98316;
                        float sum147 = factor17 * -5.55473 - 6.98316;
                        float product169 = (sum145 * exp2(factor17 * sum147) + 1.0)
                            * (sum145 * exp2(value134 * sum146) + 1.0);
                        float value179;
                        float2 value180;

                        if (condition31)
                        {
                            float factor26 = saturate(dot(direction9, g_sunLight.m_dir));
                            float3 product170 = (value132
                                * (value130 * (condition19 ? 1.0 : condition17 ? speedTreePropertyAtlasSample2.xyz
                                : 0.0) - 1.0) + 1.0) * value130;
                            float3 product171 = value88 * product170;
                            float product173, sum149, value174;
                            float3 product177;

                            if (TransmissionType == 2)
                            {
                                float sum148 = (1.0 - value88) * 0.2 + 0.8;
                                float product172 = sum148 * sum148;

                                product173 = product172 * product172;
                                sum149 = (factor26 * product173 - factor26) * factor26 + 1.0;

                                float sum150 = dotProduct37 * 0.5 + 0.5;
                                float3 sum151 = 1.0 - product170 * value88;
                                float3 product175 = sum151 * 4.0;

                                product177 = (factor17 * sum151 + product171)
                                    * (min(sum150 * sum150 + 0.75, 1.0) * product175 - product175 + 1.0);
                            }
                            else
                            {
                                value174 = factor26 * factor26;
                            }

                            if (TransmissionType == 2)
                            {
                                value174 = product173 / (sum149 * sum149 * 3.1415925);
                            }

                            float3 product174 = saturate(-dotProduct37) * (value174 * product171);
                            float value176;

                            if (TransmissionType == 1)
                            {
                                value176 = lerp(value88, 1.0, factor17);
                            }
                            else
                            {
                                value176 = product177.x;
                            }

                            float product179 = value131 * (value176 - factor17);
                            float value175;
                            float3 product176, product178;

                            if (TransmissionType == 1)
                            {
                                product176 = product174 * 0.47746485;
                                product178 = product170 * 0.3183099;
                                value175 = product176.x;
                            }
                            else
                            {
                                value175 = product174.x;
                            }

                            float value177;

                            if (TransmissionType == 1)
                            {
                                value177 = product178.x;
                            }
                            else
                            {
                                value177 = 0.3183099;
                            }

                            float2 value178;

                            if (TransmissionType == 1)
                            {
                                value178 = product178.yz * (product179 + product176.yz);
                            }
                            else
                            {
                                value178 = (value131 * (product177.yz - factor17) + product174.yz) * 0.3183099;
                            }

                            value179 = condition35 ? value177 * (product179 + value175) : 0.0;
                            value180 = condition35 ? value178 : 0.0;
                        }
                        else
                        {
                            value179 = 0.0;
                            value180 = 0.0;
                        }

                        float3 product180 = factor17
                            * (value144 * (ratio18 * value172)
                            * (condition37 ? product167 : (1.0 - power4 * value169) * value173 + product168));

                        if (SeparateSpecular)
                        {
                            product180 *= value148;
                        }

                        float3 sum152 = power * max(factor17
                            * ((condition37 ? 0.3183099 : product169 * 0.3183099) * (1.0 - value170)), 0.0)
                            + product180;
                        float2 product181 = product122.yz * (value180 + sum152.yz) * value97;

                        sum128 += product122.x * (value179 + sum152.x) * value97;
                        sum129 += product181.x;
                        sum130 += product181.y;
                    }
                }
                else
                {
                    float3 direction11 = normalize(g_cameraPos.xyz - ratio);
                    float sum153 = 1.0 - gBufferChannel0Y1 * gBufferChannel0Y1;
                    float value182 = min(power4 * power4 * 3.2, 1.0);
                    float3 sum154 = value182 * (power / (power.x + 0.004) - 1.0) + 1.0;
                    float dotProduct53 = dot(float4(ShGridQuality != 3 ? g_sh9[0].x : g_sh9[0].w, g_sh9[0].yz,
                        ShGridQuality != 3 ? g_sh9[0].w : g_sh9[0].x), float4(value82, direction.yz, value83));
                    float dotProduct54 = dot(float4(ShGridQuality != 3 ? g_sh9[1].x : g_sh9[1].w, g_sh9[1].yz,
                        ShGridQuality != 3 ? g_sh9[1].w : g_sh9[1].x), float4(value82, direction.yz, value83));
                    float dotProduct55 = dot(float4(ShGridQuality != 3 ? g_sh9[2].x : g_sh9[2].w, g_sh9[2].yz,
                        ShGridQuality != 3 ? g_sh9[2].w : g_sh9[2].x), float4(value82, direction.yz, value83));
                    float value193 = max(sum153 * sum153 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                    float factor27 = saturate(value98 * 2.0);
                    float value196 = min(power4 * 50.0, 1.0);
                    float sum161 = 1.0 - gBufferChannel0Y1;
                    float3 product192 = gBufferChannel0Sample.z
                        * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum77, 0.0), 0.0, 0.0)).xyz,
                        g_gammaCorrection.x);
                    float value202 = max(gBufferChannel0Y1 * (0.424 - product192.x * 0.281), 0.01597927);
                    float product194 = value202 * value202;
                    float product195 = product194 * product194;
                    float3 product197 = product192 * g_sunLight.m_color.xyz;
                    float dotProduct51, dotProduct52, dotProduct60;

                    if (ShGridQuality == 3)
                    {
                        dotProduct51 = dot(-direction11, direction);
                        dotProduct52 = dot(direction11, direction);
                        dotProduct60 = dot(g_sunLight.m_dir, direction);
                    }

                    float sum156;
                    float4 product182;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product182 = direction.yzzx * direction.xyzz;
                        sum156 = direction.x * direction.x - direction.y * direction.y;

                        float3 product183 = g_sh9[6].xyz * sum156;

                        dotProduct53 += product183.x + dot(g_sh9[3], product182);
                        dotProduct54 += product183.y + dot(g_sh9[4], product182);
                        dotProduct55 += product183.z + dot(g_sh9[5], product182);
                    }

                    float value183 = max(dotProduct53, 0.0001);
                    float value184 = max(dotProduct54, 0.0001);
                    float value185 = max(dotProduct55, 0.0001);
                    float blended25, product184, blended26;
                    float2 sum155;
                    float4 shGrid3DSample6, shGrid3DSample7;

                    if (ShGridQuality != 3)
                    {
                        dotProduct51 = dot(-direction11.yzx, direction.yzx);
                        dotProduct52 = dot(direction11.yzx, direction.yzx);
                        sum155 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        shGrid3DSample6 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum155, 0.8125), 0.0);

                        bool2 condition38 = sum155 < 0.0;
                        bool condition39 = condition38.y || condition38.x;
                        bool2 condition40 = 1.0 < sum155;

                        blended25 = lerp(saturate((ratio.y - shGrid3DSample6.w) * g_shGridFade), 1.0, condition39
                            || condition40.y || condition40.x ? 1.0 : 0.0);
                        shGrid3DSample7 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum155, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);
                        dotProduct60 = dot(g_sunLight.m_dir.yzx, direction.yzx);

                        if (ShGridQuality == 2)
                        {
                            blended26 = lerp(dot(shGrid3DSample7, float4(1.0, direction.yzx)), 1.0, blended25);
                            product184 = blended26 * value98;
                        }
                    }

                    float value181 = dotProduct51 * 2.0;
                    float value192 = abs(dotProduct52) * 2.0;
                    float sum157 = min(value192, 1.0) * 0.5 + 0.5;
                    float value197 = -dotProduct51 * dotProduct51;
                    float sum158 = 1.0 - (value197 + 1.0) * 0.56532305;
                    float3 value198 = sum158 >= 0.0 ? direction11 * -0.7518797 - direction
                        * (dotProduct51 * 0.7518797 + sqrt(sum158)) : 0.0;
                    float value199;

                    if (ShGridQuality != 3)
                    {
                        value199 = dot(value198.yzx, -direction.yzx);
                    }
                    else
                    {
                        value199 = dot(value198, -direction);
                    }

                    float3 sum159 = ratio - direction - (value198 * 2.0 * value199 + ratio);
                    float3 direction12 = normalize(gBufferChannel2Sample.w * 0.8
                        * (direction - sum159 * rsqrt(dot(sum159, sum159))) + normalize(sum159));
                    float dotProduct59 = dot(value198, direction12);
                    float sum160 = 1.0 - (1.0 - dotProduct59 * dotProduct59) * 1.7689002;
                    float3 value200 = sum160 >= 0.0 ? value198 * 1.33 - direction12
                        * (dotProduct59 * 1.33 + sqrt(sum160)) : 0.0;
                    float4 pMREMSample3 = g_PMREM.SampleLevel(g_PMREMSml_shared, value200, sum157
                        * max(sum161 * sum161 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
                    float3 product193 = exp2(pMREMSample3.w * 9.0) * (pMREMSample3.xyz * pMREMSample3.xyz) * product192
                        * 0.125;
                    float value201 = -dotProduct60 * dotProduct60;
                    float sum162 = 1.0 - (value201 + 1.0) * 0.56532305;
                    float sum163 = dotProduct60 * 0.7518797 + sqrt(sum162);
                    float dotProduct61 = dot(-direction,
                        normalize(value200 + (sum162 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction * sum163
                        : 0.0)));
                    float sum164 = (dotProduct61 * product195 - dotProduct61) * dotProduct61 + 1.0;
                    float product196 = sum164 * sum164;
                    float3 value203 = max(dotProduct60 * (product195 / (product196 * 3.1415925)) * g_HDRParams.y
                        * 0.063661985 * product197, 0.0);
                    float4 pMREMSample4 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        lerp(direction, direction * -value181 - direction11, saturate(gBufferChannel0Y1 * 1.35)),
                        sum157 * value193);
                    float3 product198 = exp2(pMREMSample4.w * 9.0) * (pMREMSample4.xyz * pMREMSample4.xyz);
                    float3 product199 = product198 * 0.125;
                    float4 envBRDFLutSample2 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum153, abs(dotProduct52)), 0.0, 0.0));
                    float blended30 = lerp(envBRDFLutSample2.y, envBRDFLutSample2.x, power4);
                    float factor30 = saturate(envBRDFLutSample2.z - value182);
                    float factor31 = saturate(factor27 + pow(factor27 + abs(dotProduct52), exp2(product73 * 8.0 - 1.0))
                        - 1.0);
                    float value186, value187, value188;

                    if (ShGridQuality <= 1)
                    {
                        float dotProduct56 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum155, 0.0625),
                            0.0), g_sh9[0], blended25), float4(1.0, direction.yzx));
                        float dotProduct57 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum155, 0.1875),
                            0.0), g_sh9[1], blended25), float4(1.0, direction.yzx));
                        float dotProduct58 = dot(lerp(shGrid3DSample7, g_sh9[2], blended25),
                            float4(1.0, direction.yzx));

                        if (ShGridQuality == 0)
                        {
                            float3 product185 = lerp(shGrid3DSample6.xyz, g_sh9[6].xyz, blended25) * sum156;

                            dotProduct56 += product185.x
                                + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum155, 0.4375), 0.0),
                                g_sh9[3], blended25), product182);
                            dotProduct57 += product185.y
                                + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum155, 0.5625), 0.0),
                                g_sh9[4], blended25), product182);
                            dotProduct58 += product185.z
                                + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum155, 0.6875), 0.0),
                                g_sh9[5], blended25), product182);
                        }

                        value186 = max(dotProduct56, 0.0001);
                        value187 = max(dotProduct57, 0.0001);
                        value188 = max(dotProduct58, 0.0001);
                    }
                    else if (ShGridQuality == 3)
                    {
                        value186 = value183;
                        value187 = value184;
                        value188 = value185;
                    }

                    float value189;

                    if (ShGridQuality != 2)
                    {
                        value189 = value98 * value186;
                    }
                    else
                    {
                        value189 = product184 * value183;
                    }

                    float value190;

                    if (ShGridQuality != 2)
                    {
                        value190 = value98 * value187;
                    }
                    else
                    {
                        value190 = product184 * value184;
                    }

                    float value191;

                    if (ShGridQuality != 2)
                    {
                        value191 = value98 * value188;
                    }
                    else
                    {
                        value191 = product184 * value185;
                    }

                    float product186 = value189 * g_sunLight.m_ambientTint.x;
                    float product187 = value190 * g_sunLight.m_ambientTint.y;
                    float product188 = value191 * g_sunLight.m_ambientTint.z;
                    float product189 = power.x * product186;
                    float product190 = power.y * product187;
                    float product191 = power.z * product188;
                    float blended27 = lerp(product193.x, product186 * power.x, gBufferChannel2Sample.w);
                    float blended28 = lerp(product193.y, product187 * power.y, gBufferChannel2Sample.w);
                    float blended29 = lerp(product193.z, product188 * power.z, gBufferChannel2Sample.w);
                    float value194;

                    if (ShGridQuality <= 1)
                    {
                        blended26 = min(value186 / value183, 1.0);
                        value194 = min(value187 / value184, 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value194 = blended26;
                    }

                    float value195;

                    if (ShGridQuality <= 1)
                    {
                        value195 = min(value188 / value185, 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value195 = blended26;
                    }

                    float value204;

                    if (ShGridQuality != 3)
                    {
                        value204 = product199.x * blended26;
                    }
                    else
                    {
                        value204 = product199.x;
                    }

                    float value205;

                    if (ShGridQuality != 3)
                    {
                        value205 = product199.y * value194;
                    }
                    else
                    {
                        value205 = product199.y;
                    }

                    float value206;

                    if (ShGridQuality != 3)
                    {
                        value206 = product199.z * value195;
                    }
                    else
                    {
                        value206 = product199.z;
                    }

                    if (g_enableSSR)
                    {
                        float value207 = min(pow(1.0 - gBufferChannel0Y1, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample2 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value207 * g_SSRparams.y));
                        float factor28 = saturate(sSRMapSample2.w / (sSRMapSample2.w + 0.033333335));
                        float product200 = factor28 * factor28;
                        float value208 = abs(dotProduct52) * abs(dotProduct52);
                        float factor29 = saturate(product200 * product200 * 1.13 - value207 * min(value208, 1.0));
                        float value209;
                        float3 product201;

                        if (ShGridQuality == 3)
                        {
                            product201 = -product198 * 0.125;
                        }
                        else
                        {
                            value209 = -product199.x * blended26;
                        }

                        float value210;

                        if (ShGridQuality == 3)
                        {
                            value209 = product201.x;
                        }
                        else
                        {
                            value210 = -product199.y * value194;
                        }

                        float value211;

                        if (ShGridQuality == 3)
                        {
                            value210 = product201.y;
                        }
                        else
                        {
                            value211 = -product199.z * value195;
                        }

                        if (ShGridQuality == 3)
                        {
                            value211 = product201.z;
                        }

                        value204 += factor29 * (value209 + sSRMapSample2.x);
                        value205 += factor29 * (value210 + sSRMapSample2.y);
                        value206 += factor29 * (value211 + sSRMapSample2.z);
                    }

                    sum128 = value203.x + (blended27 * factor30 + value196
                        * (blended30 * (sum154.x * (factor31 * (value204 - product186 * power.x) + product189))));
                    sum129 = value203.y + (blended28 * factor30 + value196
                        * (blended30 * (sum154.y * (factor31 * (value205 - product187 * power.y) + product190))));
                    sum130 = value203.z + (blended29 * factor30 + value196
                        * (blended30 * (sum154.z * (factor31 * (value206 - product188 * power.z) + product191))));
                }

                float3 product202 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
                    0.0).xyz * 5.0, g_gammaCorrection.x) * g_envLumMultipliers.w;
                float4 factor32 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                float2 value212 = max(factor32.yw, factor32.xz);
                float value213 = 0.0 != g_fogParams.m_colorEdgeFog.w
                    ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                    * g_fogParams.m_scatterStartEnabled.w) * max(value212.y, value212.x) : 0.0;
                float3 sum165 = ratio - g_cameraPos.xyz;
                float dotProduct62 = dot(sum165, sum165);
                float product203 = (0.001 < abs(sum165.y) ? sum165.y : 0.001)
                    * g_fogParams.m_densityHeightFalloffDistance.y;
                float ratio19 = (1.0 - exp2(-product203)) * g_fogParamsView.x / product203;
                float product204 = dotProduct62 * rsqrt(dotProduct62);
                float3 product205 = pow(saturate(dot(normalize(sum165), -g_sunLight.m_dir)),
                    max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                float product206 = max(product204 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio19;
                float blended31 = lerp(1.0
                    - min(exp2(-(max(product204 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio19)), 1.0),
                    1.0, value213);
                float3 product207 = (g_fogParams.m_colorEdgeFog.xyz * blended31
                    + lerp(1.0 - min(exp2(-product206), 1.0), 1.0, value213) * product205)
                    * g_fogParams.m_scatterStartEnabled.y;
                float sum166 = 1.0 - blended31 * g_fogParams.m_scatterStartEnabled.y;
                bool condition41 = 0.0 != g_localFogForwardEnable.x;
                float3 value214 = condition41 ? product207 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
                    : product207;
                float value215 = condition41 ? sum166 * g_localFogForwardParams.w : sum166;

                product57 = (product202.x + sum128) * value215 + value214.x;
                product58 = (product202.y + sum129) * value215 + value214.y;
                product59 = (product202.z + sum130) * value215 + value214.z;
            }
        }

        if (SimplifiedDeferred)
        {
            if (CloudsShadowMode != 0 && !EnableShadows)
            {
                product208 = 1.0 - value26;
            }

            if (CloudsShadowMode != 0 || EnableShadows)
            {
                float value352 = min(value25, min(sum9, product208));

                if (0.0 < value352)
                {
                    float3 product363 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction20 = normalize(direction3 - g_sunLight.m_dir);
                    float dotProduct102 = dot(direction1.zxy, -g_sunLight.m_dir);
                    float factor63 = saturate(dotProduct102);
                    float factor64 = saturate(dot(direction1.zxy, direction20));
                    float dotProduct103 = dot(-g_sunLight.m_dir, direction20);
                    bool condition61 = g_lightingQuality >= 2;
                    float sum266 = sum12 * sum12 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                    float3 value353 = condition61 ? ratio1 * power1 + (1.0 - power1) : sum13;
                    float value354 = condition61 ? power1 : value35;
                    float value355 = max(sum266, 0.01597927);
                    float product364 = value355 * value355;
                    float product365 = product364 * product364;
                    float sum267 = (factor64 * product365 - factor64) * factor64 + 1.0;
                    float ratio30 = product365 / (sum267 * sum267 * 3.1415925);
                    float product366 = sum266 * sum266;
                    float product367 = product366 * 0.5;
                    float sum268 = 1.0 - product366 * 0.5;
                    float value356 = condition61 ? 0.25 / max(value34, factor63) : 0.25
                        / ((value34 * sum268 + product367) * (factor63 * sum268 + product367) + 1.1755e-38);
                    float value357 = exp2(dotProduct103 * (dotProduct103 * -5.55473 - 6.98316));
                    float3 value358 = condition61 ? value353 * lerp(power1, 1.0, value357) : (1.0 - power1 * value353)
                        * value357 + value353 * power1;
                    float sum269 = sum266 * (dotProduct103 * dotProduct103) * 2.5 - 1.0;
                    float value359 = exp2(value34 * (value34 * -5.55473 - 6.98316));
                    float value360 = exp2(factor63 * (factor63 * -5.55473 - 6.98316));
                    float product368 = (1.0 - value354)
                        * (condition61 ? 0.3183099 : (sum269 * value360 + 1.0) * (sum269 * value359 + 1.0) * 0.3183099);
                    float value369, value368, value367;

                    if (condition9)
                    {
                        float factor65 = saturate(dot(direction3, g_sunLight.m_dir));
                        float3 product369 = (value22
                            * (value19 * (condition4 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0)
                            - 1.0) + 1.0) * value19;
                        float3 product370 = product5 * product369;
                        float sum272 = 1.0 - value23 * g_simplifiedDeferredParams.transmissionMult;
                        float product373, sum274, value361;
                        float3 product376;

                        if (TransmissionType == 2)
                        {
                            float sum270 = dotProduct102 * 0.5 + 0.5;
                            float3 sum271 = 1.0 - product369 * product5;
                            float3 product371 = sum271 * 4.0;
                            float sum273 = sum272 * 0.2 + 0.8;
                            float product372 = sum273 * sum273;

                            product373 = product372 * product372;
                            sum274 = (factor65 * product373 - factor65) * factor65 + 1.0;
                            product376 = (factor63 * sum271 + product370)
                                * (min(sum270 * sum270 + 0.75, 1.0) * product371 - product371 + 1.0);
                        }
                        else
                        {
                            value361 = factor65 * factor65;
                        }

                        if (TransmissionType == 2)
                        {
                            value361 = product373 / (sum274 * sum274 * 3.1415925);
                        }

                        float3 product374 = saturate(-dotProduct102) * (value361 * product370);
                        float value363;

                        if (TransmissionType == 1)
                        {
                            value363 = factor63 * sum272 + product5;
                        }
                        else
                        {
                            value363 = product376.z;
                        }

                        float product378 = value20 * (value363 - factor63);
                        float value362;
                        float2 product380;
                        float3 product375, product377;

                        if (TransmissionType == 1)
                        {
                            product375 = product374 * 0.47746485;
                            product377 = product369 * 0.3183099;
                            product380 = (product378 + product375.yz) * product377.yz;
                        }
                        else
                        {
                            value362 = product374.z;
                        }

                        float value364;

                        if (TransmissionType == 1)
                        {
                            value362 = product375.x;
                        }
                        else
                        {
                            value364 = 0.3183099;
                        }

                        float2 product379;

                        if (TransmissionType == 1)
                        {
                            value364 = product377.x;
                        }
                        else
                        {
                            product379 = (value20 * (product376.xy - factor63) + product374.xy) * 0.3183099;
                        }

                        float value365, value366;

                        if (TransmissionType == 1)
                        {
                            value365 = product380.x;
                        }
                        else
                        {
                            value365 = product379.y;
                            value366 = product379.x;
                        }

                        if (TransmissionType == 1)
                        {
                            value366 = product380.y;
                        }

                        value369 = condition14 ? (product378 + value362) * value364 : 0.0;
                        value368 = condition14 ? value365 : 0.0;
                        value367 = condition14 ? value366 : 0.0;
                    }
                    else
                    {
                        value369 = 0.0;
                        value368 = 0.0;
                        value367 = 0.0;
                    }

                    float value370;

                    if (TransmissionType == 2)
                    {
                        value370 = value367;
                    }
                    else
                    {
                        value370 = value369;
                        value369 = value367;
                    }

                    float3 sum275 = power * max(factor63 * product368, 0.0) + factor63
                        * (value48 * (ratio30 * value356) * value358);

                    sum254 += product363.y * (value368 + sum275.y) * value352;
                    sum255 += product363.z * (value369 + sum275.z) * value352;
                    sum253 += product363.x * (value370 + sum275.x) * value352;
                }
            }

            output.sv_target0.xyz = float3((product20.x + sum253) * value55 + value54.x, (product20.y + sum254)
                * value55 + value54.y, (product20.z + sum255) * value55 + value54.z);
        }
        else
        {
            output.sv_target0.xyz = float3(product57, product58, product59);
        }
    }

    if (!EnableLocalShadows && !SimplifiedDeferred)
    {
        output.sv_target0.xyz = float3(value334, value335, value336);
    }

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input, uniform int CloudsShadowMode, uniform bool EnableShadows,
    uniform int ShGridQuality, uniform int TransmissionType)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 sum = gBufferChannel1Sample.xyz * 2.0 - 1.0;
    float value;

    if (ShGridQuality != 3)
    {
        value = rsqrt(dot(sum.yzx, sum.yzx));
    }
    else
    {
        value = rsqrt(dot(sum, sum));
    }

    float2 product1 = gBufferChannel0Sample.yw * float2(1.35, 255.0);
    float value1 = ceil(product1.y);
    float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
    float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
    float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
    float value5 = float(int(value4) / 8);
    float sum1 = value4 - value5 * 8.0;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool4 condition = sum1 == float4(1.0, 2.0, 3.0, 7.0);
    bool condition1 = condition.w || condition.z || condition.y;
    float4 speedTreePropertyAtlasSample = tex2Dlod(g_speedTreePropertiesSampler,
        float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
    float sum2 = max(max(power.z, power.y), power.x) + 0.00001;
    float value7 = condition1 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
    bool3 condition2 = sum1 == float3(4.0, 5.0, 6.0);
    bool condition3 = condition2.z || condition2.y || condition2.x;
    bool condition4 = g_lightingQuality < 2;
    bool condition5 = value5 == 1.0;
    float value9 = condition5 ? 0.0 : gBufferChannel0Sample.z;
    bool condition6 = condition4 && 0.01 < value9;
    bool condition7 = condition1 || condition3;
    float3 value10 = condition7 ? power / sum2 : 0.0;
    float value11 = condition7 ? sum2 : 0.0;
    float value12 = condition3 ? value9 : condition1 ? gBufferChannel0Sample.z : 0.0;
    bool condition8 = condition3 ? condition6 : condition1;
    float value15 = condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.w : 0.0;
    float value16 = condition3 ? (condition5 ? 1.0 - gBufferChannel0Sample.z : 1.0) : condition.x
        ? gBufferChannel2Sample.w : 1.0;
    float power1 = pow(condition1 ? (condition.w ? 0.23137255 : gBufferChannel0Sample.x)
        * g_simplifiedDeferredParams.vegetationMetallicMult : gBufferChannel0Sample.x, g_gammaCorrection.x);
    float product2 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
    float sum3 = 1.0 - saturate(value7 * g_simplifiedDeferredParams.bakedAOToShadowsMult);
    float product4 = value12 * g_simplifiedDeferredParams.transmissionMult;
    float sum4 = 1.0 - min(pow(value7, g_simplifiedDeferredParams.bakedAOPower), 1.0);
    float3 direction2 = normalize(g_cameraPos.xyz - ratio);
    float sum6 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
    float value23 = min(power1 * power1 * 3.2, 1.0);
    float3 ratio1 = power / (power.x + 0.004);
    float3 sum7 = value23 * (ratio1 - 1.0) + 1.0;
    float value28 = max(sum6 * sum6 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
    float factor2 = saturate(product1.x);
    float product14 = sum4 * sum4;
    float value29 = condition1 ? product14 : sum4;
    float value30 = min(value29 * 2.0, 1.0);
    float value36 = min(power1 * 50.0, 1.0);
    bool condition12 = (condition3 ? (condition6 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition1
        ? (TransmissionType == 1 ? 1 : 2) : 0) == (TransmissionType == 1 ? 1 : 2);
    float3 product18 = product4 * (min(value11 * 1.5, 1.0) * value10);

    if (TransmissionType == 2)
    {
        product18 *= value15 * (value10 - 1.0) + 1.0;
    }

    float3 product19 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz * 5.0,
        g_gammaCorrection.x) * g_envLumMultipliers.w;
    float4 factor3 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value40 = max(factor3.yw, factor3.xz);
    float value41 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value40.y, value40.x) : 0.0;
    float3 sum22 = ratio - g_cameraPos.xyz;
    float dotProduct15 = dot(sum22, sum22);
    float product20 = (0.001 < abs(sum22.y) ? sum22.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio2 = (1.0 - exp2(-product20)) * g_fogParamsView.x / product20;
    float product21 = dotProduct15 * rsqrt(dotProduct15);
    float3 product22 = pow(saturate(dot(normalize(sum22), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product23 = max(product21 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
    float blended5 = lerp(1.0
        - min(exp2(-(max(product21 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0, value41);
    float3 product24 = (g_fogParams.m_colorEdgeFog.xyz * blended5
        + lerp(1.0 - min(exp2(-product23), 1.0), 1.0, value41) * product22) * g_fogParams.m_scatterStartEnabled.y;
    float sum23 = 1.0 - blended5 * g_fogParams.m_scatterStartEnabled.y;
    bool condition13 = 0.0 != g_localFogForwardEnable.x;
    float3 value42 = condition13 ? product24 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product24;
    float value43 = condition13 ? sum23 * g_localFogForwardParams.w : sum23;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, dotProduct4, dotProduct5, sum8, blended, dotProduct6,
        sum13, sum16, sum19, sum9, sum10, dotProduct7, dotProduct8, sum14, sum15, sum17, sum18, sum20, sum21;
    float3 direction, direction1;
    float4 shGrid3DSample1;

    if (ShGridQuality == 3)
    {
        direction = normalize(sum);
        dotProduct = dot(-direction2, direction);
        dotProduct2 = dot(direction2, direction);
        dotProduct3 = dot(g_sh9[0].wyz, direction);
        dotProduct4 = dot(g_sh9[1].wyz, direction);
        dotProduct5 = dot(g_sh9[2].wyz, direction);

        float4 product5 = direction.yzzx * direction.xyzz;
        float3 product6 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

        sum8 = product6.x + dot(g_sh9[3], product5);
        sum9 = product6.y + dot(g_sh9[4], product5);
        sum10 = product6.z + dot(g_sh9[5], product5);
    }
    else
    {
        direction1 = normalize(sum.yzx);
        dotProduct1 = dot(-direction2.yzx, direction1);
        dotProduct2 = dot(direction2.yzx, direction1);

        float2 sum11 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, 0.8125), 0.0);
        bool2 condition9 = sum11 < 0.0;
        bool condition10 = condition9.y || condition9.x;
        bool2 condition11 = 1.0 < sum11;

        blended = lerp(saturate((ratio.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition11.y || condition11.x
            || condition10 ? 1.0 : 0.0);
        shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, ShGridQuality <= 1 ? 0.0625 : 0.9375),
            0.0);

        if (ShGridQuality <= 1)
        {
            dotProduct6 = dot(g_sh9[0], float4(1.0, direction1));
            dotProduct7 = dot(g_sh9[1], float4(1.0, direction1));
            dotProduct8 = dot(g_sh9[2], float4(1.0, direction1));

            float4 blended2 = lerp(shGrid3DSample1, g_sh9[0], blended);
            float4 blended3 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, 0.1875), 0.0), g_sh9[1],
                blended);
            float4 blended4 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, 0.3125), 0.0), g_sh9[2],
                blended);
            float dotProduct12 = dot(blended2.yzw, direction1);
            float dotProduct13 = dot(blended3.yzw, direction1);
            float dotProduct14 = dot(blended4.yzw, direction1);

            sum16 = dotProduct12 + blended2.x;
            sum17 = dotProduct13 + blended3.x;
            sum18 = dotProduct14 + blended4.x;
            sum19 = blended2.x - dotProduct12;
            sum20 = blended3.x - dotProduct13;
            sum21 = blended4.x - dotProduct14;

            if (ShGridQuality == 0)
            {
                float4 product7 = direction1.xyyz * direction1.zxyy;
                float sum12 = direction1.z * direction1.z - direction1.x * direction1.x;
                float3 product8 = g_sh9[6].xyz * sum12;
                float3 product9 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended) * sum12;

                sum13 = product9.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, 0.4375), 0.0),
                    g_sh9[3], blended), product7);
                sum14 = product9.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, 0.5625), 0.0),
                    g_sh9[4], blended), product7);
                sum15 = product9.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, 0.6875), 0.0),
                    g_sh9[5], blended), product7);
                dotProduct6 += product8.x + dot(g_sh9[3], product7);
                dotProduct7 += product8.y + dot(g_sh9[4], product7);
                dotProduct8 += product8.z + dot(g_sh9[5], product7);
                sum19 += sum13;
            }
        }
    }

    if (ShGridQuality == 3)
    {
        sum19 = sum8 + (g_sh9[0].x - dotProduct3);
    }
    else if (ShGridQuality == 0)
    {
        sum20 += sum14;
    }

    if (ShGridQuality == 3)
    {
        sum20 = sum9 + (g_sh9[1].x - dotProduct4);
    }
    else if (ShGridQuality == 0)
    {
        sum21 += sum15;
    }

    float3 value21;

    if (ShGridQuality == 3)
    {
        sum21 = sum10 + (g_sh9[2].x - dotProduct5);
        direction1 = direction.yzx;
    }
    else
    {
        value21 = direction1 * -(dotProduct1 * 2.0);
    }

    if (ShGridQuality == 3)
    {
        value21 = direction.yzx * -(dotProduct * 2.0);
    }

    float3 sum5 = value21 - direction2.yzx;
    float value22 = abs(dotProduct2);
    float value27 = abs(dotProduct2) * 2.0;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, factor2 * (sum5.zxy - sum * value) + direction1.zxy,
        (min(value27, 1.0) * 0.5 + 0.5) * value28);
    float3 product13 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum6, abs(dotProduct2)), 0.0, 0.0));
    float blended6 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power1);
    float blended7 = lerp(blended6, min(blended6, 0.045), condition8 ? 1.0 : 0.0);
    float factor4 = saturate(envBRDFLutSample.z - value23);
    float factor5 = saturate(value30 + pow(value30 + abs(dotProduct2), exp2(product2 * 8.0 - 1.0)) - 1.0);
    float value13, value17, value18, value19;
    float2 factor1;
    float4 depthBasedEffectsTextureSample;
    int value14;

    if (EnableShadows)
    {
        float value6 = g_enableSSshadows ? 1.0 : 0.0;
        float value8 = condition1 ? (condition.w ? 0.0 : value6) : value6;

        value13 = condition3 ? (condition4 ? saturate(1.0 - value9) * value8 : value8) : value8;
        value14 = condition3 ? 1 : condition1 ? (condition.y ? 0 : 1) : 0;

        float4 ssShadowMapSample = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));

        depthBasedEffectsTextureSample = tex2Dlod(g_depthBasedEffectsTextureSmlSampler, float4(product, 0.0, 0.0));

        float factor = saturate((condition1 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0) * ssShadowMapSample.z);

        factor1 = saturate(ssShadowMapSample.xy);
        value18 = min(factor + factor1.x, 1.0);
        value19 = max(factor, factor1.x);
    }
    else if (CloudsShadowMode != 0)
    {
        float product3 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;

        if (CloudsShadowMode == 1)
        {
            value17 = saturate(product3);
        }
        else
        {
            value17 = saturate(product3
                + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w * g_cloudsShadowParams.y);
        }
    }

    float value59;

    if (EnableShadows)
    {
        value59 = (1.0 - max(value13 - depthBasedEffectsTextureSample.z * value13, value14 != 0 ? value19 : value18))
            * (1.0 - factor1.y);
    }
    else if (CloudsShadowMode != 0)
    {
        value59 = 1.0 - value17;
    }

    float value20, value60;

    if (CloudsShadowMode != 0 || EnableShadows)
    {
        value60 = min(value16, min(sum3, value59));
    }
    else
    {
        value20 = min(value16, sum3);
    }

    float dotProduct9, dotProduct10, dotProduct11, blended1;

    if (ShGridQuality == 2)
    {
        blended1 = lerp(dot(shGrid3DSample1, float4(1.0, direction1)), 1.0, blended);
        dotProduct9 = dot(g_sh9[0].yzw, direction1);
        dotProduct10 = dot(g_sh9[1].yzw, direction1);
        dotProduct11 = dot(g_sh9[2].yzw, direction1);
    }
    else if (ShGridQuality == 0)
    {
        sum16 += sum13;
    }

    if (ShGridQuality == 2)
    {
        sum16 = dotProduct9 + g_sh9[0].x;
    }
    else if (ShGridQuality == 3)
    {
        sum16 = sum8 + (dotProduct3 + g_sh9[0].x);
    }
    else if (ShGridQuality == 0)
    {
        sum17 += sum14;
    }

    if (ShGridQuality == 2)
    {
        sum17 = dotProduct10 + g_sh9[1].x;
    }
    else if (ShGridQuality == 3)
    {
        sum17 = sum9 + (dotProduct4 + g_sh9[1].x);
    }
    else if (ShGridQuality == 0)
    {
        sum18 += sum15;
    }

    if (ShGridQuality == 2)
    {
        sum18 = dotProduct11 + g_sh9[2].x;
    }
    else if (ShGridQuality == 3)
    {
        sum18 = sum10 + (dotProduct5 + g_sh9[2].x);
    }

    float value24 = max(sum16, 0.0001);
    float value25 = max(sum17, 0.0001);
    float value26 = max(sum18, 0.0001);
    float product10 = sum4 * value24;
    float product11 = sum4 * value25;
    float product12 = sum4 * value26;

    if (ShGridQuality == 2)
    {
        product10 *= blended1;
        product11 *= blended1;
        product12 *= blended1;
    }

    float product15 = power.x * (product10 * g_sunLight.m_ambientTint.x);
    float product16 = power.y * (product11 * g_sunLight.m_ambientTint.y);
    float product17 = power.z * (product12 * g_sunLight.m_ambientTint.z);
    float value37;

    if (ShGridQuality != 2)
    {
        value37 = max(sum19, 0.0001);
    }
    else
    {
        value37 = blended1 * max(g_sh9[0].x - dotProduct9, 0.0001);
    }

    float value38;

    if (ShGridQuality != 2)
    {
        value38 = max(sum20, 0.0001);
    }
    else
    {
        value38 = blended1 * max(g_sh9[1].x - dotProduct10, 0.0001);
    }

    float value39;

    if (ShGridQuality != 2)
    {
        value39 = max(sum21, 0.0001);
    }
    else
    {
        value39 = blended1 * max(g_sh9[2].x - dotProduct11, 0.0001);
    }

    float value31;

    if (ShGridQuality <= 1)
    {
        blended1 = min(value24 / max(dotProduct6, 0.0001), 1.0);
        value31 = min(value25 / max(dotProduct7, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value31 = blended1;
    }

    float value32;

    if (ShGridQuality <= 1)
    {
        value32 = min(value26 / max(dotProduct8, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value32 = blended1;
    }

    float value33;

    if (ShGridQuality != 3)
    {
        value33 = product13.x * blended1;
    }
    else
    {
        value33 = product13.x;
    }

    float value34;

    if (ShGridQuality != 3)
    {
        value34 = product13.y * value31;
    }
    else
    {
        value34 = product13.y;
    }

    float value35;

    if (ShGridQuality != 3)
    {
        value35 = product13.z * value32;
    }
    else
    {
        value35 = product13.z;
    }

    float product25 = sum7.x * lerp(product15, value33 * 0.125, factor5);
    float product26 = sum7.y * lerp(product16, value34 * 0.125, factor5);
    float product27 = sum7.z * lerp(product17, value35 * 0.125, factor5);
    float sum24 = blended7 * product25 * value36
        + (product15 * factor4 + (condition8 ? (condition12 ? product14 * (product18.x * value37) : 0.0) : 0.0));
    float sum25 = blended7 * product26 * value36
        + (product16 * factor4 + (condition8 ? (condition12 ? product14 * (product18.y * value38) : 0.0) : 0.0));
    float sum26 = blended7 * product27 * value36
        + (product17 * factor4 + (condition8 ? (condition12 ? product14 * (product18.z * value39) : 0.0) : 0.0));

    if (CloudsShadowMode == 0 && !EnableShadows)
    {
        if (0.0 < value20)
        {
            float3 product28 = g_HDRParams.y * g_sunLight.m_color.xyz;
            float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
            float dotProduct16 = dot(direction1.zxy, -g_sunLight.m_dir);
            float factor6 = saturate(dotProduct16);
            float factor7 = saturate(dot(direction1.zxy, direction3));
            float dotProduct17 = dot(-g_sunLight.m_dir, direction3);
            bool condition14 = g_lightingQuality >= 2;
            float sum27 = sum6 * sum6 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
            float3 value44 = condition14 ? ratio1 * power1 + (1.0 - power1) : sum7;
            float value45 = condition14 ? power1 : value23;
            float value46 = max(sum27, 0.01597927);
            float product29 = value46 * value46;
            float product30 = product29 * product29;
            float sum28 = (factor7 * product30 - factor7) * factor7 + 1.0;
            float ratio3 = product30 / (sum28 * sum28 * 3.1415925);
            float product31 = sum27 * sum27;
            float product32 = product31 * 0.5;
            float sum29 = 1.0 - product31 * 0.5;
            float value47 = condition14 ? 0.25 / max(value22, factor6) : 0.25
                / ((value22 * sum29 + product32) * (factor6 * sum29 + product32) + 1.1755e-38);
            float value48 = exp2(dotProduct17 * (dotProduct17 * -5.55473 - 6.98316));
            float3 value49 = condition14 ? value44 * lerp(power1, 1.0, value48) : (1.0 - power1 * value44) * value48
                + value44 * power1;
            float sum30 = sum27 * (dotProduct17 * dotProduct17) * 2.5 - 1.0;
            float value50 = exp2(value22 * (value22 * -5.55473 - 6.98316));
            float value51 = exp2(factor6 * (factor6 * -5.55473 - 6.98316));
            float product33 = (condition14 ? 0.3183099 : (sum30 * value51 + 1.0) * (sum30 * value50 + 1.0) * 0.3183099)
                * (1.0 - value45);
            float value57;
            float2 value58;

            if (condition8)
            {
                float factor8 = saturate(dot(direction2, g_sunLight.m_dir));
                float3 product34 = (value15
                    * (value10 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0) - 1.0) + 1.0)
                    * value10;
                float3 product35 = product4 * product34;
                float sum33 = 1.0 - value12 * g_simplifiedDeferredParams.transmissionMult;
                float product38, sum35, value52;
                float3 product41;

                if (TransmissionType == 2)
                {
                    float sum31 = dotProduct16 * 0.5 + 0.5;
                    float3 sum32 = 1.0 - product34 * product4;
                    float3 product36 = sum32 * 4.0;
                    float sum34 = sum33 * 0.2 + 0.8;
                    float product37 = sum34 * sum34;

                    product38 = product37 * product37;
                    sum35 = (factor8 * product38 - factor8) * factor8 + 1.0;
                    product41 = (factor6 * sum32 + product35)
                        * (min(sum31 * sum31 + 0.75, 1.0) * product36 - product36 + 1.0);
                }
                else
                {
                    value52 = factor8 * factor8;
                }

                if (TransmissionType == 2)
                {
                    value52 = product38 / (sum35 * sum35 * 3.1415925);
                }

                float3 product39 = saturate(-dotProduct16) * (value52 * product35);
                float value54;

                if (TransmissionType == 1)
                {
                    value54 = factor6 * sum33 + product4;
                }
                else
                {
                    value54 = product41.x;
                }

                float product43 = value11 * (value54 - factor6);
                float value53;
                float3 product40, product42;

                if (TransmissionType == 1)
                {
                    product40 = product39 * 0.47746485;
                    product42 = product34 * 0.3183099;
                    value53 = product40.x;
                }
                else
                {
                    value53 = product39.x;
                }

                float value55;

                if (TransmissionType == 1)
                {
                    value55 = product42.x;
                }
                else
                {
                    value55 = 0.3183099;
                }

                float2 value56;

                if (TransmissionType == 1)
                {
                    value56 = (product43 + product40.yz) * product42.yz;
                }
                else
                {
                    value56 = (value11 * (product41.yz - factor6) + product39.yz) * 0.3183099;
                }

                value57 = condition12 ? (product43 + value53) * value55 : 0.0;
                value58 = condition12 ? value56 : 0.0;
            }
            else
            {
                value57 = 0.0;
                value58 = 0.0;
            }

            float3 sum36 = power * max(factor6 * product33, 0.0) + factor6 * (value36 * (ratio3 * value47) * value49);
            float2 product44 = product28.yz * (value58 + sum36.yz) * value20;

            sum24 += product28.x * (value57 + sum36.x) * value20;
            sum25 += product44.x;
            sum26 += product44.y;
        }
    }
    else if (0.0 < value60)
    {
        float3 product45 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float3 direction4 = normalize(direction2 - g_sunLight.m_dir);
        float dotProduct18 = dot(direction1.zxy, -g_sunLight.m_dir);
        float factor9 = saturate(dotProduct18);
        float factor10 = saturate(dot(direction1.zxy, direction4));
        float dotProduct19 = dot(-g_sunLight.m_dir, direction4);
        bool condition15 = g_lightingQuality >= 2;
        float sum37 = sum6 * sum6 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
        float3 value61 = condition15 ? ratio1 * power1 + (1.0 - power1) : sum7;
        float value62 = condition15 ? power1 : value23;
        float value63 = max(sum37, 0.01597927);
        float product46 = value63 * value63;
        float product47 = product46 * product46;
        float sum38 = (factor10 * product47 - factor10) * factor10 + 1.0;
        float ratio4 = product47 / (sum38 * sum38 * 3.1415925);
        float product48 = sum37 * sum37;
        float product49 = product48 * 0.5;
        float sum39 = 1.0 - product48 * 0.5;
        float value64 = condition15 ? 0.25 / max(value22, factor9) : 0.25
            / ((value22 * sum39 + product49) * (factor9 * sum39 + product49) + 1.1755e-38);
        float value65 = exp2(dotProduct19 * (dotProduct19 * -5.55473 - 6.98316));
        float3 value66 = condition15 ? value61 * lerp(power1, 1.0, value65) : (1.0 - power1 * value61) * value65
            + value61 * power1;
        float sum40 = sum37 * (dotProduct19 * dotProduct19) * 2.5 - 1.0;
        float value67 = exp2(value22 * (value22 * -5.55473 - 6.98316));
        float value68 = exp2(factor9 * (factor9 * -5.55473 - 6.98316));
        float product50 = (1.0 - value62)
            * (condition15 ? 0.3183099 : (sum40 * value68 + 1.0) * (sum40 * value67 + 1.0) * 0.3183099);
        float value77, value76, value75;

        if (condition8)
        {
            float factor11 = saturate(dot(direction2, g_sunLight.m_dir));
            float3 product51 = (value15
                * (value10 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0) - 1.0) + 1.0)
                * value10;
            float3 product52 = product4 * product51;
            float sum43 = 1.0 - value12 * g_simplifiedDeferredParams.transmissionMult;
            float product55, sum45, value69;
            float3 product58;

            if (TransmissionType == 2)
            {
                float sum41 = dotProduct18 * 0.5 + 0.5;
                float3 sum42 = 1.0 - product51 * product4;
                float3 product53 = sum42 * 4.0;
                float sum44 = sum43 * 0.2 + 0.8;
                float product54 = sum44 * sum44;

                product55 = product54 * product54;
                sum45 = (factor11 * product55 - factor11) * factor11 + 1.0;
                product58 = (factor9 * sum42 + product52)
                    * (min(sum41 * sum41 + 0.75, 1.0) * product53 - product53 + 1.0);
            }
            else
            {
                value69 = factor11 * factor11;
            }

            if (TransmissionType == 2)
            {
                value69 = product55 / (sum45 * sum45 * 3.1415925);
            }

            float3 product56 = saturate(-dotProduct18) * (value69 * product52);
            float value71;

            if (TransmissionType == 1)
            {
                value71 = factor9 * sum43 + product4;
            }
            else
            {
                value71 = product58.z;
            }

            float product60 = value11 * (value71 - factor9);
            float value70;
            float2 product62;
            float3 product57, product59;

            if (TransmissionType == 1)
            {
                product57 = product56 * 0.47746485;
                product59 = product51 * 0.3183099;
                product62 = (product60 + product57.yz) * product59.yz;
            }
            else
            {
                value70 = product56.z;
            }

            float value72;

            if (TransmissionType == 1)
            {
                value70 = product57.x;
            }
            else
            {
                value72 = 0.3183099;
            }

            float2 product61;

            if (TransmissionType == 1)
            {
                value72 = product59.x;
            }
            else
            {
                product61 = (value11 * (product58.xy - factor9) + product56.xy) * 0.3183099;
            }

            float value73, value74;

            if (TransmissionType == 1)
            {
                value73 = product62.x;
            }
            else
            {
                value73 = product61.y;
                value74 = product61.x;
            }

            if (TransmissionType == 1)
            {
                value74 = product62.y;
            }

            value77 = condition12 ? (product60 + value70) * value72 : 0.0;
            value76 = condition12 ? value73 : 0.0;
            value75 = condition12 ? value74 : 0.0;
        }
        else
        {
            value77 = 0.0;
            value76 = 0.0;
            value75 = 0.0;
        }

        float value78;

        if (TransmissionType == 2)
        {
            value78 = value75;
        }
        else
        {
            value78 = value77;
            value77 = value75;
        }

        float3 sum46 = power * max(factor9 * product50, 0.0) + factor9 * (value36 * (ratio4 * value64) * value66);

        sum25 += product45.y * (value76 + sum46.y) * value60;
        sum26 += product45.z * (value77 + sum46.z) * value60;
        sum24 += product45.x * (value78 + sum46.x) * value60;
    }

    output.sv_target0 = float4((product19.x + sum24) * value43 + value42.x, (product19.y + sum25) * value43
        + value42.y, (product19.z + sum26) * value43 + value42.z, 0.0);

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input, uniform int CloudsShadowMode, uniform bool EnableLocalShadows,
    uniform bool EnableShadows, uniform int ShGridQuality, uniform bool SimplifiedDeferred,
    uniform int TransmissionType)
{
    PS_OUTPUT output;
    float2 product = saturate(input.texcoord1) * g_DRRParams.xy;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float3 power = pow(gBufferChannel2Sample.xyz, g_gammaCorrection.x);
    float3 sum = gBufferChannel1Sample.xyz * 2.0 - 1.0;
    float value1 = ceil(gBufferChannel0Sample.w * 255.0);
    float value2 = value1 >= 128.0 ? value1 - 128.0 : value1;
    float value3 = value2 >= 64.0 ? value2 - 64.0 : value2;
    float value4 = value3 >= 32.0 ? value3 - 32.0 : value3;
    float value5 = float(int(value4) / 8);
    float sum1 = value4 - value5 * 8.0;
    float4 transformed = mul(float4(float3(input.texcoord1 - g_TAAParams.xy, 1.0
        / abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)), 1.0),
        g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    bool condition2 = sum1 == 6.0;

    output.sv_target0.w = 0.0;

    float3 product1;

    if (EnableLocalShadows && !SimplifiedDeferred)
    {
        product1 = log2(gBufferChannel2Sample.xyz) * g_gammaCorrection.x;
    }

    bool condition9;
    float value, dotProduct3, dotProduct4, dotProduct5, sum9, product179, sum10, sum11, product180, product181;
    float3 direction, direction1;

    if (ShGridQuality != 3 || !SimplifiedDeferred)
    {
        value = rsqrt(dot(sum.yzx, sum.yzx));
        direction1 = normalize(sum.yzx);

        if (!SimplifiedDeferred)
        {
            condition9 = gBufferChannel2Sample.w == (EnableLocalShadows ? 0.007843138 : 0.003921569) && condition2;

            if (EnableLocalShadows)
            {
                if (condition9)
                {
                    float power3 = pow(gBufferChannel0Sample.x, g_gammaCorrection.x);
                    float sum115 = 1.0 - gBufferChannel1Sample.w;
                    float3 product155 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction9 = normalize(g_cameraPos.xyz - ratio);
                    float dotProduct48 = dot(direction9.yzx, direction1);
                    float3 sum116 = direction9.yzx - direction1 * dotProduct48;
                    float dotProduct49 = dot(sum116.zxy, sum116.zxy);
                    float3 direction10 = normalize(sum116.zxy);
                    float value169 = max(1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y, 0.003921569);
                    float dotProduct50 = dot(direction1.zxy, direction10);
                    float sum117 = 1.5707963 - abs(dotProduct48) * 0.156583;
                    float value170 = sqrt(1.0 - abs(dotProduct48));
                    float sum118 = 1.5707963
                        - (dotProduct48 >= 0.0 ? sum117 * value170 : 3.1415925 - sum117 * value170);
                    float sum119 = 1.5707963 - abs(dotProduct50) * 0.156583;
                    float sum120 = 1.0 - abs(dotProduct50);
                    float value171 = sqrt(sum120);
                    float product156 = value171 * sum119;
                    float value172 = cos(abs(sum118
                        - (1.5707963 - (dotProduct50 >= 0.0 ? product156 : 3.1415925 - sum119 * value171))) * 0.5);
                    float3 sum121 = direction10.yzx - dotProduct50 * direction1;
                    float2 sum122 = rsqrt(dot(sum121.zxy, sum121.zxy) * dotProduct49 + 0.0001)
                        * dot(sum121.zxy, sum116.zxy) * float2(0.5, 17.0) + float2(0.5, -16.78);
                    float value173 = sqrt(saturate(sum122.x));
                    float product157 = value169 * value169;
                    float sum123 = value169 * value169 + 0.2;
                    float sum124 = product157 * 2.0;
                    float sum125 = product157 * 2.0 + 0.2;
                    float2 sum126 = dotProduct48 + dotProduct50 + float2(0.07, -0.14);
                    float2 product158 = sum126 * sum126 * -0.5;
                    float value174 = exp2(product158.x / (sum123 * sum123) * 1.442695);
                    float sum127 = 1.0 - sqrt(saturate(dot(direction9, direction10) * 0.5 + 0.5));
                    float product159 = sum127 * sum127;
                    float product160 = value173 * (value174 / (sum123 * 2.5066283))
                        * (sum127 * (product159 * product159) * 0.9534794 + 0.04652057);
                    float ratio10 = exp2(product158.y / (sum125 * sum125) * 1.442695) / (sum125 * 2.5066283);
                    float sum128 = 1.0 - value172 * 0.25;
                    float product161 = sum128 * sum128;
                    float sum129 = sum128 * (product161 * product161) * 0.9534794 + 0.04652057;
                    float3 value175 = exp2(product1 * (0.8 / value172));
                    float value176 = exp2(sum122.y * 1.442695);
                    float sum130 = 1.0 - sum129;
                    float product162 = sum130 * sum130;
                    float3 sum131 = product160 * 0.0875 + value176
                        * (ratio10 * (sum129 * product162 * (value175 * value175))) * 0.35;
                    float value177 = min((dot(direction10, direction10) + 1.0) * 0.25, 1.0);
                    float3 value178 = sqrt(power);
                    float3 product163 = min(-(power3 * (lerp(value177, sum120, 0.33) * 0.3183099) * value178 * 1.25
                        + sum131), 0.0) * -3.1415925;
                    float dotProduct51 = dot(g_sh9[0].wyz, direction10);
                    float dotProduct52 = dot(g_sh9[1].wyz, direction10);
                    float dotProduct53 = dot(g_sh9[2].wyz, direction10);
                    float4 product164 = direction10.yzzx * direction10.xyzz;
                    float3 product165 = g_sh9[6].xyz * (direction10.x * direction10.x - direction10.y * direction10.y);

                    product179 = product163.x
                        * (sum115 * max(product165.x + dot(g_sh9[3], product164) + (dotProduct51 + g_sh9[0].x),
                        0.0001));
                    product180 = product163.y
                        * (sum115 * max(product165.y + dot(g_sh9[4], product164) + (dotProduct52 + g_sh9[1].x),
                        0.0001));
                    product181 = product163.z
                        * (sum115 * max(product165.z + dot(g_sh9[5], product164) + (dotProduct53 + g_sh9[2].x),
                        0.0001));

                    if (EnableShadows)
                    {
                        float3 factor27 = saturate(tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0)).xyz);
                        float product154 = (1.0 - min(factor27.z + factor27.x, 1.0)) * (1.0 - factor27.y);

                        if (0.0 < product154)
                        {
                            float dotProduct55 = dot(direction1.zxy, -g_sunLight.m_dir);
                            float sum145 = 1.5707963 - abs(dotProduct55) * 0.156583;
                            float sum146 = 1.0 - abs(dotProduct55);
                            float value185 = sqrt(sum146);
                            float product182 = value185 * sum145;
                            float value186 = cos(abs(sum118
                                - (1.5707963 - (dotProduct55 >= 0.0 ? product182 : 3.1415925 - sum145 * value185)))
                                * 0.5);
                            float3 sum147 = -dotProduct55 * direction1 - g_sunLight.m_dir.yzx;
                            float product183 = rsqrt(dot(sum147.zxy, sum147.zxy) * dotProduct49 + 0.0001)
                                * dot(sum147.zxy, sum116.zxy);
                            float3 sum148 = product183 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                            float value187 = sqrt(saturate(sum148.x));
                            float3 sum149 = dotProduct48 + dotProduct55 + float3(0.07, -0.035, -0.14);
                            float3 product184 = sum149 * sum149 * -0.5;
                            float product185 = product184.x / (product157 * product157) * 1.442695;
                            float4 product186 = product157 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
                            float sum150 = 1.0 - sqrt(saturate(dot(direction9, -g_sunLight.m_dir) * 0.5 + 0.5));
                            float product187 = sum150 * sum150;
                            float product188 = value187 * (exp2(product185) / product186.y)
                                * (sum150 * (product187 * product187) * 0.9534794 + 0.04652057);
                            float2 ratio14 = float2(1.19, 0.8) / value186;
                            float ratio15 = 1.0 / (value186 * 0.36 + ratio14.x);
                            float product189 = (ratio15 * (0.6 - product183 * 0.8) + 1.0) * value187;
                            float ratio16 = exp2(product184.y / (product186.x * product186.x) * 1.442695)
                                / product186.z;
                            float sum151 = 1.0 - value186 * sqrt(1.0 - product189 * product189);
                            float product190 = sum151 * sum151;
                            float product191 = ratio15 * product189;
                            float3 product192 = product1 * (sqrt(1.0 - product191 * product191) * 0.5 / value186);
                            float2 value188 = exp2(sum148.yz * 1.442695);
                            float sum152 = 1.0 - (sum151 * (product190 * product190) * 0.9534794 + 0.04652057);
                            float3 sum153 = product188 * 0.25 + gBufferChannel0Sample.z
                                * (value188.x * (ratio16 * (exp2(product192) * (sum152 * sum152))));
                            float value189 = exp2(product184.z / (sum124 * sum124) * 1.442695);
                            float sum154 = 1.0 - value186 * 0.25;
                            float product193 = sum154 * sum154;
                            float sum155 = sum154 * (product193 * product193) * 0.9534794 + 0.04652057;
                            float3 value190 = exp2(product1 * ratio14.y);
                            float sum156 = 1.0 - sum155;
                            float3 sum157 = sum155 * (sum156 * sum156) * (value190 * value190)
                                * (value189 / product186.w) * value188.y + sum153;
                            float factor29 = saturate((dot(direction10, -g_sunLight.m_dir) + 1.0) * 0.25);
                            float3 product194 = product155
                                * -min(-(value178 * (power3 * (lerp(factor29, sum146, 0.33) * 0.3183099)) + sum157),
                                0.0) * (sum115 * product154);

                            product179 += product194.x;
                            product180 += product194.y;
                            product181 += product194.z;
                        }
                    }
                    else
                    {
                        float dotProduct54 = dot(direction1.zxy, -g_sunLight.m_dir);
                        float sum132 = 1.5707963 - abs(dotProduct54) * 0.156583;
                        float sum133 = 1.0 - abs(dotProduct54);
                        float value179 = sqrt(sum133);
                        float product166 = value179 * sum132;
                        float value180 = cos(abs(sum118
                            - (1.5707963 - (dotProduct54 >= 0.0 ? product166 : 3.1415925 - sum132 * value179))) * 0.5);
                        float3 sum134 = -dotProduct54 * direction1 - g_sunLight.m_dir.yzx;
                        float product167 = rsqrt(dot(sum134.zxy, sum134.zxy) * dotProduct49 + 0.0001)
                            * dot(sum134.zxy, sum116.zxy);
                        float3 sum135 = product167 * float3(0.5, -3.65, 17.0) + float3(0.5, -3.98, -16.78);
                        float value181 = sqrt(saturate(sum135.x));
                        float3 sum136 = dotProduct48 + dotProduct54 + float3(0.07, -0.035, -0.14);
                        float3 product168 = sum136 * sum136 * -0.5;
                        float product169 = product168.x / (product157 * product157) * 1.442695;
                        float4 product170 = product157 * float4(0.5, 2.5066283, 1.2533141, 5.0132565);
                        float sum137 = 1.0 - sqrt(saturate(dot(direction9, -g_sunLight.m_dir) * 0.5 + 0.5));
                        float product171 = sum137 * sum137;
                        float product172 = value181 * (exp2(product169) / product170.y)
                            * (sum137 * (product171 * product171) * 0.9534794 + 0.04652057);
                        float2 ratio11 = float2(1.19, 0.8) / value180;
                        float ratio12 = 1.0 / (value180 * 0.36 + ratio11.x);
                        float product173 = (ratio12 * (0.6 - product167 * 0.8) + 1.0) * value181;
                        float ratio13 = exp2(product168.y / (product170.x * product170.x) * 1.442695) / product170.z;
                        float sum138 = 1.0 - value180 * sqrt(1.0 - product173 * product173);
                        float product174 = sum138 * sum138;
                        float product175 = ratio12 * product173;
                        float3 product176 = product1 * (sqrt(1.0 - product175 * product175) * 0.5 / value180);
                        float2 value182 = exp2(sum135.yz * 1.442695);
                        float sum139 = 1.0 - (sum138 * (product174 * product174) * 0.9534794 + 0.04652057);
                        float3 sum140 = product172 * 0.25 + gBufferChannel0Sample.z
                            * (value182.x * (ratio13 * (exp2(product176) * (sum139 * sum139))));
                        float value183 = exp2(product168.z / (sum124 * sum124) * 1.442695);
                        float sum141 = 1.0 - value180 * 0.25;
                        float product177 = sum141 * sum141;
                        float sum142 = sum141 * (product177 * product177) * 0.9534794 + 0.04652057;
                        float3 value184 = exp2(product1 * ratio11.y);
                        float sum143 = 1.0 - sum142;
                        float3 sum144 = sum142 * (sum143 * sum143) * (value184 * value184) * (value183 / product170.w)
                            * value182.y + sum140;
                        float factor28 = saturate((dot(direction10, -g_sunLight.m_dir) + 1.0) * 0.25);
                        float3 product178 = sum115
                            * (product155 * -min(-(value178 * (power3 * (lerp(factor28, sum133, 0.33) * 0.3183099))
                            + sum144), 0.0));

                        product179 += product178.x;
                        product180 += product178.y;
                        product181 += product178.z;
                    }
                }
                else
                {
                    float value191, sum159;
                    float2 factor31;
                    float4 ssShadowMapSample1, depthBasedEffectsTextureSample1;

                    if (EnableShadows)
                    {
                        value191 = g_enableSSshadows ? 1.0 : 0.0;
                        ssShadowMapSample1 = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
                        depthBasedEffectsTextureSample1 = tex2Dlod(g_depthBasedEffectsTextureSmlSampler,
                            float4(product, 0.0, 0.0));
                        factor31 = saturate(ssShadowMapSample1.xy);
                        sum159 = 1.0 - factor31.y;
                    }

                    bool3 condition33 = sum1 == float3(3.0, 7.0, 4.0);
                    bool condition34 = condition33.y || condition33.x;
                    float value193 = condition34 ? gBufferChannel1Sample.w * g_SSAOParams[0].y
                        : gBufferChannel1Sample.w;
                    bool condition35 = condition2 || sum1 == 5.0 || condition33.z;
                    bool condition36 = g_lightingQuality < 2;
                    bool condition37 = value5 == 1.0;
                    float value195 = condition37 ? 0.0 : gBufferChannel0Sample.z;
                    bool condition38 = condition36 && 0.01 < value195;
                    float sum158 = 1.0 - gBufferChannel0Sample.z;
                    float value196 = condition35 ? value195 : condition34 ? gBufferChannel0Sample.z : 0.0;
                    int value197 = condition35 ? (condition38 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition34
                        ? (TransmissionType == 1 ? 1 : 2) : 0;
                    float value198 = condition35 ? (condition37 ? sum158 : 1.0) : 1.0;
                    bool condition39 = gBufferChannel2Sample.w == 0.003921569 && condition2;
                    float value200 = condition39 ? g_SSAOParams[2].x : condition35 ? g_SSAOParams[2].x : condition34
                        ? g_SSAOParams[0].x : 0.0;
                    float power4 = pow(condition39 ? 0.23137255 : condition34
                        ? (condition33.y ? 0.23137255 : gBufferChannel0Sample.x) : gBufferChannel0Sample.x,
                        g_gammaCorrection.x);
                    float product195 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                    float value206;

                    if (g_enableSSAO)
                    {
                        value206 = min(1.0 - value193, value200
                            * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler, float4(product, 0.0, 0.0)).x - 1.0)
                            + 1.0);
                    }
                    else
                    {
                        value206 = 1.0 - value193;
                    }

                    float value202, value205, value194;
                    float4 speedTreePropertyAtlasSample2;

                    if (!EnableShadows)
                    {
                        speedTreePropertyAtlasSample2 = tex2Dlod(g_speedTreePropertiesSampler,
                            float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                        value194 = condition34 ? speedTreePropertyAtlasSample2.w : 0.0;
                        value202 = min(value198, 1.0);
                    }
                    else
                    {
                        float value192 = condition34 ? (condition33.y ? 0.0 : value191) : value191;
                        float value199 = condition35 ? (condition36 ? saturate(1.0 - value195) * value192 : value192)
                            : value192;
                        int value201 = condition39 ? 1 : condition35 ? 1 : condition34 ? (sum1 == 2.0 ? 0 : 1) : 0;
                        float factor30 = saturate((condition34 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0)
                            * ssShadowMapSample1.z);
                        float value203 = min(factor30 + factor31.x, 1.0);
                        float value204 = max(factor30, factor31.x);

                        value205 = min(value198,
                            (1.0 - max(value201 != 0 ? value204 : value203, value199
                            - depthBasedEffectsTextureSample1.z * value199)) * sum159);
                    }

                    if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition2)
                    {
                        float3 product196 = g_HDRParams.y * g_sunLight.m_color.xyz;
                        float3 direction11 = normalize(g_cameraPos.xyz - ratio);
                        float3 direction12 = normalize(direction11 - g_sunLight.m_dir);
                        float dotProduct56 = dot(-direction11.yzx, direction1);
                        float3 sum160 = direction1 * -(dotProduct56 * 2.0) - direction11.yzx;
                        float dotProduct57 = dot(direction11.yzx, direction1);
                        float factor32 = saturate(dot(direction1.zxy, -g_sunLight.m_dir));
                        float factor33 = saturate(dot(direction1.zxy, direction12));
                        float dotProduct58 = dot(-g_sunLight.m_dir, direction12);
                        float sum161 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                        float4 envBRDFLutSample3 = tex2Dlod(g_EnvBRDFLutSampler,
                            float4(float2(sum161, abs(dotProduct57)), 0.0, 0.0));
                        float blended33 = lerp(envBRDFLutSample3.y, envBRDFLutSample3.x, power4);
                        float sum162 = power4 * 0.96 + 0.04;
                        float3 blended34 = lerp(sum162, power, power4);
                        float product197 = sum161 * sum161;
                        float product198 = abs(dotProduct57) * abs(dotProduct57);
                        float value207 = max(1.0 - product197 * product197, 0.001);
                        float sum163 = 1.0001 - abs(dotProduct57) * abs(dotProduct57);
                        float product199 = sum163 * sum163;
                        float product200 = -(product198 / sum163) / value207 * 1.442695;
                        float blended35 = lerp(blended33, (exp2(product200) * 4.0 / product199 + 1.0)
                            / (value207 * 4.0 + 1.0) * envBRDFLutSample3.x, value196);
                        float sum172 = min(abs(dotProduct57) * 2.0, 1.0) * 0.5 + 0.5;
                        float value211 = max(product197 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                        float4 pMREMSample5 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                            saturate(gBufferChannel0Sample.y * 1.35) * (sum160.zxy - sum * value) + direction1.zxy,
                            sum172 * value211);
                        float3 product210 = exp2(pMREMSample5.w * 9.0) * (pMREMSample5.xyz * pMREMSample5.xyz);
                        float3 product211 = product210 * 0.125;
                        float value212 = condition34 ? value206 * value206 : value206;
                        float factor34 = saturate(value212 * 2.0);
                        float factor35 = saturate(factor34
                            + pow(factor34 + abs(dotProduct57), exp2(product195 * 8.0 - 1.0)) - 1.0);
                        float factor38 = saturate(envBRDFLutSample3.z - sum162);
                        float value222 = condition39 ? 0.0 : 1.0;
                        float4 factor39 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                        float2 value233 = max(factor39.yw, factor39.xz);
                        float value234 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value233.y, value233.x)
                            * saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                            * g_fogParams.m_scatterStartEnabled.w) : 0.0;
                        float3 sum188 = ratio - g_cameraPos.xyz;
                        float dotProduct62 = dot(sum188, sum188);
                        float product235 = (0.001 < abs(sum188.y) ? sum188.y : 0.001)
                            * g_fogParams.m_densityHeightFalloffDistance.y;
                        float ratio19 = (1.0 - exp2(-product235)) * g_fogParamsView.x / product235;
                        float product236 = dotProduct62 * rsqrt(dotProduct62);
                        float3 product237 = pow(saturate(dot(normalize(sum188), -g_sunLight.m_dir)),
                            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                        float product238 = max(product236 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio19;
                        float blended45 = lerp(1.0
                            - min(exp2(-(max(product236 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
                            * ratio19)), 1.0), 1.0, value234);
                        float3 product239 = (g_fogParams.m_colorEdgeFog.xyz * blended45
                            + lerp(1.0 - min(exp2(-product238), 1.0), 1.0, value234) * product237)
                            * g_fogParams.m_scatterStartEnabled.y;
                        float sum189 = 1.0 - blended45 * g_fogParams.m_scatterStartEnabled.y;
                        bool condition45 = 0.0 != g_localFogForwardEnable.x;
                        float3 value235 = condition45 ? product239 * g_localFogForwardParams.w
                            + g_localFogForwardParams.xyz : product239;
                        float value236 = condition45 ? sum189 * g_localFogForwardParams.w : sum189;
                        float blended36, dotProduct59, sum169, dotProduct60, dotProduct61, sum170, sum171;
                        float2 sum164;
                        float4 shGrid3DSample8;

                        if (ShGridQuality != 3)
                        {
                            sum164 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                            shGrid3DSample8 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum164, 0.8125), 0.0);

                            bool2 condition40 = sum164 < 0.0;
                            bool condition41 = condition40.y || condition40.x;
                            bool2 condition42 = 1.0 < sum164;

                            blended36 = lerp(saturate((ratio.y - shGrid3DSample8.w) * g_shGridFade), 1.0, condition41
                                || condition42.y || condition42.x ? 1.0 : 0.0);

                            if (ShGridQuality <= 1)
                            {
                                dotProduct59 = dot(g_sh9[0], float4(1.0, direction1));
                                dotProduct60 = dot(g_sh9[1], float4(1.0, direction1));
                                dotProduct61 = dot(g_sh9[2], float4(1.0, direction1));

                                float4 blended38 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum164, 0.0625), 0.0), g_sh9[0], blended36);
                                float4 blended39 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum164, 0.1875), 0.0), g_sh9[1], blended36);
                                float4 blended40 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum164, 0.3125), 0.0), g_sh9[2], blended36);

                                sum169 = dot(blended38.yzw, direction1) + blended38.x;
                                sum170 = dot(blended39.yzw, direction1) + blended39.x;
                                sum171 = dot(blended40.yzw, direction1) + blended40.x;
                            }
                        }

                        float sum166, sum167, sum168;
                        float3 product203;
                        float4 product201;

                        if (ShGridQuality == 0 || ShGridQuality == 3)
                        {
                            product201 = direction1.xyyz * direction1.zxyy;

                            float sum165 = direction1.z * direction1.z - direction1.x * direction1.x;
                            float3 product202 = g_sh9[6].xyz * sum165;

                            sum166 = product202.x + dot(g_sh9[3], product201);
                            sum167 = product202.y + dot(g_sh9[4], product201);
                            sum168 = product202.z + dot(g_sh9[5], product201);

                            if (ShGridQuality == 0)
                            {
                                product203 = lerp(shGrid3DSample8.xyz, g_sh9[6].xyz, blended36) * sum165;
                                dotProduct59 += sum166;
                                dotProduct60 += sum167;
                                dotProduct61 += sum168;
                            }
                        }

                        float blended37;
                        float4 shGrid3DSample9;

                        if (ShGridQuality == 0 || ShGridQuality == 2)
                        {
                            shGrid3DSample9 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum164, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                            if (ShGridQuality == 2)
                            {
                                blended37 = lerp(dot(shGrid3DSample9, float4(1.0, direction1)), 1.0, blended36);
                            }
                        }

                        if (ShGridQuality >= 2)
                        {
                            sum169 = dot(g_sh9[0].yzw, direction1) + g_sh9[0].x;
                            sum170 = dot(g_sh9[1].yzw, direction1) + g_sh9[1].x;
                            sum171 = dot(g_sh9[2].yzw, direction1) + g_sh9[2].x;
                        }
                        else if (ShGridQuality == 0)
                        {
                            sum169 += product203.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum164, 0.4375), 0.0), g_sh9[3], blended36), product201);
                        }

                        if (ShGridQuality == 3)
                        {
                            sum169 += sum166;
                        }
                        else if (ShGridQuality == 0)
                        {
                            sum170 += product203.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum164, 0.5625), 0.0), g_sh9[4], blended36), product201);
                        }

                        if (ShGridQuality == 3)
                        {
                            sum170 += sum167;
                        }
                        else if (ShGridQuality == 0)
                        {
                            sum171 += product203.z + dot(lerp(shGrid3DSample9, g_sh9[5], blended36), product201);
                        }

                        if (ShGridQuality == 3)
                        {
                            sum171 += sum168;
                        }

                        float value208 = max(sum169, 0.0001);
                        float value209 = max(sum170, 0.0001);
                        float value210 = max(sum171, 0.0001);
                        float product204 = value206 * value208;
                        float product205 = value206 * value209;
                        float product206 = value206 * value210;

                        if (ShGridQuality == 2)
                        {
                            product204 *= blended37;
                            product205 *= blended37;
                            product206 *= blended37;
                        }

                        float product207 = product204 * g_sunLight.m_ambientTint.x;
                        float product208 = product205 * g_sunLight.m_ambientTint.y;
                        float product209 = product206 * g_sunLight.m_ambientTint.z;
                        float product214 = power.x * product207;
                        float product215 = power.y * product208;
                        float product216 = power.z * product209;
                        float value213;

                        if (ShGridQuality <= 1)
                        {
                            blended37 = min(value208 / max(dotProduct59, 0.0001), 1.0);
                            value213 = min(value209 / max(dotProduct60, 0.0001), 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value213 = blended37;
                        }

                        float value214;

                        if (ShGridQuality <= 1)
                        {
                            value214 = min(value210 / max(dotProduct61, 0.0001), 1.0);
                        }
                        else if (ShGridQuality == 2)
                        {
                            value214 = blended37;
                        }

                        float value215;

                        if (ShGridQuality != 3)
                        {
                            value215 = blended37 * product211.x;
                        }
                        else
                        {
                            value215 = product211.x;
                        }

                        float value216;

                        if (ShGridQuality != 3)
                        {
                            value216 = value213 * product211.y;
                        }
                        else
                        {
                            value216 = product211.y;
                        }

                        float value217;

                        if (ShGridQuality != 3)
                        {
                            value217 = value214 * product211.z;
                        }
                        else
                        {
                            value217 = product211.z;
                        }

                        if (g_enableSSR)
                        {
                            float value218 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                            float4 sSRMapSample3 = tex2Dlod(g_SSRtextureSmlSampler,
                                float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value218 * g_SSRparams.y));
                            float factor36 = saturate(sSRMapSample3.w / (sSRMapSample3.w + 0.033333335));
                            float product212 = factor36 * factor36;
                            float factor37 = saturate(product212 * product212 * 1.13 - value218 * min(product198, 1.0));
                            float value219;
                            float3 product213;

                            if (ShGridQuality == 3)
                            {
                                product213 = -product210 * 0.125;
                            }
                            else
                            {
                                value219 = -product211.x * blended37;
                            }

                            float value220;

                            if (ShGridQuality == 3)
                            {
                                value219 = product213.x;
                            }
                            else
                            {
                                value220 = -product211.y * value213;
                            }

                            float value221;

                            if (ShGridQuality == 3)
                            {
                                value220 = product213.y;
                            }
                            else
                            {
                                value221 = -product211.z * value214;
                            }

                            if (ShGridQuality == 3)
                            {
                                value221 = product213.z;
                            }

                            value215 += factor37 * (value219 + sSRMapSample3.x);
                            value216 += factor37 * (value220 + sSRMapSample3.y);
                            value217 += factor37 * (value221 + sSRMapSample3.z);
                        }

                        float sum173 = factor38 * product214 * value222 + blended35
                            * (blended34.x * (factor35 * (value215 - product207 * power.x) + product214));
                        float sum174 = factor38 * product215 * value222 + blended35
                            * (blended34.y * (factor35 * (value216 - product208 * power.y) + product215));
                        float sum175 = factor38 * product216 * value222 + blended35
                            * (blended34.z * (factor35 * (value217 - product209 * power.z) + product216));

                        if (!EnableShadows)
                        {
                            if (0.0 < value202)
                            {
                                bool condition43 = g_lightingQuality >= 2;
                                float sum176 = sum161 * sum161 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                float value223 = max(sum176, 0.01597927);
                                float product217 = value223 * value223;
                                float product218 = product217 * product217;
                                float sum177 = (factor33 * product218 - factor33) * factor33 + 1.0;
                                float ratio17 = product218 / (sum177 * sum177 * 3.1415925);
                                float product219 = sum176 * sum176;
                                float product220 = product219 * 0.5;
                                float sum178 = 1.0 - product219 * 0.5;
                                float value224 = condition43 ? 0.25 / max(abs(dotProduct57), factor32) : 0.25
                                    / ((abs(dotProduct57) * sum178 + product220) * (factor32 * sum178 + product220)
                                    + 1.1755e-38);
                                float value225 = max(1.0 - sum176 * sum176, 0.001);
                                float sum179 = 1.0001 - factor33 * factor33;
                                float product221 = sum179 * sum179;
                                float product222 = -(factor33 * factor33 / sum179) / value225 * 1.442695;
                                float blended41 = lerp(ratio17, (exp2(product222) * 4.0 / product221 + 1.0)
                                    / (value225 * 4.0 + 1.0), value196);
                                float3 blended42 = lerp(lerp(power4, power, power4), 1.0,
                                    exp2(dotProduct58 * (dotProduct58 * -5.55473 - 6.98316)));
                                float sum180 = abs(dotProduct57) + factor32 - factor32 * abs(dotProduct57);
                                float sum181 = sum176 * (dotProduct58 * dotProduct58) * 2.5 - 1.0;
                                float value226 = exp2(abs(dotProduct57) * (abs(dotProduct57) * -5.55473 - 6.98316));
                                float value227 = exp2(factor32 * (factor32 * -5.55473 - 6.98316));
                                float product223 = (condition43 ? 0.3183099 : (sum181 * value227 + 1.0)
                                    * (sum181 * value226 + 1.0) * 0.3183099) * (1.0 - power4);
                                float product224 = blended41 * lerp(value224, 1.0 / (sum180 * 4.0), value196)
                                    * min(power4 * 50.0, 1.0);
                                float3 product225 = product196
                                    * (max(factor32 * product223, 0.0) * power * value222 + factor32
                                    * (product224 * blended42)) * value202;

                                sum173 += product225.x;
                                sum174 += product225.y;
                                sum175 += product225.z;
                            }
                        }
                        else if (0.0 < value205)
                        {
                            bool condition44 = g_lightingQuality >= 2;
                            float sum182 = sum161 * sum161 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                            float value228 = max(sum182, 0.01597927);
                            float product226 = value228 * value228;
                            float product227 = product226 * product226;
                            float sum183 = (factor33 * product227 - factor33) * factor33 + 1.0;
                            float ratio18 = product227 / (sum183 * sum183 * 3.1415925);
                            float product228 = sum182 * sum182;
                            float product229 = product228 * 0.5;
                            float sum184 = 1.0 - product228 * 0.5;
                            float value229 = condition44 ? 0.25 / max(abs(dotProduct57), factor32) : 0.25
                                / ((abs(dotProduct57) * sum184 + product229) * (factor32 * sum184 + product229)
                                + 1.1755e-38);
                            float value230 = max(1.0 - sum182 * sum182, 0.001);
                            float sum185 = 1.0001 - factor33 * factor33;
                            float product230 = sum185 * sum185;
                            float product231 = -(factor33 * factor33 / sum185) / value230 * 1.442695;
                            float blended43 = lerp(ratio18, (exp2(product231) * 4.0 / product230 + 1.0)
                                / (value230 * 4.0 + 1.0), value196);
                            float3 blended44 = lerp(lerp(power4, power, power4), 1.0,
                                exp2(dotProduct58 * (dotProduct58 * -5.55473 - 6.98316)));
                            float sum186 = abs(dotProduct57) + factor32 - factor32 * abs(dotProduct57);
                            float sum187 = sum182 * (dotProduct58 * dotProduct58) * 2.5 - 1.0;
                            float value231 = exp2(abs(dotProduct57) * (abs(dotProduct57) * -5.55473 - 6.98316));
                            float value232 = exp2(factor32 * (factor32 * -5.55473 - 6.98316));
                            float product232 = (condition44 ? 0.3183099 : (sum187 * value232 + 1.0)
                                * (sum187 * value231 + 1.0) * 0.3183099) * (1.0 - power4);
                            float product233 = blended43 * lerp(value229, 1.0 / (sum186 * 4.0), value196)
                                * min(power4 * 50.0, 1.0);
                            float3 product234 = product196
                                * (max(factor32 * product232, 0.0) * power * value222 + factor32
                                * (product233 * blended44)) * value205;

                            sum173 += product234.x;
                            sum174 += product234.y;
                            sum175 += product234.z;
                        }

                        product180 = sum174 * value236 + value235.y;
                        product181 = sum175 * value236 + value235.z;
                        product179 = sum173 * value236 + value235.x;
                    }
                    else
                    {
                        float sum214, sum215, sum213;

                        if (sum1 != 0.0)
                        {
                            float4 speedTreePropertyAtlasSample3;

                            if (EnableShadows)
                            {
                                speedTreePropertyAtlasSample3 = tex2Dlod(g_speedTreePropertiesSampler,
                                    float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                                value194 = condition34 ? speedTreePropertyAtlasSample3.w : 0.0;
                            }

                            float sum190 = max(max(power.z, power.y), power.x) + 0.00001;
                            bool condition46 = condition34 || condition35;
                            float3 value237 = condition46 ? power / sum190 : 0.0;
                            float value238 = condition46 ? sum190 : 0.0;
                            bool condition47 = condition35 ? condition38 : condition34;
                            float value239 = condition35 ? 1.0 : value194;
                            float3 product240 = g_HDRParams.y * g_sunLight.m_color.xyz;
                            float3 direction13 = normalize(g_cameraPos.xyz - ratio);
                            float3 direction14 = normalize(direction13 - g_sunLight.m_dir);
                            float dotProduct63 = dot(-direction13.yzx, direction1);
                            float3 sum191 = direction1 * -(dotProduct63 * 2.0) - direction13.yzx;
                            float dotProduct64 = dot(direction13.yzx, direction1);
                            float dotProduct65 = dot(direction1.zxy, -g_sunLight.m_dir);
                            float factor40 = saturate(dotProduct65);
                            float factor41 = saturate(dot(direction1.zxy, direction14));
                            float dotProduct66 = dot(-g_sunLight.m_dir, direction14);
                            float sum192 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                            float value240 = min(power4 * power4 * 3.2, 1.0);
                            float3 ratio20 = power / (power.x + 0.004);
                            float3 sum193 = value240 * (ratio20 - 1.0) + 1.0;
                            float4 envBRDFLutSample4 = tex2Dlod(g_EnvBRDFLutSampler,
                                float4(float2(sum192, abs(dotProduct64)), 0.0, 0.0));
                            float blended46 = lerp(envBRDFLutSample4.y, envBRDFLutSample4.x, power4);
                            float sum211 = min(abs(dotProduct64) * 2.0, 1.0) * 0.5 + 0.5;
                            float value244 = max(sum192 * sum192 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                            float4 pMREMSample6 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                                saturate(gBufferChannel0Sample.y * 1.35) * (sum191.zxy - sum * value) + direction1.zxy,
                                sum211 * value244);
                            float3 product250 = exp2(pMREMSample6.w * 9.0) * (pMREMSample6.xyz * pMREMSample6.xyz);
                            float3 product251 = product250 * 0.125;
                            float product252 = value206 * value206;
                            float value245 = condition34 ? product252 : value206;
                            float factor42 = saturate(value245 * 2.0);
                            float factor43 = saturate(factor42
                                + pow(factor42 + abs(dotProduct64), exp2(product195 * 8.0 - 1.0)) - 1.0);
                            float factor46 = saturate(envBRDFLutSample4.z - value240);
                            float value255 = min(power4 * 50.0, 1.0);
                            bool condition51 = value197 == (TransmissionType == 1 ? 1 : 2);
                            float3 product261 = value196 * (min(value238 * 1.5, 1.0) * value237);

                            if (TransmissionType == 2)
                            {
                                product261 *= value239 * (value237 - 1.0) + 1.0;
                            }

                            float value259 = condition39 ? 0.0 : 1.0;
                            float blended47, dotProduct67, sum199, sum208, dotProduct68, dotProduct69, sum200, sum201,
                                sum209, sum210;
                            float2 sum194;
                            float4 shGrid3DSample10;

                            if (ShGridQuality != 3)
                            {
                                sum194 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                                shGrid3DSample10 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum194, 0.8125),
                                    0.0);

                                bool2 condition48 = sum194 < 0.0;
                                bool condition49 = condition48.y || condition48.x;
                                bool2 condition50 = 1.0 < sum194;

                                blended47 = lerp(saturate((ratio.y - shGrid3DSample10.w) * g_shGridFade), 1.0,
                                    condition50.y || condition50.x || condition49 ? 1.0 : 0.0);

                                if (ShGridQuality <= 1)
                                {
                                    dotProduct67 = dot(g_sh9[0], float4(1.0, direction1));
                                    dotProduct68 = dot(g_sh9[1], float4(1.0, direction1));
                                    dotProduct69 = dot(g_sh9[2], float4(1.0, direction1));

                                    float4 blended49 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum194, 0.0625), 0.0), g_sh9[0], blended47);
                                    float4 blended50 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum194, 0.1875), 0.0), g_sh9[1], blended47);
                                    float4 blended51 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum194, 0.3125), 0.0), g_sh9[2], blended47);
                                    float dotProduct73 = dot(blended49.yzw, direction1);
                                    float dotProduct74 = dot(blended50.yzw, direction1);
                                    float dotProduct75 = dot(blended51.yzw, direction1);

                                    sum199 = dotProduct73 + blended49.x;
                                    sum200 = dotProduct74 + blended50.x;
                                    sum201 = dotProduct75 + blended51.x;
                                    sum208 = blended49.x - dotProduct73;
                                    sum209 = blended50.x - dotProduct74;
                                    sum210 = blended51.x - dotProduct75;
                                }
                            }

                            float sum196, sum202, sum197, sum198, sum203;
                            float3 product243;
                            float4 product241;

                            if (ShGridQuality == 0 || ShGridQuality == 3)
                            {
                                product241 = direction1.xyyz * direction1.zxyy;

                                float sum195 = direction1.z * direction1.z - direction1.x * direction1.x;
                                float3 product242 = g_sh9[6].xyz * sum195;

                                sum196 = product242.x + dot(g_sh9[3], product241);
                                sum197 = product242.y + dot(g_sh9[4], product241);
                                sum198 = product242.z + dot(g_sh9[5], product241);

                                if (ShGridQuality == 0)
                                {
                                    product243 = lerp(shGrid3DSample10.xyz, g_sh9[6].xyz, blended47) * sum195;
                                    sum202 = product243.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum194, 0.4375), 0.0), g_sh9[3], blended47), product241);
                                    sum203 = product243.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                        float3(sum194, 0.5625), 0.0), g_sh9[4], blended47), product241);
                                    dotProduct67 += sum196;
                                    dotProduct68 += sum197;
                                    dotProduct69 += sum198;
                                }
                            }

                            float blended48;
                            float4 shGrid3DSample11;

                            if (ShGridQuality == 0 || ShGridQuality == 2)
                            {
                                shGrid3DSample11 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum194, ShGridQuality == 0 ? 0.6875 : 0.9375), 0.0);

                                if (ShGridQuality == 2)
                                {
                                    blended48 = lerp(dot(shGrid3DSample11, float4(1.0, direction1)), 1.0, blended47);
                                }
                            }

                            float sum205, sum206, sum207;

                            if (ShGridQuality >= 2)
                            {
                                float dotProduct70 = dot(g_sh9[0].yzw, direction1);
                                float dotProduct71 = dot(g_sh9[1].yzw, direction1);
                                float dotProduct72 = dot(g_sh9[2].yzw, direction1);

                                sum199 = dotProduct70 + g_sh9[0].x;
                                sum200 = dotProduct71 + g_sh9[1].x;
                                sum201 = dotProduct72 + g_sh9[2].x;
                                sum205 = g_sh9[0].x - dotProduct70;
                                sum206 = g_sh9[1].x - dotProduct71;
                                sum207 = g_sh9[2].x - dotProduct72;
                            }
                            else if (ShGridQuality == 0)
                            {
                                sum199 += sum202;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum199 += sum196;
                            }
                            else if (ShGridQuality == 0)
                            {
                                sum200 += sum203;
                            }

                            if (ShGridQuality == 3)
                            {
                                sum200 += sum197;
                            }

                            float value241 = max(sum199, 0.0001);
                            float value242 = max(sum200, 0.0001);
                            float product244 = value206 * value241;
                            float product245 = value206 * value242;

                            if (ShGridQuality == 2)
                            {
                                product244 *= blended48;
                                product245 *= blended48;
                            }

                            float product247 = product244 * g_sunLight.m_ambientTint.x;
                            float product248 = product245 * g_sunLight.m_ambientTint.y;
                            float product255 = power.x * product247;
                            float product256 = power.y * product248;
                            float sum204;

                            if (ShGridQuality == 0)
                            {
                                sum204 = product243.z + dot(lerp(shGrid3DSample11, g_sh9[5], blended47), product241);
                                sum201 += sum204;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum201 += sum198;
                            }

                            float value243 = max(sum201, 0.0001);
                            float product246 = value206 * value243;

                            if (ShGridQuality == 2)
                            {
                                product246 *= blended48;
                            }

                            float product249 = product246 * g_sunLight.m_ambientTint.z;
                            float product257 = power.z * product249;

                            if (ShGridQuality == 0)
                            {
                                sum208 += sum202;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum208 = sum196 + sum205;
                            }

                            if (ShGridQuality == 0)
                            {
                                sum209 += sum203;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum209 = sum197 + sum206;
                            }

                            if (ShGridQuality == 0)
                            {
                                sum210 += sum204;
                            }
                            else if (ShGridQuality == 3)
                            {
                                sum210 = sum198 + sum207;
                            }

                            float value256;

                            if (ShGridQuality != 2)
                            {
                                value256 = max(sum208, 0.0001);
                            }
                            else
                            {
                                value256 = blended48 * max(sum205, 0.0001);
                            }

                            float value257;

                            if (ShGridQuality != 2)
                            {
                                value257 = max(sum209, 0.0001);
                            }
                            else
                            {
                                value257 = blended48 * max(sum206, 0.0001);
                            }

                            float value258;

                            if (ShGridQuality != 2)
                            {
                                value258 = max(sum210, 0.0001);
                            }
                            else
                            {
                                value258 = blended48 * max(sum207, 0.0001);
                            }

                            float value246;

                            if (ShGridQuality <= 1)
                            {
                                blended48 = min(value241 / max(dotProduct67, 0.0001), 1.0);
                                value246 = min(value242 / max(dotProduct68, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value246 = blended48;
                            }

                            float value247;

                            if (ShGridQuality <= 1)
                            {
                                value247 = min(value243 / max(dotProduct69, 0.0001), 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value247 = blended48;
                            }

                            float value248;

                            if (ShGridQuality != 3)
                            {
                                value248 = product251.x * blended48;
                            }
                            else
                            {
                                value248 = product251.x;
                            }

                            float value249;

                            if (ShGridQuality != 3)
                            {
                                value249 = product251.y * value246;
                            }
                            else
                            {
                                value249 = product251.y;
                            }

                            float value250;

                            if (ShGridQuality != 3)
                            {
                                value250 = product251.z * value247;
                            }
                            else
                            {
                                value250 = product251.z;
                            }

                            float sum212;

                            if (g_enableSSR)
                            {
                                float value251 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                                float4 sSRMapSample4 = tex2Dlod(g_SSRtextureSmlSampler,
                                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value251
                                    * g_SSRparams.y));
                                float factor44 = saturate(sSRMapSample4.w / (sSRMapSample4.w + 0.033333335));
                                float product253 = factor44 * factor44;

                                sum212 = product253 * product253 * 1.13 - value251
                                    * min(abs(dotProduct64) * abs(dotProduct64), 1.0);

                                float factor45 = saturate(sum212);
                                float value252;
                                float3 product254;

                                if (ShGridQuality == 3)
                                {
                                    product254 = -product250 * 0.125;
                                }
                                else
                                {
                                    value252 = -product251.x * blended48;
                                }

                                float value253;

                                if (ShGridQuality == 3)
                                {
                                    value252 = product254.x;
                                }
                                else
                                {
                                    value253 = -product251.y * value246;
                                }

                                float value254;

                                if (ShGridQuality == 3)
                                {
                                    value253 = product254.y;
                                }
                                else
                                {
                                    value254 = -product251.z * value247;
                                }

                                if (ShGridQuality == 3)
                                {
                                    value254 = product254.z;
                                }

                                value248 += factor45 * (value252 + sSRMapSample4.x);
                                value249 += factor45 * (value253 + sSRMapSample4.y);
                                value250 += factor45 * (value254 + sSRMapSample4.z);
                            }
                            else
                            {
                                sum212 = 0.0;
                            }

                            float blended52 = lerp(blended46, min(blended46, 0.045), (1.0 - sum212)
                                * (condition47 ? 1.0 : 0.0));
                            float product258 = blended52
                                * (sum193.x * (factor43 * (value248 - product247 * power.x) + product255));
                            float product259 = blended52
                                * (sum193.y * (factor43 * (value249 - product248 * power.y) + product256));
                            float product260 = blended52
                                * (sum193.z * (factor43 * (value250 - product249 * power.z) + product257));

                            sum213 = (product255 * factor46
                                + (condition47 ? (condition51 ? product252 * (value256 * product261.x) : 0.0) : 0.0))
                                * value259 + value255 * product258;
                            sum214 = (product256 * factor46
                                + (condition47 ? (condition51 ? product252 * (value257 * product261.y) : 0.0) : 0.0))
                                * value259 + value255 * product259;
                            sum215 = (product257 * factor46
                                + (condition47 ? (condition51 ? product252 * (value258 * product261.z) : 0.0) : 0.0))
                                * value259 + value255 * product260;

                            if (!EnableShadows)
                            {
                                if (0.0 < value202)
                                {
                                    bool condition52 = g_lightingQuality >= 2;
                                    float sum216 = sum192 * sum192 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                    float3 value260 = condition52 ? ratio20 * power4 + (1.0 - power4) : sum193;
                                    float value261 = condition52 ? power4 : value240;
                                    float value262 = max(sum216, 0.01597927);
                                    float product262 = value262 * value262;
                                    float product263 = product262 * product262;
                                    float sum217 = (factor41 * product263 - factor41) * factor41 + 1.0;
                                    float ratio21 = product263 / (sum217 * sum217 * 3.1415925);
                                    float value263 = max(abs(dotProduct64), factor40);
                                    float product264 = sum216 * sum216;
                                    float product265 = product264 * 0.5;
                                    float sum218 = 1.0 - product264 * 0.5;
                                    float value264 = exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316));
                                    float3 value265 = condition52 ? value260 * lerp(power4, 1.0, value264)
                                        : (1.0 - power4 * value260) * value264 + power4 * value260;
                                    float sum219 = sum216 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                                    float value266 = exp2(abs(dotProduct64) * (abs(dotProduct64) * -5.55473 - 6.98316));
                                    float value267 = exp2(factor40 * (factor40 * -5.55473 - 6.98316));
                                    float product266 = (condition52 ? 0.3183099 : (sum219 * value267 + 1.0)
                                        * (sum219 * value266 + 1.0) * 0.3183099) * (1.0 - value261);
                                    float product267 = ratio21
                                        * (condition52 ? 0.25 / value263 : 0.25
                                        / ((abs(dotProduct64) * sum218 + product265) * (factor40 * sum218 + product265)
                                        + 1.1755e-38));
                                    float value274;
                                    float2 value273;

                                    if (condition47)
                                    {
                                        float factor47 = saturate(dot(direction13, g_sunLight.m_dir));
                                        float3 product268 = (value239
                                            * (value237 * (condition35 ? 1.0 : condition34
                                            ? speedTreePropertyAtlasSample2.xyz : 0.0) - 1.0) + 1.0) * value237;
                                        float3 product269 = value196 * product268;
                                        float product271, sum221, value268;
                                        float3 product275;

                                        if (TransmissionType == 2)
                                        {
                                            float sum220 = (1.0 - value196) * 0.2 + 0.8;
                                            float product270 = sum220 * sum220;

                                            product271 = product270 * product270;
                                            sum221 = (factor47 * product271 - factor47) * factor47 + 1.0;

                                            float sum222 = dotProduct65 * 0.5 + 0.5;
                                            float3 sum223 = 1.0 - product268 * value196;
                                            float3 product273 = sum223 * 4.0;

                                            product275 = (factor40 * sum223 + product269)
                                                * (min(sum222 * sum222 + 0.75, 1.0) * product273 - product273 + 1.0);
                                        }
                                        else
                                        {
                                            value268 = factor47 * factor47;
                                        }

                                        if (TransmissionType == 2)
                                        {
                                            value268 = product271 / (sum221 * sum221 * 3.1415925);
                                        }

                                        float3 product272 = saturate(-dotProduct65) * (value268 * product269);
                                        float value270;

                                        if (TransmissionType == 1)
                                        {
                                            value270 = lerp(value196, 1.0, factor40);
                                        }
                                        else
                                        {
                                            value270 = product275.x;
                                        }

                                        float product277 = value238 * (value270 - factor40);
                                        float value269;
                                        float3 product274, product276;

                                        if (TransmissionType == 1)
                                        {
                                            product274 = product272 * 0.47746485;
                                            product276 = product268 * 0.3183099;
                                            value269 = product274.z;
                                        }
                                        else
                                        {
                                            value269 = product272.x;
                                        }

                                        float value271;

                                        if (TransmissionType == 1)
                                        {
                                            value271 = product276.z;
                                        }
                                        else
                                        {
                                            value271 = 0.3183099;
                                        }

                                        float2 value272;

                                        if (TransmissionType == 1)
                                        {
                                            value272 = product276.xy * (product277 + product274.xy);
                                        }
                                        else
                                        {
                                            value272 = (value238 * (product275.zy - factor40) + product272.zy)
                                                * 0.3183099;
                                        }

                                        value274 = condition51 ? value271 * (product277 + value269) : 0.0;
                                        value273 = condition51 ? value272 : 0.0;
                                    }
                                    else
                                    {
                                        value274 = 0.0;
                                        value273 = 0.0;
                                    }

                                    float3 sum224 = max(factor40 * product266, 0.0) * power * value259 + factor40
                                        * (value255 * product267 * value265);
                                    float2 product278 = value273 * value259;
                                    float product279 = value274 * value259;
                                    float value275;

                                    if (TransmissionType == 1)
                                    {
                                        value275 = product278.x;
                                    }
                                    else
                                    {
                                        value275 = product279;
                                        product279 = product278.x;
                                    }

                                    sum214 += product240.y * (product278.y + sum224.y) * value202;
                                    sum215 += product240.z * (product279 + sum224.z) * value202;
                                    sum213 += product240.x * (value275 + sum224.x) * value202;
                                }
                            }
                            else if (0.0 < value205)
                            {
                                bool condition53 = g_lightingQuality >= 2;
                                float sum225 = sum192 * sum192 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                                float3 value276 = condition53 ? ratio20 * power4 + (1.0 - power4) : sum193;
                                float value277 = condition53 ? power4 : value240;
                                float value278 = max(sum225, 0.01597927);
                                float product280 = value278 * value278;
                                float product281 = product280 * product280;
                                float sum226 = (factor41 * product281 - factor41) * factor41 + 1.0;
                                float ratio22 = product281 / (sum226 * sum226 * 3.1415925);
                                float value279 = max(abs(dotProduct64), factor40);
                                float product282 = sum225 * sum225;
                                float product283 = product282 * 0.5;
                                float sum227 = 1.0 - product282 * 0.5;
                                float value280 = exp2(dotProduct66 * (dotProduct66 * -5.55473 - 6.98316));
                                float3 value281 = condition53 ? value276 * lerp(power4, 1.0, value280)
                                    : (1.0 - power4 * value276) * value280 + power4 * value276;
                                float sum228 = sum225 * (dotProduct66 * dotProduct66) * 2.5 - 1.0;
                                float value282 = exp2(abs(dotProduct64) * (abs(dotProduct64) * -5.55473 - 6.98316));
                                float value283 = exp2(factor40 * (factor40 * -5.55473 - 6.98316));
                                float product284 = (condition53 ? 0.3183099 : (sum228 * value283 + 1.0)
                                    * (sum228 * value282 + 1.0) * 0.3183099) * (1.0 - value277);
                                float product285 = ratio22
                                    * (condition53 ? 0.25 / value279 : 0.25
                                    / ((abs(dotProduct64) * sum227 + product283) * (factor40 * sum227 + product283)
                                    + 1.1755e-38));
                                float value290;
                                float2 value289;

                                if (condition47)
                                {
                                    float factor48 = saturate(dot(direction13, g_sunLight.m_dir));
                                    float3 product286 = (value239
                                        * (value237 * (condition35 ? 1.0 : condition34
                                        ? speedTreePropertyAtlasSample3.xyz : 0.0) - 1.0) + 1.0) * value237;
                                    float3 product287 = value196 * product286;
                                    float product289, sum230, value284;
                                    float3 product293;

                                    if (TransmissionType == 2)
                                    {
                                        float sum229 = (1.0 - value196) * 0.2 + 0.8;
                                        float product288 = sum229 * sum229;

                                        product289 = product288 * product288;
                                        sum230 = (factor48 * product289 - factor48) * factor48 + 1.0;

                                        float sum231 = dotProduct65 * 0.5 + 0.5;
                                        float3 sum232 = 1.0 - product286 * value196;
                                        float3 product291 = sum232 * 4.0;

                                        product293 = (factor40 * sum232 + product287)
                                            * (min(sum231 * sum231 + 0.75, 1.0) * product291 - product291 + 1.0);
                                    }
                                    else
                                    {
                                        value284 = factor48 * factor48;
                                    }

                                    if (TransmissionType == 2)
                                    {
                                        value284 = product289 / (sum230 * sum230 * 3.1415925);
                                    }

                                    float3 product290 = saturate(-dotProduct65) * (value284 * product287);
                                    float value286;

                                    if (TransmissionType == 1)
                                    {
                                        value286 = lerp(value196, 1.0, factor40);
                                    }
                                    else
                                    {
                                        value286 = product293.x;
                                    }

                                    float product295 = value238 * (value286 - factor40);
                                    float value285;
                                    float3 product292, product294;

                                    if (TransmissionType == 1)
                                    {
                                        product292 = product290 * 0.47746485;
                                        product294 = product286 * 0.3183099;
                                        value285 = product292.z;
                                    }
                                    else
                                    {
                                        value285 = product290.x;
                                    }

                                    float value287;

                                    if (TransmissionType == 1)
                                    {
                                        value287 = product294.z;
                                    }
                                    else
                                    {
                                        value287 = 0.3183099;
                                    }

                                    float2 value288;

                                    if (TransmissionType == 1)
                                    {
                                        value288 = product294.xy * (product295 + product292.xy);
                                    }
                                    else
                                    {
                                        value288 = (value238 * (product293.zy - factor40) + product290.zy) * 0.3183099;
                                    }

                                    value290 = condition51 ? value287 * (product295 + value285) : 0.0;
                                    value289 = condition51 ? value288 : 0.0;
                                }
                                else
                                {
                                    value290 = 0.0;
                                    value289 = 0.0;
                                }

                                float3 sum233 = max(factor40 * product284, 0.0) * power * value259 + factor40
                                    * (value255 * product285 * value281);
                                float2 product296 = value289 * value259;
                                float product297 = value290 * value259;
                                float value291;

                                if (TransmissionType == 1)
                                {
                                    value291 = product296.x;
                                }
                                else
                                {
                                    value291 = product297;
                                    product297 = product296.x;
                                }

                                sum214 += product240.y * (product296.y + sum233.y) * value205;
                                sum215 += product240.z * (product297 + sum233.z) * value205;
                                sum213 += product240.x * (value291 + sum233.x) * value205;
                            }
                        }
                        else
                        {
                            float3 direction15 = normalize(g_cameraPos.xyz - ratio);
                            float dotProduct76 = dot(-direction15.yzx, direction1);
                            float3 sum234 = direction1 * -(dotProduct76 * 2.0) - direction15.yzx;
                            float dotProduct77 = dot(direction15.yzx, direction1);
                            float sum235 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                            float4 envBRDFLutSample5 = tex2Dlod(g_EnvBRDFLutSampler,
                                float4(float2(sum235, abs(dotProduct77)), 0.0, 0.0));
                            float blended53 = lerp(envBRDFLutSample5.y, envBRDFLutSample5.x, power4);
                            float value292 = min(power4 * power4 * 3.2, 1.0);
                            float3 sum236 = value292 * (power / (power.x + 0.004) - 1.0) + 1.0;
                            float dotProduct78 = dot(g_sh9[0], float4(1.0, direction1));
                            float dotProduct79 = dot(g_sh9[1], float4(1.0, direction1));
                            float dotProduct80 = dot(g_sh9[2], float4(1.0, direction1));
                            float sum239 = min(abs(dotProduct77) * 2.0, 1.0) * 0.5 + 0.5;
                            float value302 = max(sum235 * sum235 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                            float3 product305 = -sum * value;
                            float4 pMREMSample7 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                                saturate(gBufferChannel0Sample.y * 1.35) * (product305 + sum234.zxy) + direction1.zxy,
                                sum239 * value302);
                            float3 product306 = exp2(pMREMSample7.w * 9.0) * (pMREMSample7.xyz * pMREMSample7.xyz);
                            float3 product307 = product306 * 0.125;
                            float factor49 = saturate(value206 * 2.0);
                            float factor50 = saturate(factor49
                                + pow(factor49 + abs(dotProduct77), exp2(product195 * 8.0 - 1.0)) - 1.0);
                            float factor53 = saturate(envBRDFLutSample5.z - value292);
                            float value312 = min(power4 * 50.0, 1.0);
                            float sum240 = 1.0 - (1.0 - dotProduct76 * dotProduct76) * 0.56532305;
                            float3 value313 = sum240 >= 0.0 ? direction15 * -0.7518797 - direction1.zxy
                                * (dotProduct76 * 0.7518797 + sqrt(sum240)) : 0.0;
                            float3 sum241 = product305 + ratio;
                            float3 sum242 = value313 * 2.0;
                            float3 direction16 = normalize(lerp(normalize(sum241
                                - (sum242 * dot(value313.yzx, -direction1) + ratio)), direction1.zxy,
                                gBufferChannel2Sample.w * 0.8));
                            float dotProduct84 = dot(value313, direction16);
                            float sum243 = 1.0 - (1.0 - dotProduct84 * dotProduct84) * 1.7689002;
                            float3 value314 = sum243 >= 0.0 ? value313 * 1.33 - direction16
                                * (dotProduct84 * 1.33 + sqrt(sum243)) : 0.0;
                            float sum244 = 1.0 - gBufferChannel0Sample.y;
                            float4 pMREMSample8 = g_PMREM.SampleLevel(g_PMREMSml_shared, value314, sum239
                                * max(sum244 * sum244 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
                            float3 product313 = gBufferChannel0Sample.z
                                * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum158, 0.0), 0.0, 0.0)).xyz,
                                g_gammaCorrection.x);
                            float3 product314 = exp2(pMREMSample8.w * 9.0) * (pMREMSample8.xyz * pMREMSample8.xyz)
                                * product313 * 0.125;
                            float dotProduct85 = dot(g_sunLight.m_dir.yzx, direction1);
                            float sum245 = 1.0 - (1.0 - dotProduct85 * dotProduct85) * 0.56532305;
                            float sum246 = dotProduct85 * 0.7518797 + sqrt(sum245);
                            float dotProduct86 = dot(-direction1.zxy,
                                normalize(value314 + (sum245 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction1.zxy
                                * sum246 : 0.0)));
                            float value315 = max(gBufferChannel0Sample.y * (0.424 - product313.x * 0.281), 0.01597927);
                            float product315 = value315 * value315;
                            float product316 = product315 * product315;
                            float sum247 = (dotProduct86 * product316 - dotProduct86) * dotProduct86 + 1.0;
                            float product317 = sum247 * sum247 * 3.1415925;
                            float3 value316 = max(dotProduct85 * (product316 / product317) * g_HDRParams.y
                                * 0.063661985 * (product313 * g_sunLight.m_color.xyz), 0.0);
                            float blended54, product300, blended55;
                            float2 sum237;
                            float4 shGrid3DSample12, shGrid3DSample13;

                            if (ShGridQuality != 3)
                            {
                                sum237 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                                shGrid3DSample12 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum237, 0.8125),
                                    0.0);

                                bool2 condition54 = sum237 < 0.0;
                                bool condition55 = condition54.y || condition54.x;
                                bool2 condition56 = 1.0 < sum237;

                                blended54 = lerp(saturate((ratio.y - shGrid3DSample12.w) * g_shGridFade), 1.0,
                                    condition55 || condition56.y || condition56.x ? 1.0 : 0.0);
                                shGrid3DSample13 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum237, ShGridQuality <= 1 ? 0.1875 : 0.9375), 0.0);

                                if (ShGridQuality == 2)
                                {
                                    blended55 = lerp(dot(shGrid3DSample13, float4(1.0, direction1)), 1.0, blended54);
                                    product300 = value206 * blended55;
                                }
                            }

                            float3 product301;
                            float4 product298;

                            if (ShGridQuality == 0 || ShGridQuality == 3)
                            {
                                product298 = direction1.xyyz * direction1.zxyy;

                                float sum238 = direction1.z * direction1.z - direction1.x * direction1.x;
                                float3 product299 = g_sh9[6].xyz * sum238;

                                if (ShGridQuality == 0)
                                {
                                    product301 = lerp(shGrid3DSample12.xyz, g_sh9[6].xyz, blended54) * sum238;
                                }

                                dotProduct78 += product299.x + dot(g_sh9[3], product298);
                                dotProduct79 += product299.y + dot(g_sh9[4], product298);
                                dotProduct80 += product299.z + dot(g_sh9[5], product298);
                            }

                            float value293 = max(dotProduct78, 0.0001);
                            float value294 = max(dotProduct79, 0.0001);
                            float value295 = max(dotProduct80, 0.0001);
                            float value296, value297, value298;

                            if (ShGridQuality <= 1)
                            {
                                float dotProduct81 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum237, 0.0625), 0.0), g_sh9[0], blended54), float4(1.0, direction1));
                                float dotProduct82 = dot(lerp(shGrid3DSample13, g_sh9[1], blended54),
                                    float4(1.0, direction1));
                                float dotProduct83 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                    float3(sum237, 0.3125), 0.0), g_sh9[2], blended54), float4(1.0, direction1));

                                if (ShGridQuality == 0)
                                {
                                    dotProduct81 += product301.x
                                        + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum237, 0.4375),
                                        0.0), g_sh9[3], blended54), product298);
                                    dotProduct82 += product301.y
                                        + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum237, 0.5625),
                                        0.0), g_sh9[4], blended54), product298);
                                    dotProduct83 += product301.z
                                        + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum237, 0.6875),
                                        0.0), g_sh9[5], blended54), product298);
                                }

                                value296 = max(dotProduct81, 0.0001);
                                value297 = max(dotProduct82, 0.0001);
                                value298 = max(dotProduct83, 0.0001);
                            }
                            else if (ShGridQuality == 3)
                            {
                                value296 = value293;
                                value297 = value294;
                                value298 = value295;
                            }

                            float value299;

                            if (ShGridQuality != 2)
                            {
                                value299 = value206 * value296;
                            }
                            else
                            {
                                value299 = product300 * value293;
                            }

                            float value300;

                            if (ShGridQuality != 2)
                            {
                                value300 = value206 * value297;
                            }
                            else
                            {
                                value300 = product300 * value294;
                            }

                            float value301;

                            if (ShGridQuality != 2)
                            {
                                value301 = value206 * value298;
                            }
                            else
                            {
                                value301 = product300 * value295;
                            }

                            float product302 = value299 * g_sunLight.m_ambientTint.x;
                            float product303 = value300 * g_sunLight.m_ambientTint.y;
                            float product304 = value301 * g_sunLight.m_ambientTint.z;
                            float product310 = power.x * product302;
                            float product311 = power.y * product303;
                            float product312 = power.z * product304;
                            float blended56 = lerp(product314.x, product302 * power.x, gBufferChannel2Sample.w);
                            float blended57 = lerp(product314.y, product303 * power.y, gBufferChannel2Sample.w);
                            float blended58 = lerp(product314.z, product304 * power.z, gBufferChannel2Sample.w);
                            float value303;

                            if (ShGridQuality <= 1)
                            {
                                blended55 = min(value296 / value293, 1.0);
                                value303 = min(value297 / value294, 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value303 = blended55;
                            }

                            float value304;

                            if (ShGridQuality <= 1)
                            {
                                value304 = min(value298 / value295, 1.0);
                            }
                            else if (ShGridQuality == 2)
                            {
                                value304 = blended55;
                            }

                            float value305;

                            if (ShGridQuality != 3)
                            {
                                value305 = product307.x * blended55;
                            }
                            else
                            {
                                value305 = product307.x;
                            }

                            float value306;

                            if (ShGridQuality != 3)
                            {
                                value306 = product307.y * value303;
                            }
                            else
                            {
                                value306 = product307.y;
                            }

                            float value307;

                            if (ShGridQuality != 3)
                            {
                                value307 = product307.z * value304;
                            }
                            else
                            {
                                value307 = product307.z;
                            }

                            if (g_enableSSR)
                            {
                                float value308 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                                float4 sSRMapSample5 = tex2Dlod(g_SSRtextureSmlSampler,
                                    float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value308
                                    * g_SSRparams.y));
                                float factor51 = saturate(sSRMapSample5.w / (sSRMapSample5.w + 0.033333335));
                                float product308 = factor51 * factor51;
                                float factor52 = saturate(product308 * product308 * 1.13 - value308
                                    * min(abs(dotProduct77) * abs(dotProduct77), 1.0));
                                float value309;
                                float3 product309;

                                if (ShGridQuality == 3)
                                {
                                    product309 = -product306 * 0.125;
                                }
                                else
                                {
                                    value309 = -product307.x * blended55;
                                }

                                float value310;

                                if (ShGridQuality == 3)
                                {
                                    value309 = product309.x;
                                }
                                else
                                {
                                    value310 = -product307.y * value303;
                                }

                                float value311;

                                if (ShGridQuality == 3)
                                {
                                    value310 = product309.y;
                                }
                                else
                                {
                                    value311 = -product307.z * value304;
                                }

                                if (ShGridQuality == 3)
                                {
                                    value311 = product309.z;
                                }

                                value305 += factor52 * (value309 + sSRMapSample5.x);
                                value306 += factor52 * (value310 + sSRMapSample5.y);
                                value307 += factor52 * (value311 + sSRMapSample5.z);
                            }

                            sum214 = value316.y + (blended57 * factor53 + value312
                                * (blended53 * (sum236.y
                                * (factor50 * (value306 - product303 * power.y) + product311))));
                            sum215 = value316.z + (blended58 * factor53 + value312
                                * (blended53 * (sum236.z
                                * (factor50 * (value307 - product304 * power.z) + product312))));
                            sum213 = value316.x + (blended56 * factor53 + value312
                                * (blended53 * (sum236.x
                                * (factor50 * (value305 - product302 * power.x) + product310))));
                        }

                        float3 product318 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                            product, 0.0).xyz * 5.0, g_gammaCorrection.x) * g_envLumMultipliers.w;
                        float4 factor54 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                        float2 value317 = max(factor54.yw, factor54.xz);
                        float value318 = 0.0 != g_fogParams.m_colorEdgeFog.w
                            ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                            * g_fogParams.m_scatterStartEnabled.w) * max(value317.y, value317.x) : 0.0;
                        float3 sum248 = ratio - g_cameraPos.xyz;
                        float dotProduct87 = dot(sum248, sum248);
                        float product319 = (0.001 < abs(sum248.y) ? sum248.y : 0.001)
                            * g_fogParams.m_densityHeightFalloffDistance.y;
                        float ratio23 = (1.0 - exp2(-product319)) * g_fogParamsView.x / product319;
                        float product320 = dotProduct87 * rsqrt(dotProduct87);
                        float3 product321 = pow(saturate(dot(normalize(sum248), -g_sunLight.m_dir)),
                            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                        float product322 = max(product320 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio23;
                        float blended59 = lerp(1.0
                            - min(exp2(-(max(product320 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
                            * ratio23)), 1.0), 1.0, value318);
                        float3 product323 = (g_fogParams.m_colorEdgeFog.xyz * blended59
                            + lerp(1.0 - min(exp2(-product322), 1.0), 1.0, value318) * product321)
                            * g_fogParams.m_scatterStartEnabled.y;
                        float sum249 = 1.0 - blended59 * g_fogParams.m_scatterStartEnabled.y;
                        bool condition57 = 0.0 != g_localFogForwardEnable.x;
                        float3 value319 = condition57 ? product323 * g_localFogForwardParams.w
                            + g_localFogForwardParams.xyz : product323;
                        float value320 = condition57 ? sum249 * g_localFogForwardParams.w : sum249;

                        product180 = (product318.y + sum214) * value320 + value319.y;
                        product181 = (product318.z + sum215) * value320 + value319.z;
                        product179 = (product318.x + sum213) * value320 + value319.x;
                    }
                }
            }
        }
    }
    else
    {
        direction = normalize(sum);
        dotProduct3 = dot(g_sh9[0].wyz, direction);
        dotProduct4 = dot(g_sh9[1].wyz, direction);
        dotProduct5 = dot(g_sh9[2].wyz, direction);

        float4 product6 = direction.yzzx * direction.xyzz;
        float3 product7 = g_sh9[6].xyz * (direction.x * direction.x - direction.y * direction.y);

        sum9 = product7.x + dot(g_sh9[3], product6);
        sum10 = product7.y + dot(g_sh9[4], product6);
        sum11 = product7.z + dot(g_sh9[5], product6);
        value = rsqrt(dot(sum, sum));
        direction1 = direction.yzx;
    }

    float sum2, value22, sum7, value34, factor2, value49;
    float3 direction2, ratio1, product20, value48;

    if (SimplifiedDeferred)
    {
        sum2 = max(max(power.z, power.y), power.x) + 0.00001;
        direction2 = normalize(g_cameraPos.xyz - ratio);
        sum7 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
        ratio1 = power / (power.x + 0.004);
        value34 = max(sum7 * sum7 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
        factor2 = saturate(gBufferChannel0Sample.y * 1.35);
        product20 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz * 5.0,
            g_gammaCorrection.x) * g_envLumMultipliers.w;

        float4 factor3 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value46 = max(factor3.yw, factor3.xz);
        float value47 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
            * max(value46.y, value46.x) : 0.0;
        float3 sum23 = ratio - g_cameraPos.xyz;
        float dotProduct15 = dot(sum23, sum23);
        float product21 = (0.001 < abs(sum23.y) ? sum23.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio2 = (1.0 - exp2(-product21)) * g_fogParamsView.x / product21;
        float product22 = dotProduct15 * rsqrt(dotProduct15);
        float3 product23 = pow(saturate(dot(normalize(sum23), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product24 = max(product22 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio2;
        float blended5 = lerp(1.0
            - min(exp2(-(max(product22 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio2)), 1.0), 1.0,
            value47);
        float3 product25 = (g_fogParams.m_colorEdgeFog.xyz * blended5
            + lerp(1.0 - min(exp2(-product24), 1.0), 1.0, value47) * product23) * g_fogParams.m_scatterStartEnabled.y;
        float sum24 = 1.0 - blended5 * g_fogParams.m_scatterStartEnabled.y;
        bool condition14 = 0.0 != g_localFogForwardEnable.x;

        value48 = condition14 ? product25 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product25;
        value49 = condition14 ? sum24 * g_localFogForwardParams.w : sum24;

        if (CloudsShadowMode != 0 && !EnableShadows)
        {
            float product3 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;

            if (CloudsShadowMode == 1)
            {
                value22 = saturate(product3);
            }
            else
            {
                value22 = saturate(product3
                    + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                    float4(mul(float4(ratio, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w * g_cloudsShadowParams.y);
            }
        }
    }

    float value167, value168, value166;

    if (!EnableLocalShadows || SimplifiedDeferred)
    {
        bool3 condition = sum1 == float3(3.0, 7.0, 4.0);
        bool condition1 = condition.y || condition.x;
        float value7 = condition.y ? 0.23137255 : gBufferChannel0Sample.x;

        if (SimplifiedDeferred)
        {
            value7 *= g_simplifiedDeferredParams.vegetationMetallicMult;
        }

        float value9 = condition1 ? gBufferChannel1Sample.w * g_SSAOParams[0].y : gBufferChannel1Sample.w;
        float value11 = condition1 ? value7 : gBufferChannel0Sample.x;
        bool condition3 = condition2 || sum1 == 5.0 || condition.z;
        bool condition4 = g_lightingQuality < 2;
        bool condition5 = value5 == 1.0;
        float value12 = condition5 ? 0.0 : gBufferChannel0Sample.z;
        bool condition6 = condition4 && 0.01 < value12;
        float sum3 = 1.0 - gBufferChannel0Sample.z;
        float value17 = condition3 ? value12 : condition1 ? gBufferChannel0Sample.z : 0.0;
        int value18 = condition3 ? (condition6 ? (TransmissionType == 1 ? 1 : 2) : 0) : condition1
            ? (TransmissionType == 1 ? 1 : 2) : 0;
        float value19 = condition3 ? (condition5 ? sum3 : 1.0) : 1.0;
        float product2 = gBufferChannel0Sample.y * gBufferChannel0Sample.y;
        float value50, product4;

        if (EnableShadows)
        {
            float value6 = g_enableSSshadows ? 1.0 : 0.0;
            float value8 = condition1 ? (condition.y ? 0.0 : value6) : value6;
            int value15 = condition3 ? 1 : condition1 ? (sum1 == 2.0 ? 0 : 1) : 0;
            float value20 = condition3 ? (condition4 ? saturate(1.0 - value12) * value8 : value8) : value8;

            if (!SimplifiedDeferred)
            {
                value15 = condition9 ? 1 : value15;
            }

            float4 ssShadowMapSample = tex2Dlod(g_ssShadowMapSmlSampler, float4(product, 0.0, 0.0));
            float4 depthBasedEffectsTextureSample = tex2Dlod(g_depthBasedEffectsTextureSmlSampler,
                float4(product, 0.0, 0.0));
            float factor = saturate((condition1 ? 1.5 - gBufferChannel0Sample.z * 0.5 : 1.0) * ssShadowMapSample.z);
            float2 factor1 = saturate(ssShadowMapSample.xy);
            float value24 = min(factor + factor1.x, 1.0);
            float value25 = max(factor, factor1.x);

            product4 = (1.0 - max(value20 - depthBasedEffectsTextureSample.z * value20, value15 != 0 ? value25
                : value24)) * (1.0 - factor1.y);

            if (!SimplifiedDeferred)
            {
                value50 = min(value19, product4);
            }
        }

        float power2, value23, value51;

        if (!SimplifiedDeferred)
        {
            float value21 = condition9 ? g_SSAOParams[2].x : condition3 ? g_SSAOParams[2].x : condition1
                ? g_SSAOParams[0].x : 0.0;

            power2 = pow(condition9 ? 0.23137255 : value11, g_gammaCorrection.x);

            if (g_enableSSAO)
            {
                value51 = min(value21 * (tex2Dlod(g_depthBasedEffectsTextureLinearSmlSampler,
                    float4(product, 0.0, 0.0)).x - 1.0) + 1.0, 1.0 - value9);
            }
            else
            {
                value51 = 1.0 - value9;
            }

            if (!EnableShadows)
            {
                value23 = min(value19, 1.0);
            }
        }

        bool condition8, condition13;
        float value14, value16, power1, sum4, product5, value28, value29, value42, value10, sum251, sum250, sum252;
        float3 sum8, value13;
        float4 speedTreePropertyAtlasSample;

        if (!EnableShadows || SimplifiedDeferred)
        {
            speedTreePropertyAtlasSample = tex2Dlod(g_speedTreePropertiesSampler,
                float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
            value10 = condition1 ? speedTreePropertyAtlasSample.w : 0.0;

            if (SimplifiedDeferred)
            {
                bool condition7 = condition1 || condition3;

                value13 = condition7 ? power / sum2 : 0.0;
                value14 = condition7 ? sum2 : 0.0;
                condition8 = condition3 ? condition6 : condition1;
                value16 = condition3 ? 1.0 : value10;
                power1 = pow(value11, g_gammaCorrection.x);
                sum4 = 1.0 - saturate(value9 * g_simplifiedDeferredParams.bakedAOToShadowsMult);
                product5 = value17 * g_simplifiedDeferredParams.transmissionMult;

                float sum5 = 1.0 - min(pow(value9, g_simplifiedDeferredParams.bakedAOPower), 1.0);

                value29 = min(power1 * power1 * 3.2, 1.0);
                sum8 = value29 * (ratio1 - 1.0) + 1.0;

                float product15 = sum5 * sum5;
                float value35 = condition1 ? product15 : sum5;
                float value36 = min(value35 * 2.0, 1.0);

                value42 = min(power1 * 50.0, 1.0);
                condition13 = value18 == (TransmissionType == 1 ? 1 : 2);

                float3 product19 = product5 * (min(value14 * 1.5, 1.0) * value13);

                if (TransmissionType == 2)
                {
                    product19 *= value16 * (value13 - 1.0) + 1.0;
                }

                float value26;

                if (CloudsShadowMode == 0 && !EnableShadows)
                {
                    value26 = min(value19, sum4);
                }

                float dotProduct, dotProduct2, blended, dotProduct6, sum14, sum17, sum20, dotProduct7, dotProduct8,
                    sum15, sum16, sum18, sum19, sum21, sum22;
                float3 value27, product9;
                float4 product8, shGrid3DSample1;

                if (ShGridQuality == 3)
                {
                    dotProduct = dot(-direction2, direction);
                    dotProduct2 = dot(direction2, direction);
                }
                else
                {
                    float dotProduct1 = dot(-direction2.yzx, direction1);

                    dotProduct2 = dot(direction2.yzx, direction1);

                    float2 sum12 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                    float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.8125), 0.0);
                    bool2 condition10 = sum12 < 0.0;
                    bool condition11 = condition10.y || condition10.x;
                    bool2 condition12 = 1.0 < sum12;

                    blended = lerp(saturate((ratio.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition12.y
                        || condition12.x || condition11 ? 1.0 : 0.0);
                    shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                        float3(sum12, ShGridQuality <= 1 ? 0.0625 : 0.9375), 0.0);

                    if (ShGridQuality <= 1)
                    {
                        dotProduct6 = dot(g_sh9[0], float4(1.0, direction1));
                        dotProduct7 = dot(g_sh9[1], float4(1.0, direction1));
                        dotProduct8 = dot(g_sh9[2], float4(1.0, direction1));

                        float4 blended2 = lerp(shGrid3DSample1, g_sh9[0], blended);
                        float4 blended3 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.1875), 0.0),
                            g_sh9[1], blended);
                        float4 blended4 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum12, 0.3125), 0.0),
                            g_sh9[2], blended);
                        float dotProduct12 = dot(blended2.yzw, direction1);
                        float dotProduct13 = dot(blended3.yzw, direction1);
                        float dotProduct14 = dot(blended4.yzw, direction1);

                        sum17 = dotProduct12 + blended2.x;
                        sum18 = dotProduct13 + blended3.x;
                        sum19 = dotProduct14 + blended4.x;
                        sum20 = blended2.x - dotProduct12;
                        sum21 = blended3.x - dotProduct13;
                        sum22 = blended4.x - dotProduct14;

                        if (ShGridQuality == 0)
                        {
                            product8 = direction1.xyyz * direction1.zxyy;

                            float sum13 = direction1.z * direction1.z - direction1.x * direction1.x;

                            product9 = g_sh9[6].xyz * sum13;

                            float3 product10 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended) * sum13;

                            sum14 = product10.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum12, 0.4375), 0.0), g_sh9[3], blended), product8);
                            sum15 = product10.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum12, 0.5625), 0.0), g_sh9[4], blended), product8);
                            sum16 = product10.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum12, 0.6875), 0.0), g_sh9[5], blended), product8);
                        }
                    }

                    value27 = direction1 * -(dotProduct1 * 2.0);
                }

                if (ShGridQuality == 3)
                {
                    value27 = direction.yzx * -(dotProduct * 2.0);
                }

                float3 sum6 = value27 - direction2.yzx;

                value28 = abs(dotProduct2);

                float value33 = abs(dotProduct2) * 2.0;
                float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, factor2 * (sum6.zxy - sum * value)
                    + direction1.zxy, (min(value33, 1.0) * 0.5 + 0.5) * value34);
                float3 product14 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
                float4 envBRDFLutSample6 = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum7, abs(dotProduct2)), 0.0, 0.0));
                float blended60 = lerp(envBRDFLutSample6.y, envBRDFLutSample6.x, power1);
                float blended61 = lerp(blended60, min(blended60, 0.045), condition8 ? 1.0 : 0.0);
                float factor55 = saturate(envBRDFLutSample6.z - value29);
                float factor56 = saturate(value36 + pow(value36 + abs(dotProduct2), exp2(product2 * 8.0 - 1.0)) - 1.0);

                if (ShGridQuality == 0)
                {
                    dotProduct6 += product9.x + dot(g_sh9[3], product8);
                    dotProduct7 += product9.y + dot(g_sh9[4], product8);
                    dotProduct8 += product9.z + dot(g_sh9[5], product8);
                    sum20 += sum14;
                }
                else if (ShGridQuality == 3)
                {
                    sum20 = sum9 + (g_sh9[0].x - dotProduct3);
                }

                if (ShGridQuality == 0)
                {
                    sum21 += sum15;
                }
                else if (ShGridQuality == 3)
                {
                    sum21 = sum10 + (g_sh9[1].x - dotProduct4);
                }

                float dotProduct9, dotProduct10, dotProduct11, blended1;

                if (ShGridQuality == 0)
                {
                    sum22 += sum16;
                }
                else if (ShGridQuality == 3)
                {
                    sum22 = sum11 + (g_sh9[2].x - dotProduct5);
                }
                else if (ShGridQuality == 2)
                {
                    blended1 = lerp(dot(shGrid3DSample1, float4(1.0, direction1)), 1.0, blended);
                    dotProduct9 = dot(g_sh9[0].yzw, direction1);
                    dotProduct10 = dot(g_sh9[1].yzw, direction1);
                    dotProduct11 = dot(g_sh9[2].yzw, direction1);
                }

                if (ShGridQuality == 0)
                {
                    sum17 += sum14;
                }
                else if (ShGridQuality == 2)
                {
                    sum17 = dotProduct9 + g_sh9[0].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum17 = sum9 + (dotProduct3 + g_sh9[0].x);
                }

                if (ShGridQuality == 0)
                {
                    sum18 += sum15;
                }
                else if (ShGridQuality == 2)
                {
                    sum18 = dotProduct10 + g_sh9[1].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum18 = sum10 + (dotProduct4 + g_sh9[1].x);
                }

                if (ShGridQuality == 0)
                {
                    sum19 += sum16;
                }
                else if (ShGridQuality == 2)
                {
                    sum19 = dotProduct11 + g_sh9[2].x;
                }
                else if (ShGridQuality == 3)
                {
                    sum19 = sum11 + (dotProduct5 + g_sh9[2].x);
                }

                float value30 = max(sum17, 0.0001);
                float value31 = max(sum18, 0.0001);
                float value32 = max(sum19, 0.0001);
                float product11 = sum5 * value30;
                float product12 = sum5 * value31;
                float product13 = sum5 * value32;

                if (ShGridQuality == 2)
                {
                    product11 *= blended1;
                    product12 *= blended1;
                    product13 *= blended1;
                }

                float product16 = power.x * (product11 * g_sunLight.m_ambientTint.x);
                float product17 = power.y * (product12 * g_sunLight.m_ambientTint.y);
                float product18 = power.z * (product13 * g_sunLight.m_ambientTint.z);
                float value43;

                if (ShGridQuality != 2)
                {
                    value43 = max(sum20, 0.0001);
                }
                else
                {
                    value43 = blended1 * max(g_sh9[0].x - dotProduct9, 0.0001);
                }

                float value44;

                if (ShGridQuality != 2)
                {
                    value44 = max(sum21, 0.0001);
                }
                else
                {
                    value44 = blended1 * max(g_sh9[1].x - dotProduct10, 0.0001);
                }

                float value45;

                if (ShGridQuality != 2)
                {
                    value45 = max(sum22, 0.0001);
                }
                else
                {
                    value45 = blended1 * max(g_sh9[2].x - dotProduct11, 0.0001);
                }

                float value37;

                if (ShGridQuality <= 1)
                {
                    blended1 = min(value30 / max(dotProduct6, 0.0001), 1.0);
                    value37 = min(value31 / max(dotProduct7, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value37 = blended1;
                }

                float value38;

                if (ShGridQuality <= 1)
                {
                    value38 = min(value32 / max(dotProduct8, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value38 = blended1;
                }

                float value39;

                if (ShGridQuality != 3)
                {
                    value39 = product14.x * blended1;
                }
                else
                {
                    value39 = product14.x;
                }

                float value40;

                if (ShGridQuality != 3)
                {
                    value40 = product14.y * value37;
                }
                else
                {
                    value40 = product14.y;
                }

                float value41;

                if (ShGridQuality != 3)
                {
                    value41 = product14.z * value38;
                }
                else
                {
                    value41 = product14.z;
                }

                float product324 = sum8.x * lerp(product16, value39 * 0.125, factor56);
                float product325 = sum8.y * lerp(product17, value40 * 0.125, factor56);
                float product326 = sum8.z * lerp(product18, value41 * 0.125, factor56);

                sum250 = blended61 * product324 * value42
                    + (product16 * factor55 + (condition8 ? (condition13 ? product15 * (product19.x * value43) : 0.0)
                    : 0.0));
                sum251 = blended61 * product325 * value42
                    + (product17 * factor55 + (condition8 ? (condition13 ? product15 * (product19.y * value44) : 0.0)
                    : 0.0));
                sum252 = blended61 * product326 * value42
                    + (product18 * factor55 + (condition8 ? (condition13 ? product15 * (product19.z * value45) : 0.0)
                    : 0.0));

                if (CloudsShadowMode == 0 && !EnableShadows)
                {
                    if (0.0 < value26)
                    {
                        float3 product327 = g_HDRParams.y * g_sunLight.m_color.xyz;
                        float3 direction17 = normalize(direction2 - g_sunLight.m_dir);
                        float dotProduct88 = dot(direction1.zxy, -g_sunLight.m_dir);
                        float factor57 = saturate(dotProduct88);
                        float factor58 = saturate(dot(direction1.zxy, direction17));
                        float dotProduct89 = dot(-g_sunLight.m_dir, direction17);
                        bool condition58 = g_lightingQuality >= 2;
                        float sum253 = sum7 * sum7 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                        float3 value321 = condition58 ? ratio1 * power1 + (1.0 - power1) : sum8;
                        float value322 = condition58 ? power1 : value29;
                        float value323 = max(sum253, 0.01597927);
                        float product328 = value323 * value323;
                        float product329 = product328 * product328;
                        float sum254 = (factor58 * product329 - factor58) * factor58 + 1.0;
                        float ratio24 = product329 / (sum254 * sum254 * 3.1415925);
                        float product330 = sum253 * sum253;
                        float product331 = product330 * 0.5;
                        float sum255 = 1.0 - product330 * 0.5;
                        float value324 = condition58 ? 0.25 / max(value28, factor57) : 0.25
                            / ((value28 * sum255 + product331) * (factor57 * sum255 + product331) + 1.1755e-38);
                        float value325 = exp2(dotProduct89 * (dotProduct89 * -5.55473 - 6.98316));
                        float3 value326 = condition58 ? value321 * lerp(power1, 1.0, value325)
                            : (1.0 - power1 * value321) * value325 + value321 * power1;
                        float sum256 = sum253 * (dotProduct89 * dotProduct89) * 2.5 - 1.0;
                        float value327 = exp2(value28 * (value28 * -5.55473 - 6.98316));
                        float value328 = exp2(factor57 * (factor57 * -5.55473 - 6.98316));
                        float product332 = (condition58 ? 0.3183099 : (sum256 * value328 + 1.0)
                            * (sum256 * value327 + 1.0) * 0.3183099) * (1.0 - value322);
                        float value334;
                        float2 value335;

                        if (condition8)
                        {
                            float factor59 = saturate(dot(direction2, g_sunLight.m_dir));
                            float3 product333 = (value16
                                * (value13 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0)
                                - 1.0) + 1.0) * value13;
                            float3 product334 = product5 * product333;
                            float sum259 = 1.0 - value17 * g_simplifiedDeferredParams.transmissionMult;
                            float product337, sum261, value329;
                            float3 product340;

                            if (TransmissionType == 2)
                            {
                                float sum257 = dotProduct88 * 0.5 + 0.5;
                                float3 sum258 = 1.0 - product333 * product5;
                                float3 product335 = sum258 * 4.0;
                                float sum260 = sum259 * 0.2 + 0.8;
                                float product336 = sum260 * sum260;

                                product337 = product336 * product336;
                                sum261 = (factor59 * product337 - factor59) * factor59 + 1.0;
                                product340 = (factor57 * sum258 + product334)
                                    * (min(sum257 * sum257 + 0.75, 1.0) * product335 - product335 + 1.0);
                            }
                            else
                            {
                                value329 = factor59 * factor59;
                            }

                            if (TransmissionType == 2)
                            {
                                value329 = product337 / (sum261 * sum261 * 3.1415925);
                            }

                            float3 product338 = saturate(-dotProduct88) * (value329 * product334);
                            float value331;

                            if (TransmissionType == 1)
                            {
                                value331 = factor57 * sum259 + product5;
                            }
                            else
                            {
                                value331 = product340.x;
                            }

                            float product342 = value14 * (value331 - factor57);
                            float value330;
                            float3 product339, product341;

                            if (TransmissionType == 1)
                            {
                                product339 = product338 * 0.47746485;
                                product341 = product333 * 0.3183099;
                                value330 = product339.x;
                            }
                            else
                            {
                                value330 = product338.x;
                            }

                            float value332;

                            if (TransmissionType == 1)
                            {
                                value332 = product341.x;
                            }
                            else
                            {
                                value332 = 0.3183099;
                            }

                            float2 value333;

                            if (TransmissionType == 1)
                            {
                                value333 = (product342 + product339.yz) * product341.yz;
                            }
                            else
                            {
                                value333 = (value14 * (product340.yz - factor57) + product338.yz) * 0.3183099;
                            }

                            value334 = condition13 ? (product342 + value330) * value332 : 0.0;
                            value335 = condition13 ? value333 : 0.0;
                        }
                        else
                        {
                            value334 = 0.0;
                            value335 = 0.0;
                        }

                        float3 sum262 = power * max(factor57 * product332, 0.0) + factor57
                            * (value42 * (ratio24 * value324) * value326);
                        float2 product343 = product327.yz * (value335 + sum262.yz) * value26;

                        sum250 += product327.x * (value334 + sum262.x) * value26;
                        sum251 += product343.x;
                        sum252 += product343.y;
                    }
                }
            }
        }

        if (!SimplifiedDeferred)
        {
            if (abs(0.011764707 - gBufferChannel2Sample.w) < 0.00001 && condition2)
            {
                float3 product26 = g_HDRParams.y * g_sunLight.m_color.xyz;
                float3 direction3 = normalize(g_cameraPos.xyz - ratio);
                float3 direction4 = normalize(direction3 - g_sunLight.m_dir);
                float dotProduct16 = dot(-direction3.yzx, direction1);
                float3 sum25 = direction1 * -(dotProduct16 * 2.0) - direction3.yzx;
                float dotProduct17 = dot(direction3.yzx, direction1);
                float factor4 = saturate(dot(direction1.zxy, -g_sunLight.m_dir));
                float factor5 = saturate(dot(direction1.zxy, direction4));
                float dotProduct18 = dot(-g_sunLight.m_dir, direction4);
                float sum26 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler,
                    float4(float2(sum26, abs(dotProduct17)), 0.0, 0.0));
                float blended6 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, power2);
                float sum27 = power2 * 0.96 + 0.04;
                float3 blended7 = lerp(sum27, power, power2);
                float product27 = sum26 * sum26;
                float product28 = abs(dotProduct17) * abs(dotProduct17);
                float value52 = max(1.0 - product27 * product27, 0.001);
                float sum28 = 1.0001 - abs(dotProduct17) * abs(dotProduct17);
                float product29 = sum28 * sum28;
                float product30 = -(product28 / sum28) / value52 * 1.442695;
                float blended8 = lerp(blended6, (exp2(product30) * 4.0 / product29 + 1.0) / (value52 * 4.0 + 1.0)
                    * envBRDFLutSample.x, value17);
                float sum37 = min(abs(dotProduct17) * 2.0, 1.0) * 0.5 + 0.5;
                float value56 = max(product27 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                float4 pMREMSample1 = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(gBufferChannel0Sample.y * 1.35)
                    * (sum25.zxy - sum * value) + direction1.zxy, sum37 * value56);
                float3 product40 = exp2(pMREMSample1.w * 9.0) * (pMREMSample1.xyz * pMREMSample1.xyz);
                float3 product41 = product40 * 0.125;
                float value57 = condition1 ? value51 * value51 : value51;
                float factor6 = saturate(value57 * 2.0);
                float factor7 = saturate(factor6 + pow(factor6 + abs(dotProduct17), exp2(product2 * 8.0 - 1.0)) - 1.0);
                float factor10 = saturate(envBRDFLutSample.z - sum27);
                float value67 = condition9 ? 0.0 : 1.0;
                float4 factor11 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                float2 value78 = max(factor11.yw, factor11.xz);
                float value79 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value78.y, value78.x)
                    * saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                    * g_fogParams.m_scatterStartEnabled.w) : 0.0;
                float3 sum53 = ratio - g_cameraPos.xyz;
                float dotProduct22 = dot(sum53, sum53);
                float product65 = (0.001 < abs(sum53.y) ? sum53.y : 0.001)
                    * g_fogParams.m_densityHeightFalloffDistance.y;
                float ratio5 = (1.0 - exp2(-product65)) * g_fogParamsView.x / product65;
                float product66 = dotProduct22 * rsqrt(dotProduct22);
                float3 product67 = pow(saturate(dot(normalize(sum53), -g_sunLight.m_dir)),
                    max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                float product68 = max(product66 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio5;
                float blended18 = lerp(1.0
                    - min(exp2(-(ratio5 * max(product66 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0),
                    1.0, value79);
                float3 product69 = (g_fogParams.m_colorEdgeFog.xyz * blended18
                    + lerp(1.0 - min(exp2(-product68), 1.0), 1.0, value79) * product67)
                    * g_fogParams.m_scatterStartEnabled.y;
                float sum54 = 1.0 - blended18 * g_fogParams.m_scatterStartEnabled.y;
                bool condition20 = 0.0 != g_localFogForwardEnable.x;
                float3 value80 = condition20 ? product69 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
                    : product69;
                float value81 = condition20 ? sum54 * g_localFogForwardParams.w : sum54;
                float blended9, dotProduct19, sum35, dotProduct20, dotProduct21, sum36, sum34;
                float2 sum29;
                float4 shGrid3DSample2, shGrid3DSample3;

                if (ShGridQuality != 3)
                {
                    sum29 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                    shGrid3DSample2 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum29, 0.8125), 0.0);

                    bool2 condition15 = sum29 < 0.0;
                    bool condition16 = condition15.y || condition15.x;
                    bool2 condition17 = 1.0 < sum29;

                    blended9 = lerp(saturate((ratio.y - shGrid3DSample2.w) * g_shGridFade), 1.0, condition16
                        || condition17.y || condition17.x ? 1.0 : 0.0);
                    shGrid3DSample3 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                        float3(sum29, ShGridQuality <= 1 ? 0.1875 : 0.9375), 0.0);

                    if (ShGridQuality <= 1)
                    {
                        dotProduct19 = dot(g_sh9[0], float4(1.0, direction1));
                        dotProduct20 = dot(g_sh9[1], float4(1.0, direction1));
                        dotProduct21 = dot(g_sh9[2], float4(1.0, direction1));

                        float4 blended11 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum29, 0.0625), 0.0),
                            g_sh9[0], blended9);
                        float4 blended12 = lerp(shGrid3DSample3, g_sh9[1], blended9);
                        float4 blended13 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum29, 0.3125), 0.0),
                            g_sh9[2], blended9);

                        sum34 = dot(blended11.yzw, direction1) + blended11.x;
                        sum35 = dot(blended12.yzw, direction1) + blended12.x;
                        sum36 = dot(blended13.yzw, direction1) + blended13.x;
                    }
                }

                float sum31, sum32, sum33, blended10;
                float3 product33;
                float4 product31;

                if (ShGridQuality == 0 || ShGridQuality == 3)
                {
                    product31 = direction1.xyyz * direction1.zxyy;

                    float sum30 = direction1.z * direction1.z - direction1.x * direction1.x;
                    float3 product32 = g_sh9[6].xyz * sum30;

                    sum31 = product32.x + dot(g_sh9[3], product31);
                    sum32 = product32.y + dot(g_sh9[4], product31);
                    sum33 = product32.z + dot(g_sh9[5], product31);

                    if (ShGridQuality == 0)
                    {
                        product33 = lerp(shGrid3DSample2.xyz, g_sh9[6].xyz, blended9) * sum30;
                        dotProduct19 += sum31;
                        dotProduct20 += sum32;
                        dotProduct21 += sum33;
                    }
                }
                else if (ShGridQuality == 2)
                {
                    blended10 = lerp(dot(shGrid3DSample3, float4(1.0, direction1)), 1.0, blended9);
                }

                if (ShGridQuality >= 2)
                {
                    sum34 = dot(g_sh9[0].yzw, direction1) + g_sh9[0].x;
                    sum35 = dot(g_sh9[1].yzw, direction1) + g_sh9[1].x;
                    sum36 = dot(g_sh9[2].yzw, direction1) + g_sh9[2].x;
                }
                else if (ShGridQuality == 0)
                {
                    sum34 += product33.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum29, 0.4375),
                        0.0), g_sh9[3], blended9), product31);
                }

                if (ShGridQuality == 3)
                {
                    sum34 += sum31;
                }
                else if (ShGridQuality == 0)
                {
                    sum35 += product33.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum29, 0.5625),
                        0.0), g_sh9[4], blended9), product31);
                }

                if (ShGridQuality == 3)
                {
                    sum35 += sum32;
                }
                else if (ShGridQuality == 0)
                {
                    sum36 += product33.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum29, 0.6875),
                        0.0), g_sh9[5], blended9), product31);
                }

                if (ShGridQuality == 3)
                {
                    sum36 += sum33;
                }

                float value53 = max(sum34, 0.0001);
                float value54 = max(sum35, 0.0001);
                float value55 = max(sum36, 0.0001);
                float product34 = value51 * value53;
                float product35 = value51 * value54;
                float product36 = value51 * value55;

                if (ShGridQuality == 2)
                {
                    product34 *= blended10;
                    product35 *= blended10;
                    product36 *= blended10;
                }

                float product37 = product34 * g_sunLight.m_ambientTint.x;
                float product38 = product35 * g_sunLight.m_ambientTint.y;
                float product39 = product36 * g_sunLight.m_ambientTint.z;
                float product44 = power.x * product37;
                float product45 = power.y * product38;
                float product46 = power.z * product39;
                float value58;

                if (ShGridQuality <= 1)
                {
                    blended10 = min(value53 / max(dotProduct19, 0.0001), 1.0);
                    value58 = min(value54 / max(dotProduct20, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value58 = blended10;
                }

                float value59;

                if (ShGridQuality <= 1)
                {
                    value59 = min(value55 / max(dotProduct21, 0.0001), 1.0);
                }
                else if (ShGridQuality == 2)
                {
                    value59 = blended10;
                }

                float value60;

                if (ShGridQuality != 3)
                {
                    value60 = blended10 * product41.x;
                }
                else
                {
                    value60 = product41.x;
                }

                float value61;

                if (ShGridQuality != 3)
                {
                    value61 = value58 * product41.y;
                }
                else
                {
                    value61 = product41.y;
                }

                float value62;

                if (ShGridQuality != 3)
                {
                    value62 = value59 * product41.z;
                }
                else
                {
                    value62 = product41.z;
                }

                if (g_enableSSR)
                {
                    float value63 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                    float4 sSRMapSample = tex2Dlod(g_SSRtextureSmlSampler,
                        float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value63 * g_SSRparams.y));
                    float factor8 = saturate(sSRMapSample.w / (sSRMapSample.w + 0.033333335));
                    float product42 = factor8 * factor8;
                    float factor9 = saturate(product42 * product42 * 1.13 - value63 * min(product28, 1.0));
                    float value64;
                    float3 product43;

                    if (ShGridQuality == 3)
                    {
                        product43 = -product40 * 0.125;
                    }
                    else
                    {
                        value64 = -product41.x * blended10;
                    }

                    float value65;

                    if (ShGridQuality == 3)
                    {
                        value64 = product43.x;
                    }
                    else
                    {
                        value65 = -product41.y * value58;
                    }

                    float value66;

                    if (ShGridQuality == 3)
                    {
                        value65 = product43.y;
                    }
                    else
                    {
                        value66 = -product41.z * value59;
                    }

                    if (ShGridQuality == 3)
                    {
                        value66 = product43.z;
                    }

                    value61 += factor9 * (value65 + sSRMapSample.y);
                    value62 += factor9 * (value66 + sSRMapSample.z);
                    value60 += factor9 * (value64 + sSRMapSample.x);
                }

                float sum38 = factor10 * product44 * value67 + blended8
                    * (blended7.x * (factor7 * (value60 - product37 * power.x) + product44));
                float sum39 = factor10 * product45 * value67 + blended8
                    * (blended7.y * (factor7 * (value61 - product38 * power.y) + product45));
                float sum40 = factor10 * product46 * value67 + blended8
                    * (blended7.z * (factor7 * (value62 - product39 * power.z) + product46));

                if (!EnableShadows)
                {
                    if (0.0 < value23)
                    {
                        bool condition18 = g_lightingQuality >= 2;
                        float sum41 = sum26 * sum26 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                        float value68 = max(sum41, 0.01597927);
                        float product47 = value68 * value68;
                        float product48 = product47 * product47;
                        float sum42 = (factor5 * product48 - factor5) * factor5 + 1.0;
                        float ratio3 = product48 / (sum42 * sum42 * 3.1415925);
                        float product49 = sum41 * sum41;
                        float product50 = product49 * 0.5;
                        float sum43 = 1.0 - product49 * 0.5;
                        float value69 = condition18 ? 0.25 / max(abs(dotProduct17), factor4) : 0.25
                            / ((abs(dotProduct17) * sum43 + product50) * (factor4 * sum43 + product50) + 1.1755e-38);
                        float value70 = max(1.0 - sum41 * sum41, 0.001);
                        float sum44 = 1.0001 - factor5 * factor5;
                        float product51 = sum44 * sum44;
                        float product52 = -(factor5 * factor5 / sum44) / value70 * 1.442695;
                        float blended14 = lerp(ratio3, (exp2(product52) * 4.0 / product51 + 1.0)
                            / (value70 * 4.0 + 1.0), value17);
                        float3 blended15 = lerp(lerp(power2, power, power2), 1.0,
                            exp2(dotProduct18 * (dotProduct18 * -5.55473 - 6.98316)));
                        float sum45 = abs(dotProduct17) + factor4 - factor4 * abs(dotProduct17);
                        float sum46 = sum41 * (dotProduct18 * dotProduct18) * 2.5 - 1.0;
                        float value71 = exp2(abs(dotProduct17) * (abs(dotProduct17) * -5.55473 - 6.98316));
                        float value72 = exp2(factor4 * (factor4 * -5.55473 - 6.98316));
                        float product53 = (condition18 ? 0.3183099 : (sum46 * value72 + 1.0) * (sum46 * value71 + 1.0)
                            * 0.3183099) * (1.0 - power2);
                        float product54 = blended14 * lerp(value69, 1.0 / (sum45 * 4.0), value17)
                            * min(power2 * 50.0, 1.0);
                        float3 product55 = product26
                            * (max(factor4 * product53, 0.0) * power * value67 + factor4 * (product54 * blended15))
                            * value23;

                        sum39 += product55.y;
                        sum40 += product55.z;
                        sum38 += product55.x;
                    }
                }
                else if (0.0 < value50)
                {
                    bool condition19 = g_lightingQuality >= 2;
                    float sum47 = sum26 * sum26 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                    float value73 = max(sum47, 0.01597927);
                    float product56 = value73 * value73;
                    float product57 = product56 * product56;
                    float sum48 = (factor5 * product57 - factor5) * factor5 + 1.0;
                    float ratio4 = product57 / (sum48 * sum48 * 3.1415925);
                    float product58 = sum47 * sum47;
                    float product59 = product58 * 0.5;
                    float sum49 = 1.0 - product58 * 0.5;
                    float value74 = condition19 ? 0.25 / max(abs(dotProduct17), factor4) : 0.25
                        / ((abs(dotProduct17) * sum49 + product59) * (factor4 * sum49 + product59) + 1.1755e-38);
                    float value75 = max(1.0 - sum47 * sum47, 0.001);
                    float sum50 = 1.0001 - factor5 * factor5;
                    float product60 = sum50 * sum50;
                    float product61 = -(factor5 * factor5 / sum50) / value75 * 1.442695;
                    float blended16 = lerp(ratio4, (exp2(product61) * 4.0 / product60 + 1.0) / (value75 * 4.0 + 1.0),
                        value17);
                    float3 blended17 = lerp(lerp(power2, power, power2), 1.0,
                        exp2(dotProduct18 * (dotProduct18 * -5.55473 - 6.98316)));
                    float sum51 = abs(dotProduct17) + factor4 - factor4 * abs(dotProduct17);
                    float sum52 = sum47 * (dotProduct18 * dotProduct18) * 2.5 - 1.0;
                    float value76 = exp2(abs(dotProduct17) * (abs(dotProduct17) * -5.55473 - 6.98316));
                    float value77 = exp2(factor4 * (factor4 * -5.55473 - 6.98316));
                    float product62 = (condition19 ? 0.3183099 : (sum52 * value77 + 1.0) * (sum52 * value76 + 1.0)
                        * 0.3183099) * (1.0 - power2);
                    float product63 = blended16 * lerp(value74, 1.0 / (sum51 * 4.0), value17) * min(power2 * 50.0, 1.0);
                    float3 product64 = product26
                        * (max(factor4 * product62, 0.0) * power * value67 + factor4 * (product63 * blended17))
                        * value50;

                    sum39 += product64.y;
                    sum40 += product64.z;
                    sum38 += product64.x;
                }

                value167 = sum39 * value81 + value80.y;
                value168 = sum40 * value81 + value80.z;
                value166 = sum38 * value81 + value80.x;
            }
            else
            {
                float sum79, sum80, sum78;

                if (sum1 != 0.0)
                {
                    float4 speedTreePropertyAtlasSample1;

                    if (EnableShadows)
                    {
                        speedTreePropertyAtlasSample1 = tex2Dlod(g_speedTreePropertiesSampler,
                            float4(float2(gBufferChannel2Sample.w, 0.5), 0.0, 0.0));
                        value10 = condition1 ? speedTreePropertyAtlasSample1.w : 0.0;
                    }

                    float sum55 = max(max(power.z, power.y), power.x) + 0.00001;
                    bool condition21 = condition1 || condition3;
                    float3 value82 = condition21 ? power / sum55 : 0.0;
                    float value83 = condition21 ? sum55 : 0.0;
                    bool condition22 = condition3 ? condition6 : condition1;
                    float value84 = condition3 ? 1.0 : value10;
                    float3 product70 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction5 = normalize(g_cameraPos.xyz - ratio);
                    float3 direction6 = normalize(direction5 - g_sunLight.m_dir);
                    float dotProduct23 = dot(-direction5.yzx, direction1);
                    float3 sum56 = direction1 * -(dotProduct23 * 2.0) - direction5.yzx;
                    float dotProduct24 = dot(direction5.yzx, direction1);
                    float dotProduct25 = dot(direction1.zxy, -g_sunLight.m_dir);
                    float factor12 = saturate(dotProduct25);
                    float factor13 = saturate(dot(direction1.zxy, direction6));
                    float dotProduct26 = dot(-g_sunLight.m_dir, direction6);
                    float sum57 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                    float value85 = min(power2 * power2 * 3.2, 1.0);
                    float3 ratio6 = power / (power.x + 0.004);
                    float3 sum58 = value85 * (ratio6 - 1.0) + 1.0;
                    float4 envBRDFLutSample1 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum57, abs(dotProduct24)), 0.0, 0.0));
                    float blended19 = lerp(envBRDFLutSample1.y, envBRDFLutSample1.x, power2);
                    float sum76 = min(abs(dotProduct24) * 2.0, 1.0) * 0.5 + 0.5;
                    float value89 = max(sum57 * sum57 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                    float4 pMREMSample2 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        saturate(gBufferChannel0Sample.y * 1.35) * (sum56.zxy - sum * value) + direction1.zxy, sum76
                        * value89);
                    float3 product80 = exp2(pMREMSample2.w * 9.0) * (pMREMSample2.xyz * pMREMSample2.xyz);
                    float3 product81 = product80 * 0.125;
                    float product82 = value51 * value51;
                    float value90 = condition1 ? product82 : value51;
                    float factor14 = saturate(value90 * 2.0);
                    float factor15 = saturate(factor14 + pow(factor14 + abs(dotProduct24), exp2(product2 * 8.0 - 1.0))
                        - 1.0);
                    float factor18 = saturate(envBRDFLutSample1.z - value85);
                    float value100 = min(power2 * 50.0, 1.0);
                    bool condition26 = value18 == (TransmissionType == 1 ? 1 : 2);
                    float3 product91 = value17 * (min(value83 * 1.5, 1.0) * value82);

                    if (TransmissionType == 2)
                    {
                        product91 *= value84 * (value82 - 1.0) + 1.0;
                    }

                    float value104 = condition9 ? 0.0 : 1.0;
                    float blended20, dotProduct27, sum65, sum74, dotProduct28, dotProduct29, sum66, sum64, sum75, sum73;
                    float2 sum59;
                    float4 shGrid3DSample4, shGrid3DSample5;

                    if (ShGridQuality != 3)
                    {
                        sum59 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        shGrid3DSample4 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum59, 0.8125), 0.0);

                        bool2 condition23 = sum59 < 0.0;
                        bool condition24 = condition23.y || condition23.x;
                        bool2 condition25 = 1.0 < sum59;

                        blended20 = lerp(saturate((ratio.y - shGrid3DSample4.w) * g_shGridFade), 1.0, condition24
                            || condition25.y || condition25.x ? 1.0 : 0.0);
                        shGrid3DSample5 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum59, ShGridQuality <= 1 ? 0.0625 : 0.9375), 0.0);

                        if (ShGridQuality <= 1)
                        {
                            dotProduct27 = dot(g_sh9[0], float4(1.0, direction1));
                            dotProduct28 = dot(g_sh9[1], float4(1.0, direction1));
                            dotProduct29 = dot(g_sh9[2], float4(1.0, direction1));

                            float4 blended22 = lerp(shGrid3DSample5, g_sh9[0], blended20);
                            float4 blended23 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum59, 0.1875),
                                0.0), g_sh9[1], blended20);
                            float4 blended24 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum59, 0.3125),
                                0.0), g_sh9[2], blended20);
                            float dotProduct33 = dot(blended22.yzw, direction1);
                            float dotProduct34 = dot(blended23.yzw, direction1);
                            float dotProduct35 = dot(blended24.yzw, direction1);

                            sum64 = dotProduct33 + blended22.x;
                            sum65 = dotProduct34 + blended23.x;
                            sum66 = dotProduct35 + blended24.x;
                            sum73 = blended22.x - dotProduct33;
                            sum74 = blended23.x - dotProduct34;
                            sum75 = blended24.x - dotProduct35;
                        }
                    }

                    float sum61, sum67, sum62, sum63, sum68, sum69, blended21;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        float4 product71 = direction1.xyyz * direction1.zxyy;
                        float sum60 = direction1.z * direction1.z - direction1.x * direction1.x;
                        float3 product72 = g_sh9[6].xyz * sum60;

                        sum61 = product72.x + dot(g_sh9[3], product71);
                        sum62 = product72.y + dot(g_sh9[4], product71);
                        sum63 = product72.z + dot(g_sh9[5], product71);

                        if (ShGridQuality == 0)
                        {
                            float3 product73 = lerp(shGrid3DSample4.xyz, g_sh9[6].xyz, blended20) * sum60;

                            sum67 = product73.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum59, 0.4375), 0.0), g_sh9[3], blended20), product71);
                            sum68 = product73.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum59, 0.5625), 0.0), g_sh9[4], blended20), product71);
                            sum69 = product73.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                                float3(sum59, 0.6875), 0.0), g_sh9[5], blended20), product71);
                            dotProduct27 += sum61;
                            dotProduct28 += sum62;
                            dotProduct29 += sum63;
                        }
                    }
                    else if (ShGridQuality == 2)
                    {
                        blended21 = lerp(dot(shGrid3DSample5, float4(1.0, direction1)), 1.0, blended20);
                    }

                    float sum70, sum71, sum72;

                    if (ShGridQuality >= 2)
                    {
                        float dotProduct30 = dot(g_sh9[0].yzw, direction1);
                        float dotProduct31 = dot(g_sh9[1].yzw, direction1);
                        float dotProduct32 = dot(g_sh9[2].yzw, direction1);

                        sum64 = dotProduct30 + g_sh9[0].x;
                        sum65 = dotProduct31 + g_sh9[1].x;
                        sum66 = dotProduct32 + g_sh9[2].x;
                        sum70 = g_sh9[0].x - dotProduct30;
                        sum71 = g_sh9[1].x - dotProduct31;
                        sum72 = g_sh9[2].x - dotProduct32;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum64 += sum67;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum64 += sum61;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum65 += sum68;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum65 += sum62;
                    }
                    else if (ShGridQuality == 0)
                    {
                        sum66 += sum69;
                    }

                    if (ShGridQuality == 3)
                    {
                        sum66 += sum63;
                    }

                    float value86 = max(sum64, 0.0001);
                    float value87 = max(sum65, 0.0001);
                    float value88 = max(sum66, 0.0001);
                    float product74 = value51 * value86;
                    float product75 = value51 * value87;
                    float product76 = value51 * value88;

                    if (ShGridQuality == 2)
                    {
                        product74 *= blended21;
                        product75 *= blended21;
                        product76 *= blended21;
                    }

                    float product77 = product74 * g_sunLight.m_ambientTint.x;
                    float product78 = product75 * g_sunLight.m_ambientTint.y;
                    float product79 = product76 * g_sunLight.m_ambientTint.z;
                    float product85 = power.x * product77;
                    float product86 = power.y * product78;
                    float product87 = power.z * product79;

                    if (ShGridQuality == 0)
                    {
                        sum73 += sum67;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum73 = sum61 + sum70;
                    }

                    if (ShGridQuality == 0)
                    {
                        sum74 += sum68;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum74 = sum62 + sum71;
                    }

                    if (ShGridQuality == 0)
                    {
                        sum75 += sum69;
                    }
                    else if (ShGridQuality == 3)
                    {
                        sum75 = sum63 + sum72;
                    }

                    float value101;

                    if (ShGridQuality != 2)
                    {
                        value101 = max(sum73, 0.0001);
                    }
                    else
                    {
                        value101 = blended21 * max(sum70, 0.0001);
                    }

                    float value102;

                    if (ShGridQuality != 2)
                    {
                        value102 = max(sum74, 0.0001);
                    }
                    else
                    {
                        value102 = blended21 * max(sum71, 0.0001);
                    }

                    float value103;

                    if (ShGridQuality != 2)
                    {
                        value103 = max(sum75, 0.0001);
                    }
                    else
                    {
                        value103 = blended21 * max(sum72, 0.0001);
                    }

                    float value91;

                    if (ShGridQuality <= 1)
                    {
                        blended21 = min(value86 / max(dotProduct27, 0.0001), 1.0);
                        value91 = min(value87 / max(dotProduct28, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value91 = blended21;
                    }

                    float value92;

                    if (ShGridQuality <= 1)
                    {
                        value92 = min(value88 / max(dotProduct29, 0.0001), 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value92 = blended21;
                    }

                    float value93;

                    if (ShGridQuality != 3)
                    {
                        value93 = product81.x * blended21;
                    }
                    else
                    {
                        value93 = product81.x;
                    }

                    float value94;

                    if (ShGridQuality != 3)
                    {
                        value94 = product81.y * value91;
                    }
                    else
                    {
                        value94 = product81.y;
                    }

                    float value95;

                    if (ShGridQuality != 3)
                    {
                        value95 = product81.z * value92;
                    }
                    else
                    {
                        value95 = product81.z;
                    }

                    float sum77;

                    if (g_enableSSR)
                    {
                        float value96 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample1 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value96 * g_SSRparams.y));
                        float factor16 = saturate(sSRMapSample1.w / (sSRMapSample1.w + 0.033333335));
                        float product83 = factor16 * factor16;

                        sum77 = product83 * product83 * 1.13 - value96
                            * min(abs(dotProduct24) * abs(dotProduct24), 1.0);

                        float factor17 = saturate(sum77);
                        float value97;
                        float3 product84;

                        if (ShGridQuality == 3)
                        {
                            product84 = -product80 * 0.125;
                        }
                        else
                        {
                            value97 = -product81.x * blended21;
                        }

                        float value98;

                        if (ShGridQuality == 3)
                        {
                            value97 = product84.x;
                        }
                        else
                        {
                            value98 = -product81.y * value91;
                        }

                        float value99;

                        if (ShGridQuality == 3)
                        {
                            value98 = product84.y;
                        }
                        else
                        {
                            value99 = -product81.z * value92;
                        }

                        if (ShGridQuality == 3)
                        {
                            value99 = product84.z;
                        }

                        value94 += factor17 * (value98 + sSRMapSample1.y);
                        value95 += factor17 * (value99 + sSRMapSample1.z);
                        value93 += factor17 * (value97 + sSRMapSample1.x);
                    }
                    else
                    {
                        sum77 = 0.0;
                    }

                    float blended25 = lerp(blended19, min(blended19, 0.045), (1.0 - sum77) * (condition22 ? 1.0 : 0.0));
                    float product88 = blended25 * (sum58.x * (factor15 * (value93 - product77 * power.x) + product85));
                    float product89 = blended25 * (sum58.y * (factor15 * (value94 - product78 * power.y) + product86));
                    float product90 = blended25 * (sum58.z * (factor15 * (value95 - product79 * power.z) + product87));

                    sum78 = (product85 * factor18
                        + (condition22 ? (condition26 ? product82 * (value101 * product91.x) : 0.0) : 0.0)) * value104
                        + value100 * product88;
                    sum79 = (product86 * factor18
                        + (condition22 ? (condition26 ? product82 * (value102 * product91.y) : 0.0) : 0.0)) * value104
                        + value100 * product89;
                    sum80 = (product87 * factor18
                        + (condition22 ? (condition26 ? product82 * (value103 * product91.z) : 0.0) : 0.0)) * value104
                        + value100 * product90;

                    if (!EnableShadows)
                    {
                        if (0.0 < value23)
                        {
                            bool condition27 = g_lightingQuality >= 2;
                            float sum81 = sum57 * sum57 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                            float3 value105 = condition27 ? ratio6 * power2 + (1.0 - power2) : sum58;
                            float value106 = condition27 ? power2 : value85;
                            float value107 = max(sum81, 0.01597927);
                            float product92 = value107 * value107;
                            float product93 = product92 * product92;
                            float sum82 = (factor13 * product93 - factor13) * factor13 + 1.0;
                            float ratio7 = product93 / (sum82 * sum82 * 3.1415925);
                            float value108 = max(abs(dotProduct24), factor12);
                            float product94 = sum81 * sum81;
                            float product95 = product94 * 0.5;
                            float sum83 = 1.0 - product94 * 0.5;
                            float value109 = exp2(dotProduct26 * (dotProduct26 * -5.55473 - 6.98316));
                            float3 value110 = condition27 ? value105 * lerp(power2, 1.0, value109)
                                : (1.0 - power2 * value105) * value109 + power2 * value105;
                            float sum84 = sum81 * (dotProduct26 * dotProduct26) * 2.5 - 1.0;
                            float value111 = exp2(abs(dotProduct24) * (abs(dotProduct24) * -5.55473 - 6.98316));
                            float value112 = exp2(factor12 * (factor12 * -5.55473 - 6.98316));
                            float product96 = (condition27 ? 0.3183099 : (sum84 * value112 + 1.0)
                                * (sum84 * value111 + 1.0) * 0.3183099) * (1.0 - value106);
                            float product97 = ratio7
                                * (condition27 ? 0.25 / value108 : 0.25
                                / ((abs(dotProduct24) * sum83 + product95) * (factor12 * sum83 + product95)
                                + 1.1755e-38));
                            float value119;
                            float2 value118;

                            if (condition22)
                            {
                                float factor19 = saturate(dot(direction5, g_sunLight.m_dir));
                                float3 product98 = (value84
                                    * (value82 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz
                                    : 0.0) - 1.0) + 1.0) * value82;
                                float3 product99 = value17 * product98;
                                float product101, sum86, value113;
                                float3 product105;

                                if (TransmissionType == 2)
                                {
                                    float sum85 = (1.0 - value17) * 0.2 + 0.8;
                                    float product100 = sum85 * sum85;

                                    product101 = product100 * product100;
                                    sum86 = (factor19 * product101 - factor19) * factor19 + 1.0;

                                    float sum87 = dotProduct25 * 0.5 + 0.5;
                                    float3 sum88 = 1.0 - product98 * value17;
                                    float3 product103 = sum88 * 4.0;

                                    product105 = (factor12 * sum88 + product99)
                                        * (min(sum87 * sum87 + 0.75, 1.0) * product103 - product103 + 1.0);
                                }
                                else
                                {
                                    value113 = factor19 * factor19;
                                }

                                if (TransmissionType == 2)
                                {
                                    value113 = product101 / (sum86 * sum86 * 3.1415925);
                                }

                                float3 product102 = saturate(-dotProduct25) * (value113 * product99);
                                float value115;

                                if (TransmissionType == 1)
                                {
                                    value115 = lerp(value17, 1.0, factor12);
                                }
                                else
                                {
                                    value115 = product105.x;
                                }

                                float product107 = value83 * (value115 - factor12);
                                float value114;
                                float3 product104, product106;

                                if (TransmissionType == 1)
                                {
                                    product104 = product102 * 0.47746485;
                                    product106 = product98 * 0.3183099;
                                    value114 = product104.z;
                                }
                                else
                                {
                                    value114 = product102.x;
                                }

                                float value116;

                                if (TransmissionType == 1)
                                {
                                    value116 = product106.z;
                                }
                                else
                                {
                                    value116 = 0.3183099;
                                }

                                float2 value117;

                                if (TransmissionType == 1)
                                {
                                    value117 = product106.xy * (product107 + product104.xy);
                                }
                                else
                                {
                                    value117 = (value83 * (product105.zy - factor12) + product102.zy) * 0.3183099;
                                }

                                value119 = condition26 ? value116 * (product107 + value114) : 0.0;
                                value118 = condition26 ? value117 : 0.0;
                            }
                            else
                            {
                                value119 = 0.0;
                                value118 = 0.0;
                            }

                            float3 sum89 = max(factor12 * product96, 0.0) * power * value104 + factor12
                                * (value100 * product97 * value110);
                            float2 product108 = value118 * value104;
                            float product109 = value119 * value104;
                            float value120;

                            if (TransmissionType == 1)
                            {
                                value120 = product108.x;
                            }
                            else
                            {
                                value120 = product109;
                                product109 = product108.x;
                            }

                            sum79 += product70.y * (product108.y + sum89.y) * value23;
                            sum80 += product70.z * (product109 + sum89.z) * value23;
                            sum78 += product70.x * (value120 + sum89.x) * value23;
                        }
                    }
                    else if (0.0 < value50)
                    {
                        bool condition28 = g_lightingQuality >= 2;
                        float sum90 = sum57 * sum57 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                        float3 value121 = condition28 ? ratio6 * power2 + (1.0 - power2) : sum58;
                        float value122 = condition28 ? power2 : value85;
                        float value123 = max(sum90, 0.01597927);
                        float product110 = value123 * value123;
                        float product111 = product110 * product110;
                        float sum91 = (factor13 * product111 - factor13) * factor13 + 1.0;
                        float ratio8 = product111 / (sum91 * sum91 * 3.1415925);
                        float value124 = max(abs(dotProduct24), factor12);
                        float product112 = sum90 * sum90;
                        float product113 = product112 * 0.5;
                        float sum92 = 1.0 - product112 * 0.5;
                        float value125 = exp2(dotProduct26 * (dotProduct26 * -5.55473 - 6.98316));
                        float3 value126 = condition28 ? value121 * lerp(power2, 1.0, value125)
                            : (1.0 - power2 * value121) * value125 + power2 * value121;
                        float sum93 = sum90 * (dotProduct26 * dotProduct26) * 2.5 - 1.0;
                        float value127 = exp2(abs(dotProduct24) * (abs(dotProduct24) * -5.55473 - 6.98316));
                        float value128 = exp2(factor12 * (factor12 * -5.55473 - 6.98316));
                        float product114 = (condition28 ? 0.3183099 : (sum93 * value128 + 1.0)
                            * (sum93 * value127 + 1.0) * 0.3183099) * (1.0 - value122);
                        float product115 = ratio8
                            * (condition28 ? 0.25 / value124 : 0.25
                            / ((abs(dotProduct24) * sum92 + product113) * (factor12 * sum92 + product113)
                            + 1.1755e-38));
                        float value135;
                        float2 value134;

                        if (condition22)
                        {
                            float factor20 = saturate(dot(direction5, g_sunLight.m_dir));
                            float3 product116 = (value84
                                * (value82 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample1.xyz : 0.0)
                                - 1.0) + 1.0) * value82;
                            float3 product117 = value17 * product116;
                            float product119, sum95, value129;
                            float3 product123;

                            if (TransmissionType == 2)
                            {
                                float sum94 = (1.0 - value17) * 0.2 + 0.8;
                                float product118 = sum94 * sum94;

                                product119 = product118 * product118;
                                sum95 = (factor20 * product119 - factor20) * factor20 + 1.0;

                                float sum96 = dotProduct25 * 0.5 + 0.5;
                                float3 sum97 = 1.0 - product116 * value17;
                                float3 product121 = sum97 * 4.0;

                                product123 = (factor12 * sum97 + product117)
                                    * (min(sum96 * sum96 + 0.75, 1.0) * product121 - product121 + 1.0);
                            }
                            else
                            {
                                value129 = factor20 * factor20;
                            }

                            if (TransmissionType == 2)
                            {
                                value129 = product119 / (sum95 * sum95 * 3.1415925);
                            }

                            float3 product120 = saturate(-dotProduct25) * (value129 * product117);
                            float value131;

                            if (TransmissionType == 1)
                            {
                                value131 = lerp(value17, 1.0, factor12);
                            }
                            else
                            {
                                value131 = product123.x;
                            }

                            float product125 = value83 * (value131 - factor12);
                            float value130;
                            float3 product122, product124;

                            if (TransmissionType == 1)
                            {
                                product122 = product120 * 0.47746485;
                                product124 = product116 * 0.3183099;
                                value130 = product122.z;
                            }
                            else
                            {
                                value130 = product120.x;
                            }

                            float value132;

                            if (TransmissionType == 1)
                            {
                                value132 = product124.z;
                            }
                            else
                            {
                                value132 = 0.3183099;
                            }

                            float2 value133;

                            if (TransmissionType == 1)
                            {
                                value133 = product124.xy * (product125 + product122.xy);
                            }
                            else
                            {
                                value133 = (value83 * (product123.zy - factor12) + product120.zy) * 0.3183099;
                            }

                            value135 = condition26 ? value132 * (product125 + value130) : 0.0;
                            value134 = condition26 ? value133 : 0.0;
                        }
                        else
                        {
                            value135 = 0.0;
                            value134 = 0.0;
                        }

                        float3 sum98 = max(factor12 * product114, 0.0) * power * value104 + factor12
                            * (value100 * product115 * value126);
                        float2 product126 = value134 * value104;
                        float product127 = value135 * value104;
                        float value136;

                        if (TransmissionType == 1)
                        {
                            value136 = product126.x;
                        }
                        else
                        {
                            value136 = product127;
                            product127 = product126.x;
                        }

                        sum79 += product70.y * (product126.y + sum98.y) * value50;
                        sum80 += product70.z * (product127 + sum98.z) * value50;
                        sum78 += product70.x * (value136 + sum98.x) * value50;
                    }
                }
                else
                {
                    float3 direction7 = normalize(g_cameraPos.xyz - ratio);
                    float dotProduct36 = dot(-direction7.yzx, direction1);
                    float3 sum99 = direction1 * -(dotProduct36 * 2.0) - direction7.yzx;
                    float dotProduct37 = dot(direction7.yzx, direction1);
                    float sum100 = 1.0 - gBufferChannel0Sample.y * gBufferChannel0Sample.y;
                    float4 envBRDFLutSample2 = tex2Dlod(g_EnvBRDFLutSampler,
                        float4(float2(sum100, abs(dotProduct37)), 0.0, 0.0));
                    float blended26 = lerp(envBRDFLutSample2.y, envBRDFLutSample2.x, power2);
                    float value137 = min(power2 * power2 * 3.2, 1.0);
                    float3 sum101 = value137 * (power / (power.x + 0.004) - 1.0) + 1.0;
                    float dotProduct38 = dot(g_sh9[0], float4(1.0, direction1));
                    float dotProduct39 = dot(g_sh9[1], float4(1.0, direction1));
                    float dotProduct40 = dot(g_sh9[2], float4(1.0, direction1));
                    float sum104 = min(abs(dotProduct37) * 2.0, 1.0) * 0.5 + 0.5;
                    float value147 = max(sum100 * sum100 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
                    float3 product135 = -sum * value;
                    float4 pMREMSample3 = g_PMREM.SampleLevel(g_PMREMSml_shared,
                        saturate(gBufferChannel0Sample.y * 1.35) * (product135 + sum99.zxy) + direction1.zxy, sum104
                        * value147);
                    float3 product136 = exp2(pMREMSample3.w * 9.0) * (pMREMSample3.xyz * pMREMSample3.xyz);
                    float3 product137 = product136 * 0.125;
                    float factor21 = saturate(value51 * 2.0);
                    float factor22 = saturate(factor21 + pow(factor21 + abs(dotProduct37), exp2(product2 * 8.0 - 1.0))
                        - 1.0);
                    float factor25 = saturate(envBRDFLutSample2.z - value137);
                    float value157 = min(power2 * 50.0, 1.0);
                    float sum105 = 1.0 - (1.0 - dotProduct36 * dotProduct36) * 0.56532305;
                    float3 value158 = sum105 >= 0.0 ? direction7 * -0.7518797 - direction1.zxy
                        * (dotProduct36 * 0.7518797 + sqrt(sum105)) : 0.0;
                    float3 sum106 = product135 + ratio;
                    float3 sum107 = value158 * 2.0;
                    float3 direction8 = normalize(lerp(normalize(sum106
                        - (sum107 * dot(value158.yzx, -direction1) + ratio)), direction1.zxy, gBufferChannel2Sample.w
                        * 0.8));
                    float dotProduct44 = dot(value158, direction8);
                    float sum108 = 1.0 - (1.0 - dotProduct44 * dotProduct44) * 1.7689002;
                    float3 value159 = sum108 >= 0.0 ? value158 * 1.33 - direction8
                        * (dotProduct44 * 1.33 + sqrt(sum108)) : 0.0;
                    float sum109 = 1.0 - gBufferChannel0Sample.y;
                    float4 pMREMSample4 = g_PMREM.SampleLevel(g_PMREMSml_shared, value159, sum104
                        * max(sum109 * sum109 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
                    float3 product143 = gBufferChannel0Sample.z
                        * pow(tex2Dlod(iceLUTMapSampler, float4(float2(sum3, 0.0), 0.0, 0.0)).xyz, g_gammaCorrection.x);
                    float3 product144 = exp2(pMREMSample4.w * 9.0) * (pMREMSample4.xyz * pMREMSample4.xyz) * product143
                        * 0.125;
                    float dotProduct45 = dot(g_sunLight.m_dir.yzx, direction1);
                    float sum110 = 1.0 - (1.0 - dotProduct45 * dotProduct45) * 0.56532305;
                    float sum111 = dotProduct45 * 0.7518797 + sqrt(sum110);
                    float dotProduct46 = dot(-direction1.zxy,
                        normalize(value159 + (sum110 >= 0.0 ? g_sunLight.m_dir * 0.7518797 - direction1.zxy * sum111
                        : 0.0)));
                    float value160 = max(gBufferChannel0Sample.y * (0.424 - product143.x * 0.281), 0.01597927);
                    float product145 = value160 * value160;
                    float product146 = product145 * product145;
                    float sum112 = (dotProduct46 * product146 - dotProduct46) * dotProduct46 + 1.0;
                    float product147 = sum112 * sum112 * 3.1415925;
                    float3 value161 = max(dotProduct45 * (product146 / product147) * g_HDRParams.y * 0.063661985
                        * (product143 * g_sunLight.m_color.xyz), 0.0);
                    float blended27, product130, blended28;
                    float2 sum102;
                    float4 shGrid3DSample6, shGrid3DSample7;

                    if (ShGridQuality != 3)
                    {
                        sum102 = ratio.xz * g_shGridSize.zw - g_shGridSize.xy;
                        shGrid3DSample6 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum102, 0.8125), 0.0);

                        bool2 condition29 = sum102 < 0.0;
                        bool condition30 = condition29.y || condition29.x;
                        bool2 condition31 = 1.0 < sum102;

                        blended27 = lerp(saturate((ratio.y - shGrid3DSample6.w) * g_shGridFade), 1.0, condition30
                            || condition31.y || condition31.x ? 1.0 : 0.0);
                        shGrid3DSample7 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
                            float3(sum102, ShGridQuality <= 1 ? 0.0625 : 0.9375), 0.0);

                        if (ShGridQuality == 2)
                        {
                            blended28 = lerp(dot(shGrid3DSample7, float4(1.0, direction1)), 1.0, blended27);
                            product130 = value51 * blended28;
                        }
                    }

                    float3 product131;
                    float4 product128;

                    if (ShGridQuality == 0 || ShGridQuality == 3)
                    {
                        product128 = direction1.xyyz * direction1.zxyy;

                        float sum103 = direction1.z * direction1.z - direction1.x * direction1.x;
                        float3 product129 = g_sh9[6].xyz * sum103;

                        if (ShGridQuality == 0)
                        {
                            product131 = lerp(shGrid3DSample6.xyz, g_sh9[6].xyz, blended27) * sum103;
                        }

                        dotProduct38 += product129.x + dot(g_sh9[3], product128);
                        dotProduct39 += product129.y + dot(g_sh9[4], product128);
                        dotProduct40 += product129.z + dot(g_sh9[5], product128);
                    }

                    float value138 = max(dotProduct38, 0.0001);
                    float value139 = max(dotProduct39, 0.0001);
                    float value140 = max(dotProduct40, 0.0001);
                    float value141, value142, value143;

                    if (ShGridQuality <= 1)
                    {
                        float dotProduct41 = dot(lerp(shGrid3DSample7, g_sh9[0], blended27), float4(1.0, direction1));
                        float dotProduct42 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum102, 0.1875),
                            0.0), g_sh9[1], blended27), float4(1.0, direction1));
                        float dotProduct43 = dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum102, 0.3125),
                            0.0), g_sh9[2], blended27), float4(1.0, direction1));

                        if (ShGridQuality == 0)
                        {
                            dotProduct41 += product131.x
                                + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum102, 0.4375), 0.0),
                                g_sh9[3], blended27), product128);
                            dotProduct42 += product131.y
                                + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum102, 0.5625), 0.0),
                                g_sh9[4], blended27), product128);
                            dotProduct43 += product131.z
                                + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum102, 0.6875), 0.0),
                                g_sh9[5], blended27), product128);
                        }

                        value141 = max(dotProduct41, 0.0001);
                        value142 = max(dotProduct42, 0.0001);
                        value143 = max(dotProduct43, 0.0001);
                    }
                    else if (ShGridQuality == 3)
                    {
                        value141 = value138;
                        value142 = value139;
                        value143 = value140;
                    }

                    float value144;

                    if (ShGridQuality != 2)
                    {
                        value144 = value51 * value141;
                    }
                    else
                    {
                        value144 = product130 * value138;
                    }

                    float value145;

                    if (ShGridQuality != 2)
                    {
                        value145 = value51 * value142;
                    }
                    else
                    {
                        value145 = product130 * value139;
                    }

                    float value146;

                    if (ShGridQuality != 2)
                    {
                        value146 = value51 * value143;
                    }
                    else
                    {
                        value146 = product130 * value140;
                    }

                    float product132 = value144 * g_sunLight.m_ambientTint.x;
                    float product133 = value145 * g_sunLight.m_ambientTint.y;
                    float product134 = value146 * g_sunLight.m_ambientTint.z;
                    float product140 = power.x * product132;
                    float product141 = power.y * product133;
                    float product142 = power.z * product134;
                    float blended29 = lerp(product144.x, product132 * power.x, gBufferChannel2Sample.w);
                    float blended30 = lerp(product144.y, product133 * power.y, gBufferChannel2Sample.w);
                    float blended31 = lerp(product144.z, product134 * power.z, gBufferChannel2Sample.w);
                    float value148;

                    if (ShGridQuality <= 1)
                    {
                        blended28 = min(value141 / value138, 1.0);
                        value148 = min(value142 / value139, 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value148 = blended28;
                    }

                    float value149;

                    if (ShGridQuality <= 1)
                    {
                        value149 = min(value143 / value140, 1.0);
                    }
                    else if (ShGridQuality == 2)
                    {
                        value149 = blended28;
                    }

                    float value150;

                    if (ShGridQuality != 3)
                    {
                        value150 = product137.x * blended28;
                    }
                    else
                    {
                        value150 = product137.x;
                    }

                    float value151;

                    if (ShGridQuality != 3)
                    {
                        value151 = product137.y * value148;
                    }
                    else
                    {
                        value151 = product137.y;
                    }

                    float value152;

                    if (ShGridQuality != 3)
                    {
                        value152 = product137.z * value149;
                    }
                    else
                    {
                        value152 = product137.z;
                    }

                    if (g_enableSSR)
                    {
                        float value153 = min(pow(1.0 - gBufferChannel0Sample.y, 2.27) * 7.6625, 1.0);
                        float4 sSRMapSample2 = tex2Dlod(g_SSRtextureSmlSampler,
                            float4(min(product, g_DRRParams.xy - g_DRRParams.zw), 0.0, value153 * g_SSRparams.y));
                        float factor23 = saturate(sSRMapSample2.w / (sSRMapSample2.w + 0.033333335));
                        float product138 = factor23 * factor23;
                        float factor24 = saturate(product138 * product138 * 1.13 - value153
                            * min(abs(dotProduct37) * abs(dotProduct37), 1.0));
                        float value154;
                        float3 product139;

                        if (ShGridQuality == 3)
                        {
                            product139 = -product136 * 0.125;
                        }
                        else
                        {
                            value154 = -product137.x * blended28;
                        }

                        float value155;

                        if (ShGridQuality == 3)
                        {
                            value154 = product139.x;
                        }
                        else
                        {
                            value155 = -product137.y * value148;
                        }

                        float value156;

                        if (ShGridQuality == 3)
                        {
                            value155 = product139.y;
                        }
                        else
                        {
                            value156 = -product137.z * value149;
                        }

                        if (ShGridQuality == 3)
                        {
                            value156 = product139.z;
                        }

                        value150 += factor24 * (value154 + sSRMapSample2.x);
                        value151 += factor24 * (value155 + sSRMapSample2.y);
                        value152 += factor24 * (value156 + sSRMapSample2.z);
                    }

                    sum79 = value161.y + (blended30 * factor25 + value157
                        * (blended26 * (sum101.y * (factor22 * (value151 - product133 * power.y) + product141))));
                    sum80 = value161.z + (blended31 * factor25 + value157
                        * (blended26 * (sum101.z * (factor22 * (value152 - product134 * power.z) + product142))));
                    sum78 = value161.x + (blended29 * factor25 + value157
                        * (blended26 * (sum101.x * (factor22 * (value150 - product132 * power.x) + product140))));
                }

                float3 product148 = pow(g_GBufferChannel4.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
                    0.0).xyz * 5.0, g_gammaCorrection.x) * g_envLumMultipliers.w;
                float4 factor26 = saturate((ratio.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
                float2 value162 = max(factor26.yw, factor26.xz);
                float value163 = 0.0 != g_fogParams.m_colorEdgeFog.w
                    ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio.y * 0.001)
                    * g_fogParams.m_scatterStartEnabled.w) * max(value162.y, value162.x) : 0.0;
                float3 sum113 = ratio - g_cameraPos.xyz;
                float dotProduct47 = dot(sum113, sum113);
                float product149 = (0.001 < abs(sum113.y) ? sum113.y : 0.001)
                    * g_fogParams.m_densityHeightFalloffDistance.y;
                float ratio9 = (1.0 - exp2(-product149)) * g_fogParamsView.x / product149;
                float product150 = dotProduct47 * rsqrt(dotProduct47);
                float3 product151 = pow(saturate(dot(normalize(sum113), -g_sunLight.m_dir)),
                    max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
                float product152 = max(product150 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio9;
                float blended32 = lerp(1.0
                    - min(exp2(-(max(product150 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio9)), 1.0),
                    1.0, value163);
                float3 product153 = (g_fogParams.m_colorEdgeFog.xyz * blended32
                    + lerp(1.0 - min(exp2(-product152), 1.0), 1.0, value163) * product151)
                    * g_fogParams.m_scatterStartEnabled.y;
                float sum114 = 1.0 - blended32 * g_fogParams.m_scatterStartEnabled.y;
                bool condition32 = 0.0 != g_localFogForwardEnable.x;
                float3 value164 = condition32 ? product153 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
                    : product153;
                float value165 = condition32 ? sum114 * g_localFogForwardParams.w : sum114;

                value167 = (product148.y + sum79) * value165 + value164.y;
                value168 = (product148.z + sum80) * value165 + value164.z;
                value166 = (product148.x + sum78) * value165 + value164.x;
            }
        }
        else
        {
            if (CloudsShadowMode != 0 && !EnableShadows)
            {
                product4 = 1.0 - value22;
            }

            if (CloudsShadowMode != 0 || EnableShadows)
            {
                float value336 = min(value19, min(sum4, product4));

                if (0.0 < value336)
                {
                    float3 product344 = g_HDRParams.y * g_sunLight.m_color.xyz;
                    float3 direction18 = normalize(direction2 - g_sunLight.m_dir);
                    float dotProduct90 = dot(direction1.zxy, -g_sunLight.m_dir);
                    float factor60 = saturate(dotProduct90);
                    float factor61 = saturate(dot(direction1.zxy, direction18));
                    float dotProduct91 = dot(-g_sunLight.m_dir, direction18);
                    bool condition59 = g_lightingQuality >= 2;
                    float sum263 = sum7 * sum7 + max(0.3 - abs(gBufferChannel0Sample.y) * 1.3, 0.0);
                    float3 value337 = condition59 ? ratio1 * power1 + (1.0 - power1) : sum8;
                    float value338 = condition59 ? power1 : value29;
                    float value339 = max(sum263, 0.01597927);
                    float product345 = value339 * value339;
                    float product346 = product345 * product345;
                    float sum264 = (factor61 * product346 - factor61) * factor61 + 1.0;
                    float ratio25 = product346 / (sum264 * sum264 * 3.1415925);
                    float product347 = sum263 * sum263;
                    float product348 = product347 * 0.5;
                    float sum265 = 1.0 - product347 * 0.5;
                    float value340 = condition59 ? 0.25 / max(value28, factor60) : 0.25
                        / ((value28 * sum265 + product348) * (factor60 * sum265 + product348) + 1.1755e-38);
                    float value341 = exp2(dotProduct91 * (dotProduct91 * -5.55473 - 6.98316));
                    float3 value342 = condition59 ? value337 * lerp(power1, 1.0, value341) : (1.0 - power1 * value337)
                        * value341 + value337 * power1;
                    float sum266 = sum263 * (dotProduct91 * dotProduct91) * 2.5 - 1.0;
                    float value343 = exp2(value28 * (value28 * -5.55473 - 6.98316));
                    float value344 = exp2(factor60 * (factor60 * -5.55473 - 6.98316));
                    float product349 = (1.0 - value338)
                        * (condition59 ? 0.3183099 : (sum266 * value344 + 1.0) * (sum266 * value343 + 1.0) * 0.3183099);
                    float value353, value352, value351;

                    if (condition8)
                    {
                        float factor62 = saturate(dot(direction2, g_sunLight.m_dir));
                        float3 product350 = (value16
                            * (value13 * (condition3 ? 1.0 : condition1 ? speedTreePropertyAtlasSample.xyz : 0.0)
                            - 1.0) + 1.0) * value13;
                        float3 product351 = product5 * product350;
                        float sum269 = 1.0 - value17 * g_simplifiedDeferredParams.transmissionMult;
                        float product354, sum271, value345;
                        float3 product357;

                        if (TransmissionType == 2)
                        {
                            float sum267 = dotProduct90 * 0.5 + 0.5;
                            float3 sum268 = 1.0 - product350 * product5;
                            float3 product352 = sum268 * 4.0;
                            float sum270 = sum269 * 0.2 + 0.8;
                            float product353 = sum270 * sum270;

                            product354 = product353 * product353;
                            sum271 = (factor62 * product354 - factor62) * factor62 + 1.0;
                            product357 = (factor60 * sum268 + product351)
                                * (min(sum267 * sum267 + 0.75, 1.0) * product352 - product352 + 1.0);
                        }
                        else
                        {
                            value345 = factor62 * factor62;
                        }

                        if (TransmissionType == 2)
                        {
                            value345 = product354 / (sum271 * sum271 * 3.1415925);
                        }

                        float3 product355 = saturate(-dotProduct90) * (value345 * product351);
                        float value347;

                        if (TransmissionType == 1)
                        {
                            value347 = factor60 * sum269 + product5;
                        }
                        else
                        {
                            value347 = product357.z;
                        }

                        float product359 = value14 * (value347 - factor60);
                        float value346;
                        float2 product361;
                        float3 product356, product358;

                        if (TransmissionType == 1)
                        {
                            product356 = product355 * 0.47746485;
                            product358 = product350 * 0.3183099;
                            product361 = (product359 + product356.yz) * product358.yz;
                        }
                        else
                        {
                            value346 = product355.z;
                        }

                        float value348;

                        if (TransmissionType == 1)
                        {
                            value346 = product356.x;
                        }
                        else
                        {
                            value348 = 0.3183099;
                        }

                        float2 product360;

                        if (TransmissionType == 1)
                        {
                            value348 = product358.x;
                        }
                        else
                        {
                            product360 = (value14 * (product357.xy - factor60) + product355.xy) * 0.3183099;
                        }

                        float value349, value350;

                        if (TransmissionType == 1)
                        {
                            value349 = product361.x;
                        }
                        else
                        {
                            value349 = product360.y;
                            value350 = product360.x;
                        }

                        if (TransmissionType == 1)
                        {
                            value350 = product361.y;
                        }

                        value353 = condition13 ? (product359 + value346) * value348 : 0.0;
                        value352 = condition13 ? value349 : 0.0;
                        value351 = condition13 ? value350 : 0.0;
                    }
                    else
                    {
                        value353 = 0.0;
                        value352 = 0.0;
                        value351 = 0.0;
                    }

                    float value354;

                    if (TransmissionType == 2)
                    {
                        value354 = value351;
                    }
                    else
                    {
                        value354 = value353;
                        value353 = value351;
                    }

                    float3 sum272 = power * max(factor60 * product349, 0.0) + factor60
                        * (value42 * (ratio25 * value340) * value342);

                    sum251 += product344.y * (value352 + sum272.y) * value336;
                    sum252 += product344.z * (value353 + sum272.z) * value336;
                    sum250 += product344.x * (value354 + sum272.x) * value336;
                }
            }

            output.sv_target0.xyz = float3((product20.x + sum250) * value49 + value48.x, (product20.y + sum251)
                * value49 + value48.y, (product20.z + sum252) * value49 + value48.z);
        }
    }
    else
    {
        output.sv_target0.xyz = float3(product179, product180, product181);
    }

    if (!EnableLocalShadows && !SimplifiedDeferred)
    {
        output.sv_target0.xyz = float3(value166, value167, value168);
    }

    return output;
}

technique DummyTechnique
{
    pass Combined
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique Sun
{
    pass ClearStencil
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
            StencilFunc = ALWAYS;
            StencilFail = REPLACE;
            StencilDepthFail = REPLACE;
            StencilPass = REPLACE;
            StencilRef = 0;
            StencilMask = 2;
            StencilWriteMask = 2;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry3();
    }
    pass MarkComplexBRDF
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
            StencilPass = REPLACE;
            StencilRef = 2;
            StencilMask = 240;
            StencilWriteMask = 2;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry4();
    }
    pass DefaultBDRF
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
        PixelShader = compile ps_5 fxo_entry5(g_cloudsShadowMode, g_enableLocalShadows, g_enableShadows, g_separateSpecular, g_shGridQuality, g_simplifiedDeferred, g_transmissionType);
    }
    pass ComplexBRDF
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
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 2;
            StencilMask = 2;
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
        PixelShader = compile ps_5 fxo_entry6(g_cloudsShadowMode, g_enableLocalShadows, g_enableShadows, g_separateSpecular, g_shGridQuality, g_simplifiedDeferred, g_transmissionType);
    }
}

technique SunSimplified
{
    pass DefaultBDRF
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
        PixelShader = compile ps_5 fxo_entry7(g_cloudsShadowMode, g_enableShadows, g_shGridQuality, g_transmissionType);
    }
}

technique SunSkinSpecular
{
    pass Combined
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry8(g_cloudsShadowMode, g_enableLocalShadows, g_enableShadows, g_shGridQuality, g_simplifiedDeferred, g_transmissionType);
    }
}

