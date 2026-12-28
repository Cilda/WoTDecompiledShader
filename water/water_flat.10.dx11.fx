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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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
bool g_useTAA;
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
bool g_visualizeSplits;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float g_roughnessScale;
float g_sunshineGlossiness;
float g_sunshineIntensity = 1.0;
float4 g_sunshineColor;
float g_baseWaterRoughness;
float g_baseWaterRoughness2;
float g_sunshineColorMode;
float4 g_heightMapDRRParams;
float4 g_flowMap0DRRParams;
float4 g_flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
bool g_foamColored;
float4x4 g_worldToPlane;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float g_foamSoftDepth;
float g_foamLightingType;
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
float g_simpleReflectionIntensity;
float g_animationInterpolator;
float g_animationInterpolator2;
float4 g_lavaWorldToUV;
float4 g_lavaGlobalTextureColorCorrection = float4(1.0, 0.0, 0.0, 0.0);
float4 g_lavaTileParams = float4(10.0, 1.0, 0.0, 0.0);
float4 g_lavaFlowmapParams = float4(1.0, 1.0, 0.0, 0.0);
float g_lavaHDRBrightness = 1.0;
float g_lavaHeighInfluence = 1.0;
float g_lavaDepthInfluence = 1.0;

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
selection bool g_useOutlandTintMap = false : [true, false];
selection bool g_foamEnabled = true : [true, false];
selection bool g_useWave2 = false : [true, false];
selection bool g_useFlowmap = false : [true, false];
selection bool g_useAmplitudes = false : [true, false];
selection bool g_refractionHighQuality = false : [true, false];
selection bool g_simpleReflection = false : [true, false];
selection bool g_wireFrame = false : [true, false];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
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
Texture2D g_flowMap0;
Texture2D g_flowMap1;
Texture2D g_deformationParticles;
Texture2D g_refractionMap;
Texture2D g_reflectionMap;
Texture2D g_underWater;
TextureCube g_reflectionTexture;
Texture2D g_coastFoamMap;
Texture2D g_waterNoiseMap;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_normalMap21;
Texture2D g_normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D g_rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D g_waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;
Texture2D g_lavaColorRamp;
Texture2D g_lavaGlobalTexture;
Texture2D g_lavaTemperatureTile;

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

