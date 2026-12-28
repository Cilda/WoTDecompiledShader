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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer VTConstants
{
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
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float4 g_neighborhoodSampleOffsets[5];
float4 g_quadConstants[192];
float4 g_lightDir;
float4 g_params;
float4 g_asmCoverageOffset;
float g_asmDerivedFovBias;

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
selection int g_cloudsShadowMode = 0 : [0, 1, 2];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection int g_filter = 0 : [0, 1, 2, 3, 4];
selection bool g_blendInDistantShadows = false : [true, false];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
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
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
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

sampler atlasIndirectHMSampler = sampler_state
{
    Texture = g_atlasIndirectHM;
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

sampler atlasTilesHMSampler = sampler_state
{
    Texture = g_atlasTilesHM;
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
    float product1 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)
        * g_farPlane.x;
    float3 product2 = product1 * input.texcoord0;
    float3 sum = input.texcoord0 * product1 + g_cameraPos.xyz;
    bool4 condition = int(value3 - float(int(value3) / 8) * 8.0) == int4(1, 4, 7, 3);
    float value8;

    if (condition.x)
    {
        float value4 = min(length(product2) * 0.01, 1.0);
        float2 sum1 = min(max(sum.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
        float2 value5 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum1 * g_atlasDescHM.grid.xy), 0.0));
        float2 sum2 = sum1 * g_atlasDescHM.grid.xy - value5;
        float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
            float4((value5 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
        float value6 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
        float value7 = floor(atlasIndirectHMSample.x - value6 / g_atlasDescHM.grid.z);
        float product3 = (value7 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
        float product4 = (value6 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
        float sum3 = (value6 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
        float sum4 = (value7 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;

        value8 = max(value4 * 0.2
            + tex2Dlod(atlasTilesHMSampler,
            float4(float2(lerp(product3, sum4 * g_atlasDescHM.tex.x, sum2.x),
            lerp(product4, (sum3 - 0.5) * g_atlasDescHM.tex.y, sum2.y)), 0.0, 0.0)).x, sum.y);
    }
    else
    {
        value8 = sum.y;
    }

    float2 gradientX = ddx(sum.xz);
    float gradientX1 = ddx(value8);
    float gradientY = ddy(value8);
    float2 gradientY1 = ddy(sum.xz);
    float2 value10;

    if (condition.y)
    {
        float3 direction = normalize(float3(gradientX1 * gradientY1.y - gradientX.y * gradientY, gradientX.y
            * gradientY1.x - gradientX.x * gradientY1.y, gradientX.x * gradientY - gradientX1 * gradientY1.x));
        float2 sum5 = sum.xz - g_cameraPos.xz;
        float vectorLength = length(float3(sum5.x, value8 - g_cameraPos.y, sum5.y));
        float value9 = min(vectorLength * 0.006666667, 1.0);
        float product5 = value9 * value9;
        float3 product6 = direction
            * (value9 * product5 * g_asmDerivedFovBias * 0.175 + min(max((vectorLength - 1000.0) * 0.005, 0.0), 2.0));

        value10 = product6.xz + sum.xz;
        value8 += product6.y;
    }
    else
    {
        value10 = sum.xz;
    }

    if (condition.z)
    {
        float3 product7 = -g_invViewMat[2].xyz * (gBufferChannel0Sample.x * 20.0 - 10.0);

        value8 += product7.y;
        value10 += product7.xz;
    }

    float3 transformed = mul(float4(float3(value10.x, value8, value10.y), 1.0), g_asmDistantIndexTexMat).xyz;
    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
    float3 transformed1 = mul(float4(float3(value10.x, value8, value10.y), 1.0), g_asmIndexTexMat).xyz;
    float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
    bool condition1 = condition.w || asmIndexTextureSample.w == 0.0;
    float value11 = frac(abs(asmDistantIndexTextureSample.w));
    float4 value12 = condition1 ? asmDistantIndexTextureSample : asmIndexTextureSample;
    float3 value13 = condition1 ? transformed : transformed1;
    float value14 = condition1 ? value11 * 2.0 : 0.0;
    float2 sum6 = floor(abs(value12.w)) * g_asmParams.xy * value13.xy + value12.xy;
    float sum7 = value12.z + value13.z;
    float2 factor12 = saturate((abs((transformed.xy + g_asmCoverageOffset.xy) * g_asmCoverageOffset.z * 2.0 - 1.0)
        - 0.75) * 4.0);

    output.sv_target0.xw = 0.0;

    float asmDepthAtlasTextureSample4, asmDepthAtlasTextureSample7, product11, product9;
    float2 product14, factor5;

    if (Filter == 2)
    {
        product9 = g_asmParams.y * -1.2;
        product11 = g_asmParams.y * -0.84;

        float factor2 = saturate(product11 + sum6.y);

        product14 = g_asmParams.x * float2(0.84, -0.84);
        factor5 = saturate(product14 + sum6.x);
        asmDepthAtlasTextureSample4 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(factor5.y, factor2), sum7);
        asmDepthAtlasTextureSample7 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(factor5.x, factor2), sum7);
    }

    float factor1, asmDepthAtlasTextureSample, sum8, asmDepthAtlasTextureSample1, asmDepthAtlasTextureSample3,
        asmDepthAtlasTextureSample5, asmDepthAtlasTextureSample6, product10, product12, product13, value15;
    float3 product8, factor;

    if (Filter == 1 || Filter == 2)
    {
        product8 = g_asmParams.xyx * (Filter == 1 ? float3(-0.6, -0.6, 0.6) : float3(-1.2, 1.2, 1.2));
        product10 = g_asmParams.y * 0.0;
        factor = saturate(product8 + sum6.xyx);
        factor1 = saturate(product10 + sum6.y);
        asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(factor.z, factor1), sum7);
        product12 = g_asmParams.x * 0.0;
        product13 = g_asmParams.y * (Filter == 1 ? 0.6 : 0.84);

        float factor3 = saturate(product12 + sum6.x);
        float factor4 = saturate(product13 + sum6.y);
        float value16;

        if (Filter == 1)
        {
            value16 = factor3;
        }
        else
        {
            value16 = factor5.x;
        }

        asmDepthAtlasTextureSample5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(value16, factor4), sum7);

        if (Filter == 2)
        {
            sum8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum6),
                sum7) * 0.120892 + asmDepthAtlasTextureSample * 0.110858;
            asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(factor3, factor.y), sum7);
            asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(factor5.y, factor4), sum7);
            asmDepthAtlasTextureSample6 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(factor3, saturate(product9 + sum6.y)), sum7);
        }
    }
    else
    {
        value15 = sum6.x;
    }

    if (Filter == 1 || Filter == 2)
    {
        value15 = factor.x;
    }
    else
    {
        factor1 = sum6.y;
    }

    if (Filter == 1)
    {
        factor1 = factor.y;
    }

    float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
        float2(value15, factor1), sum7);
    float sum9, asmDepthAtlasTextureX;

    if (Filter == 2)
    {
        asmDepthAtlasTextureX = asmDepthAtlasTextureSample7 * 0.11105
            + (asmDepthAtlasTextureSample4 * 0.11105
            + (asmDepthAtlasTextureSample3 * 0.11105
            + (asmDepthAtlasTextureSample5 * 0.11105
            + (asmDepthAtlasTextureSample6 * 0.110858
            + (asmDepthAtlasTextureSample1 * 0.110858 + (asmDepthAtlasTextureSample2 * 0.110858 + sum8))))));
    }
    else if (Filter == 1)
    {
        sum9 = asmDepthAtlasTextureSample5 + (asmDepthAtlasTextureSample2 + asmDepthAtlasTextureSample);
        asmDepthAtlasTextureX = sum9 * 0.33333334;
    }
    else
    {
        asmDepthAtlasTextureX = asmDepthAtlasTextureSample2;
    }

    if (BlendInDistantShadows)
    {
        float value17 = frac(abs(tex2Dlod(g_asmIndexSampler, float4(value13.xy, 0.0, 3.0)).w));

        if (0.0 < value17)
        {
            float sum10 = value17 * 2.0;
            float2 sum11 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                + asmDistantIndexTextureSample.xy;
            float sum12 = transformed.z + asmDistantIndexTextureSample.z;

            if (Filter == 0 || Filter == 3 || Filter == 4)
            {
                product10 = g_asmParams.y * 0.0;
            }

            float2 value18;

            if (Filter != 2)
            {
                value18 = g_asmParams.x * float2(1.2, -1.2);
            }
            else
            {
                value18 = product8.xz;
            }

            float factor7 = saturate(product10 + sum11.y);
            float2 factor6 = saturate(value18 + sum11.x);
            float product15 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor6.x, factor7), sum12) * 0.110858;
            float product16 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor6.y, factor7), sum12) * 0.110858;
            float value19;

            if (Filter != 2)
            {
                value19 = product15;
            }
            else
            {
                value19 = product16;
                product16 = product15;
            }

            float sum13 = product16 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                saturate(sum11), sum12) * 0.120892 + value19);

            if (Filter == 0 || Filter == 3 || Filter == 4)
            {
                product12 = g_asmParams.x * 0.0;
            }

            float factor8 = saturate(product12 + sum11.x);

            if (Filter != 2)
            {
                product13 = g_asmParams.y * -0.84;
            }

            float factor11 = saturate(product13 + sum11.y);
            float value20;
            float3 product20;

            if (Filter != 2)
            {
                float2 product17 = g_asmParams.y * float2(1.2, -1.2);

                product20 = g_asmParams.xyx * float3(0.84, 0.84, -0.84);
                product9 = product17.x;
                value20 = product17.y;
            }
            else
            {
                value20 = product8.y;
            }

            float product18 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor8, saturate(product9 + sum11.y)), sum12) * 0.110858;
            float product19 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor8, saturate(value20 + sum11.y)), sum12) * 0.110858;
            float2 value21;

            if (Filter != 2)
            {
                product11 = product20.y;
                value21 = product20.xz;
            }
            else
            {
                value21 = product14.yx;
            }

            float factor10 = saturate(product11 + sum11.y);
            float2 factor9 = saturate(value21 + sum11.x);
            float product21 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor9.x, factor10), sum12) * 0.11105;
            float product22 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor9.y, factor10), sum12) * 0.11105;
            float value22;

            if (Filter != 2)
            {
                value22 = product22 + (product21 + (product19 + (product18 + sum13)));
            }
            else
            {
                value22 = product18 + (product19 + sum13);
            }

            float sum14 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor9.x, factor11), sum12) * 0.11105
                + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor9.y, factor11), sum12) * 0.11105 + value22);

            if (Filter == 0 || Filter == 3 || Filter == 4)
            {
                asmDepthAtlasTextureX = lerp(asmDepthAtlasTextureSample2, sum14, sum10);
            }
            else if (Filter == 1)
            {
                asmDepthAtlasTextureX += sum10 * (sum14 - sum9 * 0.33333334);
            }
            else
            {
                asmDepthAtlasTextureX = lerp(asmDepthAtlasTextureX, product22 + (product21 + sum14), sum10);
            }
        }
    }

    float value23;

    if (BlendInDistantShadows || Filter != 1)
    {
        value23 = lerp(asmDepthAtlasTextureX, 1.0, value14);
    }
    else
    {
        value23 = value14 * (1.0 - sum9 * 0.33333334) + asmDepthAtlasTextureX;
    }

    float sum15 = (asmDistantIndexTextureSample.w != 0.0 ? -value23 : -1.0) + (1.0 - max(factor12.y, factor12.x));

    if (BlendInDistantShadows || Filter == 2)
    {
        output.sv_target0.z = saturate(sum15);
    }
    else
    {
        output.sv_target0.z = max(sum15, 0.0);
    }

    float product23;

    if (CloudsShadowMode != 0)
    {
        product23 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(mul(float4(float3(value10.x, value8, value10.y), 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w
            * g_cloudsShadowParams.x;
    }
    else
    {
        output.sv_target0.y = 0.0;
    }

    if (CloudsShadowMode == 1)
    {
        output.sv_target0.y = saturate(product23);
    }
    else if (CloudsShadowMode == 2)
    {
        output.sv_target0.y = saturate(product23
            + tex2Dlod(g_cloudsShadowMap1SmlSampler,
            float4(mul(float4(float3(value10.x, value8, value10.y), 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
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
    float product1 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x)
        * g_farPlane.x;
    float3 product2 = product1 * input.texcoord0;
    float3 sum = input.texcoord0 * product1 + g_cameraPos.xyz;
    bool3 condition = value4 == int3(1, 4, 7);
    float value9;

    if (condition.x)
    {
        float value5 = min(length(product2) * 0.01, 1.0);
        float2 sum1 = min(max(sum.xz, g_atlasDescHM.bound.xy), g_atlasDescHM.bound.zw) - g_atlasDescHM.bound.xy;
        float2 value6 = min(1.0 / g_atlasDescHM.grid.zw - 1.0, max(floor(sum1 * g_atlasDescHM.grid.xy), 0.0));
        float2 sum2 = sum1 * g_atlasDescHM.grid.xy - value6;
        float4 atlasIndirectHMSample = tex2Dlod(atlasIndirectHMSampler,
            float4((value6 + 0.5) * g_atlasDescHM.grid.zw, 0.0, 0.0));
        float value7 = floor(atlasIndirectHMSample.x * g_atlasDescHM.grid.z);
        float value8 = floor(atlasIndirectHMSample.x - value7 / g_atlasDescHM.grid.z);
        float product3 = (value8 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.x;
        float product4 = (value7 * g_atlasDescHM.tex.z + g_atlasDescHM.tex.w + 0.5) * g_atlasDescHM.tex.y;
        float sum3 = (value7 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w;
        float sum4 = (value8 + 1.0) * g_atlasDescHM.tex.z - g_atlasDescHM.tex.w - 0.5;

        value9 = max(value5 * 0.2
            + tex2Dlod(atlasTilesHMSampler,
            float4(float2(lerp(product3, sum4 * g_atlasDescHM.tex.x, sum2.x),
            lerp(product4, (sum3 - 0.5) * g_atlasDescHM.tex.y, sum2.y)), 0.0, 0.0)).x, sum.y);
    }
    else
    {
        value9 = sum.y;
    }

    float2 gradientX = ddx(sum.xz);
    float gradientX1 = ddx(value9);
    float gradientY = ddy(value9);
    float2 gradientY1 = ddy(sum.xz);
    float2 value11;

    if (condition.y)
    {
        float3 direction = normalize(float3(gradientX1 * gradientY1.y - gradientX.y * gradientY, gradientX.y
            * gradientY1.x - gradientX.x * gradientY1.y, gradientX.x * gradientY - gradientX1 * gradientY1.x));
        float2 sum5 = sum.xz - g_cameraPos.xz;
        float vectorLength = length(float3(sum5.x, value9 - g_cameraPos.y, sum5.y));
        float value10 = min(vectorLength * 0.006666667, 1.0);
        float product5 = value10 * value10;
        float3 product6 = direction
            * (value10 * product5 * g_asmDerivedFovBias * 0.175 + min(max((vectorLength - 1000.0) * 0.005, 0.0), 2.0));

        value11 = product6.xz + sum.xz;
        value9 += product6.y;
    }
    else
    {
        value11 = sum.xz;
    }

    if (condition.z)
    {
        float3 product7 = -g_invViewMat[2].xyz * (gBufferChannel0Sample.x * 20.0 - 10.0);

        value9 += product7.y;
        value11 += product7.xz;
    }

    float3 transformed = mul(float4(float3(value11.x, value9, value11.y), 1.0), g_asmDistantIndexTexMat).xyz;
    float3 transformed1 = mul(float4(float3(value11.x, value9, value11.y), 1.0), g_asmIndexTexMat).xyz;
    float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
    float blended;

    if (value4 != 3 && asmIndexTextureSample.w != 0.0 && transformed1.z < g_params.w)
    {
        float4 asmIndexTextureSample1 = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 3.0));
        float2 sum6 = floor(abs(asmIndexTextureSample1.w)) * g_asmParams.xy * transformed1.xy
            + asmIndexTextureSample1.xy;
        float sum7 = transformed1.z + asmIndexTextureSample1.z;
        float2 product8 = g_asmParams.xy * 0.5;
        float value12 = 0.0 < asmIndexTextureSample1.w
            ? saturate(sum7 - tex2Dlod(g_asmDemSampler, float4(product8 + sum6, 0.0, 0.0)).x) : 0.0;
        float value13;

        if (Filter == 4)
        {
            float4 layerIndexSample = tex2Dlod(g_layerIndexSampler, float4(transformed1.xy, 0.0, g_params.z));
            float2 sum8 = floor(abs(layerIndexSample.w)) * g_asmParams.xy * transformed1.xy + layerIndexSample.xy;
            float sum9 = transformed1.z + layerIndexSample.z;

            value13 = 0.0 < layerIndexSample.w
                ? saturate(sum9 - tex2Dlod(g_asmDemSampler, float4(product8 + sum8, 0.0, 0.0)).x) : 0.0;
        }

        if (0.0 < value12)
        {
            float value14 = frac(abs(asmIndexTextureSample.w));
            float sum10 = value14 * 2.0;
            float value15 = max(saturate(g_params.x * value12 + g_params.y), sum10);
            float value17 = min(value15 * 10.0 + 0.5, 1.0);
            float value19 = floor(value15 * 3.0);
            float sum11 = value15 * 3.0 - value19;
            float value21;

            if (0.001 < sum11)
            {
                float4 asmIndexTextureSample2 = tex2Dlod(g_asmIndexSampler,
                    float4(transformed1.xy, 0.0, value19 + 1.0));
                float2 sum12 = floor(abs(asmIndexTextureSample2.w)) * g_asmParams.xy * transformed1.xy
                    + asmIndexTextureSample2.xy;
                float sum13 = transformed1.z + asmIndexTextureSample2.z;
                float2 product9 = value17 * g_asmParams.xy;
                float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum12), sum13);
                float3 factor = saturate(product9.xyx * float3(1.2, 0.0, -1.2) + sum12.xyx);
                float sum14 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    factor.zy, sum13) * 0.110858
                    + (asmDepthAtlasTextureSample * 0.120892
                    + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor.xy, sum13)
                    * 0.110858);
                float3 factor1 = saturate(product9.xyy * float3(0.0, 1.2, -1.2) + sum12.xyy);
                float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum13);
                float3 factor2 = saturate(product9.xyx * float3(0.84, 0.84, -0.84) + sum12.xyx);
                float sum15 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    factor2.xy, sum13) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xz,
                    sum13) * 0.110858 + (asmDepthAtlasTextureSample1 * 0.110858 + sum14));
                float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor2.zy, sum13);
                float factor3 = saturate(sum12.y - product9.y * 0.84);

                value21 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(factor2.x, factor3), sum13) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(factor2.z, factor3), sum13) * 0.11105 + (asmDepthAtlasTextureSample2 * 0.11105 + sum15));
            }
            else
            {
                value21 = 1.0;
            }

            float value22;

            if (sum11 < 0.999)
            {
                float4 asmIndexTextureSample3 = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, value19));
                float2 sum16 = floor(abs(asmIndexTextureSample3.w)) * g_asmParams.xy * transformed1.xy
                    + asmIndexTextureSample3.xy;
                float sum17 = transformed1.z + asmIndexTextureSample3.z;
                float2 product10 = value17 * g_asmParams.xy;
                float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum16), sum17);
                float3 factor4 = saturate(product10.xyx * float3(1.2, 0.0, -1.2) + sum16.xyx);
                float sum18 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    factor4.zy, sum17) * 0.110858
                    + (asmDepthAtlasTextureSample3 * 0.120892
                    + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor4.xy,
                    sum17) * 0.110858);
                float3 factor5 = saturate(product10.xyy * float3(0.0, 1.2, -1.2) + sum16.xyy);
                float asmDepthAtlasTextureSample4 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.xy, sum17);
                float3 factor6 = saturate(product10.xyx * float3(0.84, 0.84, -0.84) + sum16.xyx);
                float sum19 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    factor6.xy, sum17) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.xz,
                    sum17) * 0.110858 + (asmDepthAtlasTextureSample4 * 0.110858 + sum18));
                float asmDepthAtlasTextureSample5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor6.zy, sum17);
                float factor7 = saturate(sum16.y - product10.y * 0.84);

                value22 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(factor6.x, factor7), sum17) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(factor6.z, factor7), sum17) * 0.11105 + (asmDepthAtlasTextureSample5 * 0.11105 + sum19));
            }
            else
            {
                value22 = 1.0;
            }

            blended = lerp(value22, value21, sum11);

            if (Filter == 4)
            {
                float value16 = max(saturate(g_params.x * value13 + g_params.y), sum10);
                float value18 = min(value16 * 10.0 + 0.5, 1.0);
                float value20 = floor(value16 * 3.0);

                if (0.0 < blended * value13)
                {
                    float4 layerIndexSample1 = tex2Dlod(g_layerIndexSampler, float4(transformed1.xy, 0.0, value20));
                    float2 sum20 = floor(abs(layerIndexSample1.w)) * g_asmParams.xy * transformed1.xy
                        + layerIndexSample1.xy;
                    float sum21 = transformed1.z + layerIndexSample1.z;
                    float2 product11 = value18 * g_asmParams.xy;
                    float asmDepthAtlasTextureSample6 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum20), sum21);
                    float3 product12 = product11.xyx * float3(1.2, 0.0, -1.2);
                    float3 factor8 = saturate(product12 + sum20.xyx);
                    float sum22 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        factor8.zy, sum21) * 0.110858
                        + (asmDepthAtlasTextureSample6 * 0.120892
                        + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor8.xy,
                        sum21) * 0.110858);
                    float3 product13 = product11.xyy * float3(0.0, 1.2, -1.2);
                    float3 factor9 = saturate(product13 + sum20.xyy);
                    float asmDepthAtlasTextureSample7 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor9.xy, sum21);
                    float3 product14 = product11.xyx * float3(0.84, 0.84, -0.84);
                    float3 factor10 = saturate(product14 + sum20.xyx);
                    float sum23 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        factor10.xy, sum21) * 0.11105
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor9.xz,
                        sum21) * 0.110858 + (asmDepthAtlasTextureSample7 * 0.110858 + sum22));
                    float asmDepthAtlasTextureSample8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor10.zy, sum21);
                    float product15 = product11.y * -0.84;
                    float factor11 = saturate(product15 + sum20.y);
                    float sum24 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        float2(factor10.x, factor11), sum21) * 0.11105
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        float2(factor10.z, factor11), sum21) * 0.11105
                        + (asmDepthAtlasTextureSample8 * 0.11105 + sum23));
                    float4 layerIndexSample2 = tex2Dlod(g_layerIndexSampler,
                        float4(transformed1.xy, 0.0, value20 + 1.0));
                    float2 sum25 = floor(abs(layerIndexSample2.w)) * g_asmParams.xy * transformed1.xy
                        + layerIndexSample2.xy;
                    float sum26 = transformed1.z + layerIndexSample2.z;
                    float asmDepthAtlasTextureSample9 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum25), sum26);
                    float3 factor12 = saturate(product12 + sum25.xyx);
                    float product16 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        factor12.xy, sum26) * 0.110858;
                    float3 factor13 = saturate(product13 + sum25.xyy);
                    float sum27 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        factor13.xy, sum26) * 0.110858
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor12.zy,
                        sum26) * 0.110858 + (asmDepthAtlasTextureSample9 * 0.120892 + product16));
                    float asmDepthAtlasTextureSample10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor13.xz, sum26);
                    float3 factor14 = saturate(product14 + sum25.xyx);
                    float sum28 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        factor14.zy, sum26) * 0.11105
                        + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor14.xy,
                        sum26) * 0.11105 + (asmDepthAtlasTextureSample10 * 0.110858 + sum27));
                    float factor15 = saturate(product15 + sum25.y);
                    float asmDepthAtlasTextureSample11 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(factor14.z, factor15), sum26);

                    blended = min(blended, lerp(sum24,
                        g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        float2(factor14.x, factor15), sum26) * 0.11105
                        + (asmDepthAtlasTextureSample11 * 0.11105 + sum28), value16 * 3.0 - value20));
                }
            }
        }
        else
        {
            blended = 1.0;
        }

        if (BlendInDistantShadows)
        {
            float value23 = frac(abs(asmIndexTextureSample1.w));
            float sum29 = value23 * 2.0;

            if (0.0 < value23)
            {
                float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed.xy, 0.0, 0.0));
                bool condition1 = asmDistantIndexTextureSample.w != 0.0;
                float2 sum30 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                    + asmDistantIndexTextureSample.xy;
                float sum31 = transformed.z + asmDistantIndexTextureSample.z;
                float asmDepthAtlasTextureSample12 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum30), sum31);
                float3 factor16 = saturate(g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum30.xyx);
                float sum32 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    factor16.zy, sum31) * 0.110858
                    + (asmDepthAtlasTextureSample12 * 0.120892
                    + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor16.xy,
                    sum31) * 0.110858);
                float3 factor17 = saturate(g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum30.xyy);
                float asmDepthAtlasTextureSample13 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor17.xy, sum31);
                float3 factor18 = saturate(g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum30.xyx);
                float sum33 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    factor18.xy, sum31) * 0.11105
                    + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor17.xz,
                    sum31) * 0.110858 + (asmDepthAtlasTextureSample13 * 0.110858 + sum32));
                float asmDepthAtlasTextureSample14 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor18.zy, sum31);
                float factor19 = saturate(sum30.y - g_asmParams.y * 0.84);
                float asmDepthAtlasTextureSample15 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(factor18.z, factor19), sum31);

                blended = condition1 ? lerp(blended,
                    g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    float2(factor18.x, factor19), sum31) * 0.11105
                    + (asmDepthAtlasTextureSample15 * 0.11105 + (asmDepthAtlasTextureSample14 * 0.11105 + sum33)),
                    sum29) : blended;
            }
        }
    }
    else
    {
        float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));

        if (asmDistantIndexTextureSample1.w != 0.0)
        {
            float2 sum34 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed.xy
                + asmDistantIndexTextureSample1.xy;
            float sum35 = transformed.z + asmDistantIndexTextureSample1.z;
            float asmDepthAtlasTextureSample16 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, saturate(sum34), sum35);
            float3 factor20 = saturate(g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum34.xyx);
            float sum36 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor20.zy,
                sum35) * 0.110858 + (asmDepthAtlasTextureSample16 * 0.120892
                + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor20.xy, sum35)
                * 0.110858);
            float3 factor21 = saturate(g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum34.xyy);
            float asmDepthAtlasTextureSample17 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor21.xy, sum35);
            float3 factor22 = saturate(g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum34.xyx);
            float sum37 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor22.xy,
                sum35) * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                factor21.xz, sum35) * 0.110858 + (asmDepthAtlasTextureSample17 * 0.110858 + sum36));
            float asmDepthAtlasTextureSample18 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor22.zy, sum35);
            float factor23 = saturate(sum34.y - g_asmParams.y * 0.84);
            float asmDepthAtlasTextureSample19 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(factor22.z, factor23), sum35);
            float value24 = frac(abs(asmDistantIndexTextureSample1.w));

            blended = lerp(g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                float2(factor22.x, factor23), sum35) * 0.11105
                + (asmDepthAtlasTextureSample19 * 0.11105 + (asmDepthAtlasTextureSample18 * 0.11105 + sum37)), 1.0,
                value24 * 2.0);
        }
        else
        {
            blended = 1.0;
        }
    }

    float2 factor24 = saturate((abs((transformed.xy + g_asmCoverageOffset.xy) * g_asmCoverageOffset.z * 2.0 - 1.0)
        - 0.75) * 4.0);

    output.sv_target0.xzw = float3(0.0, saturate(1.0 - max(factor24.y, factor24.x) - blended), 0.0);

    float product17;

    if (CloudsShadowMode != 0)
    {
        product17 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(mul(float4(float3(value11.x, value9, value11.y), 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w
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
            + tex2Dlod(g_cloudsShadowMap1SmlSampler,
            float4(mul(float4(float3(value11.x, value9, value11.y), 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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

