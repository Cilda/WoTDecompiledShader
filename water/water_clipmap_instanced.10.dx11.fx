// Decompiled by fxopack.

struct fxo_tess_input_144 { float4 field0 : TEXCOORD0; float4 field1 : TEXCOORD1; float4 field2 : SV_Position0; };
struct fxo_tess_output_144 { float4 field0 : TEXCOORD0; float4 field1 : TEXCOORD1; };
struct fxo_tess_patch_144 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_145 { float4 field0 : TEXCOORD0; float4 field1 : TEXCOORD1; };
struct fxo_tess_output_145 { float4 field0 : TEXCOORD0; float4 field1 : TEXCOORD1; float4 field2 : SV_Position0; };
struct fxo_tess_patch_145 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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

sampler g_waterDepthSampler = sampler_state
{
    Texture = g_waterDepth;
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

// fxo_hull_patch_begin
fxo_tess_patch_144 fxo_hull_patch_144(InputPatch<fxo_tess_input_144, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    fxo_tess_patch_144 patchResult;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyzw = vertices[0].field1;
    v1[1].xyzw = vertices[1].field1;
    v1[2].xyzw = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;

    precise float4 fxo_precise_72 = (v1[2].zzzz + v1[1].zzzz);
    uint4 fxo_ssa_72_0 = asuint((fxo_precise_72));
    precise float4 fxo_precise_81 = (v1[2].zzzz + v1[0].zzzz);
    uint4 fxo_ssa_81_0 = asuint((fxo_precise_81));
    precise float4 fxo_precise_90 = saturate((asfloat(uint4(asuint(fxo_ssa_72_0).x, asuint(fxo_ssa_81_0).w, asuint(fxo_ssa_72_0).x, asuint(fxo_ssa_72_0).x)) * float4(asfloat(1056964608u), asfloat(1056964608u), asfloat(0u), asfloat(0u))));
    uint4 fxo_ssa_90_0 = asuint((fxo_precise_90));
    precise float4 fxo_precise_100 = (v1[1].zzzz + v1[0].zzzz);
    uint4 fxo_ssa_100_0 = asuint((fxo_precise_100));
    uint fxo_expr_0 = asuint(fxo_ssa_100_0).w;
    precise float4 fxo_precise_109 = saturate((asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) * (asfloat(1056964608u)).xxxx));
    uint4 fxo_ssa_109_0 = asuint((fxo_precise_109));
    precise float4 fxo_precise_116 = (asfloat(uint4(asuint(fxo_ssa_90_0).x, asuint(fxo_ssa_90_0).y, asuint(fxo_ssa_109_0).z, asuint(fxo_ssa_90_0).x)) * float4(asfloat(1084227584u), asfloat(1084227584u), asfloat(1084227584u), asfloat(0u)));
    uint4 fxo_ssa_116_0 = asuint((fxo_precise_116));
    uint4 fxo_ssa_126_0 = asuint((max(asfloat(uint4(asuint(fxo_ssa_116_0).x, asuint(fxo_ssa_116_0).y, asuint(fxo_ssa_116_0).z, asuint(fxo_ssa_116_0).x)), float4(asfloat(1065353216u), asfloat(1065353216u), asfloat(1065353216u), asfloat(0u)))));
    r0.xyz = fxo_ssa_126_0.xyz;
    r0.w = asuint(fxo_ssa_100_0).w;
    o0.x = (asfloat(r0.xxxx)).x;
    o1.x = (asfloat(r0.yyyy)).x;
    o2.x = (asfloat(r0.zzzz)).x;
    uint4 fxo_ssa_151_0 = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy))));
    o3.x = (max(asfloat(uint4(fxo_ssa_151_0.y, fxo_ssa_151_0.y, fxo_ssa_151_0.y, fxo_ssa_151_0.y)), asfloat(uint4(r0.x, r0.x, r0.x, r0.x)))).x;
    r0.y = fxo_ssa_151_0.y;
    patchResult.SV_TessFactor[0] = o0.x;
    patchResult.SV_TessFactor[1] = o1.x;
    patchResult.SV_TessFactor[2] = o2.x;
    patchResult.SV_InsideTessFactor[0] = o3.x;
    return patchResult;

}
// fxo_hull_patch_end
struct VS_OUTPUT
{
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int4 value1 = value + int4(1, 2, 3, 4);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    int2 value2 = value + int2(5, 6);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.y);
    bool2 condition = -0.49 >= input.position0.xz;
    bool4 condition1 = 0.0 < g_instancingStream.Load(value1.w);
    bool2 condition2 = condition && condition1.yx;
    bool2 condition3 = input.position0.xz >= 0.49;
    bool2 condition4 = condition1.zw && condition3.yx;
    bool condition5 = condition4.x || condition2.y || condition4.y || condition2.x;
    bool condition6 = condition.y && condition.x;
    bool4 condition7 = 0.0 < g_instancingStream.Load(value2.x);
    bool2 condition8 = condition7.yw && condition && condition3.yx;
    bool condition9 = condition8.y || condition7.z && condition3.y && condition3.x || condition8.x || condition5
        || condition6 && condition7.x;
    float value3 = condition9 ? 1.0 : 0.0;
    float2 sum = input.texcoord0 * value3 + input.position0.xz;
    float3 sum1 = g_instancingStream.Load(value1.z).xyz
        + (sum.y * instancingStreamSample2.xyz
        + (sum.x * instancingStreamSample.xyz + instancingStreamSample1.xyz * (0.0 * value3 + input.position0.y)));
    float4 waterDepthSample = tex2Dlod(g_waterDepthSampler,
        float4(mul(float4(sum1, 1.0), g_positionToTexture).xz, 0.0, 0.0));
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product = ratio.y * ratio.x;
    float product5 = g_textureRotation.y * -1.0;
    float value6 = sqrt(instancingStreamSample3.x);
    float value7 = max(log2(value6 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
    float2 product7 = g_scrollParameters.xy * g_time.x;
    float sum5 = dot(sum1.xz, g_textureRotation.xy) * product + product7.x;
    float sum6 = dot(sum1.xz, float2(product5, g_textureRotation.x)) * product + product7.y;
    float3 product14 = sum1.x * g_afCascade3[0].cullMatrix[0].xyw;
    float3 product15 = sum1.z * g_afCascade3[0].cullMatrix[2].xyw;
    float3 sum14 = product15 + (sum1.y * g_afCascade3[0].cullMatrix[1].xyw + product14)
        + g_afCascade3[0].cullMatrix[3].xyw;
    float2 ratio2 = sum14.xy / sum14.z;
    bool2 condition10 = ratio2 >= -1.0;
    bool2 condition11 = 1.0 >= ratio2;
    bool condition12 = condition11.y && condition11.x && condition10.y && condition10.x;
    float2 product16 = sum1.x * g_afCascade3[0].textureMatrix[0].xy;
    float2 product17 = sum1.z * g_afCascade3[0].textureMatrix[2].xy;
    float2 sum15 = product17 + (sum1.y * g_afCascade3[0].textureMatrix[1].xy + product16)
        + g_afCascade3[0].textureMatrix[3].xy;
    float3 product18 = sum1.x * g_afCascade3[1].cullMatrix[0].xyw;
    float3 product19 = sum1.z * g_afCascade3[1].cullMatrix[2].xyw;
    float3 sum16 = product19 + (sum1.y * g_afCascade3[1].cullMatrix[1].xyw + product18)
        + g_afCascade3[1].cullMatrix[3].xyw;
    float2 ratio3 = sum16.xy / sum16.z;
    bool2 condition13 = ratio3 >= -1.0;
    bool2 condition14 = 1.0 >= ratio3;
    bool condition15 = condition13.y && condition13.x && condition14.y && condition14.x;
    float2 product20 = sum1.x * g_afCascade3[1].textureMatrix[0].xy;
    float2 product21 = sum1.z * g_afCascade3[1].textureMatrix[2].xy;
    float2 value11 = condition12 ? sum15 : condition15 ? product21
        + (sum1.y * g_afCascade3[1].textureMatrix[1].xy + product20) + g_afCascade3[1].textureMatrix[3].xy : sum15;
    int value12 = condition12 ? (!condition12 ? -1 : 0) : condition15 ? 1 : !condition12 ? -1 : 0;
    float value13;

    if (!(condition12 || condition15))
    {
        float3 transformed = mul(float4(sum1, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio4 = transformed.xy / transformed.z;
        float3 transformed1 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed1.xy / transformed1.z), normalize(ratio4)))
        {
            value13 = 1.0;
        }
        else
        {
            float2 factor2 = saturate((abs(ratio4) - 0.8) * 5.263158);

            value13 = 1.0 - max(factor2.y, factor2.x);
        }

        bool2 condition16 = ratio4 >= -1.0;
        bool2 condition17 = 1.0 >= ratio4;
        bool condition18 = condition17.y && condition17.x && condition16.y && condition16.x;

        value12 = condition18 ? 2 : value12;
        value11 = condition18 ? mul(float4(sum1, 1.0), g_afCascade3[2].textureMatrix).xy : value11;
    }
    else
    {
        value13 = 1.0;
    }

    bool condition19 = value12 >= 0;
    float value14;

    if (condition19)
    {
        value14 = value13 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value11, 0.0, 0.0)).x;
    }
    else
    {
        value14 = 0.0;
    }

    float value15 = condition19 ? value14 : 0.0;
    bool condition20 = abs(value15) < 0.00001;
    float value16;

    if (condition20)
    {
        value16 = 0.0;
    }
    else
    {
        value16 = 1.0;
    }

    if (condition20)
    {
        value16 = 0.0;
    }

    float2 factor3 = saturate((abs(mul(float4(sum1, 1.0), g_worldToPlane).xz) - 0.5) * -19.999996);
    float2 product22 = factor3 * factor3 * (3.0 - factor3 * 2.0);
    float2 product24 = (waterDepthSample.z * 0.000015258789 + (waterDepthSample.y * 0.00390625 + waterDepthSample.x))
        * float2(16.0, -16.0);
    float2 sum22 = sum1.xz + float2(-1.0, 1.0);
    float2 sum24 = sum1.xz + float2(1.0, -1.0);
    float product25 = (condition9 ? 4.0 : 1.0) * instancingStreamSample3.x;
    float sum7, value8, sum8;
    float2 sum2, sum3, product1, sum4, product3, sum9;
    float4 flowMap1Sample, waveHeightMapTexture1Sample;

    if (UseAmplitudes || UseFlowmap)
    {
        sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
        sum3 = sum1.xz - (g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        product1 = sum2 * 0.5;

        float2 factor = saturate((g_flowMapParameters.xy * sum3 + product1) / sum2);

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2Dlod(g_flowMapAmplitudesSampler, float4(factor, 0.0, 0.0));
        }

        if (UseFlowmap)
        {
            float2 product2 = (tex2Dlod(g_flowMapDirectionsSampler, float4(factor, 0.0, 0.0)).yw * 2.0 - 1.0)
                * g_flowMapParameters.w;
            float value4 = frac(g_flowMapParameters.z * g_time.x);

            sum4 = value4 + float2(0.5, -0.5);
            product3 = frac(sum4.x) * -product2;

            float2 product4 = value4 * -product2;

            sum7 = dot(product4.yx, g_textureRotation.xy) + sum5;
            sum8 = dot(product4.yx, float2(product5, g_textureRotation.x)) + sum6;
            waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum7, sum8), 0.0, value7));

            if (UseWave2)
            {
                value8 = frac(g_flowMapParameters2.z * g_time.x);
                sum9 = value8 + float2(0.5, -0.5);
            }
        }
    }

    float value9, blended1;
    float2 ratio1;
    float4 flowMap1Sample1;

    if (UseWave2)
    {
        float product6 = g_textureRotation.w * -1.0;
        float2 product8 = g_scrollParameters.zw * g_time.x;

        ratio1 = 1.0 / g_scaleParameters2.xz;

        float product9 = ratio1.y * ratio1.x;
        float value10 = max(log2(value6 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
        float sum10 = dot(sum1.xz, g_textureRotation.zw) * product9 + product8.x;
        float sum11 = dot(sum1.xz, float2(product6, g_textureRotation.z)) * product9 + product8.y;
        float2 factor1;

        if (UseAmplitudes || UseFlowmap)
        {
            factor1 = saturate((g_flowMapParameters2.xy * sum3 + product1) / sum2);

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2Dlod(g_flowMapAmplitudesSampler, float4(factor1, 0.0, 0.0));
                value9 = flowMap1Sample1.y * g_scaleParameters2.w;
            }
        }

        if (!UseAmplitudes)
        {
            value9 = g_scaleParameters2.w;
        }

        float sum12, sum13;
        float4 waveHeightMapTexture21Sample;

        if (UseFlowmap)
        {
            float2 product10 = (tex2Dlod(g_flowMapDirectionsSampler, float4(factor1, 0.0, 0.0)).yw * 2.0 - 1.0)
                * g_flowMapParameters2.w;
            float2 product11 = -product10 * frac(sum9.x);
            float2 product12 = -product10 * value8;

            sum12 = dot(product12.yx, g_textureRotation.zw) + sum10;
            sum13 = dot(product12.yx, float2(product6, g_textureRotation.z)) + sum11;
            waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                float4(float2(sum12, sum13), 0.0, value10));
            sum10 += dot(product11.yx, g_textureRotation.zw);
            sum11 += dot(product11.yx, float2(product6, g_textureRotation.z));
        }

        blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum10, sum11), 0.0, value10)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum10, sum11), 0.0, value10)).w
            * 2.0 - 1.0, g_animationInterpolator2);

        if (UseFlowmap)
        {
            blended1 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum12, sum13), 0.0, value10)).w * 2.0
                - 1.0, g_animationInterpolator2), blended1, abs(sum9.y) * 2.0);
        }
    }

    float value5;

    if (UseAmplitudes)
    {
        value5 = flowMap1Sample.x * g_scaleParameters.w;
    }
    else
    {
        value5 = g_scaleParameters.w;
    }

    if (UseFlowmap)
    {
        sum5 += dot(product3.yx, g_textureRotation.xy);
        sum6 += dot(product3.yx, float2(product5, g_textureRotation.x));
    }

    float blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum5, sum6), 0.0, value7)).w * 2.0
        - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum5, sum6), 0.0, value7)).w * 2.0 - 1.0,
        g_animationInterpolator);

    if (UseFlowmap)
    {
        blended = lerp(lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
            tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum7, sum8), 0.0, value7)).w * 2.0 - 1.0,
            g_animationInterpolator), blended, abs(sum4.y) * 2.0);
    }

    float flowMap1X;

    if (UseWave2)
    {
        if (UseAmplitudes)
        {
            flowMap1X = flowMap1Sample1.y + flowMap1Sample.x;
        }
        else
        {
            flowMap1X = 2.0;
        }
    }
    else if (UseAmplitudes)
    {
        flowMap1X = flowMap1Sample.x;
    }
    else
    {
        flowMap1X = 1.0;
    }

    float product13 = value5 * g_scaleParameters.y / ratio.y * blended;

    if (UseWave2)
    {
        product13 += blended1 * (value9 * g_scaleParameters2.y / ratio1.y);
    }

    float sum17 = flowMap1X + value16;
    float product23 = (product13 + value15) * (product22.y * product22.x);
    float value17 = product24.x < abs(product23) && 0.0 >= product23 ? product24.y : product23;
    float sum18 = value17 + sum1.y;
    float3 sum19 = product15 + (sum18 * g_afCascade3[0].cullMatrix[1].xyw + product14)
        + g_afCascade3[0].cullMatrix[3].xyw;
    float2 ratio5 = sum19.xy / sum19.z;
    bool2 condition21 = ratio5 >= -1.0;
    bool2 condition22 = 1.0 >= ratio5;
    bool condition23 = condition21.y && condition21.x && condition22.y && condition22.x;
    float2 sum20 = product17 + (sum18 * g_afCascade3[0].textureMatrix[1].xy + product16)
        + g_afCascade3[0].textureMatrix[3].xy;
    float3 sum21 = product19 + (sum18 * g_afCascade3[1].cullMatrix[1].xyw + product18)
        + g_afCascade3[1].cullMatrix[3].xyw;
    float2 ratio6 = sum21.xy / sum21.z;
    bool2 condition24 = ratio6 >= -1.0;
    bool2 condition25 = 1.0 >= ratio6;
    bool condition26 = condition24.y && condition24.x && condition25.y && condition25.x;
    float2 value18 = condition23 ? sum20 : condition26 ? product21
        + (sum18 * g_afCascade3[1].textureMatrix[1].xy + product20) + g_afCascade3[1].textureMatrix[3].xy : sum20;
    int value19 = condition23 ? (!condition23 ? -1 : 0) : condition26 ? 1 : !condition23 ? -1 : 0;

    if (!(condition23 || condition26))
    {
        float3 transformed2 = mul(float4(float3(sum1.x, sum18, sum1.z), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed2.xy / transformed2.z;
        bool2 condition27 = ratio7 >= -1.0;
        bool2 condition28 = 1.0 >= ratio7;
        bool condition29 = condition27.y && condition27.x && condition28.y && condition28.x;

        value18 = condition29 ? mul(float4(float3(sum1.x, sum18, sum1.z), 1.0), g_afCascade3[2].textureMatrix).xy
            : value18;
        value19 = condition29 ? 2 : value19;
    }

    bool condition30 = value19 >= 0;
    float afAtlasTexture3X;

    if (condition30)
    {
        afAtlasTexture3X = tex2Dlod(g_afAtlasSampler3Sampler, float4(value18, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X = 0.0;
    }

    float value20 = condition30 ? afAtlasTexture3X : 0.0;
    float sum23 = sum18 + 0.0;
    float3 transformed3 = mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio8 = transformed3.xy / transformed3.z;
    bool2 condition31 = ratio8 >= -1.0;
    bool2 condition32 = 1.0 >= ratio8;
    bool condition33 = condition31.y && condition31.x && condition32.y && condition32.x;
    float2 transformed4 = mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed5 = mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio9 = transformed5.xy / transformed5.z;
    bool2 condition34 = ratio9 >= -1.0;
    bool2 condition35 = 1.0 >= ratio9;
    bool condition36 = condition34.y && condition34.x && condition35.y && condition35.x;
    float2 value21 = condition33 ? transformed4 : condition36
        ? mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed4;
    int value22 = condition33 ? (!condition33 ? -1 : 0) : condition36 ? 1 : !condition33 ? -1 : 0;

    if (!(condition33 || condition36))
    {
        float3 transformed6 = mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio10 = transformed6.xy / transformed6.z;
        bool2 condition37 = ratio10 >= -1.0;
        bool2 condition38 = 1.0 >= ratio10;
        bool condition39 = condition37.y && condition37.x && condition38.y && condition38.x;

        value21 = condition39 ? mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value21;
        value22 = condition39 ? 2 : value22;
    }

    bool condition40 = value22 >= 0;
    float afAtlasTexture3X1;

    if (condition40)
    {
        afAtlasTexture3X1 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value21, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X1 = 0.0;
    }

    float value23 = condition40 ? afAtlasTexture3X1 : 0.0;
    float value24 = max(value20, value23);
    float value25 = min(value20, value23);
    float3 transformed7 = mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio11 = transformed7.xy / transformed7.z;
    bool2 condition41 = ratio11 >= -1.0;
    bool2 condition42 = 1.0 >= ratio11;
    bool condition43 = condition41.y && condition41.x && condition42.y && condition42.x;
    float2 transformed8 = mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed9 = mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio12 = transformed9.xy / transformed9.z;
    bool2 condition44 = ratio12 >= -1.0;
    bool2 condition45 = 1.0 >= ratio12;
    bool condition46 = condition44.y && condition44.x && condition45.y && condition45.x;
    float2 value26 = condition43 ? transformed8 : condition46
        ? mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed8;
    int value27 = condition43 ? (!condition43 ? -1 : 0) : condition46 ? 1 : !condition43 ? -1 : 0;

    if (!(condition43 || condition46))
    {
        float3 transformed10 = mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio13 = transformed10.xy / transformed10.z;
        bool2 condition47 = ratio13 >= -1.0;
        bool2 condition48 = 1.0 >= ratio13;
        bool condition49 = condition47.y && condition47.x && condition48.y && condition48.x;

        value26 = condition49 ? mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value26;
        value27 = condition49 ? 2 : value27;
    }

    bool condition50 = value27 >= 0;
    float afAtlasTexture3X2;

    if (condition50)
    {
        afAtlasTexture3X2 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value26, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X2 = 0.0;
    }

    float value28 = condition50 ? afAtlasTexture3X2 : 0.0;
    float3 transformed11 = mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio14 = transformed11.xy / transformed11.z;
    bool2 condition51 = ratio14 >= -1.0;
    bool2 condition52 = 1.0 >= ratio14;
    bool condition53 = condition51.y && condition51.x && condition52.y && condition52.x;
    float2 transformed12 = mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed13 = mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio15 = transformed13.xy / transformed13.z;
    bool2 condition54 = ratio15 >= -1.0;
    bool2 condition55 = 1.0 >= ratio15;
    bool condition56 = condition54.y && condition54.x && condition55.y && condition55.x;
    float2 value29 = condition53 ? transformed12 : condition56
        ? mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed12;
    int value30 = condition53 ? (!condition53 ? -1 : 0) : condition56 ? 1 : !condition53 ? -1 : 0;

    if (!(condition53 || condition56))
    {
        float3 transformed14 = mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio16 = transformed14.xy / transformed14.z;
        bool2 condition57 = ratio16 >= -1.0;
        bool2 condition58 = 1.0 >= ratio16;
        bool condition59 = condition57.y && condition57.x && condition58.y && condition58.x;

        value29 = condition59 ? mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value29;
        value30 = condition59 ? 2 : value30;
    }

    bool condition60 = value30 >= 0;
    float afAtlasTexture3X3;

    if (condition60)
    {
        afAtlasTexture3X3 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value29, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X3 = 0.0;
    }

    float value31 = condition60 ? afAtlasTexture3X3 : 0.0;
    float3 transformed15 = mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio17 = transformed15.xy / transformed15.z;
    bool2 condition61 = ratio17 >= -1.0;
    bool2 condition62 = 1.0 >= ratio17;
    bool condition63 = condition61.y && condition61.x && condition62.y && condition62.x;
    float2 transformed16 = mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed17 = mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio18 = transformed17.xy / transformed17.z;
    bool2 condition64 = ratio18 >= -1.0;
    bool2 condition65 = 1.0 >= ratio18;
    bool condition66 = condition64.y && condition64.x && condition65.y && condition65.x;
    float2 value32 = condition63 ? transformed16 : condition66
        ? mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
    int value33 = condition63 ? (!condition63 ? -1 : 0) : condition66 ? 1 : !condition63 ? -1 : 0;

    if (!(condition63 || condition66))
    {
        float3 transformed18 = mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio19 = transformed18.xy / transformed18.z;
        bool2 condition67 = ratio19 >= -1.0;
        bool2 condition68 = 1.0 >= ratio19;
        bool condition69 = condition67.y && condition67.x && condition68.y && condition68.x;

        value32 = condition69 ? mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value32;
        value33 = condition69 ? 2 : value33;
    }

    bool condition70 = value33 >= 0;
    float afAtlasTexture3X4;

    if (condition70)
    {
        afAtlasTexture3X4 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value32, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X4 = 0.0;
    }

    float value34 = condition70 ? afAtlasTexture3X4 : 0.0;

    output.texcoord0 = float4(sum1.x, sum18, sum1.z, value17);
    output.texcoord1 = float4(sum17.xx,
        abs(max(max(max(value24, value28), value31), value34) - min(min(min(value25, value28), value31), value34)),
        product25);
    output.sv_position0 = mul(float4(float3(sum1.x, sum18, sum1.z), 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool FoamEnabled, uniform bool RefractionHighQuality,
    uniform bool SimpleReflection, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float sum1 = input.texcoord0.y - input.texcoord0.w;
    float2 sum = -0.0 + input.texcoord0.xz;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product1 = ratio.y * ratio.x;
    float product11 = g_textureRotation.y * -1.0;
    float2 product12 = g_scrollParameters.xy * g_time.x;
    float dotProduct6 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct7 = dot(input.texcoord0.xz, float2(product11, g_textureRotation.x));
    float sum6 = dotProduct6 * product1 + product12.x;
    float sum7 = dotProduct7 * product1 + product12.y;
    float factor1 = saturate(g_animationInterpolator);
    float3 sum30 = g_cameraPos.xyz - input.texcoord0.xyz;
    float3 direction6 = normalize(sum30);
    float3 gradientX2 = ddx(input.texcoord0.xyz);
    float3 gradientY2 = ddy(input.texcoord0.xyz);
    float factor3 = saturate(dot(normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx),
        direction6));
    float product17 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float value9 = max(g_projMat[0].x, g_projMat[1].y);
    float value10 = max(g_screen.y, g_screen.x);
    float ratio1 = dot((1.0 / value9).xx, length(input.texcoord0.xyz - g_cameraPos.xyz).xx) / value10;
    float product18 = ratio1 * ratio1;
    float value11 = log2(max(sqrt(product18 / (factor3 * (product17 * product17))), 1.0));
    float product19 = saturate(value11 * 0.2 + g_baseWaterRoughness) * saturate(g_scaleParameters.w);
    float value12 = min(value11 * 0.25, 1.0);
    float product20 = value12 * value12;
    float3 transformed = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed.xy / transformed.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed1 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    bool condition6 = condition2 || condition5;
    float2 value27 = condition2 ? transformed1 : condition5
        ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value28 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value29;
    float2 value30;
    int value31;

    if (!condition6)
    {
        float3 transformed3 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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
        bool condition9 = condition7.y && condition7.x && condition8.y && condition8.x;

        value30 = condition9 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy : value27;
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
    float3 transformed25 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_jitteredViewProjMat).xyw;
    float2 ratio21 = transformed25.xy / transformed25.z;
    float2 sum56 = ratio21 * float2(0.5, -0.5) + 0.5;
    float4 transformed26 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio22 = transformed26.xyz / transformed26.w;
    float vectorLength = length(input.texcoord0.xyz - ratio22);
    float factor10 = saturate(vectorLength * (1.0 / g_softDepth));
    float product30 = factor10 * factor10 * (3.0 - factor10 * 2.0);
    float2 sum57 = 1.0 - g_DRRParams.zw;
    float value54 = min(saturate(direction6.y) * 5.0, 1.0);
    float sum58 = g_foamLightingType * ((3.0 - value54 * 2.0) * (value54 * value54) - 1.0) + 1.0;
    float sum65 = -ratio21.y * -3.3333335 + 4.3333335;
    float product35 = min(sum57.x, sum56.x) * g_DRRParams.x;
    float4 product36 = saturate(sum65)
        * g_foamParticles.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float2(product35, min(sum57.y, 0.5 - ratio21.y * 0.3846154) * g_DRRParams.y), 0.0);
    float4 product37 = product36 * product36;
    float4 product38 = sum58 * product37;
    float sum66 = 1.0 - product37.w * sum58;
    float3 sum68 = ratio22 - input.texcoord0.xyz;
    float value64 = dot(sum68, sum68) == 0.0 ? 0.0 : length(sum68);
    float2 value65 = g_DRRParams.xy < 1.0 ? (1.0 - g_DRRParams.zw * 2.0) * g_DRRParams.xy : 1.0;
    bool condition56 = 0.0 != g_fogParams.m_colorEdgeFog.w;
    float value66 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    float3 product40 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float product41 = g_foamLightingType * 0.3;
    float dotProduct14 = dot(direction6, g_sunLight.m_dir);
    float sum69 = 0.27749997 / pow(1.7225001 - dotProduct14 * 1.7, 1.5) + (dotProduct14 * dotProduct14 + 1.0);
    bool2 condition57 = g_sunshineColorMode == float2(1.0, 2.0);
    float3 value67 = condition57.x ? g_sunshineColor.xyz : g_sunLight.m_color.xyz;
    float3 product44 = (condition57.y ? value67 * g_sunshineColor.xyz : value67) * g_HDRParams.y;
    float3 direction10 = normalize(direction6 - g_sunLight.m_dir);
    float dotProduct15 = dot(-g_sunLight.m_dir, direction10);
    float sum70 = 1.0 - g_sunshineGlossiness;
    float value68 = max(sum70 * sum70 + max(0.3 - sqrt(g_sunshineGlossiness) * 1.3, 0.0), 0.01597927);
    float value69 = min(value68 * value68, 1.0);
    float product45 = value69 * value69;
    float product46 = value69 * 0.5;
    float sum71 = 1.0 - value69 * 0.5;
    float sum72 = exp2(dotProduct15 * (dotProduct15 * -5.55473 - 6.98316)) * 0.9800256 + 0.0199744;
    float vectorLength2 = length(float3(sum30.x, -0.0 + g_cameraPos.y, sum30.z));
    float factor17 = saturate((vectorLength2 - 10.0) * 0.011111111);
    float sum73 = g_cameraPos.y / vectorLength2 + exp2(factor17 * factor17 * (3.0 - factor17 * 2.0) * -0.7213475);
    float4 factor18 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value72 = max(factor18.yw, factor18.xz);
    float value73 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value72.y, value72.x) : 0.0;
    float3 sum75 = input.texcoord0.xyz - g_fogParams.m_centerPosition.xyz;
    float dotProduct16 = dot(sum75, sum75);
    float product48 = (0.001 < abs(sum75.y) ? sum75.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio26 = (1.0 - exp2(-product48)) * g_fogParamsView.x / product48;
    float product49 = dotProduct16 * rsqrt(dotProduct16);
    float3 product50 = pow(saturate(dot(normalize(sum75), -g_sunLight.m_dir)), value66)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product51 = max(product49 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio26;
    float blended3 = lerp(1.0
        - min(exp2(-(ratio26 * max(product49 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value73);
    float3 product52 = (g_fogParams.m_colorEdgeFog.xyz * blended3
        + lerp(1.0 - min(exp2(-product51), 1.0), 1.0, value73) * product50) * g_fogParams.m_scatterStartEnabled.y;
    float sum76 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    float value74 = min(0.0, 100.0);
    float product14, product15, product16, value33;
    float2 sum12, sum11;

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

        sum11 = dotProduct6 * product2 + product12.x;
        sum12 = dotProduct7 * product2 + product12.y;
        product14 = log2(min(max(max(dot(gradientX.xy, gradientX.xy), dot(gradientY.xy, gradientY.xy)), 1.0), 65536.0))
            * 0.055555556;
        product15 = (log2(min(max(max(dotProduct, dot(gradientY.zw, gradientY.zw)), 1.0), 65536.0)) * 0.5 + 1.0)
            * 0.11111111;
        product16 = (log2(min(max(max(dot(gradientY1, gradientY1), dotProduct1), 1.0), 65536.0)) * 0.5 + 2.0)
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

    float sum5, dotProduct3, dotProduct4, dotProduct5, value6, value8, value1;
    float2 sum2, product6, sum3, product7, sum16, sum23, sum24, sum28, sum29, sum17;
    float3 direction4;
    float4 flowMap1Sample;

    if (UseAmplitudes || UseFlowmap)
    {
        sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
        product6 = -(g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        sum3 = product6 + input.texcoord0.xz;
        product7 = sum2 * 0.5;

        float2 factor = saturate((g_flowMapParameters.xy * sum3 + product7) / sum2);

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2D(g_flowMapAmplitudesSampler, factor);
            product19 *= flowMap1Sample.x;
        }

        if (UseFlowmap)
        {
            float2 product8 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value = frac(g_flowMapParameters.z * g_time.x);
            float2 sum4 = value + float2(0.5, -0.5);
            float2 product9 = frac(sum4.x) * -product8;
            float2 product10 = value * -product8;

            sum5 = abs(sum4.y) * 2.0;

            float dotProduct2 = dot(product9.yx, g_textureRotation.xy);

            dotProduct3 = dot(product9.yx, float2(product11, g_textureRotation.x));
            dotProduct4 = dot(product10.yx, g_textureRotation.xy);
            dotProduct5 = dot(product10.yx, float2(product11, g_textureRotation.x));

            if (!UseWave2)
            {
                sum16 = dotProduct4 * float2(0.5, 0.4) + sum11;
                sum17 = dotProduct5 * float2(0.5, 0.4) + sum12;

                float2 sum21 = dotProduct2 * float2(0.5, 0.4) + sum11;
                float2 sum22 = dotProduct3 * float2(0.5, 0.4) + sum12;

                sum23 = tex2D(g_normalSampler1Sampler, float2(sum21.x, sum22.x)).yw * 2.0 - 1.0;
                value6 = sqrt(1.0 - dot(sum23.yx, sum23.yx));
                sum24 = tex2D(g_normalSampler2Sampler, float2(sum21.x, sum22.x)).yw * 2.0 - 1.0;

                float2 sum25 = tex2D(g_normalSampler1Sampler, float2(sum16.y, sum17.y)).yw * 2.0 - 1.0;
                float sum26 = 1.0 - dot(sum25.yx, sum25.yx);
                float2 sum27 = tex2D(g_normalSampler2Sampler, float2(sum16.y, sum17.y)).yw * 2.0 - 1.0;

                direction4 = normalize(float3(lerp(sum25.yx, sum27.yx, factor1),
                    lerp(sqrt(sum26), sqrt(1.0 - dot(sum27.yx, sum27.yx)), factor1)));
                sum28 = tex2D(g_normalSampler1Sampler, float2(sum21.y, sum22.y)).yw * 2.0 - 1.0;
                value8 = sqrt(1.0 - dot(sum28.yx, sum28.yx));
                sum29 = tex2D(g_normalSampler2Sampler, float2(sum21.y, sum22.y)).yw * 2.0 - 1.0;
            }

            value1 = dotProduct2 + sum6;
        }
    }

    float value2;

    if (!UseFlowmap && !UseWave2)
    {
        value1 = sum11.x;
    }
    else if (UseFlowmap)
    {
        value2 = dotProduct3 + sum7;
    }

    if (!UseFlowmap && !UseWave2)
    {
        value2 = sum12.x;
    }

    float dotProduct10;
    float3 direction1, value7, direction5;

    if (UseFlowmap || !UseWave2)
    {
        float2 sum13 = tex2D(g_normalSampler1Sampler, float2(value1, value2)).yw * 2.0 - 1.0;
        float sum14 = 1.0 - dot(sum13.yx, sum13.yx);
        float2 sum15 = tex2D(g_normalSampler2Sampler, float2(value1, value2)).yw * 2.0 - 1.0;

        direction1 = normalize(float3(lerp(sum13.yx, sum15.yx, factor1),
            lerp(sqrt(sum14), sqrt(1.0 - dot(sum15.yx, sum15.yx)), factor1)));

        if (!UseWave2)
        {
            float value4;

            if (UseFlowmap)
            {
                value4 = sum16.x;
            }
            else
            {
                value4 = sum11.y;
            }

            float value5;

            if (UseFlowmap)
            {
                value5 = sum17.x;
            }
            else
            {
                value5 = sum12.y;
            }

            float2 sum18 = tex2D(g_normalSampler1Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float sum19 = 1.0 - dot(sum18.yx, sum18.yx);
            float2 sum20 = tex2D(g_normalSampler2Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float3 direction3 = normalize(float3(lerp(sum18.yx, sum20.yx, factor1),
                lerp(sqrt(sum19), sqrt(1.0 - dot(sum20.yx, sum20.yx)), factor1)));

            if (UseFlowmap)
            {
                value7 = lerp(direction3,
                    normalize(float3(lerp(sum23.yx, sum24.yx, factor1),
                    lerp(value6, sqrt(1.0 - dot(sum24.yx, sum24.yx)), factor1))), sum5);
            }
            else
            {
                value7 = direction1;
            }

            dotProduct10 = dot(float2(g_textureRotation.x, product11), value7.xy);

            if (UseFlowmap)
            {
                direction3 = lerp(direction4,
                    normalize(float3(lerp(sum28.yx, sum29.yx, factor1),
                    lerp(value8, sqrt(1.0 - dot(sum29.yx, sum29.yx)), factor1))), sum5);
            }

            direction5 = normalize(float3(dot(float2(g_textureRotation.x, product11), direction3.xy), direction3.z,
                dot(g_textureRotation.yx, direction3.xy)));
        }
    }

    float factor2, product25, sum36, product27, product28, sum35;
    float2 factor4;
    float4 flowMap1Sample1;

    if (UseWave2)
    {
        float2 product13 = g_scrollParameters.zw * g_time.x;

        factor2 = saturate(g_animationInterpolator2);

        float2 ratio2 = 1.0 / g_scaleParameters2.xz;
        float product21 = ratio2.y * ratio2.x;

        product25 = g_textureRotation.w * -1.0;
        sum35 = dot(input.texcoord0.xz, g_textureRotation.zw) * product21 + product13.x;
        sum36 = dot(input.texcoord0.xz, float2(product25, g_textureRotation.z)) * product21 + product13.y;

        float product26 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;
        float value19 = log2(max(sqrt(product18 / (factor3 * (product26 * product26))), 1.0));

        product27 = saturate(value19 * 0.2 + g_baseWaterRoughness2) * saturate(g_scaleParameters2.w);

        float value20 = min(value19 * 0.25, 1.0);

        product28 = value20 * value20;

        if (UseAmplitudes || UseFlowmap)
        {
            factor4 = saturate((g_flowMapParameters2.xy * sum3 + product7) / sum2);

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2D(g_flowMapAmplitudesSampler, factor4);
            }
        }
    }

    if (UseFlowmap)
    {
        sum6 += dotProduct4;
        sum7 += dotProduct5;
    }

    float2 sum8 = tex2D(g_normalSampler1Sampler, float2(sum6, sum7)).yw * 2.0 - 1.0;
    float sum9 = 1.0 - dot(sum8.yx, sum8.yx);
    float2 sum10 = tex2D(g_normalSampler2Sampler, float2(sum6, sum7)).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(lerp(sum8.yx, sum10.yx, factor1),
        lerp(sqrt(sum9), sqrt(1.0 - dot(sum10.yx, sum10.yx)), factor1)));

    if (UseFlowmap)
    {
        direction = lerp(direction, direction1, sum5);
    }

    float dotProduct8 = dot(float2(g_textureRotation.x, product11), direction.xy);
    float dotProduct9 = dot(g_textureRotation.yx, direction.xy);
    float3 direction2 = normalize(float3(dotProduct8, direction.z, dotProduct9));

    if (UseWave2)
    {
        if (UseAmplitudes)
        {
            product19 = saturate(product19 + flowMap1Sample1.y * product27);
        }
        else
        {
            product19 = min(product19 + product27, 1.0);
        }
    }

    float value52;
    float2 value51;

    if (!condition11)
    {
        float2 sum48 = g_cameraPos.xz - sum;
        float ratio8 = length(float3(sum48.x, g_cameraPos.y - sum1, sum48.y)) / value9 / (value10 * 0.125);
        float value34 = max(ratio8 * 2.0, 0.1);
        float product29 = value34 * 0.0;
        float sum50 = product29 + sum1;
        float2 sum51 = product29 + sum;
        float2 sum49 = value34 + sum;
        float3 transformed5 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio9 = transformed5.xy / transformed5.z;
        bool2 condition12 = ratio9 >= -1.0;
        bool2 condition13 = 1.0 >= ratio9;
        bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
        float2 transformed6 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio10 = transformed7.xy / transformed7.z;
        bool2 condition15 = ratio10 >= -1.0;
        bool2 condition16 = 1.0 >= ratio10;
        bool condition17 = condition15.y && condition15.x && condition16.y && condition16.x;
        float2 value35 = condition14 ? transformed6 : condition17
            ? mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value36 = condition14 ? (!condition14 ? -1 : 0) : condition17 ? 1 : !condition14 ? -1 : 0;
        float value37;

        if (!(condition14 || condition17))
        {
            float3 transformed8 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value35 = condition20 ? mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value35;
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

        float3 transformed15 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio15 = transformed15.xy / transformed15.z;
        bool2 condition32 = ratio15 >= -1.0;
        bool2 condition33 = 1.0 >= ratio15;
        bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
        float2 transformed16 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio16 = transformed17.xy / transformed17.z;
        bool2 condition35 = ratio16 >= -1.0;
        bool2 condition36 = 1.0 >= ratio16;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        float2 value43 = condition34 ? transformed16 : condition37
            ? mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value44 = condition34 ? (!condition34 ? -1 : 0) : condition37 ? 1 : !condition34 ? -1 : 0;
        float value45;

        if (!(condition34 || condition37))
        {
            float3 transformed18 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value43 = condition40 ? mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[2].textureMatrix).xy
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

        float2 sum52 = sum - value34 * 1.0;
        float3 transformed10 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio12 = transformed10.xy / transformed10.z;
        bool2 condition22 = ratio12 >= -1.0;
        bool2 condition23 = 1.0 >= ratio12;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed11 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio13 = transformed12.xy / transformed12.z;
        bool2 condition25 = ratio13 >= -1.0;
        bool2 condition26 = 1.0 >= ratio13;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
        float2 value39 = condition24 ? transformed11 : condition27
            ? mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value40 = condition24 ? (!condition24 ? -1 : 0) : condition27 ? 1 : !condition24 ? -1 : 0;
        float value41;

        if (!(condition24 || condition27))
        {
            float3 transformed13 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value39 = condition30 ? mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value39;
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

        float3 transformed20 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio18 = transformed20.xy / transformed20.z;
        bool2 condition42 = ratio18 >= -1.0;
        bool2 condition43 = 1.0 >= ratio18;
        bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
        float2 transformed21 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio19 = transformed22.xy / transformed22.z;
        bool2 condition45 = ratio19 >= -1.0;
        bool2 condition46 = 1.0 >= ratio19;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        float2 value47 = condition44 ? transformed21 : condition47
            ? mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value48 = condition44 ? (!condition44 ? -1 : 0) : condition47 ? 1 : !condition44 ? -1 : 0;
        float value49;

        if (!(condition44 || condition47))
        {
            float3 transformed23 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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
            bool condition50 = condition48.y && condition48.x && condition49.y && condition49.x;

            value47 = condition50 ? mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[2].textureMatrix).xy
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

        float sum53 = (condition21 ? value38 : 0.0) - (condition31 ? value42 : 0.0);
        float sum54 = (condition41 ? value46 : 0.0) - (condition51 ? value50 : 0.0);
        float3 direction9 = normalize(float3(0.0 * sum54 - value34 * sum53, 0.0 * sum53 - sum54 * value34, value34
            * value34 + -0.0));
        float dotProduct13 = dot(direction9.xy, direction9.xy);

        value51 = direction9.xy;
        value52 = (dotProduct13 < 0.1 ? dotProduct13 : 1.0) * direction9.z;
    }
    else
    {
        if (!UseWave2)
        {
            value33 = 0.0;
        }

        value51 = 0.0;
        value52 = 0.0;
    }

    float sum55 = product19 + 0.0;
    float sum77, sum34, value14, value15, dotProduct11, dotProduct12, sum32, sum31;
    float2 sum42, sum43;
    float3 direction7, direction8;

    if (UseWave2)
    {
        float value3 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));

        sum31 = product20 * (0.0 - dotProduct9 * value3) + direction2.z;
        sum32 = product20 * (0.0 - dotProduct8 * value3) + direction2.x;
        sum77 = product20 * (1.0 - direction.z * value3) + direction2.y;

        if (UseFlowmap)
        {
            float2 product22 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value13 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum33 = value13 + float2(0.5, -0.5);
            float2 product23 = -product22 * frac(sum33.x);
            float2 product24 = -product22 * value13;

            sum34 = abs(sum33.y) * 2.0;

            float sum40 = dot(product23.yx, g_textureRotation.zw) + sum35;
            float sum41 = dot(product23.yx, float2(product25, g_textureRotation.z)) + sum36;

            sum42 = tex2D(g_normalSampler21Sampler, float2(sum40, sum41)).yw * 2.0 - 1.0;
            value15 = sqrt(1.0 - dot(sum42.yx, sum42.yx));
            sum43 = tex2D(g_normalSampler22Sampler, float2(sum40, sum41)).yw * 2.0 - 1.0;
            sum35 += dot(product24.yx, g_textureRotation.zw);
            sum36 += dot(product24.yx, float2(product25, g_textureRotation.z));
        }

        float2 sum37 = tex2D(g_normalSampler21Sampler, float2(sum35, sum36)).yw * 2.0 - 1.0;
        float sum38 = 1.0 - dot(sum37.yx, sum37.yx);
        float2 sum39 = tex2D(g_normalSampler22Sampler, float2(sum35, sum36)).yw * 2.0 - 1.0;

        direction8 = normalize(float3(lerp(sum37.yx, sum39.yx, factor2),
            lerp(sqrt(sum38), sqrt(1.0 - dot(sum39.yx, sum39.yx)), factor2)));

        if (!UseFlowmap)
        {
            dotProduct11 = dot(float2(g_textureRotation.z, product25), direction8.xy);
            dotProduct12 = dot(g_textureRotation.wz, direction8.xy);
            value14 = rsqrt(dot(float3(dotProduct11, direction8.z, dotProduct12),
                float3(dotProduct11, direction8.z, dotProduct12)));
        }
    }
    else
    {
        direction7 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value7.z, dot(g_textureRotation.yx, value7.xy))), product14), direction5,
            product15), float3(0.0, 1.0, 0.0), product16), float3(0.0, 1.0, 0.0), product20));
    }

    float ratio4;
    float2 ratio3, sum47;

    if (UseWave2)
    {
        float value16, value17;
        float3 blended;

        if (UseFlowmap)
        {
            blended = lerp(direction8,
                normalize(float3(lerp(sum42.yx, sum43.yx, factor2),
                lerp(value15, sqrt(1.0 - dot(sum43.yx, sum43.yx)), factor2))), sum34);
            dotProduct11 = dot(float2(g_textureRotation.z, product25), blended.xy);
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

        float sum44 = product28 * (value21 + 0.0) + value18.x;
        float sum45 = product28 * (value23 + 1.0) + normalize(float3(dotProduct11, value16, dotProduct12)).y;
        float sum46 = product28 * (value22 + 0.0) + value18.y;
        float value24;

        if (UseFlowmap)
        {
            value24 = sum44;
        }
        else
        {
            value24 = sum46;
        }

        float value25;

        if (UseFlowmap)
        {
            value25 = sum46;
        }
        else
        {
            value25 = sum44;
        }

        float2 value26;

        if (UseFlowmap)
        {
            value26 = normalize(float3(sum44, sum45, sum46)).xz;
        }
        else
        {
            value26 = normalize(float3(sum46, sum45, sum44)).xz;
        }

        ratio4 = normalize(float3(value24, sum45, value25)).y / max(g_scaleParameters2.w, 0.00001);
        ratio3 = value26 / 1.0;

        if (UseAmplitudes)
        {
            sum47 = flowMap1Sample1.y * (ratio3 + -0.0) + 0.0;
        }
    }

    float vectorLength1, value70;

    if (!SimpleReflection)
    {
        vectorLength1 = length(sum30);
        value70 = min(g_projMat[0].x, g_projMat[1].y);
    }

    float2 value53;

    if (SimpleReflection && (FoamEnabled && (UseWave2 || !UseAmplitudes && !UseFlowmap) || !FoamEnabled && !UseWave2)
        || !SimpleReflection && (UseAmplitudes && (FoamEnabled || !UseFlowmap && UseWave2) || FoamEnabled && UseFlowmap
        && UseWave2))
    {
        value53 = min(sum56, sum57);
    }

    float product33, factor16, sum67, product47;
    float3 value57;

    if (FoamEnabled)
    {
        float2 sum59 = sum * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor13 = saturate((abs(mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_worldToPlane).xz) - 0.5)
            * -19.999996);
        float2 product32 = factor13 * factor13 * (3.0 - factor13 * 2.0);

        product33 = product32.y * product32.x;

        float value58;

        if (!condition6)
        {
            float3 transformed27 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value27 = condition54 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value27;
            value28 = condition54 ? 2 : value28;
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
        float2 sum64 = sum - ratio22.xz;
        float factor15 = saturate(1.0 / (g_foamSoftDepth + 0.3) * length(float3(sum64.x, sum1 - ratio22.y, sum64.y)));
        float product34 = factor15 * factor15 * (3.0 - factor15 * 2.0);
        float factor11, factor12;
        float4 blended1;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 sum60 = product6 + sum;

            factor11 = saturate((sum60.x + product7.x) / sum2.x);
            factor12 = saturate((product7.y - sum60.y * 1.0) / sum2.y);

            if (UseFlowmap)
            {
                float2 product31 = (tex2D(g_flowMapDirectionsSampler, float2(factor11, factor12)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;
                float value55 = frac(g_foamScrollAndFlowParameters.z * g_time.x);
                float2 sum61 = value55 + float2(0.5, -0.5);
                float value56 = frac(sum61.x);
                float sum62 = abs(sum61.y) * 2.0;

                blended1 = lerp(tex2D(g_coastFoamSampler, sum59 - product31.yx * value55),
                    tex2D(g_coastFoamSampler, sum59 - product31.yx * value56), sum62);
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
            coastFoamMapSample = tex2D(g_coastFoamSampler, sum59);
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

        float sum63 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum63 -= 1.0;
        }

        factor16 = saturate(product33 * saturate(sum63 * g_foamContrastScale.x) * product34 + sum58 * product34
            * value60);
        sum67 = factor16 * sum66 + product38.w;

        float sum74 = 1.0 - sum67;

        product47 = sum74 * sum74;
    }

    float value61;

    if (SimpleReflection && (FoamEnabled && (UseWave2 || !UseAmplitudes && !UseFlowmap) || !FoamEnabled && !UseWave2)
        || !SimpleReflection && (UseAmplitudes && (FoamEnabled || !UseFlowmap && UseWave2) || FoamEnabled && UseFlowmap
        && UseWave2))
    {
        value61 = value53.y;
    }
    else
    {
        value61 = min(sum57.y, sum56.y);
    }

    if (SimpleReflection && (FoamEnabled && (UseWave2 || !UseAmplitudes && !UseFlowmap) || !FoamEnabled && !UseWave2)
        || !SimpleReflection && (UseAmplitudes && (FoamEnabled || !UseFlowmap && UseWave2) || FoamEnabled && UseFlowmap
        && UseWave2))
    {
        product35 = value53.x * g_DRRParams.x;
    }

    float4 underWaterSample = g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float2(product35, value61 * g_DRRParams.y), 0.0);
    float3 value62;

    if (FoamEnabled)
    {
        value62 = factor16 * (g_foamColored ? product33 * value57 : 1.0) * sum66 + product38.xyz;
    }
    else
    {
        value62 = product38.xyz;
        sum67 = product37.w * sum58;
    }

    float value63;

    if (FoamEnabled)
    {
        value63 = sum67;
    }
    else
    {
        value63 = product38.w;
    }

    float3 ratio24 = value62 / (sum67 + 1e-06);
    float3 product42 = (underWaterSample.y * 0.75 + 0.25) * (saturate(-g_sunLight.m_dir.y) * product40);
    float product43 = underWaterSample.y * g_sunshineIntensity;
    float blended2 = lerp(min(max(saturate(sum55) * g_roughnessScale, 0.001), 0.95), 0.95, saturate(value63 * 50.0));
    float value76;

    if (UseWave2)
    {
        value76 = normalize(float3(sum32, sum77, sum31)).y;
    }
    else
    {
        value76 = direction7.y;
    }

    float2 value75;

    if (UseWave2)
    {
        value75 = normalize(float3(sum32, sum77, sum31)).xz;
    }
    else
    {
        value75 = direction7.zx;
    }

    float ratio28 = value76 / max(g_scaleParameters.w, 0.00001);
    float2 ratio27 = value75 / 1.0;
    float product39;

    if (!FoamEnabled)
    {
        product39 = sum66 * sum66;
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

    float3 value78, product53;

    if (UseAmplitudes)
    {
        float sum79 = flowMap1Sample.x * (ratio28 - 1.0) + 1.0;
        float2 sum78 = flowMap1Sample.x * (ratio27 + -0.0) + 0.0;
        float3 value77;

        if (!UseWave2)
        {
            value77 = normalize(float3(sum78.y, sum79, sum78.x));
        }
        else
        {
            value77 = normalize(float3(sum78.x, sum79, sum78.y));
        }

        product53 = flowMap1Sample.x * value77;

        if (UseWave2)
        {
            value78 = product53 + normalize(float3(sum47.x, flowMap1Sample1.y * (ratio4 - 1.0) + 1.0, sum47.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value78 = normalize(float3(ratio27.x, ratio28, ratio27.y)) + normalize(float3(ratio3.x, ratio4, ratio3.y));
    }

    float2 sum81, sum80;
    float3 direction11;

    if (UseWave2)
    {
        direction11 = normalize(value78 + float3(0.0, 0.00001, 0.0));
        sum81 = direction11.xz + value51;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product53 = normalize(float3(ratio27.y, ratio28, ratio27.x));
        }

        sum80 = product53.xz + value51 * value33 + 0.0;
    }

    float3 value79;

    if (UseWave2)
    {
        value79 = normalize(float3(sum81.x, direction11.y + value52, sum81.y));
    }
    else
    {
        value79 = normalize(float3(sum80.x, product53.y + value52 * value33 + 0.00001, sum80.y));
    }

    float2 sum82 = ratio22.xz - value79.xz * g_DRRParams.xy * 0.25 * value64;
    float3 transformed29 = mul(float4(float3(sum82.x, -0.0 * value64 + ratio22.y, sum82.y), 1.0),
        g_jitteredViewProjMat).xyw;
    float2 value80 = min(value65,
        max(saturate(transformed29.xy / transformed29.z * float2(0.5, -0.5) + 0.5) * g_DRRParams.xy, 0.0));
    float4 transformed30 = mul(float4(float3(value80 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(value80, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio29 = transformed30.xyz / transformed30.w;

    if (input.texcoord0.y < ratio29.y)
    {
        value80 = product;
        ratio29 = ratio22;
    }

    float dotProduct19 = dot(-g_sunLight.m_dir, value79);
    float3 product57 = saturate((product41 + dotProduct19) / (product41 + 1.0)) * product40 * underWaterSample.y;
    float sum87 = max(dot(g_sh9[0].wyz, value79) + g_sh9[0].x, 0.0001) * value79.y + product57.x;
    float sum88 = max(dot(g_sh9[1].wyz, value79) + g_sh9[1].x, 0.0001) * value79.y + product57.y;
    float sum89 = max(dot(g_sh9[2].wyz, value79) + g_sh9[2].x, 0.0001) * value79.y + product57.z;
    float factor20 = saturate(dotProduct19);
    float dotProduct20 = dot(value79, direction6);
    float factor21 = saturate(dot(value79, direction10));
    float sum92 = (factor21 * product45 - factor21) * factor21 + 1.0;
    float ratio32 = product45 / (sum92 * sum92 * 3.1415925);
    float sum93 = (abs(dotProduct20) * sum71 + product46) * (factor20 * sum71 + product46) + 1.1755e-38;
    float3 value86 = min(max(product44 * (factor20 * (ratio32 * (0.25 / sum93) * sum72)), 0.0), 200000.0);
    float sum94 = 1.0 - abs(dotProduct20);
    float product59 = sum94 * sum94;
    float product60 = (sum94 * (product59 * product59) * (saturate(sum73) - 0.0204) + 0.0204) * (1.0 - blended2);
    float3 product61 = product43 * value86 * g_foamLightingType * product60;

    if (!RefractionHighQuality)
    {
        if (input.texcoord0.y < ratio29.y)
        {
            value80 = product;
        }
        else
        {
            ratio22 = ratio29;
        }

        ratio29 = ratio22;
    }

    float4 refractionMapSample = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value80, 0.0);
    float value82 = max(refractionMapSample.w, 0.00001);
    float ratio30 = refractionMapSample.x / value82;
    float4 factor19 = saturate((ratio29.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value84 = max(factor19.yw, factor19.xz);
    float sum86 = ratio29.y - g_fogParams.m_centerPosition.y;
    float2 sum85 = ratio29.xz - g_fogParams.m_centerPosition.xz;
    float dotProduct18 = dot(float3(sum85.x, sum86, sum85.y), float3(sum85.x, sum86, sum85.y));
    float product54 = (0.001 < abs(sum86) ? sum86 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio31 = (1.0 - exp2(-product54)) * g_fogParamsView.x / product54;
    float product55 = dotProduct18 * rsqrt(dotProduct18);
    float3 product56 = pow(saturate(dot(normalize(float3(sum85.x, sum86, sum85.y)), -g_sunLight.m_dir)), value66)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float value85 = max(product55 - g_fogParams.m_scatterStartEnabled.x, 0.0);
    float sum91 = ratio29.y - input.texcoord0.y;
    float2 sum90 = ratio29.xz - input.texcoord0.xz;
    float4 underWaterParticlesSample = g_underWaterParticles.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        value80, 0.0);
    float product58 = (normalize(float3(sum90.x, sum91, sum90.y)).y - 1.0) * g_fogColorAndInvDepth.w;
    float value89 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio29.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value84.y, value84.x) : 0.0;
    float blended4 = lerp(1.0
        - min(exp2(-(ratio31 * max(product55 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value89);
    float sum95 = 1.0 - blended4 * g_fogParams.m_scatterStartEnabled.y;
    bool condition58 = sum95 >= 0.01;
    float3 product62 = -(g_fogParams.m_colorEdgeFog.xyz * blended4
        + lerp(1.0 - min(exp2(-(value85 * ratio31)), 1.0), 1.0, value89) * product56)
        * g_fogParams.m_scatterStartEnabled.y;
    float sum97 = input.texcoord0.y - ratio29.y;
    float3 power = pow(tex2Dlod(g_rampSampler,
        float4(float2(saturate((length(float3(sum90.x, sum91, sum90.y)) + sum97) / g_rampDepth), 0.5), 0.0, 0.0)).xyz,
        2.2);
    float2 sum96 = input.texcoord0.xz - ratio29.xz;
    float vectorLength3 = length(float3(sum96.x, sum97, sum96.y));
    float value90 = min(vectorLength3, 1.0);
    float sum98 = value90 * value90 * (3.0 - value90 * 2.0)
        * (g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value80, 0.0).x * 12.566371 - 1.0) + 1.0;
    float value91 = min(exp2(-(vectorLength3 + sum97) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float product63 = vectorLength3 * product58 * 1.442695;
    float3 product64 = (exp2(product63) - 1.0) / product58 * sum69 * product42 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float sum99 = lerp(sum98 * (condition58 ? (product62.x + ratio30) / sum95 : ratio30) * power.x, sum87
        * underWaterParticlesSample.x, underWaterParticlesSample.w) * value91 + product64.x;
    float value83;
    float4 refractionMapSample1, refractionMapSample2;

    if (RefractionHighQuality)
    {
        float2 sum83 = value80 - input.sv_position0.xy * g_screen.zw;
        float dotProduct17 = dot(sum83, sum83);
        float4 value81 = min(value65.xyxy,
            max(ratio25.xxyy * (dotProduct17 == 0.0 ? 0.0 : normalize(sum83).xyxy) * g_screen.zwzw + value80.xyxy,
            0.0));
        float4 sum84 = value81 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float2 transformed31 = mul(float4(float3(sum84.zw, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(value81.zw, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat).yw;
        float2 transformed32 = mul(float4(float3(sum84.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(value81.xy, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat).yw;

        refractionMapSample1 = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            input.texcoord0.y < transformed32.x / transformed32.y ? value80 : value81.xy, 0.0);
        refractionMapSample2 = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            input.texcoord0.y < transformed31.x / transformed31.y ? value80 : value81.zw, 0.0);
        value82 = max(refractionMapSample1.w, 0.00001);
        value83 = max(refractionMapSample2.w, 0.00001);
    }
    else
    {
        value83 = value82;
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

    float ratio34 = refractionMapY / value82;
    float refractionMapZ;

    if (RefractionHighQuality)
    {
        refractionMapZ = refractionMapSample2.z;
    }
    else
    {
        refractionMapZ = refractionMapSample.z;
    }

    float ratio35 = refractionMapZ / value83;
    float sum100 = lerp(sum98 * (condition58 ? (product62.y + ratio34) / sum95 : ratio34) * power.y, sum88
        * underWaterParticlesSample.y, underWaterParticlesSample.w) * value91 + product64.y;
    float sum101 = lerp(sum98 * (condition58 ? (product62.z + ratio35) / sum95 : ratio35) * power.z, sum89
        * underWaterParticlesSample.z, underWaterParticlesSample.w) * value91 + product64.z;
    float2 value87;
    float3 reflectionMapXyz;

    if (!SimpleReflection)
    {
        float2 ratio33 = sqrt(max(value70, 1.0)) * (value79.x * g_viewMat[0].xz + value79.z * g_viewMat[2].xz) * 10.0
            / vectorLength1;

        value87 = min(value65, max(input.sv_position0.xy * g_screen.zw + ratio33, 0.0));

        float4 transformed33 = mul(float4(float3(value87 - g_TAAParams.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value87) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
            g_worldReconstructionMat);

        if (length(g_cameraPos.xyz - transformed33.xyz / transformed33.w) < vectorLength1)
        {
            float2 value88 = min(value65, max(product - ratio33 * 0.5, 0.0));
            float4 transformed34 = mul(float4(float3(value88 - g_TAAParams.xy, 1.0
                / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value88) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
                g_worldReconstructionMat);

            value87 = length(g_cameraPos.xyz - transformed34.xyz / transformed34.w) < vectorLength1 ? product : value88;
        }
    }
    else
    {
        float dotProduct21 = dot(-direction6, value79);
        float4 reflectionTextureSample = g_reflectionTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, value79
            * -(dotProduct21 * 2.0) - direction6);

        reflectionMapXyz = g_simpleReflectionIntensity
            * (0.0 >= g_PMREMSettings.z ? exp2(reflectionTextureSample.w * 9.0)
            * (reflectionTextureSample.xyz * reflectionTextureSample.xyz) * 0.125 : reflectionTextureSample.xyz);
    }

    if (!SimpleReflection)
    {
        reflectionMapXyz = g_reflectionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value87, blended2
            * 2.0).xyz;
    }

    float3 sum102 = product43 * value86 + lerp(float3(sum99, sum100, sum101), reflectionMapXyz, product60 * value71);
    float blended5 = lerp(sum101, lerp(sum102.z, ratio24.z * (product61.z + sum89), value63), product30);
    float sum103 = lerp(sum99, lerp(sum102.x, ratio24.x * (product61.x + sum87), value63), product30) * sum76
        + product52.x;
    float sum104 = lerp(sum100, lerp(sum102.y, ratio24.y * (product61.y + sum88), value63), product30) * sum76
        + product52.y;

    output.sv_target0 = float4(min(max(sum103, 0.0), 100.0), min(max(sum104, 0.0), 100.0),
        min(max(blended5 * sum76 + product52.z, 0.0), 100.0), value74);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int4 value1 = value + int4(1, 2, 3, 4);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    int2 value2 = value + int2(5, 6);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.y);
    bool2 condition = -0.49 >= input.position0.xz;
    bool4 condition1 = 0.0 < g_instancingStream.Load(value1.w);
    bool2 condition2 = condition && condition1.yx;
    bool2 condition3 = input.position0.xz >= 0.49;
    bool2 condition4 = condition1.zw && condition3.yx;
    bool condition5 = condition4.x || condition2.y || condition4.y || condition2.x;
    bool4 condition6 = 0.0 < g_instancingStream.Load(value2.x);
    bool condition7 = condition.y && condition.x && condition6.x;
    bool2 condition8 = condition6.yw && condition && condition3.yx;
    float value3 = condition8.y || condition6.z && condition3.y && condition3.x || condition8.x || condition5
        || condition7 ? 1.0 : 0.0;
    float2 sum = input.texcoord0 * value3 + input.position0.xz;
    float4 sum1 = g_instancingStream.Load(value1.z)
        + (sum.y * instancingStreamSample2
        + (sum.x * instancingStreamSample + instancingStreamSample1 * (0.0 * value3 + input.position0.y)));
    float3 transformed = mul(float4(sum1.xyz, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio = transformed.xy / transformed.z;
    bool2 condition9 = ratio >= -1.0;
    bool2 condition10 = 1.0 >= ratio;
    bool condition11 = condition10.y && condition10.x && condition9.y && condition9.x;
    float2 transformed1 = mul(float4(sum1.xyz, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(sum1.xyz, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio1 = transformed2.xy / transformed2.z;
    bool2 condition12 = ratio1 >= -1.0;
    bool2 condition13 = 1.0 >= ratio1;
    bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
    float2 value4 = condition11 ? transformed1 : condition14
        ? mul(float4(sum1.xyz, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value5 = condition11 ? (!condition11 ? -1 : 0) : condition14 ? 1 : !condition11 ? -1 : 0;

    if (!(condition11 || condition14))
    {
        float3 transformed3 = mul(float4(sum1.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio2 = transformed3.xy / transformed3.z;
        bool2 condition15 = ratio2 >= -1.0;
        bool2 condition16 = 1.0 >= ratio2;
        bool condition17 = condition16.y && condition16.x && condition15.y && condition15.x;

        value4 = condition17 ? mul(float4(sum1.xyz, 1.0), g_afCascade3[2].textureMatrix).xy : value4;
        value5 = condition17 ? 2 : value5;
    }

    bool condition18 = value5 >= 0;
    float afAtlasTexture3X;

    if (condition18)
    {
        afAtlasTexture3X = tex2Dlod(g_afAtlasSampler3Sampler, float4(value4, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X = 0.0;
    }

    float value6 = condition18 ? afAtlasTexture3X : 0.0;
    float3 sum2 = sum1.xyz + float3(-1.0, 0.0, 1.0);
    float3 transformed4 = mul(float4(sum2, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio3 = transformed4.xy / transformed4.z;
    bool2 condition19 = ratio3 >= -1.0;
    bool2 condition20 = 1.0 >= ratio3;
    bool condition21 = condition19.y && condition19.x && condition20.y && condition20.x;
    float2 transformed5 = mul(float4(sum2, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed6 = mul(float4(sum2, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio4 = transformed6.xy / transformed6.z;
    bool2 condition22 = ratio4 >= -1.0;
    bool2 condition23 = 1.0 >= ratio4;
    bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
    float2 value7 = condition21 ? transformed5 : condition24 ? mul(float4(sum2, 1.0), g_afCascade3[1].textureMatrix).xy
        : transformed5;
    int value8 = condition21 ? (!condition21 ? -1 : 0) : condition24 ? 1 : !condition21 ? -1 : 0;

    if (!(condition21 || condition24))
    {
        float3 transformed7 = mul(float4(sum2, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio5 = transformed7.xy / transformed7.z;
        bool2 condition25 = ratio5 >= -1.0;
        bool2 condition26 = 1.0 >= ratio5;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;

        value7 = condition27 ? mul(float4(sum2, 1.0), g_afCascade3[2].textureMatrix).xy : value7;
        value8 = condition27 ? 2 : value8;
    }

    bool condition28 = value8 >= 0;
    float afAtlasTexture3X1;

    if (condition28)
    {
        afAtlasTexture3X1 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value7, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X1 = 0.0;
    }

    float value9 = condition28 ? afAtlasTexture3X1 : 0.0;
    float2 sum3 = sum1.xz + float2(1.0, -1.0);
    float3 transformed8 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio6 = transformed8.xy / transformed8.z;
    bool2 condition29 = ratio6 >= -1.0;
    bool2 condition30 = 1.0 >= ratio6;
    bool condition31 = condition29.y && condition29.x && condition30.y && condition30.x;
    float2 transformed9 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed10 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio7 = transformed10.xy / transformed10.z;
    bool2 condition32 = ratio7 >= -1.0;
    bool2 condition33 = 1.0 >= ratio7;
    bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
    float2 value10 = condition31 ? transformed9 : condition34
        ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed9;
    int value11 = condition31 ? (!condition31 ? -1 : 0) : condition34 ? 1 : !condition31 ? -1 : 0;

    if (!(condition31 || condition34))
    {
        float3 transformed11 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed11.xy / transformed11.z;
        bool2 condition35 = ratio8 >= -1.0;
        bool2 condition36 = 1.0 >= ratio8;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;

        value10 = condition37 ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value10;
        value11 = condition37 ? 2 : value11;
    }

    bool condition38 = value11 >= 0;
    float afAtlasTexture3X2;

    if (condition38)
    {
        afAtlasTexture3X2 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value10, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X2 = 0.0;
    }

    float value12 = condition38 ? afAtlasTexture3X2 : 0.0;
    float value13 = min(min(value6, value9), value12);
    float3 transformed12 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio9 = transformed12.xy / transformed12.z;
    bool2 condition39 = ratio9 >= -1.0;
    bool2 condition40 = 1.0 >= ratio9;
    bool condition41 = condition39.y && condition39.x && condition40.y && condition40.x;
    float2 transformed13 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed14 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio10 = transformed14.xy / transformed14.z;
    bool2 condition42 = ratio10 >= -1.0;
    bool2 condition43 = 1.0 >= ratio10;
    bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
    float2 value14 = condition41 ? transformed13 : condition44
        ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[1].textureMatrix).xy : transformed13;
    int value15 = condition41 ? (!condition41 ? -1 : 0) : condition44 ? 1 : !condition41 ? -1 : 0;

    if (!(condition41 || condition44))
    {
        float3 transformed15 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio11 = transformed15.xy / transformed15.z;
        bool2 condition45 = ratio11 >= -1.0;
        bool2 condition46 = 1.0 >= ratio11;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;

        value14 = condition47 ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].textureMatrix).xy : value14;
        value15 = condition47 ? 2 : value15;
    }

    bool condition48 = value15 >= 0;
    float afAtlasTexture3X3;

    if (condition48)
    {
        afAtlasTexture3X3 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value14, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X3 = 0.0;
    }

    float value16 = condition48 ? afAtlasTexture3X3 : 0.0;
    float value17 = max(max(max(value6, value9), value12), value16);
    float3 transformed16 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio12 = transformed16.xy / transformed16.z;
    bool2 condition49 = ratio12 >= -1.0;
    bool2 condition50 = 1.0 >= ratio12;
    bool condition51 = condition49.y && condition49.x && condition50.y && condition50.x;
    float2 transformed17 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed18 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio13 = transformed18.xy / transformed18.z;
    bool2 condition52 = ratio13 >= -1.0;
    bool2 condition53 = 1.0 >= ratio13;
    bool condition54 = condition52.y && condition52.x && condition53.y && condition53.x;
    float2 value18 = condition51 ? transformed17 : condition54
        ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed17;
    int value19 = condition51 ? (!condition51 ? -1 : 0) : condition54 ? 1 : !condition51 ? -1 : 0;

    if (!(condition51 || condition54))
    {
        float3 transformed19 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio14 = transformed19.xy / transformed19.z;
        bool2 condition55 = ratio14 >= -1.0;
        bool2 condition56 = 1.0 >= ratio14;
        bool condition57 = condition55.y && condition55.x && condition56.y && condition56.x;

        value18 = condition57 ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy : value18;
        value19 = condition57 ? 2 : value19;
    }

    bool condition58 = value19 >= 0;
    float afAtlasTexture3X4;

    if (condition58)
    {
        afAtlasTexture3X4 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value18, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X4 = 0.0;
    }

    float value20 = condition58 ? afAtlasTexture3X4 : 0.0;

    output.texcoord0 = sum1;
    output.texcoord1 = float4(0.0, 0.0, abs(max(value17, value20) - min(min(value13, value16), value20)),
        exp2(value3 * 2.0) * instancingStreamSample3.x);
    output.sv_position0 = mul(float4(sum1.xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool FoamEnabled, uniform bool RefractionHighQuality,
    uniform bool SimpleReflection, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float sum1 = input.texcoord0.y - input.texcoord0.w;
    float2 sum = -0.0 + input.texcoord0.xz;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product1 = ratio.y * ratio.x;
    float product11 = g_textureRotation.y * -1.0;
    float2 product12 = g_scrollParameters.xy * g_time.x;
    float dotProduct6 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct7 = dot(input.texcoord0.xz, float2(product11, g_textureRotation.x));
    float sum6 = dotProduct6 * product1 + product12.x;
    float sum7 = dotProduct7 * product1 + product12.y;
    float factor1 = saturate(g_animationInterpolator);
    float3 sum30 = g_cameraPos.xyz - input.texcoord0.xyz;
    float3 direction6 = normalize(sum30);
    float3 gradientX2 = ddx(input.texcoord0.xyz);
    float3 gradientY2 = ddy(input.texcoord0.xyz);
    float factor3 = saturate(dot(normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx),
        direction6));
    float product17 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float value9 = max(g_projMat[0].x, g_projMat[1].y);
    float value10 = max(g_screen.y, g_screen.x);
    float ratio1 = dot((1.0 / value9).xx, length(input.texcoord0.xyz - g_cameraPos.xyz).xx) / value10;
    float product18 = ratio1 * ratio1;
    float value11 = log2(max(sqrt(product18 / (factor3 * (product17 * product17))), 1.0));
    float product19 = saturate(value11 * 0.2 + g_baseWaterRoughness) * saturate(g_scaleParameters.w);
    float value12 = min(value11 * 0.25, 1.0);
    float product20 = value12 * value12;
    float3 transformed = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed.xy / transformed.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed1 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    bool condition6 = condition2 || condition5;
    float2 value27 = condition2 ? transformed1 : condition5
        ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value28 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value29;
    float2 value30;
    int value31;

    if (!condition6)
    {
        float3 transformed3 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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
        bool condition9 = condition7.y && condition7.x && condition8.y && condition8.x;

        value30 = condition9 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy : value27;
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
    float3 transformed25 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_jitteredViewProjMat).xyw;
    float2 ratio21 = transformed25.xy / transformed25.z;
    float2 sum56 = ratio21 * float2(0.5, -0.5) + 0.5;
    float4 transformed26 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio22 = transformed26.xyz / transformed26.w;
    float vectorLength = length(input.texcoord0.xyz - ratio22);
    float factor10 = saturate(vectorLength * (1.0 / g_softDepth));
    float product30 = factor10 * factor10 * (3.0 - factor10 * 2.0);
    float2 sum57 = 1.0 - g_DRRParams.zw;
    float value54 = min(saturate(direction6.y) * 5.0, 1.0);
    float sum58 = g_foamLightingType * ((3.0 - value54 * 2.0) * (value54 * value54) - 1.0) + 1.0;
    float sum65 = -ratio21.y * -3.3333335 + 4.3333335;
    float product35 = min(sum57.x, sum56.x) * g_DRRParams.x;
    float4 product36 = saturate(sum65)
        * g_foamParticles.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float2(product35, min(sum57.y, 0.5 - ratio21.y * 0.3846154) * g_DRRParams.y), 0.0);
    float4 product37 = product36 * product36;
    float4 product38 = sum58 * product37;
    float sum66 = 1.0 - product37.w * sum58;
    float3 sum68 = ratio22 - input.texcoord0.xyz;
    float value64 = dot(sum68, sum68) == 0.0 ? 0.0 : length(sum68);
    float2 value65 = g_DRRParams.xy < 1.0 ? (1.0 - g_DRRParams.zw * 2.0) * g_DRRParams.xy : 1.0;
    bool condition56 = 0.0 != g_fogParams.m_colorEdgeFog.w;
    float value66 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    float3 product40 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float product41 = g_foamLightingType * 0.3;
    float dotProduct14 = dot(direction6, g_sunLight.m_dir);
    float sum69 = 0.27749997 / pow(1.7225001 - dotProduct14 * 1.7, 1.5) + (dotProduct14 * dotProduct14 + 1.0);
    bool2 condition57 = g_sunshineColorMode == float2(1.0, 2.0);
    float3 value67 = condition57.x ? g_sunshineColor.xyz : g_sunLight.m_color.xyz;
    float3 product44 = (condition57.y ? value67 * g_sunshineColor.xyz : value67) * g_HDRParams.y;
    float3 direction10 = normalize(direction6 - g_sunLight.m_dir);
    float dotProduct15 = dot(-g_sunLight.m_dir, direction10);
    float sum70 = 1.0 - g_sunshineGlossiness;
    float value68 = max(sum70 * sum70 + max(0.3 - sqrt(g_sunshineGlossiness) * 1.3, 0.0), 0.01597927);
    float value69 = min(value68 * value68, 1.0);
    float product45 = value69 * value69;
    float product46 = value69 * 0.5;
    float sum71 = 1.0 - value69 * 0.5;
    float sum72 = exp2(dotProduct15 * (dotProduct15 * -5.55473 - 6.98316)) * 0.9800256 + 0.0199744;
    float vectorLength2 = length(float3(sum30.x, -0.0 + g_cameraPos.y, sum30.z));
    float factor17 = saturate((vectorLength2 - 10.0) * 0.011111111);
    float sum73 = g_cameraPos.y / vectorLength2 + exp2(factor17 * factor17 * (3.0 - factor17 * 2.0) * -0.7213475);
    float4 factor18 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value72 = max(factor18.yw, factor18.xz);
    float value73 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value72.y, value72.x) : 0.0;
    float3 sum75 = input.texcoord0.xyz - g_fogParams.m_centerPosition.xyz;
    float dotProduct16 = dot(sum75, sum75);
    float product48 = (0.001 < abs(sum75.y) ? sum75.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio26 = (1.0 - exp2(-product48)) * g_fogParamsView.x / product48;
    float product49 = dotProduct16 * rsqrt(dotProduct16);
    float3 product50 = pow(saturate(dot(normalize(sum75), -g_sunLight.m_dir)), value66)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product51 = max(product49 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio26;
    float blended3 = lerp(1.0
        - min(exp2(-(ratio26 * max(product49 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value73);
    float3 product52 = (g_fogParams.m_colorEdgeFog.xyz * blended3
        + lerp(1.0 - min(exp2(-product51), 1.0), 1.0, value73) * product50) * g_fogParams.m_scatterStartEnabled.y;
    float sum76 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    float value74 = min(0.0, 100.0);
    float product14, product15, product16, value33;
    float2 sum12, sum11;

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

        sum11 = dotProduct6 * product2 + product12.x;
        sum12 = dotProduct7 * product2 + product12.y;
        product14 = log2(min(max(max(dot(gradientX.xy, gradientX.xy), dot(gradientY.xy, gradientY.xy)), 1.0), 65536.0))
            * 0.055555556;
        product15 = (log2(min(max(max(dotProduct, dot(gradientY.zw, gradientY.zw)), 1.0), 65536.0)) * 0.5 + 1.0)
            * 0.11111111;
        product16 = (log2(min(max(max(dot(gradientY1, gradientY1), dotProduct1), 1.0), 65536.0)) * 0.5 + 2.0)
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

    float sum5, dotProduct3, dotProduct4, dotProduct5, value6, value8, value1;
    float2 sum2, product6, sum3, product7, sum16, sum23, sum24, sum28, sum29, sum17;
    float3 direction4;
    float4 flowMap1Sample;

    if (UseAmplitudes || UseFlowmap)
    {
        sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
        product6 = -(g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        sum3 = product6 + input.texcoord0.xz;
        product7 = sum2 * 0.5;

        float2 factor = saturate((g_flowMapParameters.xy * sum3 + product7) / sum2);

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2D(g_flowMapAmplitudesSampler, factor);
            product19 *= flowMap1Sample.x;
        }

        if (UseFlowmap)
        {
            float2 product8 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value = frac(g_flowMapParameters.z * g_time.x);
            float2 sum4 = value + float2(0.5, -0.5);
            float2 product9 = frac(sum4.x) * -product8;
            float2 product10 = value * -product8;

            sum5 = abs(sum4.y) * 2.0;

            float dotProduct2 = dot(product9.yx, g_textureRotation.xy);

            dotProduct3 = dot(product9.yx, float2(product11, g_textureRotation.x));
            dotProduct4 = dot(product10.yx, g_textureRotation.xy);
            dotProduct5 = dot(product10.yx, float2(product11, g_textureRotation.x));

            if (!UseWave2)
            {
                sum16 = dotProduct4 * float2(0.5, 0.4) + sum11;
                sum17 = dotProduct5 * float2(0.5, 0.4) + sum12;

                float2 sum21 = dotProduct2 * float2(0.5, 0.4) + sum11;
                float2 sum22 = dotProduct3 * float2(0.5, 0.4) + sum12;

                sum23 = tex2D(g_normalSampler1Sampler, float2(sum21.x, sum22.x)).yw * 2.0 - 1.0;
                value6 = sqrt(1.0 - dot(sum23.yx, sum23.yx));
                sum24 = tex2D(g_normalSampler2Sampler, float2(sum21.x, sum22.x)).yw * 2.0 - 1.0;

                float2 sum25 = tex2D(g_normalSampler1Sampler, float2(sum16.y, sum17.y)).yw * 2.0 - 1.0;
                float sum26 = 1.0 - dot(sum25.yx, sum25.yx);
                float2 sum27 = tex2D(g_normalSampler2Sampler, float2(sum16.y, sum17.y)).yw * 2.0 - 1.0;

                direction4 = normalize(float3(lerp(sum25.yx, sum27.yx, factor1),
                    lerp(sqrt(sum26), sqrt(1.0 - dot(sum27.yx, sum27.yx)), factor1)));
                sum28 = tex2D(g_normalSampler1Sampler, float2(sum21.y, sum22.y)).yw * 2.0 - 1.0;
                value8 = sqrt(1.0 - dot(sum28.yx, sum28.yx));
                sum29 = tex2D(g_normalSampler2Sampler, float2(sum21.y, sum22.y)).yw * 2.0 - 1.0;
            }

            value1 = dotProduct2 + sum6;
        }
    }

    float value2;

    if (!UseFlowmap && !UseWave2)
    {
        value1 = sum11.x;
    }
    else if (UseFlowmap)
    {
        value2 = dotProduct3 + sum7;
    }

    if (!UseFlowmap && !UseWave2)
    {
        value2 = sum12.x;
    }

    float dotProduct10;
    float3 direction1, value7, direction5;

    if (UseFlowmap || !UseWave2)
    {
        float2 sum13 = tex2D(g_normalSampler1Sampler, float2(value1, value2)).yw * 2.0 - 1.0;
        float sum14 = 1.0 - dot(sum13.yx, sum13.yx);
        float2 sum15 = tex2D(g_normalSampler2Sampler, float2(value1, value2)).yw * 2.0 - 1.0;

        direction1 = normalize(float3(lerp(sum13.yx, sum15.yx, factor1),
            lerp(sqrt(sum14), sqrt(1.0 - dot(sum15.yx, sum15.yx)), factor1)));

        if (!UseWave2)
        {
            float value4;

            if (UseFlowmap)
            {
                value4 = sum16.x;
            }
            else
            {
                value4 = sum11.y;
            }

            float value5;

            if (UseFlowmap)
            {
                value5 = sum17.x;
            }
            else
            {
                value5 = sum12.y;
            }

            float2 sum18 = tex2D(g_normalSampler1Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float sum19 = 1.0 - dot(sum18.yx, sum18.yx);
            float2 sum20 = tex2D(g_normalSampler2Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float3 direction3 = normalize(float3(lerp(sum18.yx, sum20.yx, factor1),
                lerp(sqrt(sum19), sqrt(1.0 - dot(sum20.yx, sum20.yx)), factor1)));

            if (UseFlowmap)
            {
                value7 = lerp(direction3,
                    normalize(float3(lerp(sum23.yx, sum24.yx, factor1),
                    lerp(value6, sqrt(1.0 - dot(sum24.yx, sum24.yx)), factor1))), sum5);
            }
            else
            {
                value7 = direction1;
            }

            dotProduct10 = dot(float2(g_textureRotation.x, product11), value7.xy);

            if (UseFlowmap)
            {
                direction3 = lerp(direction4,
                    normalize(float3(lerp(sum28.yx, sum29.yx, factor1),
                    lerp(value8, sqrt(1.0 - dot(sum29.yx, sum29.yx)), factor1))), sum5);
            }

            direction5 = normalize(float3(dot(float2(g_textureRotation.x, product11), direction3.xy), direction3.z,
                dot(g_textureRotation.yx, direction3.xy)));
        }
    }

    float factor2, product25, sum36, product27, product28, sum35;
    float2 factor4;
    float4 flowMap1Sample1;

    if (UseWave2)
    {
        float2 product13 = g_scrollParameters.zw * g_time.x;

        factor2 = saturate(g_animationInterpolator2);

        float2 ratio2 = 1.0 / g_scaleParameters2.xz;
        float product21 = ratio2.y * ratio2.x;

        product25 = g_textureRotation.w * -1.0;
        sum35 = dot(input.texcoord0.xz, g_textureRotation.zw) * product21 + product13.x;
        sum36 = dot(input.texcoord0.xz, float2(product25, g_textureRotation.z)) * product21 + product13.y;

        float product26 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;
        float value19 = log2(max(sqrt(product18 / (factor3 * (product26 * product26))), 1.0));

        product27 = saturate(value19 * 0.2 + g_baseWaterRoughness2) * saturate(g_scaleParameters2.w);

        float value20 = min(value19 * 0.25, 1.0);

        product28 = value20 * value20;

        if (UseAmplitudes || UseFlowmap)
        {
            factor4 = saturate((g_flowMapParameters2.xy * sum3 + product7) / sum2);

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2D(g_flowMapAmplitudesSampler, factor4);
            }
        }
    }

    if (UseFlowmap)
    {
        sum6 += dotProduct4;
        sum7 += dotProduct5;
    }

    float2 sum8 = tex2D(g_normalSampler1Sampler, float2(sum6, sum7)).yw * 2.0 - 1.0;
    float sum9 = 1.0 - dot(sum8.yx, sum8.yx);
    float2 sum10 = tex2D(g_normalSampler2Sampler, float2(sum6, sum7)).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(lerp(sum8.yx, sum10.yx, factor1),
        lerp(sqrt(sum9), sqrt(1.0 - dot(sum10.yx, sum10.yx)), factor1)));

    if (UseFlowmap)
    {
        direction = lerp(direction, direction1, sum5);
    }

    float dotProduct8 = dot(float2(g_textureRotation.x, product11), direction.xy);
    float dotProduct9 = dot(g_textureRotation.yx, direction.xy);
    float3 direction2 = normalize(float3(dotProduct8, direction.z, dotProduct9));

    if (UseWave2)
    {
        if (UseAmplitudes)
        {
            product19 = saturate(product19 + flowMap1Sample1.y * product27);
        }
        else
        {
            product19 = min(product19 + product27, 1.0);
        }
    }

    float value52;
    float2 value51;

    if (!condition11)
    {
        float2 sum48 = g_cameraPos.xz - sum;
        float ratio8 = length(float3(sum48.x, g_cameraPos.y - sum1, sum48.y)) / value9 / (value10 * 0.125);
        float value34 = max(ratio8 * 2.0, 0.1);
        float product29 = value34 * 0.0;
        float sum50 = product29 + sum1;
        float2 sum51 = product29 + sum;
        float2 sum49 = value34 + sum;
        float3 transformed5 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio9 = transformed5.xy / transformed5.z;
        bool2 condition12 = ratio9 >= -1.0;
        bool2 condition13 = 1.0 >= ratio9;
        bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
        float2 transformed6 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio10 = transformed7.xy / transformed7.z;
        bool2 condition15 = ratio10 >= -1.0;
        bool2 condition16 = 1.0 >= ratio10;
        bool condition17 = condition15.y && condition15.x && condition16.y && condition16.x;
        float2 value35 = condition14 ? transformed6 : condition17
            ? mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value36 = condition14 ? (!condition14 ? -1 : 0) : condition17 ? 1 : !condition14 ? -1 : 0;
        float value37;

        if (!(condition14 || condition17))
        {
            float3 transformed8 = mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value35 = condition20 ? mul(float4(float3(sum49.x, sum50, sum51.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value35;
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

        float3 transformed15 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio15 = transformed15.xy / transformed15.z;
        bool2 condition32 = ratio15 >= -1.0;
        bool2 condition33 = 1.0 >= ratio15;
        bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
        float2 transformed16 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio16 = transformed17.xy / transformed17.z;
        bool2 condition35 = ratio16 >= -1.0;
        bool2 condition36 = 1.0 >= ratio16;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        float2 value43 = condition34 ? transformed16 : condition37
            ? mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value44 = condition34 ? (!condition34 ? -1 : 0) : condition37 ? 1 : !condition34 ? -1 : 0;
        float value45;

        if (!(condition34 || condition37))
        {
            float3 transformed18 = mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value43 = condition40 ? mul(float4(float3(sum51.x, sum50, sum49.y), 1.0), g_afCascade3[2].textureMatrix).xy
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

        float2 sum52 = sum - value34 * 1.0;
        float3 transformed10 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio12 = transformed10.xy / transformed10.z;
        bool2 condition22 = ratio12 >= -1.0;
        bool2 condition23 = 1.0 >= ratio12;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed11 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio13 = transformed12.xy / transformed12.z;
        bool2 condition25 = ratio13 >= -1.0;
        bool2 condition26 = 1.0 >= ratio13;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
        float2 value39 = condition24 ? transformed11 : condition27
            ? mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value40 = condition24 ? (!condition24 ? -1 : 0) : condition27 ? 1 : !condition24 ? -1 : 0;
        float value41;

        if (!(condition24 || condition27))
        {
            float3 transformed13 = mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value39 = condition30 ? mul(float4(float3(sum52.x, sum50, sum51.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value39;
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

        float3 transformed20 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio18 = transformed20.xy / transformed20.z;
        bool2 condition42 = ratio18 >= -1.0;
        bool2 condition43 = 1.0 >= ratio18;
        bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
        float2 transformed21 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio19 = transformed22.xy / transformed22.z;
        bool2 condition45 = ratio19 >= -1.0;
        bool2 condition46 = 1.0 >= ratio19;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        float2 value47 = condition44 ? transformed21 : condition47
            ? mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value48 = condition44 ? (!condition44 ? -1 : 0) : condition47 ? 1 : !condition44 ? -1 : 0;
        float value49;

        if (!(condition44 || condition47))
        {
            float3 transformed23 = mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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
            bool condition50 = condition48.y && condition48.x && condition49.y && condition49.x;

            value47 = condition50 ? mul(float4(float3(sum51.x, sum50, sum52.y), 1.0), g_afCascade3[2].textureMatrix).xy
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

        float sum53 = (condition21 ? value38 : 0.0) - (condition31 ? value42 : 0.0);
        float sum54 = (condition41 ? value46 : 0.0) - (condition51 ? value50 : 0.0);
        float3 direction9 = normalize(float3(0.0 * sum54 - value34 * sum53, 0.0 * sum53 - sum54 * value34, value34
            * value34 + -0.0));
        float dotProduct13 = dot(direction9.xy, direction9.xy);

        value51 = direction9.xy;
        value52 = (dotProduct13 < 0.1 ? dotProduct13 : 1.0) * direction9.z;
    }
    else
    {
        if (!UseWave2)
        {
            value33 = 0.0;
        }

        value51 = 0.0;
        value52 = 0.0;
    }

    float sum55 = product19 + 0.0;
    float sum77, sum34, value14, value15, dotProduct11, dotProduct12, sum32, sum31;
    float2 sum42, sum43;
    float3 direction7, direction8;

    if (UseWave2)
    {
        float value3 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));

        sum31 = product20 * (0.0 - dotProduct9 * value3) + direction2.z;
        sum32 = product20 * (0.0 - dotProduct8 * value3) + direction2.x;
        sum77 = product20 * (1.0 - direction.z * value3) + direction2.y;

        if (UseFlowmap)
        {
            float2 product22 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value13 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum33 = value13 + float2(0.5, -0.5);
            float2 product23 = -product22 * frac(sum33.x);
            float2 product24 = -product22 * value13;

            sum34 = abs(sum33.y) * 2.0;

            float sum40 = dot(product23.yx, g_textureRotation.zw) + sum35;
            float sum41 = dot(product23.yx, float2(product25, g_textureRotation.z)) + sum36;

            sum42 = tex2D(g_normalSampler21Sampler, float2(sum40, sum41)).yw * 2.0 - 1.0;
            value15 = sqrt(1.0 - dot(sum42.yx, sum42.yx));
            sum43 = tex2D(g_normalSampler22Sampler, float2(sum40, sum41)).yw * 2.0 - 1.0;
            sum35 += dot(product24.yx, g_textureRotation.zw);
            sum36 += dot(product24.yx, float2(product25, g_textureRotation.z));
        }

        float2 sum37 = tex2D(g_normalSampler21Sampler, float2(sum35, sum36)).yw * 2.0 - 1.0;
        float sum38 = 1.0 - dot(sum37.yx, sum37.yx);
        float2 sum39 = tex2D(g_normalSampler22Sampler, float2(sum35, sum36)).yw * 2.0 - 1.0;

        direction8 = normalize(float3(lerp(sum37.yx, sum39.yx, factor2),
            lerp(sqrt(sum38), sqrt(1.0 - dot(sum39.yx, sum39.yx)), factor2)));

        if (!UseFlowmap)
        {
            dotProduct11 = dot(float2(g_textureRotation.z, product25), direction8.xy);
            dotProduct12 = dot(g_textureRotation.wz, direction8.xy);
            value14 = rsqrt(dot(float3(dotProduct11, direction8.z, dotProduct12),
                float3(dotProduct11, direction8.z, dotProduct12)));
        }
    }
    else
    {
        direction7 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value7.z, dot(g_textureRotation.yx, value7.xy))), product14), direction5,
            product15), float3(0.0, 1.0, 0.0), product16), float3(0.0, 1.0, 0.0), product20));
    }

    float ratio4;
    float2 ratio3, sum47;

    if (UseWave2)
    {
        float value16, value17;
        float3 blended;

        if (UseFlowmap)
        {
            blended = lerp(direction8,
                normalize(float3(lerp(sum42.yx, sum43.yx, factor2),
                lerp(value15, sqrt(1.0 - dot(sum43.yx, sum43.yx)), factor2))), sum34);
            dotProduct11 = dot(float2(g_textureRotation.z, product25), blended.xy);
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

        float sum44 = product28 * (value21 + 0.0) + value18.x;
        float sum45 = product28 * (value23 + 1.0) + normalize(float3(dotProduct11, value16, dotProduct12)).y;
        float sum46 = product28 * (value22 + 0.0) + value18.y;
        float value24;

        if (UseFlowmap)
        {
            value24 = sum44;
        }
        else
        {
            value24 = sum46;
        }

        float value25;

        if (UseFlowmap)
        {
            value25 = sum46;
        }
        else
        {
            value25 = sum44;
        }

        float2 value26;

        if (UseFlowmap)
        {
            value26 = normalize(float3(sum44, sum45, sum46)).xz;
        }
        else
        {
            value26 = normalize(float3(sum46, sum45, sum44)).xz;
        }

        ratio4 = normalize(float3(value24, sum45, value25)).y / max(g_scaleParameters2.w, 0.00001);
        ratio3 = value26 / 1.0;

        if (UseAmplitudes)
        {
            sum47 = flowMap1Sample1.y * (ratio3 + -0.0) + 0.0;
        }
    }

    float vectorLength1, value70;

    if (!SimpleReflection)
    {
        vectorLength1 = length(sum30);
        value70 = min(g_projMat[0].x, g_projMat[1].y);
    }

    float2 value53;

    if (SimpleReflection && (FoamEnabled && (UseWave2 || !UseAmplitudes && !UseFlowmap) || !FoamEnabled && !UseWave2)
        || !SimpleReflection && (UseAmplitudes && (FoamEnabled || !UseFlowmap && UseWave2) || FoamEnabled && UseFlowmap
        && UseWave2))
    {
        value53 = min(sum56, sum57);
    }

    float product33, factor16, sum67, product47;
    float3 value57;

    if (FoamEnabled)
    {
        float2 sum59 = sum * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor13 = saturate((abs(mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_worldToPlane).xz) - 0.5)
            * -19.999996);
        float2 product32 = factor13 * factor13 * (3.0 - factor13 * 2.0);

        product33 = product32.y * product32.x;

        float value58;

        if (!condition6)
        {
            float3 transformed27 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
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

            value27 = condition54 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value27;
            value28 = condition54 ? 2 : value28;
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
        float2 sum64 = sum - ratio22.xz;
        float factor15 = saturate(1.0 / (g_foamSoftDepth + 0.3) * length(float3(sum64.x, sum1 - ratio22.y, sum64.y)));
        float product34 = factor15 * factor15 * (3.0 - factor15 * 2.0);
        float factor11, factor12;
        float4 blended1;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 sum60 = product6 + sum;

            factor11 = saturate((sum60.x + product7.x) / sum2.x);
            factor12 = saturate((product7.y - sum60.y * 1.0) / sum2.y);

            if (UseFlowmap)
            {
                float2 product31 = (tex2D(g_flowMapDirectionsSampler, float2(factor11, factor12)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;
                float value55 = frac(g_foamScrollAndFlowParameters.z * g_time.x);
                float2 sum61 = value55 + float2(0.5, -0.5);
                float value56 = frac(sum61.x);
                float sum62 = abs(sum61.y) * 2.0;

                blended1 = lerp(tex2D(g_coastFoamSampler, sum59 - product31.yx * value55),
                    tex2D(g_coastFoamSampler, sum59 - product31.yx * value56), sum62);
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
            coastFoamMapSample = tex2D(g_coastFoamSampler, sum59);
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

        float sum63 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum63 -= 1.0;
        }

        factor16 = saturate(product33 * saturate(sum63 * g_foamContrastScale.x) * product34 + sum58 * product34
            * value60);
        sum67 = factor16 * sum66 + product38.w;

        float sum74 = 1.0 - sum67;

        product47 = sum74 * sum74;
    }

    float value61;

    if (SimpleReflection && (FoamEnabled && (UseWave2 || !UseAmplitudes && !UseFlowmap) || !FoamEnabled && !UseWave2)
        || !SimpleReflection && (UseAmplitudes && (FoamEnabled || !UseFlowmap && UseWave2) || FoamEnabled && UseFlowmap
        && UseWave2))
    {
        value61 = value53.y;
    }
    else
    {
        value61 = min(sum57.y, sum56.y);
    }

    if (SimpleReflection && (FoamEnabled && (UseWave2 || !UseAmplitudes && !UseFlowmap) || !FoamEnabled && !UseWave2)
        || !SimpleReflection && (UseAmplitudes && (FoamEnabled || !UseFlowmap && UseWave2) || FoamEnabled && UseFlowmap
        && UseWave2))
    {
        product35 = value53.x * g_DRRParams.x;
    }

    float4 underWaterSample = g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float2(product35, value61 * g_DRRParams.y), 0.0);
    float3 value62;

    if (FoamEnabled)
    {
        value62 = factor16 * (g_foamColored ? product33 * value57 : 1.0) * sum66 + product38.xyz;
    }
    else
    {
        value62 = product38.xyz;
        sum67 = product37.w * sum58;
    }

    float value63;

    if (FoamEnabled)
    {
        value63 = sum67;
    }
    else
    {
        value63 = product38.w;
    }

    float3 ratio24 = value62 / (sum67 + 1e-06);
    float3 product42 = (underWaterSample.y * 0.75 + 0.25) * (saturate(-g_sunLight.m_dir.y) * product40);
    float product43 = underWaterSample.y * g_sunshineIntensity;
    float blended2 = lerp(min(max(saturate(sum55) * g_roughnessScale, 0.001), 0.95), 0.95, saturate(value63 * 50.0));
    float value76;

    if (UseWave2)
    {
        value76 = normalize(float3(sum32, sum77, sum31)).y;
    }
    else
    {
        value76 = direction7.y;
    }

    float2 value75;

    if (UseWave2)
    {
        value75 = normalize(float3(sum32, sum77, sum31)).xz;
    }
    else
    {
        value75 = direction7.zx;
    }

    float ratio28 = value76 / max(g_scaleParameters.w, 0.00001);
    float2 ratio27 = value75 / 1.0;
    float product39;

    if (!FoamEnabled)
    {
        product39 = sum66 * sum66;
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

    float3 value78, product53;

    if (UseAmplitudes)
    {
        float sum79 = flowMap1Sample.x * (ratio28 - 1.0) + 1.0;
        float2 sum78 = flowMap1Sample.x * (ratio27 + -0.0) + 0.0;
        float3 value77;

        if (!UseWave2)
        {
            value77 = normalize(float3(sum78.y, sum79, sum78.x));
        }
        else
        {
            value77 = normalize(float3(sum78.x, sum79, sum78.y));
        }

        product53 = flowMap1Sample.x * value77;

        if (UseWave2)
        {
            value78 = product53 + normalize(float3(sum47.x, flowMap1Sample1.y * (ratio4 - 1.0) + 1.0, sum47.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value78 = normalize(float3(ratio27.x, ratio28, ratio27.y)) + normalize(float3(ratio3.x, ratio4, ratio3.y));
    }

    float2 sum81, sum80;
    float3 direction11;

    if (UseWave2)
    {
        direction11 = normalize(value78 + float3(0.0, 0.00001, 0.0));
        sum81 = direction11.xz + value51;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product53 = normalize(float3(ratio27.y, ratio28, ratio27.x));
        }

        sum80 = product53.xz + value51 * value33 + 0.0;
    }

    float3 value79;

    if (UseWave2)
    {
        value79 = normalize(float3(sum81.x, direction11.y + value52, sum81.y));
    }
    else
    {
        value79 = normalize(float3(sum80.x, product53.y + value52 * value33 + 0.00001, sum80.y));
    }

    float2 sum82 = ratio22.xz - value79.xz * g_DRRParams.xy * 0.25 * value64;
    float3 transformed29 = mul(float4(float3(sum82.x, -0.0 * value64 + ratio22.y, sum82.y), 1.0),
        g_jitteredViewProjMat).xyw;
    float2 value80 = min(value65,
        max(saturate(transformed29.xy / transformed29.z * float2(0.5, -0.5) + 0.5) * g_DRRParams.xy, 0.0));
    float4 transformed30 = mul(float4(float3(value80 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(value80, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio29 = transformed30.xyz / transformed30.w;

    if (input.texcoord0.y < ratio29.y)
    {
        value80 = product;
        ratio29 = ratio22;
    }

    float dotProduct19 = dot(-g_sunLight.m_dir, value79);
    float3 product57 = saturate((product41 + dotProduct19) / (product41 + 1.0)) * product40 * underWaterSample.y;
    float sum87 = max(dot(g_sh9[0].wyz, value79) + g_sh9[0].x, 0.0001) * value79.y + product57.x;
    float sum88 = max(dot(g_sh9[1].wyz, value79) + g_sh9[1].x, 0.0001) * value79.y + product57.y;
    float sum89 = max(dot(g_sh9[2].wyz, value79) + g_sh9[2].x, 0.0001) * value79.y + product57.z;
    float factor20 = saturate(dotProduct19);
    float dotProduct20 = dot(value79, direction6);
    float factor21 = saturate(dot(value79, direction10));
    float sum92 = (factor21 * product45 - factor21) * factor21 + 1.0;
    float ratio32 = product45 / (sum92 * sum92 * 3.1415925);
    float sum93 = (abs(dotProduct20) * sum71 + product46) * (factor20 * sum71 + product46) + 1.1755e-38;
    float3 value86 = min(max(product44 * (factor20 * (ratio32 * (0.25 / sum93) * sum72)), 0.0), 200000.0);
    float sum94 = 1.0 - abs(dotProduct20);
    float product59 = sum94 * sum94;
    float product60 = (sum94 * (product59 * product59) * (saturate(sum73) - 0.0204) + 0.0204) * (1.0 - blended2);
    float3 product61 = product43 * value86 * g_foamLightingType * product60;

    if (!RefractionHighQuality)
    {
        if (input.texcoord0.y < ratio29.y)
        {
            value80 = product;
        }
        else
        {
            ratio22 = ratio29;
        }

        ratio29 = ratio22;
    }

    float4 refractionMapSample = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value80, 0.0);
    float value82 = max(refractionMapSample.w, 0.00001);
    float ratio30 = refractionMapSample.x / value82;
    float4 factor19 = saturate((ratio29.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value84 = max(factor19.yw, factor19.xz);
    float sum86 = ratio29.y - g_fogParams.m_centerPosition.y;
    float2 sum85 = ratio29.xz - g_fogParams.m_centerPosition.xz;
    float dotProduct18 = dot(float3(sum85.x, sum86, sum85.y), float3(sum85.x, sum86, sum85.y));
    float product54 = (0.001 < abs(sum86) ? sum86 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio31 = (1.0 - exp2(-product54)) * g_fogParamsView.x / product54;
    float product55 = dotProduct18 * rsqrt(dotProduct18);
    float3 product56 = pow(saturate(dot(normalize(float3(sum85.x, sum86, sum85.y)), -g_sunLight.m_dir)), value66)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float value85 = max(product55 - g_fogParams.m_scatterStartEnabled.x, 0.0);
    float sum91 = ratio29.y - input.texcoord0.y;
    float2 sum90 = ratio29.xz - input.texcoord0.xz;
    float4 underWaterParticlesSample = g_underWaterParticles.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        value80, 0.0);
    float product58 = (normalize(float3(sum90.x, sum91, sum90.y)).y - 1.0) * g_fogColorAndInvDepth.w;
    float value89 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - ratio29.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value84.y, value84.x) : 0.0;
    float blended4 = lerp(1.0
        - min(exp2(-(ratio31 * max(product55 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value89);
    float sum95 = 1.0 - blended4 * g_fogParams.m_scatterStartEnabled.y;
    bool condition58 = sum95 >= 0.01;
    float3 product62 = -(g_fogParams.m_colorEdgeFog.xyz * blended4
        + lerp(1.0 - min(exp2(-(value85 * ratio31)), 1.0), 1.0, value89) * product56)
        * g_fogParams.m_scatterStartEnabled.y;
    float sum97 = input.texcoord0.y - ratio29.y;
    float3 power = pow(tex2Dlod(g_rampSampler,
        float4(float2(saturate((length(float3(sum90.x, sum91, sum90.y)) + sum97) / g_rampDepth), 0.5), 0.0, 0.0)).xyz,
        2.2);
    float2 sum96 = input.texcoord0.xz - ratio29.xz;
    float vectorLength3 = length(float3(sum96.x, sum97, sum96.y));
    float value90 = min(vectorLength3, 1.0);
    float sum98 = value90 * value90 * (3.0 - value90 * 2.0)
        * (g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value80, 0.0).x * 12.566371 - 1.0) + 1.0;
    float value91 = min(exp2(-(vectorLength3 + sum97) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float product63 = vectorLength3 * product58 * 1.442695;
    float3 product64 = (exp2(product63) - 1.0) / product58 * sum69 * product42 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float sum99 = lerp(sum98 * (condition58 ? (product62.x + ratio30) / sum95 : ratio30) * power.x, sum87
        * underWaterParticlesSample.x, underWaterParticlesSample.w) * value91 + product64.x;
    float value83;
    float4 refractionMapSample1, refractionMapSample2;

    if (RefractionHighQuality)
    {
        float2 sum83 = value80 - input.sv_position0.xy * g_screen.zw;
        float dotProduct17 = dot(sum83, sum83);
        float4 value81 = min(value65.xyxy,
            max(ratio25.xxyy * (dotProduct17 == 0.0 ? 0.0 : normalize(sum83).xyxy) * g_screen.zwzw + value80.xyxy,
            0.0));
        float4 sum84 = value81 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float2 transformed31 = mul(float4(float3(sum84.zw, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(value81.zw, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat).yw;
        float2 transformed32 = mul(float4(float3(sum84.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(value81.xy, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat).yw;

        refractionMapSample1 = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            input.texcoord0.y < transformed32.x / transformed32.y ? value80 : value81.xy, 0.0);
        refractionMapSample2 = g_refractionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            input.texcoord0.y < transformed31.x / transformed31.y ? value80 : value81.zw, 0.0);
        value82 = max(refractionMapSample1.w, 0.00001);
        value83 = max(refractionMapSample2.w, 0.00001);
    }
    else
    {
        value83 = value82;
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

    float ratio34 = refractionMapY / value82;
    float refractionMapZ;

    if (RefractionHighQuality)
    {
        refractionMapZ = refractionMapSample2.z;
    }
    else
    {
        refractionMapZ = refractionMapSample.z;
    }

    float ratio35 = refractionMapZ / value83;
    float sum100 = lerp(sum98 * (condition58 ? (product62.y + ratio34) / sum95 : ratio34) * power.y, sum88
        * underWaterParticlesSample.y, underWaterParticlesSample.w) * value91 + product64.y;
    float sum101 = lerp(sum98 * (condition58 ? (product62.z + ratio35) / sum95 : ratio35) * power.z, sum89
        * underWaterParticlesSample.z, underWaterParticlesSample.w) * value91 + product64.z;
    float2 value87;
    float3 reflectionMapXyz;

    if (!SimpleReflection)
    {
        float2 ratio33 = sqrt(max(value70, 1.0)) * (value79.x * g_viewMat[0].xz + value79.z * g_viewMat[2].xz) * 10.0
            / vectorLength1;

        value87 = min(value65, max(input.sv_position0.xy * g_screen.zw + ratio33, 0.0));

        float4 transformed33 = mul(float4(float3(value87 - g_TAAParams.xy, 1.0
            / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value87) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
            g_worldReconstructionMat);

        if (length(g_cameraPos.xyz - transformed33.xyz / transformed33.w) < vectorLength1)
        {
            float2 value88 = min(value65, max(product - ratio33 * 0.5, 0.0));
            float4 transformed34 = mul(float4(float3(value88 - g_TAAParams.xy, 1.0
                / tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value88) * g_DRRParams.xy, 0.0, 0.0)).x), 1.0),
                g_worldReconstructionMat);

            value87 = length(g_cameraPos.xyz - transformed34.xyz / transformed34.w) < vectorLength1 ? product : value88;
        }
    }
    else
    {
        float dotProduct21 = dot(-direction6, value79);
        float4 reflectionTextureSample = g_reflectionTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, value79
            * -(dotProduct21 * 2.0) - direction6);

        reflectionMapXyz = g_simpleReflectionIntensity
            * (0.0 >= g_PMREMSettings.z ? exp2(reflectionTextureSample.w * 9.0)
            * (reflectionTextureSample.xyz * reflectionTextureSample.xyz) * 0.125 : reflectionTextureSample.xyz);
    }

    if (!SimpleReflection)
    {
        reflectionMapXyz = g_reflectionMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value87, blended2
            * 2.0).xyz;
    }

    float3 sum102 = product43 * value86 + lerp(float3(sum99, sum100, sum101), reflectionMapXyz, product60 * value71);
    float blended5 = lerp(sum101, lerp(sum102.z, ratio24.z * (product61.z + sum89), value63), product30);
    float sum103 = lerp(sum99, lerp(sum102.x, ratio24.x * (product61.x + sum87), value63), product30) * sum76
        + product52.x;
    float sum104 = lerp(sum100, lerp(sum102.y, ratio24.y * (product61.y + sum88), value63), product30) * sum76
        + product52.y;

    output.sv_target0 = float4(min(max(sum103, 0.0), 100.0), min(max(sum104, 0.0), 100.0),
        min(max(blended5 * sum76 + product52.z, 0.0), 100.0), value74);

    return output;
}

[domain("tri")]
fxo_tess_output_145 fxo_entry4(fxo_tess_patch_145 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_145, 3> vertices, uniform bool UseAmplitudes, uniform bool UseFlowmap,
    uniform bool UseWave2)
{
    fxo_tess_output_145 output;
    float3 sum = vertices[2].field0.xyz * domainLocation.z
        + (vertices[0].field0.xyz * domainLocation.x + domainLocation.y * vertices[1].field0.xyz);
    float4 sum1 = vertices[2].field1 * domainLocation.z
        + (vertices[0].field1 * domainLocation.x + domainLocation.y * vertices[1].field1);
    float4 waterDepthSample = tex2Dlod(g_waterDepthSampler,
        float4(mul(float4(sum, 1.0), g_positionToTexture).xz, 0.0, 0.0));
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product = ratio.y * ratio.x;
    float product5 = g_textureRotation.y * -1.0;
    float value2 = sqrt(sum1.w / (sum1.z * 5.0 + 1.0));
    float value3 = max(log2(value2 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
    float2 product7 = g_scrollParameters.xy * g_time.x;
    float sum5 = dot(sum.xz, g_textureRotation.xy) * product + product7.x;
    float sum6 = dot(sum.xz, float2(product5, g_textureRotation.x)) * product + product7.y;
    float3 transformed = mul(float4(sum, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio2 = transformed.xy / transformed.z;
    bool2 condition = ratio2 >= -1.0;
    bool2 condition1 = 1.0 >= ratio2;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed1 = mul(float4(sum, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(sum, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio3 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio3 >= -1.0;
    bool2 condition4 = 1.0 >= ratio3;
    bool condition5 = condition4.y && condition4.x && condition3.y && condition3.x;
    float2 value7 = condition2 ? transformed1 : condition5 ? mul(float4(sum, 1.0), g_afCascade3[1].textureMatrix).xy
        : transformed1;
    int value8 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value9;

    if (!(condition2 || condition5))
    {
        float3 transformed3 = mul(float4(sum, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio4 = transformed3.xy / transformed3.z;
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio4)))
        {
            value9 = 1.0;
        }
        else
        {
            float2 factor2 = saturate((abs(ratio4) - 0.8) * 5.263158);

            value9 = 1.0 - max(factor2.y, factor2.x);
        }

        bool2 condition6 = ratio4 >= -1.0;
        bool2 condition7 = 1.0 >= ratio4;
        bool condition8 = condition7.y && condition7.x && condition6.y && condition6.x;

        value7 = condition8 ? mul(float4(sum, 1.0), g_afCascade3[2].textureMatrix).xy : value7;
        value8 = condition8 ? 2 : value8;
    }
    else
    {
        value9 = 1.0;
    }

    bool condition9 = value8 >= 0;
    float value10;

    if (condition9)
    {
        value10 = value9 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value7, 0.0, 0.0)).x;
    }
    else
    {
        value10 = 0.0;
    }

    float2 factor3 = saturate((abs(mul(float4(sum, 1.0), g_worldToPlane).xz) - 0.5) * -19.999996);
    float2 product14 = factor3 * factor3 * (3.0 - factor3 * 2.0);
    float2 product16 = (waterDepthSample.z * 0.000015258789 + (waterDepthSample.y * 0.00390625 + waterDepthSample.x))
        * float2(16.0, -16.0);

    output.field1 = sum1;

    float sum7, value4, sum8;
    float2 sum2, sum3, product1, factor, sum4, product3, sum9;
    float4 waveHeightMapTexture1Sample;

    if (UseAmplitudes || UseFlowmap)
    {
        sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
        sum3 = sum.xz - (g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        product1 = sum2 * 0.5;
        factor = saturate((g_flowMapParameters.xy * sum3 + product1) / sum2);

        if (UseFlowmap)
        {
            float2 product2 = (tex2Dlod(g_flowMapDirectionsSampler, float4(factor, 0.0, 0.0)).yw * 2.0 - 1.0)
                * g_flowMapParameters.w;
            float value = frac(g_flowMapParameters.z * g_time.x);

            sum4 = value + float2(0.5, -0.5);
            product3 = -product2 * frac(sum4.x);

            float2 product4 = -product2 * value;

            sum7 = dot(product4.yx, g_textureRotation.xy) + sum5;
            sum8 = dot(product4.yx, float2(product5, g_textureRotation.x)) + sum6;
            waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum7, sum8), 0.0, value3));

            if (UseWave2)
            {
                value4 = frac(g_flowMapParameters2.z * g_time.x);
                sum9 = value4 + float2(0.5, -0.5);
            }
        }
    }

    float value5, blended1;
    float2 ratio1;

    if (UseWave2)
    {
        float product6 = g_textureRotation.w * -1.0;
        float2 product8 = g_scrollParameters.zw * g_time.x;

        ratio1 = 1.0 / g_scaleParameters2.xz;

        float product9 = ratio1.y * ratio1.x;
        float value6 = max(log2(value2 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
        float sum10 = dot(sum.xz, g_textureRotation.zw) * product9 + product8.x;
        float sum11 = dot(sum.xz, float2(product6, g_textureRotation.z)) * product9 + product8.y;
        float sum12, sum13;
        float2 product11;
        float4 waveHeightMapTexture21Sample;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 factor1 = saturate((g_flowMapParameters2.xy * sum3 + product1) / sum2);

            if (UseFlowmap)
            {
                float2 product10 = (tex2Dlod(g_flowMapDirectionsSampler, float4(factor1, 0.0, 0.0)).yw * 2.0 - 1.0)
                    * g_flowMapParameters2.w;

                product11 = -product10 * frac(sum9.x);

                float2 product12 = value4 * -product10;

                sum12 = dot(product12.yx, g_textureRotation.zw) + sum10;
                sum13 = dot(product12.yx, float2(product6, g_textureRotation.z)) + sum11;
                waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                    float4(float2(sum12, sum13), 0.0, value6));
            }

            if (UseAmplitudes)
            {
                value5 = tex2Dlod(g_flowMapAmplitudesSampler, float4(factor1, 0.0, 0.0)).y * g_scaleParameters2.w;
            }
        }

        if (!UseAmplitudes)
        {
            value5 = g_scaleParameters2.w;
        }

        if (UseFlowmap)
        {
            sum10 += dot(product11.yx, g_textureRotation.zw);
            sum11 += dot(product11.yx, float2(product6, g_textureRotation.z));
        }

        blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum10, sum11), 0.0, value6)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum10, sum11), 0.0, value6)).w
            * 2.0 - 1.0, g_animationInterpolator2);

        if (UseFlowmap)
        {
            blended1 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum12, sum13), 0.0, value6)).w * 2.0 - 1.0,
                g_animationInterpolator2), blended1, abs(sum9.y) * 2.0);
        }
    }

    float value1;

    if (UseAmplitudes)
    {
        value1 = tex2Dlod(g_flowMapAmplitudesSampler, float4(factor, 0.0, 0.0)).x * g_scaleParameters.w;
    }
    else
    {
        value1 = g_scaleParameters.w;
    }

    if (UseFlowmap)
    {
        sum5 += dot(product3.yx, g_textureRotation.xy);
        sum6 += dot(product3.yx, float2(product5, g_textureRotation.x));
    }

    float blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum5, sum6), 0.0, value3)).w * 2.0
        - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum5, sum6), 0.0, value3)).w * 2.0 - 1.0,
        g_animationInterpolator);

    if (UseFlowmap)
    {
        blended = lerp(lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
            tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum7, sum8), 0.0, value3)).w * 2.0 - 1.0,
            g_animationInterpolator), blended, abs(sum4.y) * 2.0);
    }

    float product13 = value1 * g_scaleParameters.y / ratio.y * blended;

    if (UseWave2)
    {
        product13 += blended1 * (value5 * g_scaleParameters2.y / ratio1.y);
    }

    float product15 = (product13 + (condition9 ? value10 : 0.0)) * (product14.y * product14.x);
    float value11 = product16.x < abs(product15) && 0.0 >= product15 ? product16.y : product15;
    float sum14 = sum.y + value11;

    output.field0 = float4(sum.x, sum14, sum.z, value11);
    output.field2 = mul(float4(float3(sum.x, sum14, sum.z), 1.0), g_jitteredViewProjMat);

    return output;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_144")]
[maxtessfactor(5.000000)]
fxo_tess_output_144 fxo_entry5(InputPatch<fxo_tess_input_144, 3> vertices, uint controlPointID : SV_OutputControlPointID)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 o0 = 0;
    float4 o1 = 0;
    fxo_tess_output_144 stageVertex;
    uint4 r0 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyzw = vertices[0].field1;
    v1[1].xyzw = vertices[1].field1;
    v1[2].xyzw = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;

    uint4 fxo_tmp_ssa_s1 = controlPointID.xxxx;

    o0.xyzw = (v0[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    o1.xyzw = (v1[asuint((asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x))).x)]).xyzw;
    r0.x = fxo_tmp_ssa_s1.x;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyzw;

    return stageVertex;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform bool FoamEnabled, uniform bool UseAmplitudes, uniform bool UseFlowmap,
    uniform bool UseWave2)
{
    PS_OUTPUT output;
    float sum1 = input.texcoord0.y - input.texcoord0.w;
    float2 sum = -0.0 + input.texcoord0.xz;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float4 lavaGlobalTextureSample = tex2D(g_lavaGlobalTextureSampler, input.texcoord0.xz * g_lavaWorldToUV.xy
        + g_lavaWorldToUV.zw);
    float2 ratio1 = input.texcoord0.xz / g_lavaTileParams.x;
    float2 ratio3 = 1.0 / g_scaleParameters.xz;
    float product5 = ratio3.y * ratio3.x;
    float product13 = g_textureRotation.y * -1.0;
    float value4 = max(log2(0.31622776 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
    float2 product15 = g_scrollParameters.xy * g_time.x;
    float dotProduct8 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct9 = dot(input.texcoord0.xz, float2(product13, g_textureRotation.x));
    float sum9 = dotProduct8 * product5 + product15.x;
    float sum10 = dotProduct9 * product5 + product15.y;
    float3 transformed1 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio6 = transformed1.xy / transformed1.z;
    bool2 condition = ratio6 >= -1.0;
    bool2 condition1 = 1.0 >= ratio6;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed2 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed3 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio7 = transformed3.xy / transformed3.z;
    bool2 condition3 = ratio7 >= -1.0;
    bool2 condition4 = 1.0 >= ratio7;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    bool condition6 = condition2 || condition5;
    float2 value13 = condition2 ? transformed2 : condition5
        ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed2;
    int value14 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value15;
    float2 value16;
    int value17;

    if (!condition6)
    {
        float3 transformed4 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed4.xy / transformed4.z;
        float3 transformed5 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed5.xy / transformed5.z), normalize(ratio8)))
        {
            value15 = 1.0;
        }
        else
        {
            float2 factor2 = saturate((abs(ratio8) - 0.8) * 5.263158);

            value15 = 1.0 - max(factor2.y, factor2.x);
        }

        bool2 condition7 = ratio8 >= -1.0;
        bool2 condition8 = 1.0 >= ratio8;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;

        value16 = condition9 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy : value13;
        value17 = condition9 ? 2 : value14;
    }
    else
    {
        value15 = 1.0;
        value16 = value13;
        value17 = value14;
    }

    bool condition10 = value17 >= 0;
    float value18;

    if (condition10)
    {
        value18 = value15 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value16, 0.0, 0.0)).x;
    }
    else
    {
        value18 = 0.0;
    }

    float3 transformed8 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_jitteredViewProjMat).xyw;
    float2 ratio10 = transformed8.xy / transformed8.z;
    float factor9 = saturate(-ratio10.y * -3.3333335 + 4.3333335);
    float2 product26 = factor9
        * tex2Dlod(g_foamParticlesSampler,
        float4(min(ratio10 * float2(0.5, -0.3846154) + 0.5, 1.0 - g_DRRParams.zw) * g_DRRParams.xy, 0.0, 0.0)).xw;
    float2 product27 = product26 * product26;
    float vectorLength = length(ratio - input.texcoord0.xyz);
    float sum34 = saturate(vectorLength / g_lavaDepthInfluence) * 0.5 + 0.5;
    float4 factor10 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value27 = max(factor10.yw, factor10.xz);
    float value28 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value27.y, value27.x) : 0.0;
    float3 sum35 = input.texcoord0.xyz - g_fogParams.m_centerPosition.xyz;
    float dotProduct10 = dot(sum35, sum35);
    float product28 = (0.001 < abs(sum35.y) ? sum35.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio11 = (1.0 - exp2(-product28)) * g_fogParamsView.x / product28;
    float product29 = dotProduct10 * rsqrt(dotProduct10);
    float3 product30 = pow(saturate(dot(normalize(sum35), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product31 = max(product29 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio11;
    float blended7 = lerp(1.0
        - min(exp2(-(ratio11 * max(product29 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value28);
    float3 product32 = (g_fogParams.m_colorEdgeFog.xyz * blended7
        + lerp(1.0 - min(exp2(-product31), 1.0), 1.0, value28) * product30) * g_fogParams.m_scatterStartEnabled.y;
    float sum36 = 1.0 - blended7 * g_fogParams.m_scatterStartEnabled.y;
    float factor11 = saturate(1.0 / g_softDepth * vectorLength);
    float value, value1, sum6, sum8, dotProduct4, dotProduct5, dotProduct6, dotProduct7, value10;
    float2 sum2, product1, sum3, product2, product3, factor, sum19;

    if (UseAmplitudes || UseFlowmap)
    {
        sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
        product1 = -(g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        sum3 = product1 + input.texcoord0.xz;
        product2 = sum2 * 0.5;
        factor = saturate((g_flowMapParameters.xy * sum3 + product2) / sum2);

        if (UseFlowmap)
        {
            float sum4 = product2.y - sum3.y * 1.0;
            float ratio2 = (sum3.x + product2.x) / sum2.x;

            product3 = (tex2D(g_flowMapDirectionsSampler, float2(saturate(ratio2), saturate(sum4 / sum2.y))).yw * 2.0
                - 1.0) * g_lavaFlowmapParams.y;
            value = frac(g_lavaFlowmapParams.x * g_time.x);

            float2 sum5 = value + float2(0.5, -0.5);

            value1 = frac(sum5.x);
            sum6 = abs(sum5.y) * 2.0;

            float2 product10 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value2 = frac(g_flowMapParameters.z * g_time.x);
            float2 sum7 = value2 + float2(0.5, -0.5);
            float2 product11 = -product10 * frac(sum7.x);
            float2 product12 = value2 * -product10;

            sum8 = abs(sum7.y) * 2.0;
            dotProduct4 = dot(product11.yx, g_textureRotation.xy);
            dotProduct5 = dot(product11.yx, float2(product13, g_textureRotation.x));
            dotProduct6 = dot(product12.yx, g_textureRotation.xy);
            dotProduct7 = dot(product12.yx, float2(product13, g_textureRotation.x));

            if (UseWave2)
            {
                value10 = frac(g_flowMapParameters2.z * g_time.x);
                sum19 = value10 + float2(0.5, -0.5);
            }
        }
    }

    float value11, blended5;
    float2 ratio5;

    if (UseWave2)
    {
        float product14 = g_textureRotation.w * -1.0;
        float2 product16 = g_scrollParameters.zw * g_time.x;

        ratio5 = 1.0 / g_scaleParameters2.xz;

        float product18 = ratio5.y * ratio5.x;
        float value12 = max(log2(0.31622776 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
        float sum20 = dot(input.texcoord0.xz, g_textureRotation.zw) * product18 + product16.x;
        float sum21 = dot(input.texcoord0.xz, float2(product14, g_textureRotation.z)) * product18 + product16.y;
        float sum22, sum23;
        float2 product20;
        float4 waveHeightMapTexture21Sample;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 factor1 = saturate((g_flowMapParameters2.xy * sum3 + product2) / sum2);

            if (UseFlowmap)
            {
                float2 product19 = (tex2D(g_flowMapDirectionsSampler, factor1).yw * 2.0 - 1.0) * g_flowMapParameters2.w;

                product20 = -product19 * frac(sum19.x);

                float2 product21 = -product19 * value10;

                sum22 = dot(product21.yx, g_textureRotation.zw) + sum20;
                sum23 = dot(product21.yx, float2(product14, g_textureRotation.z)) + sum21;
                waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                    float4(float2(sum22, sum23), 0.0, value12));
            }

            if (UseAmplitudes)
            {
                value11 = tex2D(g_flowMapAmplitudesSampler, factor1).y * g_scaleParameters2.w;
            }
        }

        if (!UseAmplitudes)
        {
            value11 = g_scaleParameters2.w;
        }

        if (UseFlowmap)
        {
            sum20 += dot(product20.yx, g_textureRotation.zw);
            sum21 += dot(product20.yx, float2(product14, g_textureRotation.z));
        }

        blended5 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum20, sum21), 0.0, value12)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum20, sum21), 0.0, value12)).w
            * 2.0 - 1.0, g_animationInterpolator2);

        if (UseFlowmap)
        {
            blended5 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum22, sum23), 0.0, value12)).w * 2.0
                - 1.0, g_animationInterpolator2), blended5, abs(sum19.y) * 2.0);
        }
    }

    float lavaTemperatureTileX;

    if (UseFlowmap)
    {
        lavaTemperatureTileX = lerp(tex2D(g_lavaTemperatureTileSampler, ratio1 - product3.yx * value).x,
            tex2D(g_lavaTemperatureTileSampler, ratio1 - product3.yx * value1).x, sum6);
    }
    else
    {
        lavaTemperatureTileX = tex2D(g_lavaTemperatureTileSampler, ratio1).x;
    }

    float product4 = ((lavaGlobalTextureSample.z - 0.5) * g_lavaGlobalTextureColorCorrection.x
        + g_lavaGlobalTextureColorCorrection.y + 0.5)
        * ((lavaTemperatureTileX - 0.5) * g_lavaTileParams.y + g_lavaTileParams.z + 0.5);
    float value3;

    if (UseAmplitudes)
    {
        value3 = tex2D(g_flowMapAmplitudesSampler, factor).x * g_scaleParameters.w;
    }
    else
    {
        value3 = g_scaleParameters.w;
    }

    float ratio4 = value3 * g_scaleParameters.y / ratio3.y;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, sum17, sum18, product17;
    float2 sum11, sum13, sum15, sum12, sum14, sum16;
    float4 waveHeightMapTexture1Sample, waveHeightMapTexture1Sample1;

    if (!UseWave2)
    {
        float2 product6 = product5 * float2(0.5, 0.4);
        float2 product7 = product5 * input.texcoord0.xz;
        float4 product8 = product7.xyxy * float4(256.0, 256.0, 128.0, 128.0);
        float4 gradientX = ddx(product8);
        float4 gradientY = ddy(product8);

        dotProduct = dot(gradientX.zw, gradientX.zw);
        dotProduct1 = dot(gradientY.zw, gradientY.zw);

        float2 product9 = product7 * 102.4;
        float2 gradientX1 = ddx(product9);
        float2 gradientY1 = ddy(product9);

        dotProduct2 = dot(gradientX1, gradientX1);
        dotProduct3 = dot(gradientY1, gradientY1);
        sum11 = dotProduct8 * product6 + product15.x;
        sum12 = dotProduct9 * product6 + product15.y;
        product17 = log2(min(max(max(dot(gradientX.xy, gradientX.xy), dot(gradientY.xy, gradientY.xy)), 1.0), 65536.0))
            * 0.055555556;

        if (UseFlowmap)
        {
            sum13 = dotProduct6 * float2(0.5, 0.4) + sum11;
            sum14 = dotProduct7 * float2(0.5, 0.4) + sum12;
            sum15 = dotProduct4 * float2(0.5, 0.4) + sum11;
            sum16 = dotProduct5 * float2(0.5, 0.4) + sum12;
            waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum15.x, sum16.x), 0.0, value4));
            sum17 = tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum13.y, sum14.y), 0.0, value4)).w * 2.0
                - 1.0;
            sum18 = tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum13.y, sum14.y), 0.0, value4)).w * 2.0
                - 1.0;
            waveHeightMapTexture1Sample1 = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum15.y, sum16.y), 0.0, value4));
        }
    }

    float value5;

    if (UseFlowmap)
    {
        value5 = dotProduct6 + sum9;
    }
    else if (!UseWave2)
    {
        value5 = sum11.x;
    }

    float value6;

    if (UseFlowmap)
    {
        value6 = dotProduct7 + sum10;
    }
    else if (!UseWave2)
    {
        value6 = sum12.x;
    }

    float value7;

    if (UseFlowmap)
    {
        value7 = dotProduct4 + sum9;
    }
    else if (!UseWave2)
    {
        value7 = sum11.y;
    }

    float value8;

    if (UseFlowmap)
    {
        value8 = dotProduct5 + sum10;
    }
    else if (!UseWave2)
    {
        value8 = sum12.y;
    }

    float blended2, blended3, blended, value20, value21, sum28;

    if (UseFlowmap || !UseWave2)
    {
        blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(value7, value8), 0.0, value4)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value7, value8), 0.0, value4)).w
            * 2.0 - 1.0, g_animationInterpolator);
        blended2 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(value5, value6), 0.0, value4)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value5, value6), 0.0, value4)).w
            * 2.0 - 1.0, g_animationInterpolator);

        if (UseFlowmap)
        {
            blended3 = lerp(blended2, blended, sum8);

            if (FoamEnabled)
            {
                value20 = frac(g_foamScrollAndFlowParameters.z * g_time.x);

                float2 sum27 = value20 + float2(0.5, -0.5);

                value21 = frac(sum27.x);
                sum28 = abs(sum27.y) * 2.0;
            }
        }
    }

    bool condition14;
    float flowMap1W, product24, value24, product25, sum31;
    float2 blended6;
    float4 coastFoamMapSample;

    if (FoamEnabled)
    {
        float2 sum25 = sum * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor5 = saturate((abs(mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_worldToPlane).xz) - 0.5)
            * -19.999996);
        float2 product23 = factor5 * factor5 * (3.0 - factor5 * 2.0);

        product24 = product23.y * product23.x;

        float value23;

        if (!condition6)
        {
            float3 transformed6 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio9 = transformed6.xy / transformed6.z;
            float3 transformed7 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed7.xy / transformed7.z), normalize(ratio9)))
            {
                value23 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio9) - 0.8) * 5.263158);

                value23 = 1.0 - max(factor6.y, factor6.x);
            }

            bool2 condition11 = ratio9 >= -1.0;
            bool2 condition12 = 1.0 >= ratio9;
            bool condition13 = condition12.y && condition12.x && condition11.y && condition11.x;

            value13 = condition13 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value13;
            value14 = condition13 ? 2 : value14;
        }
        else
        {
            value23 = 1.0;
        }

        condition14 = value14 >= 0;

        if (condition14)
        {
            value24 = value23 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value13, 0.0, 0.0)).y;
        }
        else
        {
            value24 = 0.0;
        }

        float2 sum30 = sum - ratio.xz;
        float factor7 = saturate(1.0 / (g_foamSoftDepth + 0.3) * length(float3(sum30.x, sum1 - ratio.y, sum30.y)));

        product25 = factor7 * factor7 * (3.0 - factor7 * 2.0);
        sum31 = 1.0 - product26.y * product26.y;

        float factor3, factor4;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 sum26 = product1 + sum;

            factor3 = saturate((sum26.x + product2.x) / sum2.x);
            factor4 = saturate((product2.y - sum26.y * 1.0) / sum2.y);

            if (UseFlowmap)
            {
                float2 product22 = (tex2D(g_flowMapDirectionsSampler, float2(factor3, factor4)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;

                blended6 = lerp(tex2D(g_coastFoamSampler, sum25 - product22.yx * value20).xw,
                    tex2D(g_coastFoamSampler, sum25 - product22.yx * value21).xw, sum28);
            }
        }

        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor3, factor4)).w;
        }

        if (!UseFlowmap)
        {
            coastFoamMapSample = tex2D(g_coastFoamSampler, sum25);
        }
    }

    if (UseFlowmap && !UseWave2)
    {
        sum9 = sum13.x;
        sum10 = sum14.x;
    }

    float blended4;

    if (!UseFlowmap || !UseWave2)
    {
        float blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum9, sum10), 0.0, value4)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum9, sum10), 0.0, value4)).w * 2.0
            - 1.0, g_animationInterpolator);

        if (!UseWave2)
        {
            float value9;

            if (UseFlowmap)
            {
                blended = lerp(lerp(sum17, sum18, g_animationInterpolator),
                    lerp(waveHeightMapTexture1Sample1.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum15.y, sum16.y), 0.0, value4)).w * 2.0
                    - 1.0, g_animationInterpolator), sum8);
                value9 = lerp(blended3, lerp(blended1,
                    lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum15.x, sum16.x), 0.0, value4)).w * 2.0
                    - 1.0, g_animationInterpolator), sum8), product17);
            }
            else
            {
                value9 = lerp(blended1, blended2, product17);
            }

            blended4 = lerp(value9, blended, (log2(min(max(max(dotProduct1, dotProduct), 1.0), 65536.0)) * 0.5 + 1.0)
                * 0.11111111);
        }
        else
        {
            blended3 = blended1;
        }
    }

    float value19;

    if (UseWave2)
    {
        value19 = ratio4 * blended3 + blended5 * (value11 * g_scaleParameters2.y / ratio5.y);
    }
    else
    {
        value19 = ratio4 * (blended4 - (log2(min(max(max(dotProduct3, dotProduct2), 1.0), 65536.0)) * 0.5 + 2.0)
            * 0.11111111 * blended4);
    }

    float sum24 = (value19 + (condition10 ? value18 : 0.0)) * g_lavaHeighInfluence + 1.0;
    float value25, sum32;

    if (FoamEnabled)
    {
        float coastFoamMapW;

        if (UseFlowmap)
        {
            coastFoamMapW = blended6.y;
        }
        else
        {
            coastFoamMapW = coastFoamMapSample.w;
        }

        float value22;

        if (UseFlowmap)
        {
            value22 = blended6.x * blended6.x;
        }
        else
        {
            value22 = coastFoamMapSample.x * coastFoamMapSample.x;
        }

        float sum29 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum29 -= 1.0;
        }

        float factor8 = saturate(product24 * saturate(sum29 * g_foamContrastScale.x) * product25
            + (condition14 ? value24 : 0.0) * product25);

        sum32 = factor8 * sum31 + product27.y;
        value25 = factor8 * (g_foamColored ? product24 * value22 : 1.0) * sum31 + product27.x;
    }
    else
    {
        value25 = product27.x;
        sum32 = product26.y * product26.y;
    }

    float value26;

    if (FoamEnabled)
    {
        value26 = sum32;
    }
    else
    {
        value26 = product27.y;
    }

    float sum33 = value25 / (sum32 + 1e-06) - 0.5;
    float4 lavaColorRampSample = tex2D(g_lavaColorRampSampler,
        float2(sum34 * ((value26 * (sum33 * 2.0) + 1.0) * (product4 * sum24)), 0.5));

    output.sv_target0 = float4(lavaColorRampSample.w * lavaColorRampSample.w * lavaColorRampSample.xyz
        * g_lavaHDRBrightness * sum36 + product32, factor11 * factor11 * (3.0 - factor11 * 2.0));

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input, uniform bool FoamEnabled, uniform bool UseAmplitudes, uniform bool UseFlowmap,
    uniform bool UseWave2)
{
    PS_OUTPUT output;
    float sum1 = input.texcoord0.y - input.texcoord0.w;
    float2 sum = -0.0 + input.texcoord0.xz;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float3 ratio = transformed.xyz / transformed.w;
    float4 lavaGlobalTextureSample = tex2D(g_lavaGlobalTextureSampler, input.texcoord0.xz * g_lavaWorldToUV.xy
        + g_lavaWorldToUV.zw);
    float2 ratio1 = input.texcoord0.xz / g_lavaTileParams.x;
    float2 ratio3 = 1.0 / g_scaleParameters.xz;
    float product5 = ratio3.y * ratio3.x;
    float product13 = g_textureRotation.y * -1.0;
    float value4 = max(log2(0.31622776 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
    float2 product15 = g_scrollParameters.xy * g_time.x;
    float dotProduct8 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct9 = dot(input.texcoord0.xz, float2(product13, g_textureRotation.x));
    float sum9 = dotProduct8 * product5 + product15.x;
    float sum10 = dotProduct9 * product5 + product15.y;
    float3 transformed1 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio6 = transformed1.xy / transformed1.z;
    bool2 condition = ratio6 >= -1.0;
    bool2 condition1 = 1.0 >= ratio6;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed2 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed3 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio7 = transformed3.xy / transformed3.z;
    bool2 condition3 = ratio7 >= -1.0;
    bool2 condition4 = 1.0 >= ratio7;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    bool condition6 = condition2 || condition5;
    float2 value13 = condition2 ? transformed2 : condition5
        ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed2;
    int value14 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value15;
    float2 value16;
    int value17;

    if (!condition6)
    {
        float3 transformed4 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed4.xy / transformed4.z;
        float3 transformed5 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed5.xy / transformed5.z), normalize(ratio8)))
        {
            value15 = 1.0;
        }
        else
        {
            float2 factor2 = saturate((abs(ratio8) - 0.8) * 5.263158);

            value15 = 1.0 - max(factor2.y, factor2.x);
        }

        bool2 condition7 = ratio8 >= -1.0;
        bool2 condition8 = 1.0 >= ratio8;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;

        value16 = condition9 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy : value13;
        value17 = condition9 ? 2 : value14;
    }
    else
    {
        value15 = 1.0;
        value16 = value13;
        value17 = value14;
    }

    bool condition10 = value17 >= 0;
    float value18;

    if (condition10)
    {
        value18 = value15 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value16, 0.0, 0.0)).x;
    }
    else
    {
        value18 = 0.0;
    }

    float3 transformed8 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_jitteredViewProjMat).xyw;
    float2 ratio10 = transformed8.xy / transformed8.z;
    float factor9 = saturate(-ratio10.y * -3.3333335 + 4.3333335);
    float2 product26 = factor9
        * tex2Dlod(g_foamParticlesSampler,
        float4(min(ratio10 * float2(0.5, -0.3846154) + 0.5, 1.0 - g_DRRParams.zw) * g_DRRParams.xy, 0.0, 0.0)).xw;
    float2 product27 = product26 * product26;
    float vectorLength = length(ratio - input.texcoord0.xyz);
    float factor10 = saturate(vectorLength / g_lavaDepthInfluence);
    float4 product28 = (input.sv_position0.xyxy + float4(-1.0, -1.0, 1.0, 0.0)) * g_screen.zwzw;
    float4 sum34 = product28 / g_DRRParams.xyxy - g_TAAParams.xyxy;
    float4 transformed9 = mul(float4(float3(sum34.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product28.xy, 0.0, 1.0)).x), 1.0), g_worldReconstructionMat);
    float3 sum35 = transformed9.xyz / transformed9.w - input.texcoord0.xyz;
    bool condition15 = dot(sum35, g_cameraDir) >= 0.0;
    float value27 = condition15 ? 1.0 : 0.0;
    float vectorLength1 = length(sum35);
    float4 transformed10 = mul(float4(float3(sum34.zw, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product28.zw, 0.0, 1.0)).x), 1.0), g_worldReconstructionMat);
    float3 sum36 = transformed10.xyz / transformed10.w - input.texcoord0.xyz;
    float value28 = dot(sum36, g_cameraDir) >= 0.0 ? 1.0 : 0.0;
    float sum37 = value28 * saturate(length(sum36) / g_lavaDepthInfluence)
        + (value27 * saturate(vectorLength1 / g_lavaDepthInfluence) + factor10);
    float sum38 = (condition15 ? 2.0 : 1.0) + value28;
    float2 product29 = (input.sv_position0.xy + float2(0.0, 1.0)) * g_screen.zw;
    float4 transformed11 = mul(float4(float3(product29 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product29, 0.0, 1.0)).x), 1.0), g_worldReconstructionMat);
    float3 sum39 = transformed11.xyz / transformed11.w - input.texcoord0.xyz;
    float value29 = dot(sum39, g_cameraDir) >= 0.0 ? 1.0 : 0.0;
    float vectorLength2 = length(sum39);
    float sum40 = (value29 * saturate(vectorLength2 / g_lavaDepthInfluence) + sum37) * 0.5 / (sum38 + value29) + 0.5;
    float4 factor11 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value30 = max(factor11.yw, factor11.xz);
    float value31 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value30.y, value30.x) : 0.0;
    float3 sum41 = input.texcoord0.xyz - g_fogParams.m_centerPosition.xyz;
    float dotProduct10 = dot(sum41, sum41);
    float product30 = (0.001 < abs(sum41.y) ? sum41.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio11 = (1.0 - exp2(-product30)) * g_fogParamsView.x / product30;
    float product31 = dotProduct10 * rsqrt(dotProduct10);
    float3 product32 = pow(saturate(dot(normalize(sum41), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product33 = max(product31 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio11;
    float blended7 = lerp(1.0
        - min(exp2(-(ratio11 * max(product31 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value31);
    float3 product34 = (g_fogParams.m_colorEdgeFog.xyz * blended7
        + lerp(1.0 - min(exp2(-product33), 1.0), 1.0, value31) * product32) * g_fogParams.m_scatterStartEnabled.y;
    float sum42 = 1.0 - blended7 * g_fogParams.m_scatterStartEnabled.y;
    float factor12 = saturate(1.0 / g_softDepth * vectorLength);
    float value, value1, sum6, sum8, dotProduct4, dotProduct5, dotProduct6, dotProduct7, value10;
    float2 sum2, product1, sum3, product2, product3, factor, sum19;

    if (UseAmplitudes || UseFlowmap)
    {
        sum2 = g_spaceBounds.zw - g_spaceBounds.xy;
        product1 = -(g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        sum3 = product1 + input.texcoord0.xz;
        product2 = sum2 * 0.5;
        factor = saturate((g_flowMapParameters.xy * sum3 + product2) / sum2);

        if (UseFlowmap)
        {
            float sum4 = product2.y - sum3.y * 1.0;
            float ratio2 = (sum3.x + product2.x) / sum2.x;

            product3 = (tex2D(g_flowMapDirectionsSampler, float2(saturate(ratio2), saturate(sum4 / sum2.y))).yw * 2.0
                - 1.0) * g_lavaFlowmapParams.y;
            value = frac(g_lavaFlowmapParams.x * g_time.x);

            float2 sum5 = value + float2(0.5, -0.5);

            value1 = frac(sum5.x);
            sum6 = abs(sum5.y) * 2.0;

            float2 product10 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value2 = frac(g_flowMapParameters.z * g_time.x);
            float2 sum7 = value2 + float2(0.5, -0.5);
            float2 product11 = -product10 * frac(sum7.x);
            float2 product12 = value2 * -product10;

            sum8 = abs(sum7.y) * 2.0;
            dotProduct4 = dot(product11.yx, g_textureRotation.xy);
            dotProduct5 = dot(product11.yx, float2(product13, g_textureRotation.x));
            dotProduct6 = dot(product12.yx, g_textureRotation.xy);
            dotProduct7 = dot(product12.yx, float2(product13, g_textureRotation.x));

            if (UseWave2)
            {
                value10 = frac(g_flowMapParameters2.z * g_time.x);
                sum19 = value10 + float2(0.5, -0.5);
            }
        }
    }

    float value11, blended5;
    float2 ratio5;

    if (UseWave2)
    {
        float product14 = g_textureRotation.w * -1.0;
        float2 product16 = g_scrollParameters.zw * g_time.x;

        ratio5 = 1.0 / g_scaleParameters2.xz;

        float product18 = ratio5.y * ratio5.x;
        float value12 = max(log2(0.31622776 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
        float sum20 = dot(input.texcoord0.xz, g_textureRotation.zw) * product18 + product16.x;
        float sum21 = dot(input.texcoord0.xz, float2(product14, g_textureRotation.z)) * product18 + product16.y;
        float sum22, sum23;
        float2 product20;
        float4 waveHeightMapTexture21Sample;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 factor1 = saturate((g_flowMapParameters2.xy * sum3 + product2) / sum2);

            if (UseFlowmap)
            {
                float2 product19 = (tex2D(g_flowMapDirectionsSampler, factor1).yw * 2.0 - 1.0) * g_flowMapParameters2.w;

                product20 = -product19 * frac(sum19.x);

                float2 product21 = -product19 * value10;

                sum22 = dot(product21.yx, g_textureRotation.zw) + sum20;
                sum23 = dot(product21.yx, float2(product14, g_textureRotation.z)) + sum21;
                waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                    float4(float2(sum22, sum23), 0.0, value12));
            }

            if (UseAmplitudes)
            {
                value11 = tex2D(g_flowMapAmplitudesSampler, factor1).y * g_scaleParameters2.w;
            }
        }

        if (!UseAmplitudes)
        {
            value11 = g_scaleParameters2.w;
        }

        if (UseFlowmap)
        {
            sum20 += dot(product20.yx, g_textureRotation.zw);
            sum21 += dot(product20.yx, float2(product14, g_textureRotation.z));
        }

        blended5 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum20, sum21), 0.0, value12)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum20, sum21), 0.0, value12)).w
            * 2.0 - 1.0, g_animationInterpolator2);

        if (UseFlowmap)
        {
            blended5 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum22, sum23), 0.0, value12)).w * 2.0
                - 1.0, g_animationInterpolator2), blended5, abs(sum19.y) * 2.0);
        }
    }

    float lavaTemperatureTileX;

    if (UseFlowmap)
    {
        lavaTemperatureTileX = lerp(tex2D(g_lavaTemperatureTileSampler, ratio1 - product3.yx * value).x,
            tex2D(g_lavaTemperatureTileSampler, ratio1 - product3.yx * value1).x, sum6);
    }
    else
    {
        lavaTemperatureTileX = tex2D(g_lavaTemperatureTileSampler, ratio1).x;
    }

    float product4 = ((lavaGlobalTextureSample.z - 0.5) * g_lavaGlobalTextureColorCorrection.x
        + g_lavaGlobalTextureColorCorrection.y + 0.5)
        * ((lavaTemperatureTileX - 0.5) * g_lavaTileParams.y + g_lavaTileParams.z + 0.5);
    float value3;

    if (UseAmplitudes)
    {
        value3 = tex2D(g_flowMapAmplitudesSampler, factor).x * g_scaleParameters.w;
    }
    else
    {
        value3 = g_scaleParameters.w;
    }

    float ratio4 = value3 * g_scaleParameters.y / ratio3.y;
    float dotProduct, dotProduct1, dotProduct2, dotProduct3, sum17, sum18, product17;
    float2 sum11, sum13, sum15, sum12, sum14, sum16;
    float4 waveHeightMapTexture1Sample, waveHeightMapTexture1Sample1;

    if (!UseWave2)
    {
        float2 product6 = product5 * float2(0.5, 0.4);
        float2 product7 = product5 * input.texcoord0.xz;
        float4 product8 = product7.xyxy * float4(256.0, 256.0, 128.0, 128.0);
        float4 gradientX = ddx(product8);
        float4 gradientY = ddy(product8);

        dotProduct = dot(gradientX.zw, gradientX.zw);
        dotProduct1 = dot(gradientY.zw, gradientY.zw);

        float2 product9 = product7 * 102.4;
        float2 gradientX1 = ddx(product9);
        float2 gradientY1 = ddy(product9);

        dotProduct2 = dot(gradientX1, gradientX1);
        dotProduct3 = dot(gradientY1, gradientY1);
        sum11 = dotProduct8 * product6 + product15.x;
        sum12 = dotProduct9 * product6 + product15.y;
        product17 = log2(min(max(max(dot(gradientX.xy, gradientX.xy), dot(gradientY.xy, gradientY.xy)), 1.0), 65536.0))
            * 0.055555556;

        if (UseFlowmap)
        {
            sum13 = dotProduct6 * float2(0.5, 0.4) + sum11;
            sum14 = dotProduct7 * float2(0.5, 0.4) + sum12;
            sum15 = dotProduct4 * float2(0.5, 0.4) + sum11;
            sum16 = dotProduct5 * float2(0.5, 0.4) + sum12;
            waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum15.x, sum16.x), 0.0, value4));
            sum17 = tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum13.y, sum14.y), 0.0, value4)).w * 2.0
                - 1.0;
            sum18 = tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum13.y, sum14.y), 0.0, value4)).w * 2.0
                - 1.0;
            waveHeightMapTexture1Sample1 = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum15.y, sum16.y), 0.0, value4));
        }
    }

    float value5;

    if (UseFlowmap)
    {
        value5 = dotProduct6 + sum9;
    }
    else if (!UseWave2)
    {
        value5 = sum11.x;
    }

    float value6;

    if (UseFlowmap)
    {
        value6 = dotProduct7 + sum10;
    }
    else if (!UseWave2)
    {
        value6 = sum12.x;
    }

    float value7;

    if (UseFlowmap)
    {
        value7 = dotProduct4 + sum9;
    }
    else if (!UseWave2)
    {
        value7 = sum11.y;
    }

    float value8;

    if (UseFlowmap)
    {
        value8 = dotProduct5 + sum10;
    }
    else if (!UseWave2)
    {
        value8 = sum12.y;
    }

    float blended2, blended3, blended, value20, value21, sum28;

    if (UseFlowmap || !UseWave2)
    {
        blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(value7, value8), 0.0, value4)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value7, value8), 0.0, value4)).w
            * 2.0 - 1.0, g_animationInterpolator);
        blended2 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(value5, value6), 0.0, value4)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(value5, value6), 0.0, value4)).w
            * 2.0 - 1.0, g_animationInterpolator);

        if (UseFlowmap)
        {
            blended3 = lerp(blended2, blended, sum8);

            if (FoamEnabled)
            {
                value20 = frac(g_foamScrollAndFlowParameters.z * g_time.x);

                float2 sum27 = value20 + float2(0.5, -0.5);

                value21 = frac(sum27.x);
                sum28 = abs(sum27.y) * 2.0;
            }
        }
    }

    bool condition14;
    float flowMap1W, product24, value24, product25, sum31;
    float2 blended6;
    float4 coastFoamMapSample;

    if (FoamEnabled)
    {
        float2 sum25 = sum * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor5 = saturate((abs(mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_worldToPlane).xz) - 0.5)
            * -19.999996);
        float2 product23 = factor5 * factor5 * (3.0 - factor5 * 2.0);

        product24 = product23.y * product23.x;

        float value23;

        if (!condition6)
        {
            float3 transformed6 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio9 = transformed6.xy / transformed6.z;
            float3 transformed7 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed7.xy / transformed7.z), normalize(ratio9)))
            {
                value23 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio9) - 0.8) * 5.263158);

                value23 = 1.0 - max(factor6.y, factor6.x);
            }

            bool2 condition11 = ratio9 >= -1.0;
            bool2 condition12 = 1.0 >= ratio9;
            bool condition13 = condition12.y && condition12.x && condition11.y && condition11.x;

            value13 = condition13 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value13;
            value14 = condition13 ? 2 : value14;
        }
        else
        {
            value23 = 1.0;
        }

        condition14 = value14 >= 0;

        if (condition14)
        {
            value24 = value23 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value13, 0.0, 0.0)).y;
        }
        else
        {
            value24 = 0.0;
        }

        float2 sum30 = sum - ratio.xz;
        float factor7 = saturate(1.0 / (g_foamSoftDepth + 0.3) * length(float3(sum30.x, sum1 - ratio.y, sum30.y)));

        product25 = factor7 * factor7 * (3.0 - factor7 * 2.0);
        sum31 = 1.0 - product26.y * product26.y;

        float factor3, factor4;

        if (UseAmplitudes || UseFlowmap)
        {
            float2 sum26 = product1 + sum;

            factor3 = saturate((sum26.x + product2.x) / sum2.x);
            factor4 = saturate((product2.y - sum26.y * 1.0) / sum2.y);

            if (UseFlowmap)
            {
                float2 product22 = (tex2D(g_flowMapDirectionsSampler, float2(factor3, factor4)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;

                blended6 = lerp(tex2D(g_coastFoamSampler, sum25 - product22.yx * value20).xw,
                    tex2D(g_coastFoamSampler, sum25 - product22.yx * value21).xw, sum28);
            }
        }

        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor3, factor4)).w;
        }

        if (!UseFlowmap)
        {
            coastFoamMapSample = tex2D(g_coastFoamSampler, sum25);
        }
    }

    if (UseFlowmap && !UseWave2)
    {
        sum9 = sum13.x;
        sum10 = sum14.x;
    }

    float blended4;

    if (!UseFlowmap || !UseWave2)
    {
        float blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum9, sum10), 0.0, value4)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum9, sum10), 0.0, value4)).w * 2.0
            - 1.0, g_animationInterpolator);

        if (!UseWave2)
        {
            float value9;

            if (UseFlowmap)
            {
                blended = lerp(lerp(sum17, sum18, g_animationInterpolator),
                    lerp(waveHeightMapTexture1Sample1.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum15.y, sum16.y), 0.0, value4)).w * 2.0
                    - 1.0, g_animationInterpolator), sum8);
                value9 = lerp(blended3, lerp(blended1,
                    lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum15.x, sum16.x), 0.0, value4)).w * 2.0
                    - 1.0, g_animationInterpolator), sum8), product17);
            }
            else
            {
                value9 = lerp(blended1, blended2, product17);
            }

            blended4 = lerp(value9, blended, (log2(min(max(max(dotProduct1, dotProduct), 1.0), 65536.0)) * 0.5 + 1.0)
                * 0.11111111);
        }
        else
        {
            blended3 = blended1;
        }
    }

    float value19;

    if (UseWave2)
    {
        value19 = ratio4 * blended3 + blended5 * (value11 * g_scaleParameters2.y / ratio5.y);
    }
    else
    {
        value19 = ratio4 * (blended4 - (log2(min(max(max(dotProduct3, dotProduct2), 1.0), 65536.0)) * 0.5 + 2.0)
            * 0.11111111 * blended4);
    }

    float sum24 = (value19 + (condition10 ? value18 : 0.0)) * g_lavaHeighInfluence + 1.0;
    float value25, sum32;

    if (FoamEnabled)
    {
        float coastFoamMapW;

        if (UseFlowmap)
        {
            coastFoamMapW = blended6.y;
        }
        else
        {
            coastFoamMapW = coastFoamMapSample.w;
        }

        float value22;

        if (UseFlowmap)
        {
            value22 = blended6.x * blended6.x;
        }
        else
        {
            value22 = coastFoamMapSample.x * coastFoamMapSample.x;
        }

        float sum29 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum29 -= 1.0;
        }

        float factor8 = saturate(product24 * saturate(sum29 * g_foamContrastScale.x) * product25
            + (condition14 ? value24 : 0.0) * product25);

        sum32 = factor8 * sum31 + product27.y;
        value25 = factor8 * (g_foamColored ? product24 * value22 : 1.0) * sum31 + product27.x;
    }
    else
    {
        value25 = product27.x;
        sum32 = product26.y * product26.y;
    }

    float value26;

    if (FoamEnabled)
    {
        value26 = sum32;
    }
    else
    {
        value26 = product27.y;
    }

    float sum33 = value25 / (sum32 + 1e-06) - 0.5;
    float4 lavaColorRampSample = tex2D(g_lavaColorRampSampler,
        float2(sum40 * ((value26 * (sum33 * 2.0) + 1.0) * (product4 * sum24)), 0.5));

    output.sv_target0 = float4(lavaColorRampSample.w * lavaColorRampSample.w * lavaColorRampSample.xyz
        * g_lavaHDRBrightness * sum42 + product34, factor12 * factor12 * (3.0 - factor12 * 2.0));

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
        VertexShader = compile vs_4_0 fxo_entry0(g_useAmplitudes, g_useFlowmap, g_useWave2);
        PixelShader = compile ps_4_0 fxo_entry1(g_foamEnabled, g_refractionHighQuality, g_simpleReflection, g_useAmplitudes, g_useFlowmap, g_useWave2);
    }
}

