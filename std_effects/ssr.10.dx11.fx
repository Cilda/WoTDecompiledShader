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
float4 g_prevTextureDRRParams;
float4 g_depthTextureDRRParams;
float4 g_sourceTextureDRRParams;
float4 g_colorSourceTextureDRRParams;
float4 g_params;
float4 g_texParams;
bool g_advancedFilter;
float4x4 world;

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
selection bool g_coneTracing = false : [false];
selection bool g_importanceSampling = false : [false];
selection bool g_waterSSRonly = false : [true, false];
selection bool g_useStencil = false : [true, false];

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
Texture2D g_prevTexture;
Texture2D g_depthTexture;
Texture2D g_sourceTexture;
Texture2D g_colorSourceTexture;
Texture2D g_waterBuffer0;
Texture2D g_waterBuffer1;
Texture2D g_waterBuffer2;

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

sampler g_colorSourceTexturePOINTSampler = sampler_state
{
    Texture = g_colorSourceTexture;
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

sampler g_depthTexturePOINTSampler = sampler_state
{
    Texture = g_depthTexture;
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

sampler g_prevTextureLINEARSampler = sampler_state
{
    Texture = g_prevTexture;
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

sampler g_sourceTextureLINEARSampler = sampler_state
{
    Texture = g_sourceTexture;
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

sampler g_sourceTexturePOINTSampler = sampler_state
{
    Texture = g_sourceTexture;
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

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float texcoord0 : TEXCOORD0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 normal0 : NORMAL0;
    float4 color0 : COLOR0;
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
    output.sv_target0 = abs(tex2Dlod(g_hierarchicalZMapSampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 1.0)).x);
    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 sSRMapSample = tex2Dlod(g_SSRtextureSmlSampler,
        float4(min(g_DRRParams.xy - g_DRRParams.zw, saturate(input.texcoord1) * g_DRRParams.xy), 0.0, 0.0));
    float factor = saturate(sSRMapSample.w / (sSRMapSample.w + 0.033333335));
    float product = factor * factor;
    float product1 = product * product * 1.13;
    float3 power = pow(sSRMapSample.xyz * product1, 0.45);
    output.sv_target0 = float4(power / (power + 1.0), product1 / (product1 + 1.0));
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float4 value4;
    if (g_advancedFilter)
    {
        float2 sum = 1.0 - g_sourceTextureDRRParams.zw;
        float4 value = min(max(tex2Dlod(g_sourceTextureLINEARSampler,
            float4(min(sum, input.texcoord1) * g_sourceTextureDRRParams.xy, 0.0, g_texParams.z)), 0.0), 100.0);
        float product = min(sum.x, 0.0 + input.texcoord1.x) * g_sourceTextureDRRParams.x;
        float4 value1 = min(max(tex2Dlod(g_sourceTextureLINEARSampler,
            float4(float2(product, min(sum.y, input.texcoord1.y - g_texParams.y) * g_sourceTextureDRRParams.y), 0.0,
            g_texParams.z)), 0.0), 100.0);
        float4 value2 = min(max(tex2Dlod(g_sourceTextureLINEARSampler,
            float4(float2(product, min(sum.y, g_texParams.y + input.texcoord1.y) * g_sourceTextureDRRParams.y), 0.0,
            g_texParams.z)), 0.0), 100.0);
        float product1 = min(sum.y, 0.0 + input.texcoord1.y) * g_sourceTextureDRRParams.y;
        float4 value3 = min(max(tex2Dlod(g_sourceTextureLINEARSampler,
            float4(float2(min(sum.x, g_texParams.x + input.texcoord1.x) * g_sourceTextureDRRParams.x, product1), 0.0,
            g_texParams.z)), 0.0), 100.0);
        float4 sourceTextureSample = tex2Dlod(g_sourceTextureLINEARSampler,
            float4(float2(min(sum.x, input.texcoord1.x - g_texParams.x) * g_sourceTextureDRRParams.x, product1), 0.0,
            g_texParams.z));
        value4 = (min(max(sourceTextureSample, 0.0), 100.0) + (value3 + (value2 + (value + value1)))) * 0.2;
    }
    else
    {
        value4 = min(max(tex2Dlod(g_sourceTextureLINEARSampler,
            float4(min(1.0 - g_sourceTextureDRRParams.zw, input.texcoord1) * g_sourceTextureDRRParams.xy, 0.0,
            g_texParams.z)), 0.0), 100.0);
    }
    output.sv_target0 = value4;
    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform bool UseStencil)
{
    PS_OUTPUT output;
    float product = saturate(0.0 + input.texcoord1.x) * g_sourceTextureDRRParams.x;
    float4 sourceTextureSample = tex2Dlod(g_sourceTexturePOINTSampler,
        float4(float2(product, saturate(g_texParams.y + input.texcoord1.y) * g_sourceTextureDRRParams.y), 0.0, 0.0));
    float4 colorSourceTextureSample = tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(sourceTextureSample.xy) * g_colorSourceTextureDRRParams.xy, 0.0, 0.0));
    float dotProduct = dot(colorSourceTextureSample.xyz, float3(0.33, 0.33, 0.33));
    float4 sourceTextureSample1 = tex2Dlod(g_sourceTexturePOINTSampler,
        float4(float2(product, saturate(input.texcoord1.y - g_texParams.y) * g_sourceTextureDRRParams.y), 0.0, 0.0));
    float4 colorSourceTextureSample1 = tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(sourceTextureSample1.xy) * g_colorSourceTextureDRRParams.xy, 0.0, 0.0));
    float dotProduct1 = dot(colorSourceTextureSample1.xyz, float3(0.33, 0.33, 0.33));
    float product1 = saturate(0.0 + input.texcoord1.y) * g_sourceTextureDRRParams.y;
    float4 sourceTextureSample2 = tex2Dlod(g_sourceTexturePOINTSampler,
        float4(float2(saturate(g_texParams.x + input.texcoord1.x) * g_sourceTextureDRRParams.x, product1), 0.0, 0.0));
    float4 colorSourceTextureSample2 = tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(sourceTextureSample2.xy) * g_colorSourceTextureDRRParams.xy, 0.0, 0.0));
    float dotProduct2 = dot(colorSourceTextureSample2.xyz, float3(0.33, 0.33, 0.33));
    float4 sourceTextureSample3 = tex2Dlod(g_sourceTexturePOINTSampler,
        float4(float2(saturate(input.texcoord1.x - g_texParams.x) * g_sourceTextureDRRParams.x, product1), 0.0, 0.0));
    float4 colorSourceTextureSample3 = tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(sourceTextureSample3.xy) * g_colorSourceTextureDRRParams.xy, 0.0, 0.0));
    float dotProduct3 = dot(colorSourceTextureSample3.xyz, float3(0.33, 0.33, 0.33));
    float sum = sourceTextureSample.w + sourceTextureSample1.w + sourceTextureSample2.w + sourceTextureSample3.w;
    float value = max(sum, 0.001);
    float ratio = (sourceTextureSample3.w * sourceTextureSample3.w
        + (sourceTextureSample2.w * sourceTextureSample2.w
        + (sourceTextureSample1.w * sourceTextureSample1.w + sourceTextureSample.w * sourceTextureSample.w))) / value;
    float2 factor = saturate(input.texcoord1);
    float4 sourceTextureSample4 = tex2Dlod(g_sourceTexturePOINTSampler,
        float4(factor * g_sourceTextureDRRParams.xy, 0.0, 0.0));
    float4 colorSourceTextureSample4 = tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(sourceTextureSample4.xy) * g_colorSourceTextureDRRParams.xy, 0.0, 0.0));
    float dotProduct4 = dot(colorSourceTextureSample4.xyz, float3(0.33, 0.33, 0.33));
    float product2 = saturate(sum * 0.5) * saturate(1.0 - sourceTextureSample4.w);
    float3 blended = lerp(colorSourceTextureSample4.xyz,
        (colorSourceTextureSample3.xyz * sourceTextureSample3.w
        + (colorSourceTextureSample2.xyz * sourceTextureSample2.w
        + (colorSourceTextureSample1.xyz * sourceTextureSample1.w + sourceTextureSample.w
        * colorSourceTextureSample.xyz))) / value, product2);
    float2 sum1 = input.texcoord1 - g_TAAParams.xy;
    float product3 = sourceTextureSample4.z * g_farPlane.x;
    float3 transformed = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum1.y),
        lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum1.y), sum1.x) * product3 + g_cameraPos.xyz, 1.0),
        g_lastViewProjMat).xyw;
    float2 ratio1 = transformed.xy / max(transformed.z, 0.00001);
    float4 prevTextureSample = tex2Dlod(g_prevTextureLINEARSampler,
        float4(min(saturate(ratio1 * float2(0.5, -0.5) + 0.5), 1.0 - g_prevTextureDRRParams.zw)
        * g_prevTextureDRRParams.xy, 0.0, 0.0));
    float3 value1 = min(max(prevTextureSample.xyz, 0.0), 100.0);
    float2 sum2 = sourceTextureSample4.xy - g_TAAParams.xy;
    float3 transformed1 = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum2.y),
        lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum2.y), sum2.x) * product3 + g_cameraPos.xyz, 1.0),
        g_lastViewProjMat).xyw;
    float value2 = max(transformed1.z, 0.00001);
    float value3 = max(dotProduct3, max(dotProduct2, dotProduct));
    float value4 = min(dotProduct3, min(dotProduct2, dotProduct));
    float value5 = min(dotProduct1, dotProduct4);
    float dotProduct5 = dot(value1, float3(0.33, 0.33, 0.33));
    float2 value6 = max(value3, max(dotProduct1, dotProduct4)) < dotProduct5 || dotProduct5 < min(value4, value5) ? 0.5
        : float2(0.19999999, 0.8);
    float sum3 = min(length(transformed1.xy / value2 * float2(0.5, -0.5) + 0.5 - sourceTextureSample4.xy) * 100.0, 1.0)
        * value6.y + value6.x;
    output.sv_target0 = float4(lerp(value1, min(max(blended, 0.0), 100.0), sum3),
        lerp(saturate(prevTextureSample.w), saturate(lerp(sourceTextureSample4.w, ratio, product2)), sum3));
    if (!UseStencil)
    {
        if (0.999 - abs(tex2Dlod(g_depthTexturePOINTSampler,
            float4(factor * g_depthTextureDRRParams.xy, 0.0, 0.0)).x) < 0.0)
        {
            discard;
        }
    }
    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform bool ConeTracing, uniform bool ImportanceSampling,
    uniform bool UseStencil, uniform bool WaterSSRonly)
{
    PS_OUTPUT output;
    if (WaterSSRonly)
    {
        if (UseStencil)
        {
            float2 factor = saturate(input.texcoord1);
            float4 depthTextureSample = tex2Dlod(g_depthTexturePOINTSampler,
                float4(factor * g_depthTextureDRRParams.xy, 0.0, 0.0));
            bool condition = depthTextureSample.x < 0.0;
            if (!condition)
            {
                discard;
            }
            float2 product = factor * g_DRRParams.xy;
            float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
                0.0);
            float product1 = abs(depthTextureSample.x) * g_farPlane.x;
            float3 value = condition ? float3(0.0, 1.0, 0.0)
                : normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz * 2.0
                - 1.0);
            float2 sum = input.texcoord1 - g_TAAParams.xy;
            float3 blended = lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum.y),
                lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum.y), sum.x);
            float3 direction = normalize(product1 * blended);
            float dotProduct = dot(direction, value);
            float sum1 = dotProduct * 2.0;
            float3 direction1 = normalize(lerp(value, normalize(direction - value * sum1), condition ? 1.0
                : saturate(gBufferChannel0Sample.y * 1.35)));
            float sum2 = 1.0 - saturate((saturate(dot(direction1, value)) - 0.7) * 10.0);
            float product11, value8;
            float2 value7;
            if (sum2 < 0.01)
            {
                product11 = 0.0;
                value8 = 0.0;
                value7 = input.texcoord1;
            }
            else
            {
                float3 transformed = mul(float4(blended * product1 + g_cameraPos.xyz, 1.0), g_viewMat).xyz;
                float3 transformed1 = mul(direction1, (float3x3)g_viewMat);
                float3 sum3 = transformed + transformed1;
                float product2 = g_jitteredProjMat[0].x * 0.5;
                float product3 = g_jitteredProjMat[1].y * -0.5;
                float value1 = max(sum3.z, 0.00001);
                float sum4 = sum3.x * product2 / value1 + 0.5 - input.texcoord1.x;
                float sum5 = sum3.y * product3 / value1 + 0.5 - input.texcoord1.y;
                float2 sum6 = (dot(float2(sum4, sum5), float2(sum4, sum5)) == 0.0 ? 0.0 : normalize(float2(sum4, sum5))
                    * g_screen.zw * 4.0) + input.texcoord1;
                float4 depthTextureSample1 = tex2Dlod(g_depthTexturePOINTSampler,
                    float4(saturate(sum6) * g_DRRParams.xy, 0.0, 0.0));
                float4 blended1 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum6.y);
                int value2 = int(g_params.y);
                float value3 = length(float3(transformed.xy - lerp(blended1.xy, blended1.zw, sum6.x)
                    * abs(depthTextureSample1.x), transformed.z - g_farPlane.x * abs(depthTextureSample1.x)));
                int index = 0;
                float factor1 = 0.0;
                float value4 = 0.0;
                float factor2 = 0.0;
                [loop]
                while (index < value2)
                {
                    float3 sum7 = transformed1 * value3 + transformed;
                    float value5 = max(sum7.z, 0.00001);
                    factor1 = saturate(product2 * sum7.x / value5 + 0.5);
                    factor2 = saturate(product3 * sum7.y / value5 + 0.5);
                    float4 depthTextureSample2 = tex2Dlod(g_depthTexturePOINTSampler,
                        float4(float2(factor1 * g_DRRParams.x, factor2 * g_DRRParams.y), 0.0, 0.0));
                    float4 blended2 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], factor2);
                    value3 = length(float3(transformed.xy - lerp(blended2.xy, blended2.zw, factor1)
                        * abs(depthTextureSample2.x), transformed.z - g_farPlane.x * abs(depthTextureSample2.x)));
                    index += 1;
                    value4 = sum7.z;
                }
                float product4 = factor1 * g_DRRParams.x;
                float sum8 = 1.0 - saturate(abs(abs(tex2Dlod(g_depthTexturePOINTSampler,
                    float4(float2(product4, factor2 * g_DRRParams.y), 0.0, 0.0)).x) * g_farPlane.x - value4)
                    / g_params.z);
                float sum9 = factor1 * 2.0 - 1.0;
                float sum10 = 1.0 - factor2 * 2.0;
                float product5 = abs(sum9) * abs(sum9);
                float product6 = abs(sum10) * abs(sum10);
                float product7 = product5 * (product5 * product5);
                float product8 = product6 * (product6 * product6);
                float product9 = abs(tex2Dlod(g_depthTexturePOINTSampler,
                    float4(float2(factor1 * g_depthTextureDRRParams.x, factor2 * g_depthTextureDRRParams.y), 0.0,
                    0.0)).x) * g_farPlane.x;
                float sum11 = factor2 - g_TAAParams.y;
                float3 transformed2 = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum11),
                    lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum11), factor1 - g_TAAParams.x) * product9
                    + g_cameraPos.xyz, 1.0), g_lastViewProjMat).xyw;
                float2 ratio = transformed2.xy / max(transformed2.z, 0.00001);
                float2 product10 = abs(ratio) * abs(ratio);
                float2 value6 = min(product10 * (product10 * product10), 1.0);
                product11 = sum2 * min(1.0 - max(value6.y, value6.x), sum8 * (1.0 - max(product8, product7)));
                bool condition1 = product11 < 0.01;
                value8 = (condition1 ? g_farPlane.x : product9) / g_farPlane.x;
                value7 = condition1 ? input.texcoord1 : saturate(ratio * float2(0.5, -0.5) + 0.5);
            }
            output.sv_target0 = float4(value7, value8, product11);
        }
        else
        {
            float2 factor = saturate(input.texcoord1);
            float4 depthTextureSample = tex2Dlod(g_depthTexturePOINTSampler,
                float4(factor * g_depthTextureDRRParams.xy, 0.0, 0.0));
            bool condition = depthTextureSample.x < 0.0;
            if (0.999 - abs(depthTextureSample.x) < 0.0)
            {
                discard;
            }
            if (!condition)
            {
                discard;
            }
            float2 product = factor * g_DRRParams.xy;
            float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
                0.0);
            float product1 = abs(depthTextureSample.x) * g_farPlane.x;
            float3 value = condition ? float3(0.0, 1.0, 0.0)
                : normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz * 2.0
                - 1.0);
            float2 sum = input.texcoord1 - g_TAAParams.xy;
            float3 blended = lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum.y),
                lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum.y), sum.x);
            float3 direction = normalize(product1 * blended);
            float dotProduct = dot(direction, value);
            float sum1 = dotProduct * 2.0;
            float3 direction1 = normalize(lerp(value, normalize(direction - value * sum1), condition ? 1.0
                : saturate(gBufferChannel0Sample.y * 1.35)));
            float sum2 = 1.0 - saturate((saturate(dot(direction1, value)) - 0.7) * 10.0);
            float product11, value8;
            float2 value7;
            if (sum2 < 0.01)
            {
                product11 = 0.0;
                value8 = 0.0;
                value7 = input.texcoord1;
            }
            else
            {
                float3 transformed = mul(float4(blended * product1 + g_cameraPos.xyz, 1.0), g_viewMat).xyz;
                float3 transformed1 = mul(direction1, (float3x3)g_viewMat);
                float3 sum3 = transformed + transformed1;
                float product2 = g_jitteredProjMat[0].x * 0.5;
                float product3 = g_jitteredProjMat[1].y * -0.5;
                float value1 = max(sum3.z, 0.00001);
                float sum4 = sum3.x * product2 / value1 + 0.5 - input.texcoord1.x;
                float sum5 = sum3.y * product3 / value1 + 0.5 - input.texcoord1.y;
                float2 sum6 = (dot(float2(sum4, sum5), float2(sum4, sum5)) == 0.0 ? 0.0 : normalize(float2(sum4, sum5))
                    * g_screen.zw * 4.0) + input.texcoord1;
                float4 depthTextureSample1 = tex2Dlod(g_depthTexturePOINTSampler,
                    float4(saturate(sum6) * g_DRRParams.xy, 0.0, 0.0));
                float4 blended1 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum6.y);
                int value2 = int(g_params.y);
                float value3 = length(float3(transformed.xy - lerp(blended1.xy, blended1.zw, sum6.x)
                    * abs(depthTextureSample1.x), transformed.z - g_farPlane.x * abs(depthTextureSample1.x)));
                int index = 0;
                float factor1 = 0.0;
                float value4 = 0.0;
                float factor2 = 0.0;
                [loop]
                while (index < value2)
                {
                    float3 sum7 = transformed1 * value3 + transformed;
                    float value5 = max(sum7.z, 0.00001);
                    factor1 = saturate(product2 * sum7.x / value5 + 0.5);
                    factor2 = saturate(product3 * sum7.y / value5 + 0.5);
                    float4 depthTextureSample2 = tex2Dlod(g_depthTexturePOINTSampler,
                        float4(float2(factor1 * g_DRRParams.x, factor2 * g_DRRParams.y), 0.0, 0.0));
                    float4 blended2 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], factor2);
                    value3 = length(float3(transformed.xy - lerp(blended2.xy, blended2.zw, factor1)
                        * abs(depthTextureSample2.x), transformed.z - g_farPlane.x * abs(depthTextureSample2.x)));
                    index += 1;
                    value4 = sum7.z;
                }
                float product4 = factor1 * g_DRRParams.x;
                float sum8 = 1.0 - saturate(abs(abs(tex2Dlod(g_depthTexturePOINTSampler,
                    float4(float2(product4, factor2 * g_DRRParams.y), 0.0, 0.0)).x) * g_farPlane.x - value4)
                    / g_params.z);
                float sum9 = factor1 * 2.0 - 1.0;
                float sum10 = 1.0 - factor2 * 2.0;
                float product5 = abs(sum9) * abs(sum9);
                float product6 = abs(sum10) * abs(sum10);
                float product7 = product5 * (product5 * product5);
                float product8 = product6 * (product6 * product6);
                float product9 = abs(tex2Dlod(g_depthTexturePOINTSampler,
                    float4(float2(factor1 * g_depthTextureDRRParams.x, factor2 * g_depthTextureDRRParams.y), 0.0,
                    0.0)).x) * g_farPlane.x;
                float sum11 = factor2 - g_TAAParams.y;
                float3 transformed2 = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum11),
                    lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum11), factor1 - g_TAAParams.x) * product9
                    + g_cameraPos.xyz, 1.0), g_lastViewProjMat).xyw;
                float2 ratio = transformed2.xy / max(transformed2.z, 0.00001);
                float2 product10 = abs(ratio) * abs(ratio);
                float2 value6 = min(product10 * (product10 * product10), 1.0);
                product11 = sum2 * min(1.0 - max(value6.y, value6.x), sum8 * (1.0 - max(product8, product7)));
                bool condition1 = product11 < 0.01;
                value8 = (condition1 ? g_farPlane.x : product9) / g_farPlane.x;
                value7 = condition1 ? input.texcoord1 : saturate(ratio * float2(0.5, -0.5) + 0.5);
            }
            output.sv_target0 = float4(value7, value8, product11);
        }
    }
    else
    {
        float2 factor = saturate(input.texcoord1);
        float2 product = factor * g_DRRParams.xy;
        float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product,
            0.0);
        float4 depthTextureSample = tex2Dlod(g_depthTexturePOINTSampler,
            float4(factor * g_depthTextureDRRParams.xy, 0.0, 0.0));
        bool condition = depthTextureSample.x < 0.0;
        float product1 = abs(depthTextureSample.x) * g_farPlane.x;
        float3 value = condition ? float3(0.0, 1.0, 0.0)
            : normalize(g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).xyz * 2.0
            - 1.0);
        float2 sum = input.texcoord1 - g_TAAParams.xy;
        float3 blended = lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum.y),
            lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum.y), sum.x);
        float3 direction = normalize(product1 * blended);
        float dotProduct = dot(direction, value);
        float sum1 = dotProduct * 2.0;
        float3 direction1 = normalize(lerp(value, normalize(direction - value * sum1), condition ? 1.0
            : saturate(gBufferChannel0Sample.y * 1.35)));
        float sum2 = 1.0 - saturate((saturate(dot(direction1, value)) - 0.7) * 10.0);
        float product11, value8;
        float2 value7;
        if (sum2 < 0.01)
        {
            product11 = 0.0;
            value8 = 0.0;
            value7 = input.texcoord1;
        }
        else
        {
            float3 transformed = mul(float4(blended * product1 + g_cameraPos.xyz, 1.0), g_viewMat).xyz;
            float3 transformed1 = mul(direction1, (float3x3)g_viewMat);
            float3 sum3 = transformed1 + transformed;
            float product2 = g_jitteredProjMat[0].x * 0.5;
            float product3 = g_jitteredProjMat[1].y * -0.5;
            float value1 = max(sum3.z, 0.00001);
            float sum4 = sum3.x * product2 / value1 + 0.5 - input.texcoord1.x;
            float sum5 = sum3.y * product3 / value1 + 0.5 - input.texcoord1.y;
            float2 sum6 = (dot(float2(sum4, sum5), float2(sum4, sum5)) == 0.0 ? 0.0 : normalize(float2(sum4, sum5))
                * g_screen.zw * 4.0) + input.texcoord1;
            float4 depthTextureSample1 = tex2Dlod(g_depthTexturePOINTSampler,
                float4(saturate(sum6) * g_DRRParams.xy, 0.0, 0.0));
            float4 blended1 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], sum6.y);
            int value2 = int(g_params.y);
            float value3 = length(float3(transformed.xy - lerp(blended1.xy, blended1.zw, sum6.x)
                * abs(depthTextureSample1.x), transformed.z - g_farPlane.x * abs(depthTextureSample1.x)));
            int index = 0;
            float factor1 = 0.0;
            float value4 = 0.0;
            float factor2 = 0.0;
            [loop]
            while (index < value2)
            {
                float3 sum7 = transformed1 * value3 + transformed;
                float value5 = max(sum7.z, 0.00001);
                factor1 = saturate(product2 * sum7.x / value5 + 0.5);
                factor2 = saturate(product3 * sum7.y / value5 + 0.5);
                float4 depthTextureSample2 = tex2Dlod(g_depthTexturePOINTSampler,
                    float4(float2(factor1 * g_DRRParams.x, factor2 * g_DRRParams.y), 0.0, 0.0));
                float4 blended2 = lerp(g_cameraDirsVS[0], g_cameraDirsVS[1], factor2);
                value3 = length(float3(transformed.xy - lerp(blended2.xy, blended2.zw, factor1)
                    * abs(depthTextureSample2.x), transformed.z - g_farPlane.x * abs(depthTextureSample2.x)));
                index += 1;
                value4 = sum7.z;
            }
            float product4 = factor1 * g_DRRParams.x;
            float sum8 = 1.0 - saturate(abs(abs(tex2Dlod(g_depthTexturePOINTSampler,
                float4(float2(product4, factor2 * g_DRRParams.y), 0.0, 0.0)).x) * g_farPlane.x - value4) / g_params.z);
            float sum9 = factor1 * 2.0 - 1.0;
            float sum10 = 1.0 - factor2 * 2.0;
            float product5 = abs(sum9) * abs(sum9);
            float product6 = abs(sum10) * abs(sum10);
            float product7 = product5 * (product5 * product5);
            float product8 = product6 * (product6 * product6);
            float product9 = abs(tex2Dlod(g_depthTexturePOINTSampler,
                float4(float2(factor1 * g_depthTextureDRRParams.x, factor2 * g_depthTextureDRRParams.y), 0.0, 0.0)).x)
                * g_farPlane.x;
            float sum11 = factor2 - g_TAAParams.y;
            float3 transformed2 = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum11),
                lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum11), factor1 - g_TAAParams.x) * product9
                + g_cameraPos.xyz, 1.0), g_lastViewProjMat).xyw;
            float2 ratio = transformed2.xy / max(transformed2.z, 0.00001);
            float2 product10 = abs(ratio) * abs(ratio);
            float2 value6 = min(product10 * (product10 * product10), 1.0);
            product11 = sum2 * min(1.0 - max(value6.y, value6.x), sum8 * (1.0 - max(product8, product7)));
            bool condition1 = product11 < 0.01;
            value8 = (condition1 ? g_farPlane.x : product9) / g_farPlane.x;
            value7 = condition1 ? input.texcoord1 : saturate(ratio * float2(0.5, -0.5) + 0.5);
        }
        output.sv_target0 = float4(value7, value8, product11);
        if (!UseStencil)
        {
            if (0.999 - abs(depthTextureSample.x) < 0.0)
            {
                discard;
            }
        }
    }
    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform bool UseStencil)
{
    PS_OUTPUT output;
    float product = saturate(0.0 + input.texcoord1.x) * g_sourceTextureDRRParams.x;
    float product1 = saturate(g_texParams.y + input.texcoord1.y) * g_sourceTextureDRRParams.y;
    float dotProduct = dot(tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(tex2Dlod(g_sourceTexturePOINTSampler, float4(float2(product, product1), 0.0, 0.0)).xy)
        * g_colorSourceTextureDRRParams.xy, 0.0, 0.0)).xyz, float3(0.33, 0.33, 0.33));
    float product2 = saturate(g_texParams.x + input.texcoord1.x) * g_sourceTextureDRRParams.x;
    float product3 = saturate(0.0 + input.texcoord1.y) * g_sourceTextureDRRParams.y;
    float dotProduct1 = dot(tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(tex2Dlod(g_sourceTexturePOINTSampler, float4(float2(product2, product3), 0.0, 0.0)).xy)
        * g_colorSourceTextureDRRParams.xy, 0.0, 0.0)).xyz, float3(0.33, 0.33, 0.33));
    float product4 = saturate(input.texcoord1.x - g_texParams.x) * g_sourceTextureDRRParams.x;
    float dotProduct2 = dot(tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(tex2Dlod(g_sourceTexturePOINTSampler, float4(float2(product4, product3), 0.0, 0.0)).xy)
        * g_colorSourceTextureDRRParams.xy, 0.0, 0.0)).xyz, float3(0.33, 0.33, 0.33));
    float value = min(dotProduct2, min(dotProduct1, dotProduct));
    float value1 = max(dotProduct2, max(dotProduct1, dotProduct));
    float product5 = saturate(input.texcoord1.y - g_texParams.y) * g_sourceTextureDRRParams.y;
    float dotProduct3 = dot(tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(saturate(tex2Dlod(g_sourceTexturePOINTSampler, float4(float2(product, product5), 0.0, 0.0)).xy)
        * g_colorSourceTextureDRRParams.xy, 0.0, 0.0)).xyz, float3(0.33, 0.33, 0.33));
    float2 factor = saturate(input.texcoord1);
    float4 sourceTextureSample = tex2Dlod(g_sourceTexturePOINTSampler,
        float4(factor * g_sourceTextureDRRParams.xy, 0.0, 0.0));
    float3 factor1 = saturate(sourceTextureSample.xyw);
    float4 colorSourceTextureSample = tex2Dlod(g_colorSourceTexturePOINTSampler,
        float4(factor1.xy * g_colorSourceTextureDRRParams.xy, 0.0, 0.0));
    float dotProduct4 = dot(colorSourceTextureSample.xyz, float3(0.33, 0.33, 0.33));
    float value2 = min(dotProduct3, dotProduct4);
    float2 sum = input.texcoord1 - g_TAAParams.xy;
    float product6 = sourceTextureSample.z * g_farPlane.x;
    float3 transformed = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum.y),
        lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum.y), sum.x) * product6 + g_cameraPos.xyz, 1.0),
        g_lastViewProjMat).xyw;
    float2 ratio = transformed.xy / max(transformed.z, 0.00001);
    float4 prevTextureSample = tex2Dlod(g_prevTextureLINEARSampler,
        float4(min(saturate(ratio * float2(0.5, -0.5) + 0.5), 1.0 - g_prevTextureDRRParams.zw)
        * g_prevTextureDRRParams.xy, 0.0, 0.0));
    float3 value3 = min(max(prevTextureSample.xyz, 0.0), 100.0);
    float dotProduct5 = dot(value3, float3(0.33, 0.33, 0.33));
    float2 value4 = max(value1, max(dotProduct3, dotProduct4)) < dotProduct5 || dotProduct5 < min(value, value2) ? 0.5
        : float2(0.19999999, 0.8);
    float2 sum1 = sourceTextureSample.xy - g_TAAParams.xy;
    float3 transformed1 = mul(float4(lerp(lerp(g_cameraDirsWS[0].xyz, g_cameraDirsWS[1].xyz, sum1.y),
        lerp(g_cameraDirsWS[2].xyz, g_cameraDirsWS[3].xyz, sum1.y), sum1.x) * product6 + g_cameraPos.xyz, 1.0),
        g_lastViewProjMat).xyw;
    float value5 = max(transformed1.z, 0.00001);
    float sum2 = min(length(transformed1.xy / value5 * float2(0.5, -0.5) + 0.5 - sourceTextureSample.xy) * 100.0, 1.0)
        * value4.y + value4.x;
    output.sv_target0 = float4(lerp(value3, min(max(colorSourceTextureSample.xyz, 0.0), 100.0), sum2),
        lerp(saturate(prevTextureSample.w), factor1.z, sum2));
    if (!UseStencil)
    {
        if (0.999 - abs(tex2Dlod(g_depthTexturePOINTSampler,
            float4(factor * g_depthTextureDRRParams.xy, 0.0, 0.0)).x) < 0.0)
        {
            discard;
        }
    }
    return output;
}