sampler g_coastFoamSampler = sampler_state
{
    Texture = g_coastFoamMap;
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

sampler g_flowMapDirectionsSampler = sampler_state
{
    Texture = g_flowMap0;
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
    Texture = g_flowMap1;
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

sampler g_foamParticlesSampler = sampler_state
{
    Texture = g_foamParticles;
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

sampler g_lavaColorRampSampler = sampler_state
{
    Texture = g_lavaColorRamp;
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

sampler g_lavaGlobalTextureSampler = sampler_state
{
    Texture = g_lavaGlobalTexture;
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

sampler g_lavaTemperatureTileSampler = sampler_state
{
    Texture = g_lavaTemperatureTile;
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

sampler g_normalSampler1Sampler = sampler_state
{
    Texture = g_normalMap1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_normalSampler2Sampler = sampler_state
{
    Texture = g_normalMap2;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_normalSampler21Sampler = sampler_state
{
    Texture = g_normalMap21;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_normalSampler22Sampler = sampler_state
{
    Texture = g_normalMap22;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_outlandTintMapSampler = sampler_state
{
    Texture = g_outlandTintMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_rampSampler = sampler_state
{
    Texture = g_rampTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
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
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int3 value1 = value + int3(1, 2, 3);
    float3 product = g_instancingStream.Load(value1.x).xyz * input.position0.y;
    float3 sum = g_instancingStream.Load(value1.z).xyz
        + (input.position0.z * g_instancingStream.Load(value1.y).xyz
        + (input.position0.x * instancingStreamSample.xyz + product));

    output.sv_position0 = mul(float4(sum, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = sum;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool FoamEnabled, uniform bool RefractionHighQuality,
    uniform bool SimpleReflection, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseOutlandTintMap,
    uniform bool UseWave2)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product1 = ratio.y * ratio.x;
    float product10 = g_textureRotation.y * -1.0;
    float2 product11 = g_scrollParameters.xy * g_time.x;
    float dotProduct6 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct7 = dot(input.texcoord0.xz, float2(product10, g_textureRotation.x));
    float sum4 = dotProduct6 * product1 + product11.x;
    float sum5 = dotProduct7 * product1 + product11.y;
    float factor1 = saturate(g_animationInterpolator);
    float3 sum28 = g_cameraPos.xyz - input.texcoord0;
    float3 direction6 = normalize(sum28);
    float3 gradientX2 = ddx(input.texcoord0);
    float3 gradientY2 = ddy(input.texcoord0);
    float factor3 = saturate(dot(normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx),
        direction6));
    float product16 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float value9 = max(g_projMat[0].x, g_projMat[1].y);
    float value10 = max(g_screen.y, g_screen.x);
    float ratio1 = dot((1.0 / value9).xx, length(input.texcoord0 - g_cameraPos.xyz).xx) / value10;
    float product17 = ratio1 * ratio1;
    float value11 = log2(max(sqrt(product17 / (factor3 * (product16 * product16))), 1.0));
    float product18 = saturate(value11 * 0.2 + g_baseWaterRoughness) * saturate(g_scaleParameters.w);
    float value12 = min(value11 * 0.25, 1.0);
    float product19 = value12 * value12;
    float3 transformed = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed.xy / transformed.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition4.y && condition4.x && condition3.y && condition3.x;
    bool condition6 = condition2 || condition5;
    float2 value27 = condition2 ? transformed1 : condition5
        ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value28 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value29;
    float2 value30;
    int value31;

    if (!condition6)
    {
        float3 transformed3 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed3.xy / transformed3.z;
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio7)))
        {
            value29 = 1.0;
        }
        else
        {
            float2 factor5 = saturate((abs(ratio7) - 0.8) * 5.263158);

            value29 = 1.0 - max(factor5.y, factor5.x);
        }

        bool2 condition7 = ratio7 >= -1.0;
        bool2 condition8 = 1.0 >= ratio7;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;

        value30 = condition9 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value27;
        value31 = condition9 ? 2 : value28;
    }
    else
    {
        value29 = 1.0;
        value30 = value27;
        value31 = value28;
    }

    bool condition10 = value31 >= 0;
    float value32;

    if (condition10)
    {
        value32 = value29 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value30, 0.0, 0.0)).x;
    }
    else
    {
        value32 = 0.0;
    }

    bool condition11 = abs(condition10 ? value32 : 0.0) < 0.00001;
    float3 transformed25 = mul(float4(input.texcoord0, 1.0), g_jitteredViewProjMat).xyw;
    float2 ratio21 = transformed25.xy / transformed25.z;
    float2 sum55 = ratio21 * float2(0.5, -0.5) + 0.5;
    float4 transformed26 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio22 = transformed26.xyz / transformed26.w;
    float vectorLength = length(input.texcoord0 - ratio22);
    float factor10 = saturate(vectorLength * (1.0 / g_softDepth));
    float product30 = factor10 * factor10 * (3.0 - factor10 * 2.0);
    float2 sum56 = 1.0 - g_DRRParams.zw;
    float value54 = min(saturate(direction6.y) * 5.0, 1.0);
    float sum57 = g_foamLightingType * ((3.0 - value54 * 2.0) * (value54 * value54) - 1.0) + 1.0;
    float sum62 = -ratio21.y * -3.3333335 + 4.3333335;
    float product35 = min(sum56.x, sum55.x) * g_DRRParams.x;
    float4 product36 = saturate(sum62)
        * g_foamParticles.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float2(product35, min(sum56.y, 0.5 - ratio21.y * 0.3846154) * g_DRRParams.y), 0.0);
    float4 product37 = product36 * product36;
    float4 product38 = sum57 * product37;
    float sum63 = 1.0 - product37.w * sum57;
    float3 sum65 = ratio22 - input.texcoord0;
    float value64 = dot(sum65, sum65) == 0.0 ? 0.0 : length(sum65);
    float2 value65 = g_DRRParams.xy < 1.0 ? (1.0 - g_DRRParams.zw * 2.0) * g_DRRParams.xy : 1.0;
    bool condition56 = 0.0 != g_fogParams.m_colorEdgeFog.w;
    float value66 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    float3 product40 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float product41 = g_foamLightingType * 0.3;
    float dotProduct14 = dot(direction6, g_sunLight.m_dir);
    float sum66 = 0.27749997 / pow(1.7225001 - dotProduct14 * 1.7, 1.5) + (dotProduct14 * dotProduct14 + 1.0);
    bool2 condition57 = g_sunshineColorMode == float2(1.0, 2.0);
    float3 value67 = condition57.x ? g_sunshineColor.xyz : g_sunLight.m_color.xyz;
    float3 product44 = (condition57.y ? value67 * g_sunshineColor.xyz : value67) * g_HDRParams.y;
    float3 direction10 = normalize(direction6 - g_sunLight.m_dir);
    float dotProduct15 = dot(-g_sunLight.m_dir, direction10);
    float sum67 = 1.0 - g_sunshineGlossiness;
    float value68 = max(sum67 * sum67 + max(0.3 - sqrt(g_sunshineGlossiness) * 1.3, 0.0), 0.01597927);
    float value69 = min(value68 * value68, 1.0);
    float product45 = value69 * value69;
    float product46 = value69 * 0.5;
    float sum68 = 1.0 - value69 * 0.5;
    float sum69 = exp2(dotProduct15 * (dotProduct15 * -5.55473 - 6.98316)) * 0.9800256 + 0.0199744;
    float vectorLength2 = length(float3(sum28.x, -0.0 + g_cameraPos.y, sum28.z));
    float factor17 = saturate((vectorLength2 - 10.0) * 0.011111111);
    float sum70 = g_cameraPos.y / vectorLength2 + exp2(factor17 * factor17 * (3.0 - factor17 * 2.0) * -0.7213475);
    float4 factor18 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value72 = max(factor18.yw, factor18.xz);
    float value73 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value72.y, value72.x) : 0.0;
    float3 sum72 = input.texcoord0 - g_fogParams.m_centerPosition.xyz;
    float dotProduct16 = dot(sum72, sum72);
    float product48 = (0.001 < abs(sum72.y) ? sum72.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio26 = (1.0 - exp2(-product48)) * g_fogParamsView.x / product48;
    float product49 = dotProduct16 * rsqrt(dotProduct16);
    float3 product50 = pow(saturate(dot(normalize(sum72), -g_sunLight.m_dir)), value66)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product51 = max(product49 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio26;
    float blended3 = lerp(1.0
        - min(exp2(-(ratio26 * max(product49 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value73);
    float3 product52 = (g_fogParams.m_colorEdgeFog.xyz * blended3
        + lerp(1.0 - min(exp2(-product51), 1.0), 1.0, value73) * product50) * g_fogParams.m_scatterStartEnabled.y;
    float sum73 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    float product13, product14, product15, value33;
    float2 sum10, sum9;

    if (!UseWave2)
    {
        float2 product2 = product1 * float2(0.5, 0.4);
        float2 product3 = product1 * input.texcoord0.xz;
        float4 product4 = product3.xyxy * float4(256.0, 256.0, 128.0, 128.0);
        float4 gradientX = ddx(product4);
        float4 gradientY = ddy(product4);
        float dotProduct = dot(gradientX.zw, gradientX.zw);
        float2 product5 = product3 * 102.4;
        float2 gradientX1 = ddx(product5);
        float2 gradientY1 = ddy(product5);
        float dotProduct1 = dot(gradientX1, gradientX1);

        sum9 = dotProduct6 * product2 + product11.x;
        sum10 = dotProduct7 * product2 + product11.y;
        product13 = log2(min(max(max(dot(gradientX.xy, gradientX.xy), dot(gradientY.xy, gradientY.xy)), 1.0), 65536.0))
            * 0.055555556;
        product14 = (log2(min(max(max(dot(gradientY.zw, gradientY.zw), dotProduct), 1.0), 65536.0)) * 0.5 + 1.0)
            * 0.11111111;
        product15 = (log2(min(max(max(dot(gradientY1, gradientY1), dotProduct1), 1.0), 65536.0)) * 0.5 + 2.0)
            * 0.11111111;

        if (condition11)
        {
            value33 = 0.0;
        }
        else
        {
            value33 = 1.0;
        }
    }

    float sum3, dotProduct3, dotProduct4, dotProduct5, value6, value8, value1;
    float2 sum, sum1, product6, sum14, sum21, sum22, sum26, sum27, sum15;
    float3 direction4;
    float4 flowMap1Sample;

    if (UseAmplitudes || UseFlowmap)
    {
        sum = g_spaceBounds.zw - g_spaceBounds.xy;
        sum1 = input.texcoord0.xz - (g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        product6 = sum * 0.5;

        float2 factor = saturate((g_flowMapParameters.xy * sum1 + product6) / sum);

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2D(g_flowMapAmplitudesSampler, factor);
            product18 *= flowMap1Sample.x;
        }

        if (UseFlowmap)
        {
            float2 product7 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value = frac(g_flowMapParameters.z * g_time.x);
            float2 sum2 = value + float2(0.5, -0.5);
            float2 product8 = -product7 * frac(sum2.x);
            float2 product9 = value * -product7;

            sum3 = abs(sum2.y) * 2.0;

            float dotProduct2 = dot(product8.yx, g_textureRotation.xy);

            dotProduct3 = dot(product8.yx, float2(product10, g_textureRotation.x));
            dotProduct4 = dot(product9.yx, g_textureRotation.xy);
            dotProduct5 = dot(product9.yx, float2(product10, g_textureRotation.x));

            if (!UseWave2)
            {
                sum14 = dotProduct4 * float2(0.5, 0.4) + sum9;
                sum15 = dotProduct5 * float2(0.5, 0.4) + sum10;

                float2 sum19 = dotProduct2 * float2(0.5, 0.4) + sum9;
                float2 sum20 = dotProduct3 * float2(0.5, 0.4) + sum10;

                sum21 = tex2D(g_normalSampler1Sampler, float2(sum19.x, sum20.x)).yw * 2.0 - 1.0;
                value6 = sqrt(1.0 - dot(sum21.yx, sum21.yx));
                sum22 = tex2D(g_normalSampler2Sampler, float2(sum19.x, sum20.x)).yw * 2.0 - 1.0;

                float2 sum23 = tex2D(g_normalSampler1Sampler, float2(sum14.y, sum15.y)).yw * 2.0 - 1.0;
                float sum24 = 1.0 - dot(sum23.yx, sum23.yx);
                float2 sum25 = tex2D(g_normalSampler2Sampler, float2(sum14.y, sum15.y)).yw * 2.0 - 1.0;

                direction4 = normalize(float3(lerp(sum23.yx, sum25.yx, factor1),
                    lerp(sqrt(sum24), sqrt(1.0 - dot(sum25.yx, sum25.yx)), factor1)));
                sum26 = tex2D(g_normalSampler1Sampler, float2(sum19.y, sum20.y)).yw * 2.0 - 1.0;
                value8 = sqrt(1.0 - dot(sum26.yx, sum26.yx));
                sum27 = tex2D(g_normalSampler2Sampler, float2(sum19.y, sum20.y)).yw * 2.0 - 1.0;
            }

            value1 = dotProduct2 + sum4;
        }
    }

    float value2;

    if (!UseFlowmap && !UseWave2)
    {
        value1 = sum9.x;
    }
    else if (UseFlowmap)
    {
        value2 = dotProduct3 + sum5;
    }

    if (!UseFlowmap && !UseWave2)
    {
        value2 = sum10.x;
    }

    float dotProduct10;
    float3 direction1, value7, direction5;

    if (UseFlowmap || !UseWave2)
    {
        float2 sum11 = tex2D(g_normalSampler1Sampler, float2(value1, value2)).yw * 2.0 - 1.0;
        float sum12 = 1.0 - dot(sum11.yx, sum11.yx);
        float2 sum13 = tex2D(g_normalSampler2Sampler, float2(value1, value2)).yw * 2.0 - 1.0;

        direction1 = normalize(float3(lerp(sum11.yx, sum13.yx, factor1),
            lerp(sqrt(sum12), sqrt(1.0 - dot(sum13.yx, sum13.yx)), factor1)));

        if (!UseWave2)
        {
            float value4;

            if (UseFlowmap)
            {
                value4 = sum14.x;
            }
            else
            {
                value4 = sum9.y;
            }

            float value5;

            if (UseFlowmap)
            {
                value5 = sum15.x;
            }
            else
            {
                value5 = sum10.y;
            }

            float2 sum16 = tex2D(g_normalSampler1Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float sum17 = 1.0 - dot(sum16.yx, sum16.yx);
            float2 sum18 = tex2D(g_normalSampler2Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float3 direction3 = normalize(float3(lerp(sum16.yx, sum18.yx, factor1),
                lerp(sqrt(sum17), sqrt(1.0 - dot(sum18.yx, sum18.yx)), factor1)));

            if (UseFlowmap)
            {
                value7 = lerp(direction3,
                    normalize(float3(lerp(sum21.yx, sum22.yx, factor1),
                    lerp(value6, sqrt(1.0 - dot(sum22.yx, sum22.yx)), factor1))), sum3);
            }
            else
            {
                value7 = direction1;
            }

            dotProduct10 = dot(float2(g_textureRotation.x, product10), value7.xy);

            if (UseFlowmap)
            {
                direction3 = lerp(direction4,
                    normalize(float3(lerp(sum26.yx, sum27.yx, factor1),
                    lerp(value8, sqrt(1.0 - dot(sum27.yx, sum27.yx)), factor1))), sum3);
            }

            direction5 = normalize(float3(dot(float2(g_textureRotation.x, product10), direction3.xy), direction3.z,
                dot(g_textureRotation.yx, direction3.xy)));
        }
    }

    float factor2, product24, sum34, product26, product27, sum33;
    float2 factor4;
    float4 flowMap1Sample1;

    if (UseWave2)
    {
        float2 product12 = g_scrollParameters.zw * g_time.x;

        factor2 = saturate(g_animationInterpolator2);

        float2 ratio2 = 1.0 / g_scaleParameters2.xz;
        float product20 = ratio2.y * ratio2.x;

        product24 = g_textureRotation.w * -1.0;
        sum33 = dot(input.texcoord0.xz, g_textureRotation.zw) * product20 + product12.x;
        sum34 = dot(input.texcoord0.xz, float2(product24, g_textureRotation.z)) * product20 + product12.y;

        float product25 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;
        float value19 = log2(max(sqrt(product17 / (factor3 * (product25 * product25))), 1.0));

        product26 = saturate(value19 * 0.2 + g_baseWaterRoughness2) * saturate(g_scaleParameters2.w);

        float value20 = min(value19 * 0.25, 1.0);

        product27 = value20 * value20;

        if (UseAmplitudes || UseFlowmap)
        {
            factor4 = saturate((g_flowMapParameters2.xy * sum1 + product6) / sum);

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2D(g_flowMapAmplitudesSampler, factor4);
            }
        }
    }

    if (UseFlowmap)
    {
        sum4 += dotProduct4;
        sum5 += dotProduct5;
    }

    float2 sum6 = tex2D(g_normalSampler1Sampler, float2(sum4, sum5)).yw * 2.0 - 1.0;
    float sum7 = 1.0 - dot(sum6.yx, sum6.yx);
    float2 sum8 = tex2D(g_normalSampler2Sampler, float2(sum4, sum5)).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(lerp(sum6.yx, sum8.yx, factor1),
        lerp(sqrt(sum7), sqrt(1.0 - dot(sum8.yx, sum8.yx)), factor1)));

    if (UseFlowmap)
    {
        direction = lerp(direction, direction1, sum3);
    }

    float dotProduct8 = dot(float2(g_textureRotation.x, product10), direction.xy);
    float dotProduct9 = dot(g_textureRotation.yx, direction.xy);
    float3 direction2 = normalize(float3(dotProduct8, direction.z, dotProduct9));

    if (UseWave2)
    {
        if (UseAmplitudes)
        {
            product18 = saturate(product18 + flowMap1Sample1.y * product26);
        }
        else
        {
            product18 = min(product18 + product26, 1.0);
        }
    }

    float value52;
    float2 value51;

    if (!condition11)
    {
        float ratio8 = length(sum28) / value9 / (value10 * 0.125);
        float value34 = max(ratio8 * 2.0, 0.1);
        float sum46 = value34 + input.texcoord0.x;
        float product28 = value34 * 0.0;
        float2 sum47 = product28 + input.texcoord0.yz;
        float3 transformed5 = mul(float4(float3(sum46, sum47), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio9 = transformed5.xy / transformed5.z;
        bool2 condition12 = ratio9 >= -1.0;
        bool2 condition13 = 1.0 >= ratio9;
        bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
        float2 transformed6 = mul(float4(float3(sum46, sum47), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum46, sum47), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio10 = transformed7.xy / transformed7.z;
        bool2 condition15 = ratio10 >= -1.0;
        bool2 condition16 = 1.0 >= ratio10;
        bool condition17 = condition15.y && condition15.x && condition16.y && condition16.x;
        float2 value35 = condition14 ? transformed6 : condition17
            ? mul(float4(float3(sum46, sum47), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value36 = condition14 ? (!condition14 ? -1 : 0) : condition17 ? 1 : !condition14 ? -1 : 0;
        float value37;

        if (!(condition14 || condition17))
        {
            float3 transformed8 = mul(float4(float3(sum46, sum47), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio11 = transformed8.xy / transformed8.z;
            float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio11)))
            {
                value37 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio11) - 0.8) * 5.263158);

                value37 = 1.0 - max(factor6.y, factor6.x);
            }

            bool2 condition18 = ratio11 >= -1.0;
            bool2 condition19 = 1.0 >= ratio11;
            bool condition20 = condition18.y && condition18.x && condition19.y && condition19.x;

            value35 = condition20 ? mul(float4(float3(sum46, sum47), 1.0), g_afCascade3[2].textureMatrix).xy : value35;
            value36 = condition20 ? 2 : value36;
        }
        else
        {
            value37 = 1.0;
        }

        bool condition21 = value36 >= 0;
        float value38;

        if (condition21)
        {
            value38 = value37 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value35, 0.0, 0.0)).x;
        }
        else
        {
            value38 = 0.0;
        }

        float product29 = value34 * -1.0;
        float sum48 = product29 + input.texcoord0.x;
        float3 transformed10 = mul(float4(float3(sum48, sum47), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio12 = transformed10.xy / transformed10.z;
        bool2 condition22 = ratio12 >= -1.0;
        bool2 condition23 = 1.0 >= ratio12;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed11 = mul(float4(float3(sum48, sum47), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum48, sum47), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio13 = transformed12.xy / transformed12.z;
        bool2 condition25 = ratio13 >= -1.0;
        bool2 condition26 = 1.0 >= ratio13;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
        float2 value39 = condition24 ? transformed11 : condition27
            ? mul(float4(float3(sum48, sum47), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value40 = condition24 ? (!condition24 ? -1 : 0) : condition27 ? 1 : !condition24 ? -1 : 0;
        float value41;

        if (!(condition24 || condition27))
        {
            float3 transformed13 = mul(float4(float3(sum48, sum47), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio14 = transformed13.xy / transformed13.z;
            float3 transformed14 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed14.xy / transformed14.z), normalize(ratio14)))
            {
                value41 = 1.0;
            }
            else
            {
                float2 factor7 = saturate((abs(ratio14) - 0.8) * 5.263158);

                value41 = 1.0 - max(factor7.y, factor7.x);
            }

            bool2 condition28 = ratio14 >= -1.0;
            bool2 condition29 = 1.0 >= ratio14;
            bool condition30 = condition28.y && condition28.x && condition29.y && condition29.x;

            value39 = condition30 ? mul(float4(float3(sum48, sum47), 1.0), g_afCascade3[2].textureMatrix).xy : value39;
            value40 = condition30 ? 2 : value40;
        }
        else
        {
            value41 = 1.0;
        }

        bool condition31 = value40 >= 0;
        float value42;

        if (condition31)
        {
            value42 = value41 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value39, 0.0, 0.0)).x;
        }
        else
        {
            value42 = 0.0;
        }

        float sum49 = product28 + input.texcoord0.x;
        float sum50 = value34 + input.texcoord0.z;
        float3 transformed15 = mul(float4(float3(sum49, sum47.x, sum50), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio15 = transformed15.xy / transformed15.z;
        bool2 condition32 = ratio15 >= -1.0;
        bool2 condition33 = 1.0 >= ratio15;
        bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
        float2 transformed16 = mul(float4(float3(sum49, sum47.x, sum50), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum49, sum47.x, sum50), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio16 = transformed17.xy / transformed17.z;
        bool2 condition35 = ratio16 >= -1.0;
        bool2 condition36 = 1.0 >= ratio16;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        float2 value43 = condition34 ? transformed16 : condition37
            ? mul(float4(float3(sum49, sum47.x, sum50), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value44 = condition34 ? (!condition34 ? -1 : 0) : condition37 ? 1 : !condition34 ? -1 : 0;
        float value45;

        if (!(condition34 || condition37))
        {
            float3 transformed18 = mul(float4(float3(sum49, sum47.x, sum50), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio17 = transformed18.xy / transformed18.z;
            float3 transformed19 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed19.xy / transformed19.z), normalize(ratio17)))
            {
                value45 = 1.0;
            }
            else
            {
                float2 factor8 = saturate((abs(ratio17) - 0.8) * 5.263158);

                value45 = 1.0 - max(factor8.y, factor8.x);
            }

            bool2 condition38 = ratio17 >= -1.0;
            bool2 condition39 = 1.0 >= ratio17;
            bool condition40 = condition38.y && condition38.x && condition39.y && condition39.x;

            value43 = condition40 ? mul(float4(float3(sum49, sum47.x, sum50), 1.0), g_afCascade3[2].textureMatrix).xy
                : value43;
            value44 = condition40 ? 2 : value44;
        }
        else
        {
            value45 = 1.0;
        }

        bool condition41 = value44 >= 0;
        float value46;

        if (condition41)
        {
            value46 = value45 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value43, 0.0, 0.0)).x;
        }
        else
        {
            value46 = 0.0;
        }

        float sum51 = product29 + input.texcoord0.z;
        float3 transformed20 = mul(float4(float3(sum49, sum47.x, sum51), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio18 = transformed20.xy / transformed20.z;
        bool2 condition42 = ratio18 >= -1.0;
        bool2 condition43 = 1.0 >= ratio18;
        bool condition44 = condition43.y && condition43.x && condition42.y && condition42.x;
        float2 transformed21 = mul(float4(float3(sum49, sum47.x, sum51), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum49, sum47.x, sum51), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio19 = transformed22.xy / transformed22.z;
        bool2 condition45 = ratio19 >= -1.0;
        bool2 condition46 = 1.0 >= ratio19;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        float2 value47 = condition44 ? transformed21 : condition47
            ? mul(float4(float3(sum49, sum47.x, sum51), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value48 = condition44 ? (!condition44 ? -1 : 0) : condition47 ? 1 : !condition44 ? -1 : 0;
        float value49;

        if (!(condition44 || condition47))
        {
            float3 transformed23 = mul(float4(float3(sum49, sum47.x, sum51), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio20 = transformed23.xy / transformed23.z;
            float3 transformed24 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed24.xy / transformed24.z), normalize(ratio20)))
            {
                value49 = 1.0;
            }
            else
            {
                float2 factor9 = saturate((abs(ratio20) - 0.8) * 5.263158);

                value49 = 1.0 - max(factor9.y, factor9.x);
            }

            bool2 condition48 = ratio20 >= -1.0;
            bool2 condition49 = 1.0 >= ratio20;
            bool condition50 = condition49.y && condition49.x && condition48.y && condition48.x;

            value47 = condition50 ? mul(float4(float3(sum49, sum47.x, sum51), 1.0), g_afCascade3[2].textureMatrix).xy
                : value47;
            value48 = condition50 ? 2 : value48;
        }
        else
        {
            value49 = 1.0;
        }

        bool condition51 = value48 >= 0;
        float value50;

        if (condition51)
        {
            value50 = value49 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value47, 0.0, 0.0)).x;
        }
        else
        {
            value50 = 0.0;
        }

        float sum52 = (condition21 ? value38 : 0.0) - (condition31 ? value42 : 0.0);
        float sum53 = (condition41 ? value46 : 0.0) - (condition51 ? value50 : 0.0);
        float3 direction9 = normalize(float3(0.0 * sum53 - value34 * sum52, 0.0 * sum52 - sum53 * value34, value34
            * value34 + -0.0));
        float dotProduct13 = dot(direction9.xy, direction9.xy);

        value51 = direction9.xy;
        value52 = (dotProduct13 < 0.1 ? dotProduct13 : 1.0) * direction9.z;
    }
    else
    {
        value51 = 0.0;

        if (!UseWave2)
        {
            value33 = 0.0;
        }

        value52 = 0.0;
    }

    float sum54 = product18 + 0.0;
    float sum74, sum32, value14, value15, dotProduct11, dotProduct12, sum30, sum29;
    float2 sum40, sum41;
    float3 direction7, direction8;

    if (UseWave2)
    {
        float value3 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));

        sum29 = product19 * (0.0 - dotProduct9 * value3) + direction2.z;
        sum30 = product19 * (0.0 - dotProduct8 * value3) + direction2.x;
        sum74 = product19 * (1.0 - direction.z * value3) + direction2.y;

        if (UseFlowmap)
        {
            float2 product21 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value13 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum31 = value13 + float2(0.5, -0.5);
            float2 product22 = -product21 * frac(sum31.x);
            float2 product23 = value13 * -product21;

            sum32 = abs(sum31.y) * 2.0;

            float sum38 = dot(product22.yx, g_textureRotation.zw) + sum33;
            float sum39 = dot(product22.yx, float2(product24, g_textureRotation.z)) + sum34;

            sum40 = tex2D(g_normalSampler21Sampler, float2(sum38, sum39)).yw * 2.0 - 1.0;
            value15 = sqrt(1.0 - dot(sum40.yx, sum40.yx));
            sum41 = tex2D(g_normalSampler22Sampler, float2(sum38, sum39)).yw * 2.0 - 1.0;
            sum33 += dot(product23.yx, g_textureRotation.zw);
            sum34 += dot(product23.yx, float2(product24, g_textureRotation.z));
        }

        float2 sum35 = tex2D(g_normalSampler21Sampler, float2(sum33, sum34)).yw * 2.0 - 1.0;
        float sum36 = 1.0 - dot(sum35.yx, sum35.yx);
        float2 sum37 = tex2D(g_normalSampler22Sampler, float2(sum33, sum34)).yw * 2.0 - 1.0;

        direction8 = normalize(float3(lerp(sum35.yx, sum37.yx, factor2),
            lerp(sqrt(sum36), sqrt(1.0 - dot(sum37.yx, sum37.yx)), factor2)));

        if (!UseFlowmap)
        {
            dotProduct11 = dot(float2(g_textureRotation.z, product24), direction8.xy);
            dotProduct12 = dot(g_textureRotation.wz, direction8.xy);
            value14 = rsqrt(dot(float3(dotProduct11, direction8.z, dotProduct12),
                float3(dotProduct11, direction8.z, dotProduct12)));
        }
    }
    else
    {
        direction7 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value7.z, dot(g_textureRotation.yx, value7.xy))), product13), direction5,
            product14), float3(0.0, 1.0, 0.0), product15), float3(0.0, 1.0, 0.0), product19));
    }

    float ratio4;
    float2 ratio3, sum45;

    if (UseWave2)
    {
        float value16, value17;
        float3 blended;

        if (UseFlowmap)
        {
            blended = lerp(direction8,
                normalize(float3(lerp(sum40.yx, sum41.yx, factor2),
                lerp(value15, sqrt(1.0 - dot(sum41.yx, sum41.yx)), factor2))), sum32);
            dotProduct11 = dot(float2(g_textureRotation.z, product24), blended.xy);
            dotProduct12 = dot(g_textureRotation.wz, blended.xy);
            value17 = rsqrt(dot(float3(dotProduct11, blended.z, dotProduct12),
                float3(dotProduct11, blended.z, dotProduct12)));
            value16 = blended.z;
        }
        else
        {
            value16 = direction8.z;
        }

        float2 value18;

        if (UseFlowmap)
        {
            value18 = normalize(float3(dotProduct11, blended.z, dotProduct12)).xz;
        }
        else
        {
            value18 = normalize(float3(dotProduct11, direction8.z, dotProduct12)).zx;
        }

        float value21;

        if (UseFlowmap)
        {
            value21 = -dotProduct11 * value17;
        }
        else
        {
            value21 = -dotProduct12 * value14;
        }

        float value22;

        if (UseFlowmap)
        {
            value22 = -dotProduct12 * value17;
        }
        else
        {
            value22 = -dotProduct11 * value14;
        }

        float value23;

        if (UseFlowmap)
        {
            value23 = -blended.z * value17;
        }
        else
        {
            value23 = -direction8.z * value14;
        }

        float sum42 = product27 * (value21 + 0.0) + value18.x;
        float sum43 = product27 * (value23 + 1.0) + normalize(float3(dotProduct11, value16, dotProduct12)).y;
        float sum44 = product27 * (value22 + 0.0) + value18.y;
        float value24;

        if (UseFlowmap)
        {
            value24 = sum42;
        }
        else
        {
            value24 = sum44;
        }

        float value25;

        if (UseFlowmap)
        {
            value25 = sum44;
        }
        else
        {
            value25 = sum42;
        }

        float2 value26;

        if (UseFlowmap)
        {
            value26 = normalize(float3(sum42, sum43, sum44)).xz;
        }
        else
        {
            value26 = normalize(float3(sum44, sum43, sum42)).xz;
        }

        ratio4 = normalize(float3(value24, sum43, value25)).y / max(g_scaleParameters2.w, 0.00001);
        ratio3 = value26 / 1.0;

        if (UseAmplitudes)
        {
            sum45 = flowMap1Sample1.y * (ratio3 + -0.0) + 0.0;
        }
    }

    float vectorLength1, value70;

    if (!SimpleReflection)
    {
        vectorLength1 = length(sum28);
        value70 = min(g_projMat[0].x, g_projMat[1].y);
    }

    float2 value53;

    if (FoamEnabled && (UseAmplitudes || UseWave2 && (!SimpleReflection || UseFlowmap)) || !FoamEnabled
        && (SimpleReflection && !UseAmplitudes && !UseFlowmap || !UseWave2))
    {
        value53 = min(sum55, sum56);
    }

    float product33, factor16, sum64, product47;
    float3 value57;

    if (FoamEnabled)
    {
        float2 sum58 = input.texcoord0.xz * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor13 = saturate((abs(mul(float4(input.texcoord0, 1.0), g_worldToPlane).xz) - 0.5) * -19.999996);
        float2 product32 = factor13 * factor13 * (3.0 - factor13 * 2.0);

        product33 = product32.y * product32.x;

        float value58;

        if (!condition6)
        {
            float3 transformed27 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio23 = transformed27.xy / transformed27.z;
            float3 transformed28 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed28.xy / transformed28.z), normalize(ratio23)))
            {
                value58 = 1.0;
            }
            else
            {
                float2 factor14 = saturate((abs(ratio23) - 0.8) * 5.263158);

                value58 = 1.0 - max(factor14.y, factor14.x);
            }

            bool2 condition52 = ratio23 >= -1.0;
            bool2 condition53 = 1.0 >= ratio23;
            bool condition54 = condition53.y && condition53.x && condition52.y && condition52.x;

            value28 = condition54 ? 2 : value28;
            value27 = condition54 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value27;
        }
        else
        {
            value58 = 1.0;
        }

        bool condition55 = value28 >= 0;
        float value59;

        if (condition55)
        {
            value59 = value58 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value27, 0.0, 0.0)).y;
        }
        else
        {
            value59 = 0.0;
        }

        float value60 = condition55 ? value59 : 0.0;
        float factor15 = saturate(vectorLength * (1.0 / (g_foamSoftDepth + 0.3)));
        float product34 = factor15 * factor15 * (3.0 - factor15 * 2.0);
        float factor11, factor12;
        float4 blended1;

        if (UseAmplitudes || UseFlowmap)
        {
            factor11 = saturate((sum1.x + product6.x) / sum.x);
            factor12 = saturate((product6.y - sum1.y * 1.0) / sum.y);

            if (UseFlowmap)
            {
                float2 product31 = (tex2D(g_flowMapDirectionsSampler, float2(factor11, factor12)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;
                float value55 = frac(g_foamScrollAndFlowParameters.z * g_time.x);
                float2 sum59 = value55 + float2(0.5, -0.5);
                float value56 = frac(sum59.x);
                float sum60 = abs(sum59.y) * 2.0;

                blended1 = lerp(tex2D(g_coastFoamSampler, sum58 - product31.yx * value55),
                    tex2D(g_coastFoamSampler, sum58 - product31.yx * value56), sum60);
            }
        }

        float flowMap1W;

        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor11, factor12)).w;
        }

        float coastFoamMapW;
        float4 coastFoamMapSample;

        if (!UseFlowmap)
        {
            coastFoamMapSample = tex2D(g_coastFoamSampler, sum58);
        }
        else
        {
            coastFoamMapW = blended1.w;
        }

        if (!UseFlowmap)
        {
            coastFoamMapW = coastFoamMapSample.w;
        }
        else
        {
            value57 = blended1.xyz * blended1.xyz;
        }

        if (!UseFlowmap)
        {
            value57 = coastFoamMapSample.xyz * coastFoamMapSample.xyz;
        }

        float sum61 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum61 -= 1.0;
        }

        factor16 = saturate(product33 * saturate(sum61 * g_foamContrastScale.x) * product34 + value60
            * (sum57 * product34));
        sum64 = factor16 * sum63 + product38.w;

        float sum71 = 1.0 - sum64;

        product47 = sum71 * sum71;
    }

    float value61;

    if (FoamEnabled && (UseAmplitudes || UseWave2 && (!SimpleReflection || UseFlowmap)) || !FoamEnabled
        && (SimpleReflection && !UseAmplitudes && !UseFlowmap || !UseWave2))
    {
        value61 = value53.y;
    }
    else
    {
        value61 = min(sum56.y, sum55.y);
    }

    if (FoamEnabled && (UseAmplitudes || UseWave2 && (!SimpleReflection || UseFlowmap)) || !FoamEnabled
        && (SimpleReflection && !UseAmplitudes && !UseFlowmap || !UseWave2))
    {
        product35 = value53.x * g_DRRParams.x;
    }

    float4 underWaterSample = g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float2(product35, value61 * g_DRRParams.y), 0.0);
    float3 value62;

    if (FoamEnabled)
    {
        value62 = factor16 * (g_foamColored ? product33 * value57 : 1.0) * sum63 + product38.xyz;
    }
    else
    {
        value62 = product38.xyz;
        sum64 = product37.w * sum57;
    }

    float value63;

    if (FoamEnabled)
    {
        value63 = sum64;
    }
    else
    {
        value63 = product38.w;
    }

    float3 ratio24 = value62 / (sum64 + 1e-06);
    float3 product42 = (underWaterSample.y * 0.75 + 0.25) * (saturate(-g_sunLight.m_dir.y) * product40);
    float product43 = underWaterSample.y * g_sunshineIntensity;
    float blended2 = lerp(min(max(saturate(sum54) * g_roughnessScale, 0.001), 0.95), 0.95, saturate(value63 * 50.0));
    float value75;

    if (UseWave2)
    {
        value75 = normalize(float3(sum30, sum74, sum29)).y;
    }
    else
    {
        value75 = direction7.y;
    }

    float2 value74;

    if (UseWave2)
    {
        value74 = normalize(float3(sum30, sum74, sum29)).xz;
    }
    else
    {
        value74 = direction7.zx;
    }

    float ratio28 = value75 / max(g_scaleParameters.w, 0.00001);
    float2 ratio27 = value74 / 1.0;
    float product39;

    if (!FoamEnabled)
    {
        product39 = sum63 * sum63;
    }

    float2 ratio25;

    if (RefractionHighQuality)
    {
        ratio25 = vectorLength * g_DRRParams.xy * float2(6.0, 18.0) / length(ratio22 - g_cameraPos.xyz);
    }

    float value71;

    if (FoamEnabled)
    {
        value71 = product47 * product47;
    }
    else
    {
        value71 = product39 * product39;
    }

    float4 outlandTintMapSample;

    if (UseOutlandTintMap)
    {
        outlandTintMapSample = tex2D(g_outlandTintMapSampler, (input.texcoord0.xz + abs(g_outlandCorners.xy))
            / (g_outlandCorners.zw - g_outlandCorners.xy));
    }

    float3 value77, product53;

    if (UseAmplitudes)
    {
        float sum76 = flowMap1Sample.x * (ratio28 - 1.0) + 1.0;
        float2 sum75 = flowMap1Sample.x * (ratio27 + -0.0) + 0.0;
        float3 value76;

        if (!UseWave2)
        {
            value76 = normalize(float3(sum75.y, sum76, sum75.x));
        }
        else
        {
            value76 = normalize(float3(sum75.x, sum76, sum75.y));
        }

        product53 = flowMap1Sample.x * value76;

        if (UseWave2)
        {
            value77 = product53 + normalize(float3(sum45.x, flowMap1Sample1.y * (ratio4 - 1.0) + 1.0, sum45.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value77 = normalize(float3(ratio27.x, ratio28, ratio27.y)) + normalize(float3(ratio3.x, ratio4, ratio3.y));
    }

    float2 sum78, sum77;
    float3 direction11;

    if (UseWave2)
    {
        direction11 = normalize(value77 + float3(0.0, 0.00001, 0.0));
        sum78 = direction11.xz + value51;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product53 = normalize(float3(ratio27.y, ratio28, ratio27.x));
        }

        sum77 = product53.xz + value51 * value33 + 0.0;
    }

    float3 value78;

    if (UseWave2)
    {
        value78 = normalize(float3(sum78.x, direction11.y + value52, sum78.y));
    }
    else
    {
        value78 = normalize(float3(sum77.x, product53.y + value52 * value33 + 0.00001, sum77.y));
    }

    float2 sum79 = ratio22.xz - value78.xz * g_DRRParams.xy * 0.25 * value64;
    float3 transformed29 = mul(float4(float3(sum79.x, -0.0 * value64 + ratio22.y, sum79.y), 1.0),
        g_jitteredViewProjMat).xyw;
    float2 value79 = min(value65,
        max(saturate(transformed29.xy / transformed29.z * float2(0.5, -0.5) + 0.5) * g_DRRParams.xy, 0.0));
    float4 transformed30 = mul(float4(float3(value79 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(value79, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio29 = transformed30.xyz / transformed30.w;

    if (input.texcoord0.y < ratio29.y)
    {
        value79 = product;
        ratio29 = ratio22;
    }

    float dotProduct19 = dot(-g_sunLight.m_dir, value78);
    float3 product57 = saturate((product41 + dotProduct19) / (product41 + 1.0)) * product40 * underWaterSample.y;
    float sum84 = max(dot(g_sh9[0].wyz, value78) + g_sh9[0].x, 0.0001) * value78.y + product57.x;
    float sum85 = max(dot(g_sh9[1].wyz, value78) + g_sh9[1].x, 0.0001) * value78.y + product57.y;
    float sum86 = max(dot(g_sh9[2].wyz, value78) + g_sh9[2].x, 0.0001) * value78.y + product57.z;
    float factor20 = saturate(dotProduct19);
    float dotProduct20 = dot(value78, direction6);
    float factor21 = saturate(dot(value78, direction10));
    float sum89 = (factor21 * product45 - factor21) * factor21 + 1.0;
    float ratio32 = product45 / (sum89 * sum89 * 3.1415925);
    float sum90 = (abs(dotProduct20) * sum68 + product46) * (factor20 * sum68 + product46) + 1.1755e-38;
    float3 value85 = min(max(product44 * (factor20 * (0.25 / sum90 * ratio32 * sum69)), 0.0), 200000.0);
    float sum91 = 1.0 - abs(dotProduct20);
    float product59 = sum91 * sum91;
    float product60 = (1.0 - blended2) * (sum91 * (product59 * product59) * (saturate(sum70) - 0.0204) + 0.0204);
    float3 product61 = product43 * value85 * g_foamLightingType * product60;

    if (!RefractionHighQuality)
    {
        if (input.texcoord0.y < ratio29.y)
        {
            value79 = product;
        }
        else
        {
            ratio22 = ratio29;
        }

        ratio29 = ratio22;
    }

    float4 refractionMapSample = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value79, 0.0);
    float value81 = max(refractionMapSample.w, 0.00001);
    float ratio30 = refractionMapSample.x / value81;
    float4 factor19 = saturate((ratio29.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value83 = max(factor19.yw, factor19.xz);
    float sum83 = ratio29.y - g_fogParams.m_centerPosition.y;
    float2 sum82 = ratio29.xz - g_fogParams.m_centerPosition.xz;
    float dotProduct18 = dot(float3(sum82.x, sum83, sum82.y), float3(sum82.x, sum83, sum82.y));
    float product54 = (0.001 < abs(sum83) ? sum83 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio31 = (1.0 - exp2(-product54)) * g_fogParamsView.x / product54;
    float product55 = dotProduct18 * rsqrt(dotProduct18);
    float3 product56 = pow(saturate(dot(normalize(float3(sum82.x, sum83, sum82.y)), -g_sunLight.m_dir)), value66)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float value84 = max(product55 - g_fogParams.m_scatterStartEnabled.x, 0.0);
    float sum88 = ratio29.y - input.texcoord0.y;
    float2 sum87 = ratio29.xz - input.texcoord0.xz;
    float4 underWaterParticlesSample = g_underWaterParticles.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        value79, 0.0);
    float product58 = (normalize(float3(sum87.x, sum88, sum87.y)).y - 1.0) * g_fogColorAndInvDepth.w;
    float value88 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio29.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value83.y, value83.x) : 0.0;
    float blended4 = lerp(1.0
        - min(exp2(-(max(product55 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio31)), 1.0), 1.0,
        value88);
    float sum92 = 1.0 - blended4 * g_fogParams.m_scatterStartEnabled.y;
    bool condition58 = sum92 >= 0.01;
    float3 product62 = -(g_fogParams.m_colorEdgeFog.xyz * blended4
        + lerp(1.0 - min(exp2(-(value84 * ratio31)), 1.0), 1.0, value88) * product56)
        * g_fogParams.m_scatterStartEnabled.y;
    float sum94 = input.texcoord0.y - ratio29.y;
    float3 power = pow(tex2Dlod(g_rampSampler,
        float4(float2(saturate((length(float3(sum87.x, sum88, sum87.y)) + sum94) / g_rampDepth), 0.5), 0.0, 0.0)).xyz,
        2.2);
    float2 sum93 = input.texcoord0.xz - ratio29.xz;
    float vectorLength3 = length(float3(sum93.x, sum94, sum93.y));
    float value89 = min(vectorLength3, 1.0);
    float sum95 = value89 * value89 * (3.0 - value89 * 2.0)
        * (g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value79, 0.0).x * 12.566371 - 1.0) + 1.0;
    float value90 = min(exp2(-(vectorLength3 + sum94) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float product63 = vectorLength3 * product58 * 1.442695;
    float3 product64 = (exp2(product63) - 1.0) / product58 * sum66 * product42 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float sum96 = lerp(sum95 * (condition58 ? (product62.x + ratio30) / sum92 : ratio30) * power.x, sum84
        * underWaterParticlesSample.x, underWaterParticlesSample.w) * value90 + product64.x;
    float value82;
    float4 refractionMapSample1, refractionMapSample2;

    if (RefractionHighQuality)
    {
        float2 sum80 = value79 - input.sv_position0.xy * g_screen.zw;
        float dotProduct17 = dot(sum80, sum80);
        float4 value80 = min(value65.xyxy,
            max(ratio25.xxyy * (dotProduct17 == 0.0 ? 0.0 : normalize(sum80).xyxy) * g_screen.zwzw + value79.xyxy,
            0.0));
        float4 sum81 = value80 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float2 transformed31 = mul(float4(float3(sum81.zw, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(value80.zw, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat).yw;
        float2 transformed32 = mul(float4(float3(sum81.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(value80.xy, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat).yw;

        refractionMapSample1 = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            input.texcoord0.y < transformed32.x / transformed32.y ? value79 : value80.xy, 0.0);
        refractionMapSample2 = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            input.texcoord0.y < transformed31.x / transformed31.y ? value79 : value80.zw, 0.0);
        value81 = max(refractionMapSample1.w, 0.00001);
        value82 = max(refractionMapSample2.w, 0.00001);
    }
    else
    {
        value82 = value81;
    }

    float refractionMapY;

    if (RefractionHighQuality)
    {
        refractionMapY = refractionMapSample1.y;
    }
    else
    {
        refractionMapY = refractionMapSample.y;
    }

    float ratio34 = refractionMapY / value81;
    float refractionMapZ;

    if (RefractionHighQuality)
    {
        refractionMapZ = refractionMapSample2.z;
    }
    else
    {
        refractionMapZ = refractionMapSample.z;
    }

    float ratio35 = refractionMapZ / value82;
    float sum97 = lerp(sum95 * (condition58 ? (product62.y + ratio34) / sum92 : ratio34) * power.y, sum85
        * underWaterParticlesSample.y, underWaterParticlesSample.w) * value90 + product64.y;
    float sum98 = lerp(sum95 * (condition58 ? (product62.z + ratio35) / sum92 : ratio35) * power.z, sum86
        * underWaterParticlesSample.z, underWaterParticlesSample.w) * value90 + product64.z;
    float2 value86;
    float3 reflectionMapXyz;

    if (!SimpleReflection)
    {
        float2 ratio33 = sqrt(max(value70, 1.0)) * (value78.x * g_viewMat[0].xz + value78.z * g_viewMat[2].xz) * 10.0
            / vectorLength1;

        value86 = min(value65, max(input.sv_position0.xy * g_screen.zw + ratio33, 0.0));

        float4 transformed33 = mul(float4(float3(value86 - g_TAAParams.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value86) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
            g_worldReconstructionMat);

        if (length(g_cameraPos.xyz - transformed33.xyz / transformed33.w) < vectorLength1)
        {
            float2 value87 = min(value65, max(product - ratio33 * 0.5, 0.0));
            float4 transformed34 = mul(float4(float3(value87 - g_TAAParams.xy, 1.0
                / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value87) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
                g_worldReconstructionMat);

            value86 = length(g_cameraPos.xyz - transformed34.xyz / transformed34.w) < vectorLength1 ? product : value87;
        }
    }
    else
    {
        float dotProduct21 = dot(-direction6, value78);
        float4 reflectionTextureSample = g_reflectionTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, value78
            * -(dotProduct21 * 2.0) - direction6);

        reflectionMapXyz = g_simpleReflectionIntensity
            * (0.0 >= g_PMREMSettings.z ? exp2(reflectionTextureSample.w * 9.0)
            * (reflectionTextureSample.xyz * reflectionTextureSample.xyz) * 0.125 : reflectionTextureSample.xyz);
    }

    if (!SimpleReflection)
    {
        reflectionMapXyz = g_reflectionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value86, blended2
            * 2.0).xyz;
    }

    float3 sum99 = product43 * value85 + lerp(float3(sum96, sum97, sum98), reflectionMapXyz, product60 * value71);
    float value91 = min(max(lerp(sum96, lerp(sum99.x, ratio24.x * (product61.x + sum84), value63), product30) * sum73
        + product52.x, 0.0), 100.0);
    float value92 = min(max(lerp(sum97, lerp(sum99.y, ratio24.y * (product61.y + sum85), value63), product30) * sum73
        + product52.y, 0.0), 100.0);
    float value93 = min(max(lerp(sum98, lerp(sum99.z, ratio24.z * (product61.z + sum86), value63), product30) * sum73
        + product52.z, 0.0), 100.0);

    if (UseOutlandTintMap)
    {
        output.sv_target0 = float4(lerp(float3(value91, value92, value93), outlandTintMapSample.xyz,
            outlandTintMapSample.w), 0.0);
    }
    else
    {
        output.sv_target0 = float4(value91, value92, value93, min(0.0, 100.0));
    }

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool FoamEnabled, uniform bool UseAmplitudes, uniform bool UseFlowmap,
    uniform bool UseOutlandTintMap, uniform bool UseWave2)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float4 lavaGlobalTextureSample = tex2D(g_lavaGlobalTextureSampler, input.texcoord0.xz * g_lavaWorldToUV.xy
        + g_lavaWorldToUV.zw);
    float2 ratio1 = input.texcoord0.xz / g_lavaTileParams.x;
    float2 ratio2 = 1.0 / g_scaleParameters.xz;
    float product4 = ratio2.y * ratio2.x;
    float product12 = g_textureRotation.y * -1.0;
    float value5 = max(log2(0.31622776 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
    float2 product14 = g_scrollParameters.xy * g_time.x;
    float dotProduct8 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct9 = dot(input.texcoord0.xz, float2(product12, g_textureRotation.x));
    float sum7 = dotProduct8 * product4 + product14.x;
    float sum8 = dotProduct9 * product4 + product14.y;
    float3 transformed1 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed1.xy / transformed1.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed2 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed3 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed3.xy / transformed3.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition4.y && condition4.x && condition3.y && condition3.x;
    bool condition6 = condition2 || condition5;
    float2 value14 = condition2 ? transformed2 : condition5
        ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed2;
    int value15 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value16;
    float2 value17;
    int value18;

    if (!condition6)
    {
        float3 transformed4 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed4.xy / transformed4.z;
        float3 transformed5 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed5.xy / transformed5.z), normalize(ratio7)))
        {
            value16 = 1.0;
        }
        else
        {
            float2 factor4 = saturate((abs(ratio7) - 0.8) * 5.263158);

            value16 = 1.0 - max(factor4.y, factor4.x);
        }

        bool2 condition7 = ratio7 >= -1.0;
        bool2 condition8 = 1.0 >= ratio7;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;

        value17 = condition9 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value14;
        value18 = condition9 ? 2 : value15;
    }
    else
    {
        value16 = 1.0;
        value17 = value14;
        value18 = value15;
    }

    bool condition10 = value18 >= 0;
    float value19;

    if (condition10)
    {
        value19 = value16 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value17, 0.0, 0.0)).x;
    }
    else
    {
        value19 = 0.0;
    }

    float3 transformed8 = mul(float4(input.texcoord0, 1.0), g_jitteredViewProjMat).xyw;
    float2 ratio9 = transformed8.xy / transformed8.z;
    float2 sum27 = ratio9 * float2(0.5, -0.3846154) + 0.5;
    float2 sum28 = 1.0 - g_DRRParams.zw;
    float2 value26;

    if (FoamEnabled)
    {
        value26 = min(sum28, sum27);
    }
    else
    {
        value26 = min(sum27, sum28);
    }

    float2 product25 = saturate(-ratio9.y * -3.3333335 + 4.3333335)
        * tex2Dlod(g_foamParticlesSampler, float4(value26 * g_DRRParams.xy, 0.0, 0.0)).xw;
    float2 product26 = product25 * product25;
    float vectorLength = length(ratio - input.texcoord0);
    float sum32 = saturate(vectorLength / g_lavaDepthInfluence) * 0.5 + 0.5;
    float4 factor9 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value29 = max(factor9.yw, factor9.xz);
    float value30 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value29.y, value29.x) : 0.0;
    float3 sum33 = input.texcoord0 - g_fogParams.m_centerPosition.xyz;
    float dotProduct10 = dot(sum33, sum33);
    float product27 = (0.001 < abs(sum33.y) ? sum33.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio10 = (1.0 - exp2(-product27)) * g_fogParamsView.x / product27;
    float product28 = dotProduct10 * rsqrt(dotProduct10);
    float3 product29 = pow(saturate(dot(normalize(sum33), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product30 = max(product28 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio10;
    float blended7 = lerp(1.0
        - min(exp2(-(ratio10 * max(product28 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value30);
    float3 product31 = (g_fogParams.m_colorEdgeFog.xyz * blended7
        + lerp(1.0 - min(exp2(-product30), 1.0), 1.0, value30) * product29) * g_fogParams.m_scatterStartEnabled.y;
    float sum34 = 1.0 - blended7 * g_fogParams.m_scatterStartEnabled.y;
    float factor10 = saturate(1.0 / g_softDepth * vectorLength);
    float factor, value, value1, sum4, sum6, dotProduct4, dotProduct5, dotProduct6, dotProduct7, value11, factor1;
    float2 sum, sum1, product1, sum2, product2, factor2, sum17;

    if (UseAmplitudes || UseFlowmap)
    {
        sum = g_spaceBounds.zw - g_spaceBounds.xy;
        sum1 = input.texcoord0.xz - (g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        product1 = sum * 0.5;
        factor2 = saturate((g_flowMapParameters.xy * sum1 + product1) / sum);

        if (FoamEnabled || UseFlowmap)
        {
            factor = saturate((sum1.x + product1.x) / sum.x);
            factor1 = saturate((product1.y - sum1.y * 1.0) / sum.y);

            if (UseFlowmap)
            {
                sum2 = tex2D(g_flowMapDirectionsSampler, float2(factor, factor1)).yw * 2.0 - 1.0;
                product2 = sum2 * g_lavaFlowmapParams.y;
                value = frac(g_lavaFlowmapParams.x * g_time.x);

                float2 sum3 = value + float2(0.5, -0.5);

                value1 = frac(sum3.x);
                sum4 = abs(sum3.y) * 2.0;

                float2 product9 = (tex2D(g_flowMapDirectionsSampler, factor2).yw * 2.0 - 1.0) * g_flowMapParameters.w;
                float value3 = frac(g_flowMapParameters.z * g_time.x);
                float2 sum5 = value3 + float2(0.5, -0.5);
                float2 product10 = frac(sum5.x) * -product9;
                float2 product11 = value3 * -product9;

                sum6 = abs(sum5.y) * 2.0;
                dotProduct4 = dot(product10.yx, g_textureRotation.xy);
                dotProduct5 = dot(product10.yx, float2(product12, g_textureRotation.x));
                dotProduct6 = dot(product11.yx, g_textureRotation.xy);
                dotProduct7 = dot(product11.yx, float2(product12, g_textureRotation.x));

                if (UseWave2)
                {
                    value11 = frac(g_flowMapParameters2.z * g_time.x);
                    sum17 = value11 + float2(0.5, -0.5);
                }
            }
        }
    }

    float value12, blended5;
    float2 ratio4;

    if (UseWave2)
    {
        float product13 = g_textureRotation.w * -1.0;
        float2 product15 = g_scrollParameters.zw * g_time.x;

        ratio4 = 1.0 / g_scaleParameters2.xz;

        float product17 = ratio4.y * ratio4.x;
        float value13 = max(log2(0.31622776 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
        float sum18 = dot(input.texcoord0.xz, g_textureRotation.zw) * product17 + product15.x;
        float sum19 = dot(input.texcoord0.xz, float2(product13, g_textureRotation.z)) * product17 + product15.y;
        float sum20, sum21;
        float2 product19;
        float4 waveHeightMapTexture21Sample;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 factor3 = saturate((g_flowMapParameters2.xy * sum1 + product1) / sum);

            if (UseFlowmap)
            {
                float2 product18 = (tex2D(g_flowMapDirectionsSampler, factor3).yw * 2.0 - 1.0) * g_flowMapParameters2.w;

                product19 = -product18 * frac(sum17.x);

                float2 product20 = -product18 * value11;

                sum20 = dot(product20.yx, g_textureRotation.zw) + sum18;
                sum21 = dot(product20.yx, float2(product13, g_textureRotation.z)) + sum19;
                waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                    float4(float2(sum20, sum21), 0.0, value13));
            }

            if (UseAmplitudes)
            {
                value12 = tex2D(g_flowMapAmplitudesSampler, factor3).y * g_scaleParameters2.w;
            }
        }

        if (!UseAmplitudes)
        {
            value12 = g_scaleParameters2.w;
        }

        if (UseFlowmap)
        {
            sum18 += dot(product19.yx, g_textureRotation.zw);
            sum19 += dot(product19.yx, float2(product13, g_textureRotation.z));
        }

        blended5 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum18, sum19), 0.0, value13)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum18, sum19), 0.0, value13)).w
            * 2.0 - 1.0, g_animationInterpolator2);

        if (UseFlowmap)
        {
            blended5 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum20, sum21), 0.0, value13)).w * 2.0
                - 1.0, g_animationInterpolator2), blended5, abs(sum17.y) * 2.0);
        }
    }

    float lavaTemperatureTileX;

    if (UseFlowmap)
    {
        lavaTemperatureTileX = lerp(tex2D(g_lavaTemperatureTileSampler, ratio1 - product2.yx * value).x,
            tex2D(g_lavaTemperatureTileSampler, ratio1 - product2.yx * value1).x, sum4);
    }
    else
    {
        lavaTemperatureTileX = tex2D(g_lavaTemperatureTileSampler, ratio1).x;
    }

    float product3 = ((lavaGlobalTextureSample.z - 0.5) * g_lavaGlobalTextureColorCorrection.x
        + g_lavaGlobalTextureColorCorrection.y + 0.5)
        * ((lavaTemperatureTileX - 0.5) * g_lavaTileParams.y + g_lavaTileParams.z + 0.5);
    float value4;

    if (UseAmplitudes)
    {
        value4 = tex2D(g_flowMapAmplitudesSampler, factor2).x * g_scaleParameters.w;
    }
    else
    {
        value4 = g_scaleParameters.w;
    }

    float ratio3 = value4 * g_scaleParameters.y / ratio2.y;
    float value2, dotProduct2, dotProduct3, sum15, sum16, product16;
    float2 sum9, sum11, sum14, sum10, sum12, sum13;
    float4 waveHeightMapTexture1Sample, waveHeightMapTexture1Sample1;

    if (!UseWave2)
    {
        float2 product5 = product4 * float2(0.5, 0.4);
        float2 product6 = product4 * input.texcoord0.xz;
        float4 product7 = product6.xyxy * float4(256.0, 256.0, 128.0, 128.0);
        float4 gradientX = ddx(product7);
        float4 gradientY = ddy(product7);
        float dotProduct = dot(gradientX.zw, gradientX.zw);
        float dotProduct1 = dot(gradientY.zw, gradientY.zw);

        if (UseFlowmap && (!FoamEnabled || UseAmplitudes))
        {
            value2 = max(dotProduct1, dotProduct);
        }
        else
        {
            value2 = max(dotProduct, dotProduct1);
        }

        float2 product8 = product6 * 102.4;
        float2 gradientX1 = ddx(product8);
        float2 gradientY1 = ddy(product8);

        dotProduct2 = dot(gradientX1, gradientX1);
        dotProduct3 = dot(gradientY1, gradientY1);
        sum9 = dotProduct8 * product5 + product14.x;
        sum10 = dotProduct9 * product5 + product14.y;
        product16 = log2(min(max(max(dot(gradientY.xy, gradientY.xy), dot(gradientX.xy, gradientX.xy)), 1.0), 65536.0))
            * 0.055555556;

        if (UseFlowmap)
        {
            sum11 = dotProduct6 * float2(0.5, 0.4) + sum9;
            sum12 = dotProduct7 * float2(0.5, 0.4) + sum10;
            sum13 = dotProduct4 * float2(0.5, 0.4) + sum9;
            sum14 = dotProduct5 * float2(0.5, 0.4) + sum10;
            waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum13.x, sum14.x), 0.0, value5));
            sum15 = tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum11.y, sum12.y), 0.0, value5)).w * 2.0
                - 1.0;
            sum16 = tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum11.y, sum12.y), 0.0, value5)).w * 2.0
                - 1.0;
            waveHeightMapTexture1Sample1 = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum13.y, sum14.y), 0.0, value5));
        }
    }

    float value6;

    if (UseFlowmap)
    {
        value6 = dotProduct6 + sum7;
    }
    else if (!UseWave2)
    {
        value6 = sum9.x;
    }

    float value7;

    if (UseFlowmap)
    {
        value7 = dotProduct7 + sum8;
    }
    else if (!UseWave2)
    {
        value7 = sum10.x;
    }

    float value8;

    if (UseFlowmap)
    {
        value8 = dotProduct4 + sum7;
    }
    else if (!UseWave2)
    {
        value8 = sum9.y;
    }

    float value9;

    if (UseFlowmap)
    {
        value9 = dotProduct5 + sum8;
    }
    else if (!UseWave2)
    {
        value9 = sum10.y;
    }

    float blended2, blended3, blended, value21, value22, sum25;
    float2 product21;

    if (UseFlowmap || !UseWave2)
    {
        blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(value8, value9), 0.0, value5)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value8, value9), 0.0, value5)).w
            * 2.0 - 1.0, g_animationInterpolator);
        blended2 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(value6, value7), 0.0, value5)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value6, value7), 0.0, value5)).w
            * 2.0 - 1.0, g_animationInterpolator);

        if (UseFlowmap)
        {
            blended3 = lerp(blended2, blended, sum6);

            if (FoamEnabled)
            {
                product21 = sum2 * g_foamScrollAndFlowParameters.w;
                value21 = frac(g_foamScrollAndFlowParameters.z * g_time.x);

                float2 sum24 = value21 + float2(0.5, -0.5);

                value22 = frac(sum24.x);
                sum25 = abs(sum24.y) * 2.0;
            }
        }
    }

    bool condition14;
    float flowMap1W, product23, value25, product24, sum29;
    float2 sum23;
    float4 coastFoamMapSample;

    if (FoamEnabled)
    {
        sum23 = input.texcoord0.xz * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;

        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor, factor1)).w;
        }

        float2 factor5 = saturate((abs(mul(float4(input.texcoord0, 1.0), g_worldToPlane).xz) - 0.5) * -19.999996);
        float2 product22 = factor5 * factor5 * (3.0 - factor5 * 2.0);

        product23 = product22.y * product22.x;

        float value24;

        if (!condition6)
        {
            float3 transformed6 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio8 = transformed6.xy / transformed6.z;
            float3 transformed7 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed7.xy / transformed7.z), normalize(ratio8)))
            {
                value24 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio8) - 0.8) * 5.263158);

                value24 = 1.0 - max(factor6.y, factor6.x);
            }

            bool2 condition11 = ratio8 >= -1.0;
            bool2 condition12 = 1.0 >= ratio8;
            bool condition13 = condition12.y && condition12.x && condition11.y && condition11.x;

            value15 = condition13 ? 2 : value15;
            value14 = condition13 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value14;
        }
        else
        {
            value24 = 1.0;
        }

        condition14 = value15 >= 0;

        if (condition14)
        {
            value25 = value24 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value14, 0.0, 0.0)).y;
        }
        else
        {
            value25 = 0.0;
        }

        float factor7 = saturate(1.0 / (g_foamSoftDepth + 0.3) * length(input.texcoord0 - ratio));

        product24 = factor7 * factor7 * (3.0 - factor7 * 2.0);
        sum29 = 1.0 - product25.y * product25.y;

        if (!UseFlowmap)
        {
            coastFoamMapSample = tex2D(g_coastFoamSampler, sum23);
        }
    }

    if (UseFlowmap && !UseWave2)
    {
        sum7 = sum11.x;
        sum8 = sum12.x;
    }

    float blended4;

    if (!UseFlowmap || !UseWave2)
    {
        float blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum7, sum8), 0.0, value5)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum7, sum8), 0.0, value5)).w * 2.0
            - 1.0, g_animationInterpolator);

        if (!UseWave2)
        {
            float value10;

            if (UseFlowmap)
            {
                blended = lerp(lerp(sum15, sum16, g_animationInterpolator),
                    lerp(waveHeightMapTexture1Sample1.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum13.y, sum14.y), 0.0, value5)).w * 2.0
                    - 1.0, g_animationInterpolator), sum6);
                value10 = lerp(blended3,
                    lerp(blended1, lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum13.x, sum14.x), 0.0, value5)).w * 2.0
                    - 1.0, g_animationInterpolator), sum6), product16);
            }
            else
            {
                value10 = lerp(blended1, blended2, product16);
            }

            blended4 = lerp(value10, blended, (log2(min(max(value2, 1.0), 65536.0)) * 0.5 + 1.0) * 0.11111111);
        }
        else
        {
            blended3 = blended1;
        }
    }

    float value20;

    if (UseWave2)
    {
        value20 = ratio3 * blended3 + blended5 * (value12 * g_scaleParameters2.y / ratio4.y);
    }
    else
    {
        value20 = ratio3 * (blended4 - (log2(min(max(max(dotProduct3, dotProduct2), 1.0), 65536.0)) * 0.5 + 2.0)
            * 0.11111111 * blended4);
    }

    float sum22 = (value20 + (condition10 ? value19 : 0.0)) * g_lavaHeighInfluence + 1.0;
    float value27, sum30;

    if (FoamEnabled)
    {
        float coastFoamMapW;
        float2 blended6;

        if (UseFlowmap)
        {
            blended6 = lerp(tex2D(g_coastFoamSampler, sum23 - product21.yx * value21).xw,
                tex2D(g_coastFoamSampler, sum23 - product21.yx * value22).xw, sum25);
            coastFoamMapW = blended6.y;
        }
        else
        {
            coastFoamMapW = coastFoamMapSample.w;
        }

        float sum26 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum26 -= 1.0;
        }

        float value23;

        if (UseFlowmap)
        {
            value23 = blended6.x * blended6.x;
        }
        else
        {
            value23 = coastFoamMapSample.x * coastFoamMapSample.x;
        }

        float factor8 = saturate(product23 * saturate(sum26 * g_foamContrastScale.x) * product24 + product24
            * (condition14 ? value25 : 0.0));

        sum30 = factor8 * sum29 + product26.y;
        value27 = factor8 * (g_foamColored ? product23 * value23 : 1.0) * sum29 + product26.x;
    }
    else
    {
        value27 = product26.x;
        sum30 = product25.y * product25.y;
    }

    float value28;

    if (FoamEnabled)
    {
        value28 = sum30;
    }
    else
    {
        value28 = product26.y;
    }

    float sum31 = value27 / (sum30 + 1e-06) - 0.5;
    float4 lavaColorRampSample = tex2D(g_lavaColorRampSampler,
        float2(sum32 * (product3 * sum22 * (value28 * (sum31 * 2.0) + 1.0)), 0.5));

    output.sv_target0 = float4(lavaColorRampSample.w * lavaColorRampSample.w * lavaColorRampSample.xyz
        * g_lavaHDRBrightness * sum34 + product31, factor10 * factor10 * (3.0 - factor10 * 2.0));

    return output;
}

technique BASE
{
    pass pass0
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
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 9;
            StencilMask = 0;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_foamEnabled, g_refractionHighQuality, g_simpleReflection, g_useAmplitudes, g_useFlowmap, g_useOutlandTintMap, g_useWave2);
    }
}

technique LAVA
{
    pass pass0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 9;
            StencilMask = 0;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_foamEnabled, g_useAmplitudes, g_useFlowmap, g_useOutlandTintMap, g_useWave2);
    }
}