technique BASE_TESSELLATION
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
        VertexShader = compile vs_4_0 fxo_entry2(g_useAmplitudes, g_useFlowmap, g_useWave2);
        PixelShader = compile ps_4_0 fxo_entry3(g_foamEnabled, g_refractionHighQuality, g_simpleReflection, g_useAmplitudes, g_useFlowmap, g_useWave2);
        HullShader = compile hs_5_0 fxo_entry5();
        DomainShader = compile ds_5_0 fxo_entry4(g_useAmplitudes, g_useFlowmap, g_useWave2);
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
        VertexShader = compile vs_4_0 fxo_entry0(g_useAmplitudes, g_useFlowmap, g_useWave2);
        PixelShader = compile ps_4_0 fxo_entry6(g_foamEnabled, g_useAmplitudes, g_useFlowmap, g_useWave2);
    }
}

technique LAVA_TESSELLATION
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
        VertexShader = compile vs_4_0 fxo_entry2(g_useAmplitudes, g_useFlowmap, g_useWave2);
        PixelShader = compile ps_4_0 fxo_entry7(g_foamEnabled, g_useAmplitudes, g_useFlowmap, g_useWave2);
        HullShader = compile hs_5_0 fxo_entry5();
        DomainShader = compile ds_5_0 fxo_entry4(g_useAmplitudes, g_useFlowmap, g_useWave2);
    }
}

