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

struct CSMCascadeData
{
    float4x4 textureMat;
    float4 obbCenterLS;
    float4 obbRotLS;
    float4 obbHalfSizeLS;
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
bool g_useTAA;
float2 g_FSQuadTCAdjust;
bool g_visualizeSplits;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float4 g_heightMapDRRParams;
float4 flowMap0DRRParams;
float4 flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
float4x4 worldToPlane;
float4x4 world;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float4 g_flowMapParameters;
float4 g_scaleParameters2;
float4 g_flowMapParameters2;
float4 g_scaleParameters;
float4x4 g_positionToTexture;
float4 g_scrollParameters;
float4 g_fogColorAndInvDepth;
float4 g_textureRotation;
float g_rampDepth;
float g_softDepth;
float4 g_outlandCorners;
float animationInterpolator;
float animationInterpolator2;
float4 bbCopy2DRRParams;
float4 reflectionMapDRRParams;
float4 g_underWaterDRRParams;
float4 reflectionTextureDRRParams;
float4 waterDepthDRRParams;
float4 g_foamParticlesDRRParams;
float4 g_underWaterParticlesDRRParams;
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float4 g_waterBuffer0DRRParams;
float4 g_waterBuffer1DRRParams;
float4 g_waterBuffer2DRRParams;
float4 causticsTextureDRRParams;
float4 normalsDRRParams;
CSMCascadeData g_csmCascadeData[5];
float4x4 g_csmInvTextureMat[5];
float4 g_csmCameraPosLS;
float4x4 g_csmLightViewSpace;
uint g_fillCascadeIdx;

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
selection bool g_useWave2 = false : [true, false];
selection bool g_useFlowmap = false : [true, false];
selection bool g_useAmplitudes = false : [true, false];
selection bool g_wireFrame = false : [true, false];
selection int g_cloudsShadowMode = 0 : [0, 1, 2];
selection bool g_useHighQualityShadow = false : [false, true];
selection int g_shadingQuality = 0 : [0, 1, 2, 3];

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
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D smallWavesTexture;
Texture2D g_heightMap;
Texture2D flowMap0;
Texture2D flowMap1;
Texture2D g_deformationParticles;
Texture2D bbCopy2;
Texture2D reflectionMap;
Texture2D g_underWater;
Texture2D reflectionTexture;
Texture2D coastFoamMap;
Texture2D noiseMap;
Texture2D normalMap1;
Texture2D normalMap2;
Texture2D normalMap21;
Texture2D normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_waterBuffer0;
Texture2D g_waterBuffer1;
Texture2D g_waterBuffer2;
Texture2D causticsTexture;
Texture2D normals;
Texture2D g_csmDepthAtlasTexture;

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
SamplerComparisonState SS_DEPTH_ATLAS_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        ComparisonFunc = LEQUAL;
};
sampler g_flowMapDirectionsSampler = sampler_state
{
    Texture = flowMap0;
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

sampler g_flowMapAmplitudesSampler = sampler_state
{
    Texture = flowMap1;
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

sampler g_afAtlasSampler3Sampler = sampler_state
{
    Texture = g_afAtlasTexture3;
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

sampler g_waveHeightTextureSampler1Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture1;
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

sampler g_waveHeightTextureSampler2Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture2;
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

sampler g_waveHeightTextureSampler21Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture21;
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

sampler g_waveHeightTextureSampler22Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture22;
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
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 sum = input.position0.z * input.texcoord3.xyz
        + (input.position0.x * input.texcoord1.xyz + input.position0.y * input.texcoord2.xyz) + input.texcoord4.xyz;

    output.sv_position0 = mul(float4(sum, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = sum;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int CloudsShadowMode, uniform int ShadingQuality,
    uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseHighQualityShadow, uniform bool UseWave2)
{
    PS_OUTPUT output;
    bool condition = g_asmParams.x != 0.0;
    float value4;

    if (condition)
    {
        float3 transformed = mul(float4(input.texcoord0, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition1 = asmDistantIndexTextureSample.w != 0.0;
        float2 value2;
        float3 value1;
        float4 value;

        if (ShadingQuality == 0)
        {
            float3 transformed1 = mul(float4(input.texcoord0, 1.0), g_asmIndexTexMat).xyz;
            float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
            bool condition2 = asmIndexTextureSample.w != 0.0;

            value = condition2 ? asmIndexTextureSample : asmDistantIndexTextureSample;
            value1 = condition2 ? transformed1 : transformed;
            value2 = floor(abs(value.w)) * g_asmParams.xy * value1.xy + value.xy;
        }
        else
        {
            value2 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                + asmDistantIndexTextureSample.xy;
        }

        float value3;

        if (ShadingQuality == 0)
        {
            value3 = value.z + value1.z;
        }
        else
        {
            value3 = transformed.z + asmDistantIndexTextureSample.z;
        }

        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value2, value3);

        if (UseHighQualityShadow)
        {
            float sum = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value2, value3,
                int2(-1, 1)) + asmDepthAtlasTextureSample;
            float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value2, value3, int2(1, -1));
            float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value2, value3, int2(-1, -1));

            value4 = condition1 ? (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                value2, value3, int2(1, 1)) + (asmDepthAtlasTextureSample2 + (asmDepthAtlasTextureSample1 + sum)))
                * 0.2 : 1.0;
        }
        else
        {
            value4 = condition1 ? asmDepthAtlasTextureSample : 1.0;
        }
    }
    else
    {
        value4 = 1.0;
    }

    output.sv_target0.zw = 0.0;

    float value9, sum9;

    if (ShadingQuality <= 1)
    {
        float2 product = input.sv_position0.xy * g_screen.zw;
        float4 transformed2 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
        float3 ratio = transformed2.xyz / transformed2.w;

        if (condition)
        {
            float3 transformed3 = mul(float4(ratio, 1.0), g_asmDistantIndexTexMat).xyz;
            float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                float4(transformed3.xy, 0.0, 0.0));
            float2 value7;
            float3 value6;
            float4 value5;

            if (ShadingQuality == 0)
            {
                float3 transformed4 = mul(float4(ratio, 1.0), g_asmIndexTexMat).xyz;
                float4 asmIndexTextureSample1 = tex2Dlod(g_asmIndexSampler, float4(transformed4.xy, 0.0, 0.0));
                bool condition3 = asmIndexTextureSample1.w != 0.0;

                value5 = condition3 ? asmIndexTextureSample1 : asmDistantIndexTextureSample1;
                value6 = condition3 ? transformed4 : transformed3;
                value7 = floor(abs(value5.w)) * g_asmParams.xy * value6.xy + value5.xy;
            }
            else
            {
                value7 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed3.xy
                    + asmDistantIndexTextureSample1.xy;
            }

            float value8;

            if (ShadingQuality == 0)
            {
                value8 = value5.z + value6.z;
            }
            else
            {
                value8 = transformed3.z + asmDistantIndexTextureSample1.z;
            }

            value9 = asmDistantIndexTextureSample1.w != 0.0
                ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value7, value8) : 1.0;
        }
        else
        {
            value9 = 1.0;
        }

        float2 ratio1 = 1.0 / g_scaleParameters.xz;
        float product1 = ratio1.y * ratio1.x;
        float product7 = g_textureRotation.y * -1.0;
        float2 product9 = g_scrollParameters.xy * g_time.x;
        float sum5 = dot(ratio.xz, g_textureRotation.xy) * product1 + product9.x;
        float sum6 = dot(ratio.xz, float2(product7, g_textureRotation.x)) * product1 + product9.y;
        float factor1 = saturate(g_scaleParameters.w);
        float product11 = factor1 * factor1;
        float product12 = product11 * product11;
        float value10, value11, sum4, sum7, value13, value14, sum11, sum8;
        float2 sum1, sum2, product3, factor, product6, sum16, factor4;
        float4 flowMap0Sample;

        if (UseAmplitudes || UseFlowmap)
        {
            sum1 = g_spaceBounds.zw - g_spaceBounds.xy;

            float2 product2 = -(g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;

            sum2 = product2 + ratio.xz;
            product3 = sum1 * 0.5;
            factor = saturate((g_flowMapParameters.xy * sum2 + product3) / sum1);
            sum16 = product2 + input.texcoord0.xz;
            factor4 = saturate((g_flowMapParameters.xy * sum16 + product3) / sum1);

            if (UseFlowmap)
            {
                float2 product4 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;

                value10 = frac(g_flowMapParameters.z * g_time.x);

                float2 sum3 = value10 + float2(0.5, -0.5);

                value11 = frac(sum3.x);

                float2 product5 = -product4 * value11;

                product6 = value10 * -product4;
                sum4 = abs(sum3.y) * 2.0;
                sum7 = dot(product5.yx, g_textureRotation.xy) + sum5;
                sum8 = dot(product5.yx, float2(product7, g_textureRotation.x)) + sum6;
                flowMap0Sample = tex2D(g_flowMapDirectionsSampler, factor4);

                if (UseWave2)
                {
                    value13 = frac(g_flowMapParameters2.z * g_time.x);

                    float2 sum10 = value13 + float2(0.5, -0.5);

                    value14 = frac(sum10.x);
                    sum11 = abs(sum10.y) * 2.0;
                }
            }
        }

        float product8, product13, sum12, sum14, product18, sum15, sum13;
        float2 product10, ratio2, factor2, product16, factor5;
        float4 flowMap0Sample1;

        if (UseWave2)
        {
            product8 = g_textureRotation.w * -1.0;
            product10 = g_scrollParameters.zw * g_time.x;
            ratio2 = 1.0 / g_scaleParameters2.xz;
            product13 = ratio2.y * ratio2.x;
            sum12 = dot(ratio.xz, g_textureRotation.zw) * product13 + product10.x;
            sum13 = dot(ratio.xz, float2(product8, g_textureRotation.z)) * product13 + product10.y;

            float factor3 = saturate(g_scaleParameters2.w);
            float product17 = factor3 * factor3;

            product18 = product17 * product17;

            if (UseAmplitudes || UseFlowmap)
            {
                factor2 = saturate((g_flowMapParameters2.xy * sum2 + product3) / sum1);
                factor5 = saturate((g_flowMapParameters2.xy * sum16 + product3) / sum1);

                if (UseFlowmap)
                {
                    float2 product14 = (tex2D(g_flowMapDirectionsSampler, factor2).yw * 2.0 - 1.0)
                        * g_flowMapParameters2.w;
                    float2 product15 = -product14 * value14;

                    product16 = -product14 * value13;
                    sum14 = dot(product15.yx, g_textureRotation.zw) + sum12;
                    sum15 = dot(product15.yx, float2(product8, g_textureRotation.z)) + sum13;
                    flowMap0Sample1 = tex2D(g_flowMapDirectionsSampler, factor5);
                }
            }
        }

        if (UseFlowmap)
        {
            sum5 += dot(product6.yx, g_textureRotation.xy);
            sum6 += dot(product6.yx, float2(product7, g_textureRotation.x));
        }

        float blended = lerp(tex2D(g_waveHeightTextureSampler1Sampler, float2(sum5, sum6)).y,
            tex2D(g_waveHeightTextureSampler2Sampler, float2(sum5, sum6)).y, animationInterpolator);

        if (UseFlowmap)
        {
            blended = lerp(blended, lerp(tex2D(g_waveHeightTextureSampler1Sampler, float2(sum7, sum8)).y,
                tex2D(g_waveHeightTextureSampler2Sampler, float2(sum7, sum8)).y, animationInterpolator), sum4);
        }

        float value12;

        if (UseAmplitudes)
        {
            value12 = rsqrt(tex2D(g_flowMapAmplitudesSampler, factor).x * product12);
        }
        else
        {
            value12 = rsqrt(product12);
        }

        sum9 = 1.0 / value12 * (blended - 0.15915495) + 0.15915495;

        float4 flowMap1Sample1;

        if (UseWave2)
        {
            if (UseFlowmap)
            {
                sum12 += dot(product16.yx, g_textureRotation.zw);
                sum13 += dot(product16.yx, float2(product8, g_textureRotation.z));
            }

            float blended1 = lerp(tex2D(g_waveHeightTextureSampler21Sampler, float2(sum12, sum13)).y,
                tex2D(g_waveHeightTextureSampler22Sampler, float2(sum12, sum13)).y, animationInterpolator2);

            if (UseFlowmap)
            {
                blended1 = lerp(blended1,
                    lerp(tex2D(g_waveHeightTextureSampler21Sampler, float2(sum14, sum15)).y,
                    tex2D(g_waveHeightTextureSampler22Sampler, float2(sum14, sum15)).y, animationInterpolator2), sum11);
            }

            float value15;

            if (UseAmplitudes)
            {
                value15 = rsqrt(tex2D(g_flowMapAmplitudesSampler, factor2).y * product18);
            }
            else
            {
                value15 = rsqrt(product18);
            }

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2D(g_flowMapAmplitudesSampler, factor5);
            }

            sum9 = sum9 * 0.5 + (1.0 / value15 * (blended1 - 0.15915495) + 0.15915495) * 0.5;
        }

        float4 flowMap1Sample;

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2D(g_flowMapAmplitudesSampler, factor4);
        }

        if (UseHighQualityShadow)
        {
            if (0.01 < value4)
            {
                float2 product20, product21, product23, product24;

                if (UseFlowmap)
                {
                    float2 product19 = (flowMap0Sample.yw * 2.0 - 1.0) * g_flowMapParameters.w;

                    product20 = value11 * -product19;
                    product21 = value10 * -product19;

                    if (UseWave2)
                    {
                        float2 product22 = (flowMap0Sample1.yw * 2.0 - 1.0) * g_flowMapParameters2.w;

                        product23 = value14 * -product22;
                        product24 = value13 * -product22;
                    }
                }

                float value16;

                if (UseAmplitudes)
                {
                    value16 = flowMap1Sample.x * g_scaleParameters.w;
                }
                else
                {
                    value16 = g_scaleParameters.w;
                }

                float value17 = max(log2(0.31622776 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)),
                    0.0);
                float sum17 = dot(input.texcoord0.xz, g_textureRotation.xy) * product1 + product9.x;
                float sum18 = dot(input.texcoord0.xz, float2(product7, g_textureRotation.x)) * product1 + product9.y;
                float value18;

                if (UseFlowmap)
                {
                    value18 = dot(product20.yx, g_textureRotation.xy) + sum17;
                }
                else
                {
                    value18 = sum17;
                }

                float value19;

                if (UseFlowmap)
                {
                    value19 = dot(product20.yx, float2(product7, g_textureRotation.x)) + sum18;
                }
                else
                {
                    value19 = sum18;
                }

                float blended2 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler,
                    float4(float2(value18, value19), 0.0, value17)).w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value18, value19), 0.0, value17)).w
                    * 2.0 - 1.0, animationInterpolator);
                float3 transformed5 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
                float2 ratio3 = transformed5.xy / transformed5.z;
                bool2 condition4 = ratio3 >= -1.0;
                bool2 condition5 = 1.0 >= ratio3;
                bool condition6 = condition5.y && condition5.x && condition4.y && condition4.x;
                float2 transformed6 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
                float3 transformed7 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
                float2 ratio4 = transformed7.xy / transformed7.z;
                bool2 condition7 = ratio4 >= -1.0;
                bool2 condition8 = 1.0 >= ratio4;
                bool condition9 = condition7.y && condition7.x && condition8.y && condition8.x;
                float2 value24 = condition6 ? transformed6 : condition9
                    ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
                int value25 = condition6 ? (!condition6 ? -1 : 0) : condition9 ? 1 : !condition6 ? -1 : 0;
                float value26;

                if (!(condition6 || condition9))
                {
                    float3 transformed8 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
                    float2 ratio5 = transformed8.xy / transformed8.z;
                    float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

                    if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio5)))
                    {
                        value26 = 1.0;
                    }
                    else
                    {
                        float2 factor6 = saturate((abs(ratio5) - 0.8) * 5.263158);

                        value26 = 1.0 - max(factor6.y, factor6.x);
                    }

                    bool2 condition10 = ratio5 >= -1.0;
                    bool2 condition11 = 1.0 >= ratio5;
                    bool condition12 = condition11.y && condition11.x && condition10.y && condition10.x;

                    value24 = condition12 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy
                        : value24;
                    value25 = condition12 ? 2 : value25;
                }
                else
                {
                    value26 = 1.0;
                }

                bool condition13 = value25 >= 0;
                float value27;

                if (condition13)
                {
                    value27 = value26 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value24, 0.0, 0.0)).x;
                }
                else
                {
                    value27 = 0.0;
                }

                float2 sum25 = 0.0 + input.texcoord0.xz;

                if (UseFlowmap)
                {
                    float sum19 = dot(product21.yx, g_textureRotation.xy) + sum17;
                    float sum20 = dot(product21.yx, float2(product7, g_textureRotation.x)) + sum18;
                    float4 waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                        float4(float2(sum19, sum20), 0.0, value17));

                    blended2 = lerp(lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
                        tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum19, sum20), 0.0, value17)).w
                        * 2.0 - 1.0, animationInterpolator), blended2, sum4);
                }

                float product25 = value16 * g_scaleParameters.y / ratio1.y * blended2;

                if (UseWave2)
                {
                    float value20;

                    if (UseAmplitudes)
                    {
                        value20 = flowMap1Sample1.y * g_scaleParameters2.w;
                    }
                    else
                    {
                        value20 = g_scaleParameters2.w;
                    }

                    float value21 = max(log2(0.31622776
                        / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
                    float sum21 = dot(input.texcoord0.xz, g_textureRotation.zw) * product13 + product10.x;
                    float sum22 = dot(input.texcoord0.xz, float2(product8, g_textureRotation.z)) * product13
                        + product10.y;
                    float value22;

                    if (UseFlowmap)
                    {
                        value22 = dot(product23.yx, g_textureRotation.zw) + sum21;
                    }
                    else
                    {
                        value22 = sum21;
                    }

                    float value23;

                    if (UseFlowmap)
                    {
                        value23 = dot(product23.yx, float2(product8, g_textureRotation.z)) + sum22;
                    }
                    else
                    {
                        value23 = sum22;
                    }

                    float blended3 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler,
                        float4(float2(value22, value23), 0.0, value21)).w * 2.0 - 1.0,
                        tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(value22, value23), 0.0, value21)).w
                        * 2.0 - 1.0, animationInterpolator2);

                    if (UseFlowmap)
                    {
                        float sum23 = dot(product24.yx, g_textureRotation.zw) + sum21;
                        float sum24 = dot(product24.yx, float2(product8, g_textureRotation.z)) + sum22;
                        float4 waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                            float4(float2(sum23, sum24), 0.0, value21));

                        blended3 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                            tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum23, sum24), 0.0, value21)).w
                            * 2.0 - 1.0, animationInterpolator2), blended3, sum11);
                    }

                    product25 += blended3 * (value20 * g_scaleParameters2.y / ratio2.y);
                }

                float sum26 = product25 + (condition13 ? value27 : 0.0) + input.texcoord0.y;
                float3 transformed10 = mul(float4(float3(sum25.x, sum26, sum25.y), 1.0), g_csmLightViewSpace).xyz;
                float3 sum27 = transformed10 - g_csmCascadeData[0].obbCenterLS.xyz;
                float4 product26 = sum27.xyxy * g_csmCascadeData[0].obbRotLS;
                float2 sum28 = g_csmCascadeData[0].obbHalfSizeLS.xy - abs(product26.yw + product26.xz);
                bool2 condition14 = 0.0 < sum28;
                bool condition15 = condition14.y && condition14.x;
                float2 factor7 = saturate(sum28 * 0.14285715);
                float sum29 = 1.0 - min(saturate((g_csmCascadeData[0].obbHalfSizeLS.z - abs(sum27.z)) * 0.14285715),
                    min(factor7.y, factor7.x));
                float value28 = condition15 ? sum29 : 0.0;
                float3 sum30 = transformed10 - g_csmCascadeData[1].obbCenterLS.xyz;
                float4 product27 = sum30.xyxy * g_csmCascadeData[1].obbRotLS;
                float2 sum31 = g_csmCascadeData[1].obbHalfSizeLS.xy - abs(product27.yw + product27.xz);
                bool2 condition16 = 0.0 < sum31;
                bool condition17 = condition16.y && condition16.x;
                float2 factor8 = saturate(sum31 * 0.14285715);
                float sum32 = 1.0 - min(saturate((g_csmCascadeData[1].obbHalfSizeLS.z - abs(sum30.z)) * 0.14285715),
                    min(factor8.y, factor8.x));
                int value29 = condition17 ? 1 : !condition15 ? -1 : 0;
                int value30 = condition17 ? (0.0 < sum32 ? (!condition15 ? -1 : 0) : 1)
                    : (condition15 ? 0.0 < sum29 : true) ? -1 : 0;
                float3 sum33 = transformed10 - g_csmCascadeData[2].obbCenterLS.xyz;
                float4 product28 = sum33.xyxy * g_csmCascadeData[2].obbRotLS;
                float2 sum34 = g_csmCascadeData[2].obbHalfSizeLS.xy - abs(product28.yw + product28.xz);
                bool2 condition18 = 0.0 < sum34;
                bool condition19 = condition18.y && condition18.x;
                float2 factor9 = saturate(sum34 * 0.25);
                float sum35 = 1.0 - min(saturate((g_csmCascadeData[2].obbHalfSizeLS.z - abs(sum33.z)) * 0.25),
                    min(factor9.y, factor9.x));
                int value31 = 0.0 < sum35 ? value29 : 2;
                int value32 = condition19 ? 2 : value29;
                float3 sum36 = transformed10 - g_csmCascadeData[3].obbCenterLS.xyz;
                float4 product29 = sum36.xyxy * g_csmCascadeData[3].obbRotLS;
                float2 sum37 = g_csmCascadeData[3].obbHalfSizeLS.xy - abs(product29.yw + product29.xz);
                bool2 condition20 = 0.0 < sum37;
                bool condition21 = condition20.y && condition20.x;
                float2 factor10 = saturate(sum37 * 0.5);
                float sum38 = 1.0 - min(saturate((g_csmCascadeData[3].obbHalfSizeLS.z - abs(sum36.z)) * 0.5),
                    min(factor10.y, factor10.x));
                int value33 = condition21 ? 3 : value32;
                float3 sum39 = transformed10 - g_csmCascadeData[4].obbCenterLS.xyz;
                float4 product30 = sum39.xyxy * g_csmCascadeData[4].obbRotLS;
                float2 sum40 = g_csmCascadeData[4].obbHalfSizeLS.xy - abs(product30.yw + product30.xz);
                bool2 condition22 = 0.0 < sum40;
                bool condition23 = condition22.y && condition22.x;
                float2 factor11 = saturate(sum40 * 0.58823526);
                float sum41 = 1.0 - min(saturate((g_csmCascadeData[4].obbHalfSizeLS.z - abs(sum39.z)) * 0.58823526),
                    min(factor11.y, factor11.x));
                int value34 = condition23 ? 4 : value33;
                int value35 = condition23 ? (0.0 < sum41 ? value33 : 4) : condition21 ? (0.0 < sum38 ? value32 : 3)
                    : condition19 ? value31 : value30;
                float value36 = condition23 ? sum41 : condition21 ? sum38 : condition19 ? sum35 : condition17 ? sum32
                    : value28;
                bool condition24 = value35 >= 0;
                float value42;

                if (value34 >= 0)
                {
                    float3 sum42 = g_csmCameraPosLS.xyz - transformed10;
                    int value37 = min(max(value34, 0), 4);
                    int value38 = condition24 ? min(max(value35, 0), 4) : value37;
                    float value39 = condition24 ? saturate(dot(sum42 * float3(0.05, 0.05, 0.005), sum42)) * value36
                        : 0.0;
                    float3 transformed11 = mul(float4(float3(sum25.x, sum26, sum25.y), 1.0),
                        g_csmCascadeData[0].textureMat).xyz;
                    float3 transformed12 = mul(float4(float3(sum25.x, sum26, sum25.y), 1.0),
                        g_csmCascadeData[1].textureMat).xyz;
                    float3 transformed13 = mul(float4(float3(sum25.x, sum26, sum25.y), 1.0),
                        g_csmCascadeData[2].textureMat).xyz;
                    float3 transformed14 = mul(float4(float3(sum25.x, sum26, sum25.y), 1.0),
                        g_csmCascadeData[3].textureMat).xyz;
                    float3 transformed15 = mul(float4(float3(sum25.x, sum26, sum25.y), 1.0),
                        g_csmCascadeData[4].textureMat).xyz;
                    bool condition25 = value37 == 3;
                    float3 value40 = value37 == 0 ? transformed11 : value37 == 1 ? transformed12 : value37 == 2
                        ? transformed13 : condition25 ? transformed14 : transformed15;
                    float csmDepthAtlasTextureSample, csmDepthAtlasTextureX;

                    if (ShadingQuality == 1)
                    {
                        csmDepthAtlasTextureSample = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value40.xy, value40.z);
                    }
                    else
                    {
                        float4 factor12 = saturate(value40.xyxy
                            + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0));
                        float csmDepthAtlasTextureSample1 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor12.xy, value40.z);
                        float csmDepthAtlasTextureSample2 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor12.zw, value40.z);

                        csmDepthAtlasTextureX = (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                            saturate(value40.xy + float2(0.0, 0.00013183594)), value40.z)
                            + (csmDepthAtlasTextureSample1 + csmDepthAtlasTextureSample2)) * 0.33333334;
                    }

                    if (ShadingQuality == 1)
                    {
                        csmDepthAtlasTextureX = csmDepthAtlasTextureSample;
                    }

                    if (0.0 < value39)
                    {
                        bool condition26 = value38 == 3;
                        float3 value41 = value38 == 0 ? transformed11 : value38 == 1 ? transformed12 : value38 == 2
                            ? transformed13 : condition26 ? transformed14 : transformed15;

                        if (ShadingQuality == 0)
                        {
                            float4 factor13 = saturate(value41.xyxy
                                + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0));
                            float csmDepthAtlasTextureSample3 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor13.xy, value41.z);
                            float csmDepthAtlasTextureSample4 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor13.zw, value41.z);

                            csmDepthAtlasTextureX = lerp(csmDepthAtlasTextureX,
                                (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                                saturate(value41.xy + float2(0.0, 0.00013183594)), value41.z)
                                + (csmDepthAtlasTextureSample4 + csmDepthAtlasTextureSample3)) * 0.33333334, value39);
                        }
                        else
                        {
                            csmDepthAtlasTextureX = lerp(csmDepthAtlasTextureSample,
                                g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                                value41.xy, value41.z), value39);
                        }
                    }

                    value42 = (dot(sum42, sum42) < g_csmCameraPosLS.w ? 0.0 : (1.0 - csmDepthAtlasTextureX) * value28)
                        + csmDepthAtlasTextureX;
                }
                else
                {
                    value42 = 1.0;
                }

                if (CloudsShadowMode == 0)
                {
                    value4 = min(value42, value4);
                }
                else
                {
                    value4 = min(value4, value42);
                }
            }
        }
        else if (0.01 < value4)
        {
            float2 product32, product33, product35, product36;

            if (UseFlowmap)
            {
                float2 product31 = (flowMap0Sample.yw * 2.0 - 1.0) * g_flowMapParameters.w;

                product32 = value11 * -product31;
                product33 = value10 * -product31;

                if (UseWave2)
                {
                    float2 product34 = (flowMap0Sample1.yw * 2.0 - 1.0) * g_flowMapParameters2.w;

                    product35 = value14 * -product34;
                    product36 = value13 * -product34;
                }
            }

            float value43;

            if (UseAmplitudes)
            {
                value43 = flowMap1Sample.x * g_scaleParameters.w;
            }
            else
            {
                value43 = g_scaleParameters.w;
            }

            float value44 = max(log2(0.31622776 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
            float sum43 = dot(input.texcoord0.xz, g_textureRotation.xy) * product1 + product9.x;
            float sum44 = dot(input.texcoord0.xz, float2(product7, g_textureRotation.x)) * product1 + product9.y;
            float value45;

            if (UseFlowmap)
            {
                value45 = dot(product32.yx, g_textureRotation.xy) + sum43;
            }
            else
            {
                value45 = sum43;
            }

            float value46;

            if (UseFlowmap)
            {
                value46 = dot(product32.yx, float2(product7, g_textureRotation.x)) + sum44;
            }
            else
            {
                value46 = sum44;
            }

            float blended4 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(value45, value46), 0.0, value44)).w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value45, value46), 0.0, value44)).w * 2.0
                - 1.0, animationInterpolator);
            float3 transformed16 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
            float2 ratio6 = transformed16.xy / transformed16.z;
            bool2 condition27 = ratio6 >= -1.0;
            bool2 condition28 = 1.0 >= ratio6;
            bool condition29 = condition28.y && condition28.x && condition27.y && condition27.x;
            float2 transformed17 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
            float3 transformed18 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
            float2 ratio7 = transformed18.xy / transformed18.z;
            bool2 condition30 = ratio7 >= -1.0;
            bool2 condition31 = 1.0 >= ratio7;
            bool condition32 = condition30.y && condition30.x && condition31.y && condition31.x;
            float2 value51 = condition29 ? transformed17 : condition32
                ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed17;
            int value52 = condition29 ? (!condition29 ? -1 : 0) : condition32 ? 1 : !condition29 ? -1 : 0;
            float value53;

            if (!(condition29 || condition32))
            {
                float3 transformed19 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
                float2 ratio8 = transformed19.xy / transformed19.z;
                float3 transformed20 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

                if (0.0 < dot(normalize(transformed20.xy / transformed20.z), normalize(ratio8)))
                {
                    value53 = 1.0;
                }
                else
                {
                    float2 factor14 = saturate((abs(ratio8) - 0.8) * 5.263158);

                    value53 = 1.0 - max(factor14.y, factor14.x);
                }

                bool2 condition33 = ratio8 >= -1.0;
                bool2 condition34 = 1.0 >= ratio8;
                bool condition35 = condition34.y && condition34.x && condition33.y && condition33.x;

                value51 = condition35 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value51;
                value52 = condition35 ? 2 : value52;
            }
            else
            {
                value53 = 1.0;
            }

            bool condition36 = value52 >= 0;
            float value54;

            if (condition36)
            {
                value54 = value53 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value51, 0.0, 0.0)).x;
            }
            else
            {
                value54 = 0.0;
            }

            float2 sum51 = 0.0 + input.texcoord0.xz;

            if (UseFlowmap)
            {
                float sum45 = dot(product33.yx, g_textureRotation.xy) + sum43;
                float sum46 = dot(product33.yx, float2(product7, g_textureRotation.x)) + sum44;
                float4 waveHeightMapTexture1Sample1 = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                    float4(float2(sum45, sum46), 0.0, value44));

                blended4 = lerp(lerp(waveHeightMapTexture1Sample1.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum45, sum46), 0.0, value44)).w * 2.0
                    - 1.0, animationInterpolator), blended4, sum4);
            }

            float product37 = value43 * g_scaleParameters.y / ratio1.y * blended4;

            if (UseWave2)
            {
                float value47;

                if (UseAmplitudes)
                {
                    value47 = flowMap1Sample1.y * g_scaleParameters2.w;
                }
                else
                {
                    value47 = g_scaleParameters2.w;
                }

                float value48 = max(log2(0.31622776 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)),
                    0.0);
                float sum47 = dot(input.texcoord0.xz, g_textureRotation.zw) * product13 + product10.x;
                float sum48 = dot(input.texcoord0.xz, float2(product8, g_textureRotation.z)) * product13 + product10.y;
                float value49;

                if (UseFlowmap)
                {
                    value49 = dot(product35.yx, g_textureRotation.zw) + sum47;
                }
                else
                {
                    value49 = sum47;
                }

                float value50;

                if (UseFlowmap)
                {
                    value50 = dot(product35.yx, float2(product8, g_textureRotation.z)) + sum48;
                }
                else
                {
                    value50 = sum48;
                }

                float blended5 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler,
                    float4(float2(value49, value50), 0.0, value48)).w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(value49, value50), 0.0, value48)).w
                    * 2.0 - 1.0, animationInterpolator2);

                if (UseFlowmap)
                {
                    float sum49 = dot(product36.yx, g_textureRotation.zw) + sum47;
                    float sum50 = dot(product36.yx, float2(product8, g_textureRotation.z)) + sum48;
                    float4 waveHeightMapTexture21Sample1 = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                        float4(float2(sum49, sum50), 0.0, value48));

                    blended5 = lerp(lerp(waveHeightMapTexture21Sample1.w * 2.0 - 1.0,
                        tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum49, sum50), 0.0, value48)).w
                        * 2.0 - 1.0, animationInterpolator2), blended5, sum11);
                }

                product37 += blended5 * (value47 * g_scaleParameters2.y / ratio2.y);
            }

            float sum52 = product37 + (condition36 ? value54 : 0.0) + input.texcoord0.y;
            float3 transformed21 = mul(float4(float3(sum51.x, sum52, sum51.y), 1.0), g_csmLightViewSpace).xyz;
            float3 sum53 = transformed21 - g_csmCascadeData[0].obbCenterLS.xyz;
            float4 product38 = sum53.xyxy * g_csmCascadeData[0].obbRotLS;
            float2 sum54 = g_csmCascadeData[0].obbHalfSizeLS.xy - abs(product38.yw + product38.xz);
            bool2 condition37 = 0.0 < sum54;
            bool condition38 = condition37.y && condition37.x;
            float2 factor15 = saturate(sum54 * 0.14285715);
            float sum55 = 1.0 - min(saturate((g_csmCascadeData[0].obbHalfSizeLS.z - abs(sum53.z)) * 0.14285715),
                min(factor15.y, factor15.x));
            float value55 = condition38 ? sum55 : 0.0;
            float3 sum56 = transformed21 - g_csmCascadeData[1].obbCenterLS.xyz;
            float4 product39 = sum56.xyxy * g_csmCascadeData[1].obbRotLS;
            float2 sum57 = g_csmCascadeData[1].obbHalfSizeLS.xy - abs(product39.yw + product39.xz);
            bool2 condition39 = 0.0 < sum57;
            bool condition40 = condition39.y && condition39.x;
            float2 factor16 = saturate(sum57 * 0.14285715);
            float sum58 = 1.0 - min(saturate((g_csmCascadeData[1].obbHalfSizeLS.z - abs(sum56.z)) * 0.14285715),
                min(factor16.y, factor16.x));
            int value56 = condition40 ? 1 : !condition38 ? -1 : 0;
            int value57 = condition40 ? (0.0 < sum58 ? (!condition38 ? -1 : 0) : 1)
                : (condition38 ? 0.0 < sum55 : true) ? -1 : 0;
            float3 sum59 = transformed21 - g_csmCascadeData[2].obbCenterLS.xyz;
            float4 product40 = sum59.xyxy * g_csmCascadeData[2].obbRotLS;
            float2 sum60 = g_csmCascadeData[2].obbHalfSizeLS.xy - abs(product40.yw + product40.xz);
            bool2 condition41 = 0.0 < sum60;
            bool condition42 = condition41.y && condition41.x;
            float2 factor17 = saturate(sum60 * 0.25);
            float sum61 = 1.0 - min(saturate((g_csmCascadeData[2].obbHalfSizeLS.z - abs(sum59.z)) * 0.25),
                min(factor17.y, factor17.x));
            int value58 = 0.0 < sum61 ? value56 : 2;
            int value59 = condition42 ? 2 : value56;
            float3 sum62 = transformed21 - g_csmCascadeData[3].obbCenterLS.xyz;
            float4 product41 = sum62.xyxy * g_csmCascadeData[3].obbRotLS;
            float2 sum63 = g_csmCascadeData[3].obbHalfSizeLS.xy - abs(product41.yw + product41.xz);
            bool2 condition43 = 0.0 < sum63;
            bool condition44 = condition43.y && condition43.x;
            float2 factor18 = saturate(sum63 * 0.5);
            float sum64 = 1.0 - min(saturate((g_csmCascadeData[3].obbHalfSizeLS.z - abs(sum62.z)) * 0.5),
                min(factor18.y, factor18.x));
            int value60 = condition44 ? 3 : value59;
            float3 sum65 = transformed21 - g_csmCascadeData[4].obbCenterLS.xyz;
            float4 product42 = sum65.xyxy * g_csmCascadeData[4].obbRotLS;
            float2 sum66 = g_csmCascadeData[4].obbHalfSizeLS.xy - abs(product42.yw + product42.xz);
            bool2 condition45 = 0.0 < sum66;
            bool condition46 = condition45.y && condition45.x;
            float2 factor19 = saturate(sum66 * 0.58823526);
            float sum67 = 1.0 - min(saturate((g_csmCascadeData[4].obbHalfSizeLS.z - abs(sum65.z)) * 0.58823526),
                min(factor19.y, factor19.x));
            int value61 = condition46 ? 4 : value60;
            int value62 = condition46 ? (0.0 < sum67 ? value60 : 4) : condition44 ? (0.0 < sum64 ? value59 : 3)
                : condition42 ? value58 : value57;
            float value63 = condition46 ? sum67 : condition44 ? sum64 : condition42 ? sum61 : condition40 ? sum58
                : value55;
            bool condition47 = value62 >= 0;
            float value69;

            if (value61 >= 0)
            {
                float3 sum68 = g_csmCameraPosLS.xyz - transformed21;
                int value64 = min(max(value61, 0), 4);
                int value65 = condition47 ? min(max(value62, 0), 4) : value64;
                float value66 = condition47 ? saturate(dot(sum68 * float3(0.05, 0.05, 0.005), sum68)) * value63 : 0.0;
                float3 transformed22 = mul(float4(float3(sum51.x, sum52, sum51.y), 1.0),
                    g_csmCascadeData[0].textureMat).xyz;
                float3 transformed23 = mul(float4(float3(sum51.x, sum52, sum51.y), 1.0),
                    g_csmCascadeData[1].textureMat).xyz;
                float3 transformed24 = mul(float4(float3(sum51.x, sum52, sum51.y), 1.0),
                    g_csmCascadeData[2].textureMat).xyz;
                float3 transformed25 = mul(float4(float3(sum51.x, sum52, sum51.y), 1.0),
                    g_csmCascadeData[3].textureMat).xyz;
                float3 transformed26 = mul(float4(float3(sum51.x, sum52, sum51.y), 1.0),
                    g_csmCascadeData[4].textureMat).xyz;
                bool condition48 = value64 == 3;
                float3 value67 = value64 == 0 ? transformed22 : value64 == 1 ? transformed23 : value64 == 2
                    ? transformed24 : condition48 ? transformed25 : transformed26;
                float csmDepthAtlasTextureSample5, csmDepthAtlasTextureX1;

                if (ShadingQuality == 1)
                {
                    csmDepthAtlasTextureSample5 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value67.xy, value67.z);
                }
                else
                {
                    float4 factor20 = saturate(value67.xyxy + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0));
                    float csmDepthAtlasTextureSample6 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor20.xy, value67.z);
                    float csmDepthAtlasTextureSample7 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor20.zw, value67.z);

                    csmDepthAtlasTextureX1 = (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                        saturate(value67.xy + float2(0.0, 0.00013183594)), value67.z)
                        + (csmDepthAtlasTextureSample6 + csmDepthAtlasTextureSample7)) * 0.33333334;
                }

                if (ShadingQuality == 1)
                {
                    csmDepthAtlasTextureX1 = csmDepthAtlasTextureSample5;
                }

                if (0.0 < value66)
                {
                    bool condition49 = value65 == 3;
                    float3 value68 = value65 == 0 ? transformed22 : value65 == 1 ? transformed23 : value65 == 2
                        ? transformed24 : condition49 ? transformed25 : transformed26;

                    if (ShadingQuality == 0)
                    {
                        float4 factor21 = saturate(value68.xyxy
                            + float4(-0.0005273438, -0.00013183594, 0.0005273438, 0.0));
                        float csmDepthAtlasTextureSample8 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor21.xy, value68.z);
                        float csmDepthAtlasTextureSample9 = g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared, factor21.zw, value68.z);

                        csmDepthAtlasTextureX1 = lerp(csmDepthAtlasTextureX1,
                            (g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_DEPTH_ATLAS_shared,
                            saturate(value68.xy + float2(0.0, 0.00013183594)), value68.z)
                            + (csmDepthAtlasTextureSample9 + csmDepthAtlasTextureSample8)) * 0.33333334, value66);
                    }
                    else
                    {
                        csmDepthAtlasTextureX1 = lerp(csmDepthAtlasTextureSample5,
                            g_csmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, value68.xy,
                            value68.z), value66);
                    }
                }

                value69 = (dot(sum68, sum68) < g_csmCameraPosLS.w ? 0.0 : (1.0 - csmDepthAtlasTextureX1) * value55)
                    + csmDepthAtlasTextureX1;
            }
            else
            {
                value69 = 1.0;
            }

            if (CloudsShadowMode == 0)
            {
                value4 = min(value69, value4);
            }
            else
            {
                value4 = min(value4, value69);
            }
        }
    }

    float value70;

    if (CloudsShadowMode != 0)
    {
        float product43 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
            float4(mul(float4(input.texcoord0, 1.0), g_cloudsShadowProjMat0).xy, 0.0, 0.0)).w * g_cloudsShadowParams.x;

        if (CloudsShadowMode == 1)
        {
            value70 = saturate(product43);
        }
        else
        {
            value70 = saturate(product43
                + tex2Dlod(g_cloudsShadowMap1SmlSampler,
                float4(mul(float4(input.texcoord0, 1.0), g_cloudsShadowProjMat1).xy, 0.0, 0.0)).w
                * g_cloudsShadowParams.y);
        }
    }

    if (ShadingQuality <= 1)
    {
        output.sv_target0.x = (value9 * (0.0 + sum9 - 0.15915495) + 0.15915495) * 0.5;
    }
    else
    {
        output.sv_target0.x = 0.079577476;
    }

    if (CloudsShadowMode == 0)
    {
        output.sv_target0.y = value4;
    }
    else
    {
        output.sv_target0.y = min(1.0 - value70, value4);
    }

    return output;
}

technique BASE
{
    pass Pass_0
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
            DepthBias = -0.1;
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
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_cloudsShadowMode, g_shadingQuality, g_useAmplitudes, g_useFlowmap, g_useHighQualityShadow, g_useWave2);
    }
}