VS_OUTPUT_1 fxo_entry7(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 sum = input.position0.w * world[3] + mul(input.position0.xyz, (float3x4)world);
    float4 sum1 = sum.w * g_viewProjMat[3] + mul(sum.xyz, (float3x4)g_viewProjMat);
    output.sv_position0 = sum1;
    output.texcoord0 = sum1.w;
    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    if (abs(tex2Dlod(g_hierarchicalZMapSampler, float4(input.sv_position0.xy * g_screen.zw, 0.0, 1.0)).x)
        * g_farPlane.x - input.texcoord0 < 0.0)
    {
        discard;
    }
    output.sv_target0 = -(input.texcoord0 * g_farPlane.y);
    return output;
}

technique COPY_DEPTH
{
    pass P0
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

technique DEBUG_SSR
{
    pass P0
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique DOWNSAMPLE
{
    pass P0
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
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique FILL_BLUR
{
    pass P0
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
            StencilFunc = (g_useStencil) ? NOTEQUAL : DISABLE;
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
        PixelShader = compile ps_4_0 fxo_entry4(g_useStencil);
    }
}

technique TRACE_HALFRES
{
    pass P0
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
            StencilFunc = (g_useStencil) ? NOTEQUAL : DISABLE;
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
        PixelShader = compile ps_4_0 fxo_entry5(g_coneTracing, g_importanceSampling, g_useStencil, g_waterSSRonly);
    }
}

technique TRACE_QUARTERRES
{
    pass P0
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
        PixelShader = compile ps_4_0 fxo_entry5(g_coneTracing, g_importanceSampling, g_useStencil, g_waterSSRonly);
    }
}

technique TRANSFER
{
    pass P0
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
            StencilFunc = (g_useStencil) ? NOTEQUAL : DISABLE;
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
        PixelShader = compile ps_4_0 fxo_entry6(g_useStencil);
    }
}

technique WATER_DEPTH
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

