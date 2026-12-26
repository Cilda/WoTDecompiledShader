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
selection bool g_foamEnabled = true : [true, false];
selection bool g_useWave2 = false : [true, false];
selection bool g_useFlowmap = false : [true, false];
selection bool g_useAmplitudes = false : [true, false];
selection int g_quality = 0 : [0, 1, 2, 3];
selection bool g_wireFrame = false : [true, false];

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
sampler bbCopy2LINEARSampler = sampler_state
{
    Texture = bbCopy2;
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

sampler coastFoamSampler = sampler_state
{
    Texture = coastFoamMap;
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

sampler g_underWaterParticlesSampler = sampler_state
{
    Texture = g_underWaterParticles;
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

sampler g_normalSampler1Sampler = sampler_state
{
    Texture = normalMap1;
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
    Texture = normalMap2;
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
    Texture = normalMap21;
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
    Texture = normalMap22;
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
    Texture = rampTexture;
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

sampler reflectionMapLINEARSampler = sampler_state
{
    Texture = reflectionMap;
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

sampler g_waterDepthSampler = sampler_state
{
    Texture = waterDepth;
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
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    VS_OUTPUT output;
    bool2 condition = -0.49 >= input.position0.xz;
    bool4 condition1 = 0.0 < input.texcoord5;
    bool2 condition2 = condition && condition1.yx;
    bool2 condition3 = input.position0.xz >= 0.49;
    bool2 condition4 = condition1.zw && condition3.yx;
    bool condition5 = condition4.x || condition2.y || condition2.x || condition4.y;
    bool condition6 = condition.y && condition.x;
    bool4 condition7 = 0.0 < input.texcoord6;
    bool2 condition8 = condition7.yw && condition && condition3.yx;
    bool condition9 = condition8.y || condition7.z && condition3.y && condition3.x || condition8.x || condition6
        && condition7.x || condition5;
    float value = condition9 ? 1.0 : 0.0;
    float2 sum = input.texcoord0 * value + input.position0.xz;
    float3 sum1 = sum.y * input.texcoord3.xyz
        + (sum.x * input.texcoord1.xyz + (0.0 * value + input.position0.y) * input.texcoord2.xyz) + input.texcoord4.xyz;
    float4 waterDepthSample = tex2Dlod(g_waterDepthSampler,
        float4(mul(float4(sum1, 1.0), g_positionToTexture).xz, 0.0, 0.0));
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product = ratio.y * ratio.x;
    float product5 = g_textureRotation.y * -1.0;
    float value3 = sqrt(input.texcoord7.x);
    float value4 = max(log2(value3 / abs(g_scaleParameters.z * g_scaleParameters.x * 0.00390625)), 0.0);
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
    bool condition12 = condition10.y && condition10.x && condition11.y && condition11.x;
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
    float2 value8 = condition12 ? sum15 : condition15 ? product21
        + (sum1.y * g_afCascade3[1].textureMatrix[1].xy + product20) + g_afCascade3[1].textureMatrix[3].xy : sum15;
    int value9 = condition12 ? (!condition12 ? -1 : 0) : condition15 ? 1 : !condition12 ? -1 : 0;
    float value10;
    if (!(condition12 || condition15))
    {
        float3 transformed = mul(float4(sum1, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio4 = transformed.xy / transformed.z;
        float3 transformed1 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        if (0.0 < dot(normalize(transformed1.xy / transformed1.z), normalize(ratio4)))
        {
            value10 = 1.0;
        }
        else
        {
            float2 factor2 = saturate((abs(ratio4) - 0.8) * 5.263158);
            value10 = 1.0 - max(factor2.y, factor2.x);
        }
        bool2 condition16 = ratio4 >= -1.0;
        bool2 condition17 = 1.0 >= ratio4;
        bool condition18 = condition16.y && condition16.x && condition17.y && condition17.x;
        value8 = condition18 ? mul(float4(sum1, 1.0), g_afCascade3[2].textureMatrix).xy : value8;
        value9 = condition18 ? 2 : value9;
    }
    else
    {
        value10 = 1.0;
    }
    bool condition19 = value9 >= 0;
    float value11;
    if (condition19)
    {
        value11 = value10 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value8, 0.0, 0.0)).x;
    }
    else
    {
        value11 = 0.0;
    }
    float value12 = condition19 ? value11 : 0.0;
    bool condition20 = abs(value12) < 0.00001;
    float value13;
    if (condition20)
    {
        value13 = 0.0;
    }
    else
    {
        value13 = 1.0;
    }
    if (condition20)
    {
        value13 = 0.0;
    }
    float2 factor3 = saturate((abs(mul(float4(sum1, 1.0), worldToPlane).xz) - 0.5) * -19.999996);
    float2 product22 = factor3 * factor3 * (3.0 - factor3 * 2.0);
    float2 product24 = (waterDepthSample.z * 0.000015258789 + (waterDepthSample.y * 0.00390625 + waterDepthSample.x))
        * float2(16.0, -16.0);
    float2 sum22 = sum1.xz + float2(-1.0, 1.0);
    float2 sum24 = sum1.xz + float2(1.0, -1.0);
    float product25 = (condition9 ? 4.0 : 1.0) * input.texcoord7.x;
    float sum7, value5, sum8;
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
            float value1 = frac(g_flowMapParameters.z * g_time.x);
            sum4 = value1 + float2(0.5, -0.5);
            product3 = -product2 * frac(sum4.x);
            float2 product4 = -product2 * value1;
            sum7 = dot(product4.yx, g_textureRotation.xy) + sum5;
            sum8 = dot(product4.yx, float2(product5, g_textureRotation.x)) + sum6;
            waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                float4(float2(sum7, sum8), 0.0, value4));
            if (UseWave2)
            {
                value5 = frac(g_flowMapParameters2.z * g_time.x);
                sum9 = value5 + float2(0.5, -0.5);
            }
        }
    }
    float value6, blended1;
    float2 ratio1;
    float4 flowMap1Sample1;
    if (UseWave2)
    {
        float product6 = g_textureRotation.w * -1.0;
        float2 product8 = g_scrollParameters.zw * g_time.x;
        ratio1 = 1.0 / g_scaleParameters2.xz;
        float product9 = ratio1.y * ratio1.x;
        float value7 = max(log2(value3 / abs(g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625)), 0.0);
        float sum10 = dot(sum1.xz, g_textureRotation.zw) * product9 + product8.x;
        float sum11 = dot(sum1.xz, float2(product6, g_textureRotation.z)) * product9 + product8.y;
        float2 factor1;
        if (UseAmplitudes || UseFlowmap)
        {
            factor1 = saturate((g_flowMapParameters2.xy * sum3 + product1) / sum2);
            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2Dlod(g_flowMapAmplitudesSampler, float4(factor1, 0.0, 0.0));
                value6 = flowMap1Sample1.y * g_scaleParameters2.w;
            }
        }
        if (!UseAmplitudes)
        {
            value6 = g_scaleParameters2.w;
        }
        float sum12, sum13;
        float4 waveHeightMapTexture21Sample;
        if (UseFlowmap)
        {
            float2 product10 = (tex2Dlod(g_flowMapDirectionsSampler, float4(factor1, 0.0, 0.0)).yw * 2.0 - 1.0)
                * g_flowMapParameters2.w;
            float2 product11 = frac(sum9.x) * -product10;
            float2 product12 = value5 * -product10;
            sum12 = dot(product12.yx, g_textureRotation.zw) + sum10;
            sum13 = dot(product12.yx, float2(product6, g_textureRotation.z)) + sum11;
            waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                float4(float2(sum12, sum13), 0.0, value7));
            sum10 += dot(product11.yx, g_textureRotation.zw);
            sum11 += dot(product11.yx, float2(product6, g_textureRotation.z));
        }
        blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum10, sum11), 0.0, value7)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum10, sum11), 0.0, value7)).w
            * 2.0 - 1.0, animationInterpolator2);
        if (UseFlowmap)
        {
            blended1 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum12, sum13), 0.0, value7)).w * 2.0 - 1.0,
                animationInterpolator2), blended1, abs(sum9.y) * 2.0);
        }
    }
    float value2;
    if (UseAmplitudes)
    {
        value2 = flowMap1Sample.x * g_scaleParameters.w;
    }
    else
    {
        value2 = g_scaleParameters.w;
    }
    if (UseFlowmap)
    {
        sum5 += dot(product3.yx, g_textureRotation.xy);
        sum6 += dot(product3.yx, float2(product5, g_textureRotation.x));
    }
    float blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum5, sum6), 0.0, value4)).w * 2.0
        - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum5, sum6), 0.0, value4)).w * 2.0 - 1.0,
        animationInterpolator);
    if (UseFlowmap)
    {
        blended = lerp(lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
            tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum7, sum8), 0.0, value4)).w * 2.0 - 1.0,
            animationInterpolator), blended, abs(sum4.y) * 2.0);
    }
    float flowMap1X;
    if (UseWave2)
    {
        if (UseAmplitudes)
        {
            flowMap1X = flowMap1Sample.x + flowMap1Sample1.y;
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
    float product13 = value2 * g_scaleParameters.y / ratio.y * blended;
    if (UseWave2)
    {
        product13 += blended1 * (value6 * g_scaleParameters2.y / ratio1.y);
    }
    float sum17 = flowMap1X + value13;
    float product23 = product22.y * product22.x * (product13 + value12);
    float value14 = product24.x < abs(product23) && 0.0 >= product23 ? product24.y : product23;
    float sum18 = value14 + sum1.y;
    float3 sum19 = product15 + (sum18 * g_afCascade3[0].cullMatrix[1].xyw + product14)
        + g_afCascade3[0].cullMatrix[3].xyw;
    float2 ratio5 = sum19.xy / sum19.z;
    bool2 condition21 = ratio5 >= -1.0;
    bool2 condition22 = 1.0 >= ratio5;
    bool condition23 = condition22.y && condition22.x && condition21.y && condition21.x;
    float2 sum20 = product17 + (sum18 * g_afCascade3[0].textureMatrix[1].xy + product16)
        + g_afCascade3[0].textureMatrix[3].xy;
    float3 sum21 = product19 + (sum18 * g_afCascade3[1].cullMatrix[1].xyw + product18)
        + g_afCascade3[1].cullMatrix[3].xyw;
    float2 ratio6 = sum21.xy / sum21.z;
    bool2 condition24 = ratio6 >= -1.0;
    bool2 condition25 = 1.0 >= ratio6;
    bool condition26 = condition24.y && condition24.x && condition25.y && condition25.x;
    float2 value15 = condition23 ? sum20 : condition26 ? product21
        + (sum18 * g_afCascade3[1].textureMatrix[1].xy + product20) + g_afCascade3[1].textureMatrix[3].xy : sum20;
    int value16 = condition23 ? (!condition23 ? -1 : 0) : condition26 ? 1 : !condition23 ? -1 : 0;
    if (!(condition23 || condition26))
    {
        float3 transformed2 = mul(float4(float3(sum1.x, sum18, sum1.z), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed2.xy / transformed2.z;
        bool2 condition27 = ratio7 >= -1.0;
        bool2 condition28 = 1.0 >= ratio7;
        bool condition29 = condition28.y && condition28.x && condition27.y && condition27.x;
        value15 = condition29 ? mul(float4(float3(sum1.x, sum18, sum1.z), 1.0), g_afCascade3[2].textureMatrix).xy
            : value15;
        value16 = condition29 ? 2 : value16;
    }
    bool condition30 = value16 >= 0;
    float afAtlasTexture3X;
    if (condition30)
    {
        afAtlasTexture3X = tex2Dlod(g_afAtlasSampler3Sampler, float4(value15, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X = 0.0;
    }
    float value17 = condition30 ? afAtlasTexture3X : 0.0;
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
    float2 value18 = condition33 ? transformed4 : condition36
        ? mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed4;
    int value19 = condition33 ? (!condition33 ? -1 : 0) : condition36 ? 1 : !condition33 ? -1 : 0;
    if (!(condition33 || condition36))
    {
        float3 transformed6 = mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio10 = transformed6.xy / transformed6.z;
        bool2 condition37 = ratio10 >= -1.0;
        bool2 condition38 = 1.0 >= ratio10;
        bool condition39 = condition37.y && condition37.x && condition38.y && condition38.x;
        value18 = condition39 ? mul(float4(float3(sum22.x, sum23, sum22.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value18;
        value19 = condition39 ? 2 : value19;
    }
    bool condition40 = value19 >= 0;
    float afAtlasTexture3X1;
    if (condition40)
    {
        afAtlasTexture3X1 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value18, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X1 = 0.0;
    }
    float value20 = condition40 ? afAtlasTexture3X1 : 0.0;
    float value21 = max(value17, value20);
    float value22 = min(value17, value20);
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
    float2 value23 = condition43 ? transformed8 : condition46
        ? mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed8;
    int value24 = condition43 ? (!condition43 ? -1 : 0) : condition46 ? 1 : !condition43 ? -1 : 0;
    if (!(condition43 || condition46))
    {
        float3 transformed10 = mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio13 = transformed10.xy / transformed10.z;
        bool2 condition47 = ratio13 >= -1.0;
        bool2 condition48 = 1.0 >= ratio13;
        bool condition49 = condition47.y && condition47.x && condition48.y && condition48.x;
        value23 = condition49 ? mul(float4(float3(sum24.x, sum23, sum24.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value23;
        value24 = condition49 ? 2 : value24;
    }
    bool condition50 = value24 >= 0;
    float afAtlasTexture3X2;
    if (condition50)
    {
        afAtlasTexture3X2 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value23, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X2 = 0.0;
    }
    float value25 = condition50 ? afAtlasTexture3X2 : 0.0;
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
    float2 value26 = condition53 ? transformed12 : condition56
        ? mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed12;
    int value27 = condition53 ? (!condition53 ? -1 : 0) : condition56 ? 1 : !condition53 ? -1 : 0;
    if (!(condition53 || condition56))
    {
        float3 transformed14 = mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio16 = transformed14.xy / transformed14.z;
        bool2 condition57 = ratio16 >= -1.0;
        bool2 condition58 = 1.0 >= ratio16;
        bool condition59 = condition57.y && condition57.x && condition58.y && condition58.x;
        value26 = condition59 ? mul(float4(float3(sum24.x, sum23, sum22.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value26;
        value27 = condition59 ? 2 : value27;
    }
    bool condition60 = value27 >= 0;
    float afAtlasTexture3X3;
    if (condition60)
    {
        afAtlasTexture3X3 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value26, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X3 = 0.0;
    }
    float value28 = condition60 ? afAtlasTexture3X3 : 0.0;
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
    float2 value29 = condition63 ? transformed16 : condition66
        ? mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
    int value30 = condition63 ? (!condition63 ? -1 : 0) : condition66 ? 1 : !condition63 ? -1 : 0;
    if (!(condition63 || condition66))
    {
        float3 transformed18 = mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio19 = transformed18.xy / transformed18.z;
        bool2 condition67 = ratio19 >= -1.0;
        bool2 condition68 = 1.0 >= ratio19;
        bool condition69 = condition67.y && condition67.x && condition68.y && condition68.x;
        value29 = condition69 ? mul(float4(float3(sum22.x, sum23, sum24.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value29;
        value30 = condition69 ? 2 : value30;
    }
    bool condition70 = value30 >= 0;
    float afAtlasTexture3X4;
    if (condition70)
    {
        afAtlasTexture3X4 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value29, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X4 = 0.0;
    }
    float value31 = condition70 ? afAtlasTexture3X4 : 0.0;
    output.texcoord0 = float4(sum1.x, sum18, sum1.z, value14);
    output.texcoord1 = float4(sum17.xx,
        abs(max(max(max(value21, value25), value28), value31) - min(min(min(value22, value25), value28), value31)),
        product25);
    output.sv_position0 = mul(float4(float3(sum1.x, sum18, sum1.z), 1.0), g_jitteredViewProjMat);
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool FoamEnabled, uniform int Quality, uniform bool UseAmplitudes,
    uniform bool UseFlowmap, uniform bool UseWave2)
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
    float factor1 = saturate(animationInterpolator);
    float3 sum30 = g_cameraPos.xyz - input.texcoord0.xyz;
    float3 direction6 = normalize(sum30);
    float3 gradientX2 = ddx(input.texcoord0.xyz);
    float3 gradientY2 = ddy(input.texcoord0.xyz);
    float3 direction7 = normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx);
    float value9;
    if (FoamEnabled)
    {
        value9 = dot(direction7, direction6);
    }
    else
    {
        value9 = dot(direction7.yxz, direction6.yxz);
    }
    float factor3 = saturate(value9);
    float product17 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float product18 = product17 * product17;
    float3 sum31 = input.texcoord0.xyz - g_cameraPos.xyz;
    float dotProduct11 = dot(sum31, sum31);
    float vectorLength = length(sum31);
    float value10 = max(g_projMat[0].x, g_projMat[1].y);
    float value11 = max(g_screen.y, g_screen.x);
    float ratio1 = dot((1.0 / value10).xx, vectorLength.xx) / value11;
    float product19 = ratio1 * ratio1;
    float2 value12 = min(log2(max(sqrt(product19 / (factor3 * product18)), 1.0)) * float2(0.2, 0.25), 1.0);
    float product20 = saturate(g_scaleParameters.w) * value12.x;
    float product21 = value12.y * value12.y;
    float3 transformed = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed.xy / transformed.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition.y && condition.x && condition1.y && condition1.x;
    float2 transformed1 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    bool condition6 = condition2 || condition5;
    float2 value26 = condition2 ? transformed1 : condition5
        ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value27 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value28;
    float2 value29;
    int value30;
    if (!condition6)
    {
        float3 transformed3 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed3.xy / transformed3.z;
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio7)))
        {
            value28 = 1.0;
        }
        else
        {
            float2 factor5 = saturate((abs(ratio7) - 0.8) * 5.263158);
            value28 = 1.0 - max(factor5.y, factor5.x);
        }
        bool2 condition7 = ratio7 >= -1.0;
        bool2 condition8 = 1.0 >= ratio7;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;
        value29 = condition9 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy : value26;
        value30 = condition9 ? 2 : value27;
    }
    else
    {
        value28 = 1.0;
        value29 = value26;
        value30 = value27;
    }
    bool condition10 = value30 >= 0;
    float value31;
    if (condition10)
    {
        value31 = value28 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value29, 0.0, 0.0)).x;
    }
    else
    {
        value31 = 0.0;
    }
    bool condition11 = abs(condition10 ? value31 : 0.0) < 0.00001;
    float3 transformed25 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_jitteredViewProjMat).xyw;
    float2 sum56 = transformed25.xy / transformed25.z * float2(0.5, -0.5) + 0.5;
    float4 transformed26 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 ratio21 = transformed26.xyz / transformed26.w;
    float3 sum57 = input.texcoord0.xyz - ratio21;
    float vectorLength1 = length(sum57);
    float vectorLength2 = length(sum30);
    float factor11 = saturate(vectorLength1 * (1.0 / g_softDepth));
    float product32 = factor11 * factor11 * (3.0 - factor11 * 2.0);
    float2 sum58 = 1.0 - g_DRRParams.zw;
    float2 value52;
    if (UseAmplitudes && UseFlowmap && UseWave2 || !UseAmplitudes && (!UseFlowmap || !UseWave2) || !FoamEnabled)
    {
        value52 = min(sum56, sum58);
    }
    else
    {
        value52 = min(sum58, sum56);
    }
    float2 product33 = value52 * g_DRRParams.xy;
    float4 underWaterSample = g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product33, 0.0);
    float3 product34 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value58 = min(saturate(direction6.y) * 5.0, 1.0);
    float product39 = value58 * value58 * (3.0 - value58 * 2.0);
    float value59 = min(exp2(-(vectorLength1 + sum57.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 sum64 = ratio21 - input.texcoord0.xyz;
    float value60 = dot(sum64, sum64) == 0.0 ? 0.0 : length(sum64);
    float2 value61 = g_DRRParams.xy < 1.0 ? (1.0 - g_DRRParams.zw * 2.0) * g_DRRParams.xy : 1.0;
    bool condition56 = 0.0 != g_fogParams.m_colorEdgeFog.w;
    float value62 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    bool condition57 = g_volumetricFogParams.fogEnabled != 0u;
    bool condition58 = 0.0 != g_localFogForwardEnable.x;
    float dotProduct15 = dot(direction6, g_sunLight.m_dir);
    float sum65 = 0.27749997 / pow(1.7225001 - dotProduct15 * 1.7, 1.5) + (dotProduct15 * dotProduct15 + 1.0);
    float3 product41 = (underWaterSample.y * 0.75 + 0.25) * (saturate(-g_sunLight.m_dir.y) * product34);
    float sum66 = 0.5 - transformed25.y * 0.5 / transformed25.z * 0.5;
    float foamParticlesY;
    if (0.999 >= sum66)
    {
        float value63;
        if (UseAmplitudes && UseFlowmap && UseWave2 || !UseAmplitudes && (!UseFlowmap || !UseWave2) || !FoamEnabled)
        {
            value63 = min(sum58.x, sum56.x) * g_DRRParams.x;
        }
        else
        {
            value63 = product33.x;
        }
        foamParticlesY = tex2Dlod(g_foamParticlesSampler,
            float4(float2(value63, min(sum58.y, sum66) * g_DRRParams.y), 0.0, 0.0)).y;
    }
    else
    {
        foamParticlesY = 0.0;
    }
    float product42 = product39 * foamParticlesY;
    float3 direction11 = normalize(direction6 - g_sunLight.m_dir);
    float dotProduct16 = dot(-g_sunLight.m_dir, direction11);
    float sum69 = exp2(dotProduct16 * (dotProduct16 * -5.55473 - 6.98316)) * 0.9800256 + 0.0199744;
    float transformed29 = mul(float4(input.texcoord0.xyz, 1.0), g_viewMat).z;
    float value64 = min(g_projMat[0].x, g_projMat[1].y);
    float4 factor17 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value66 = max(factor17.yw, factor17.xz);
    float value67 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value66.y, value66.x) : 0.0;
    float product48 = (0.001 < abs(sum31.y) ? sum31.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio24 = (1.0 - exp2(-product48)) * g_fogParamsView.x / product48;
    float product49 = dotProduct11 * rsqrt(dotProduct11);
    float3 product50 = pow(saturate(dot(normalize(sum31), -g_sunLight.m_dir)), value62)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product51 = max(product49 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio24;
    float blended2 = lerp(1.0
        - min(exp2(-(max(product49 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio24)), 1.0), 1.0,
        value67);
    float3 product52 = (g_fogParams.m_colorEdgeFog.xyz * blended2
        + lerp(1.0 - min(exp2(-product51), 1.0), 1.0, value67) * product50) * g_fogParams.m_scatterStartEnabled.y;
    float sum72 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;
    if (condition57)
    {
        float3 transformed30 = mul(float4(input.texcoord0.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor18 = saturate(transformed30.xy / transformed30.z * float2(0.5, -0.5) + 0.5);
        float value68 = float(g_volumetricFogParams.fogTextureDepth);
        float sum73 = vectorLength / g_volumetricFogParams.fogDistance * value68 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor18, saturate(log2(sum73) * g_volumetricFogParams.curvePConst * 1.0000002 / value68)), 0.0);
        product52 = product52 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum72 *= volumetricFogTextureSample.w;
    }
    float3 value69 = condition58 ? product52 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product52;
    float value70 = condition58 ? sum72 * g_localFogForwardParams.w : sum72;
    float value71 = min(0.0, 100.0);
    float product14, product15, product16, value32;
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
            value32 = 0.0;
        }
        else
        {
            value32 = 1.0;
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
            product20 *= flowMap1Sample.x;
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
    float factor2, product26, sum37, product29, product30, sum36;
    float2 factor4;
    float4 flowMap1Sample1;
    if (UseWave2)
    {
        float2 product13 = g_scrollParameters.zw * g_time.x;
        factor2 = saturate(animationInterpolator2);
        float2 ratio2 = 1.0 / g_scaleParameters2.xz;
        float product22 = ratio2.y * ratio2.x;
        product26 = g_textureRotation.w * -1.0;
        sum36 = dot(input.texcoord0.xz, g_textureRotation.zw) * product22 + product13.x;
        sum37 = dot(input.texcoord0.xz, float2(product26, g_textureRotation.z)) * product22 + product13.y;
        float product27 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;
        float product28 = product27 * product27;
        float2 value19 = min(log2(max(sqrt(product19 / (factor3 * product28)), 1.0)) * float2(0.2, 0.25), 1.0);
        product29 = saturate(g_scaleParameters2.w) * value19.x;
        product30 = value19.y * value19.y;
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
            product20 = saturate(product20 + flowMap1Sample1.y * product29);
        }
        else
        {
            product20 = min(product20 + product29, 1.0);
        }
    }
    float value51;
    float2 value50;
    if (!condition11)
    {
        float2 sum49 = g_cameraPos.xz - sum;
        float ratio8 = length(float3(sum49.x, g_cameraPos.y - sum1, sum49.y)) / value10 / (value11 * 0.125);
        float value33 = max(ratio8 * 2.0, 0.1);
        float product31 = value33 * 0.0;
        float sum51 = product31 + sum1;
        float2 sum52 = product31 + sum;
        float2 sum50 = value33 + sum;
        float3 transformed5 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio9 = transformed5.xy / transformed5.z;
        bool2 condition12 = ratio9 >= -1.0;
        bool2 condition13 = 1.0 >= ratio9;
        bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
        float2 transformed6 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio10 = transformed7.xy / transformed7.z;
        bool2 condition15 = ratio10 >= -1.0;
        bool2 condition16 = 1.0 >= ratio10;
        bool condition17 = condition15.y && condition15.x && condition16.y && condition16.x;
        float2 value34 = condition14 ? transformed6 : condition17
            ? mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value35 = condition14 ? (!condition14 ? -1 : 0) : condition17 ? 1 : !condition14 ? -1 : 0;
        float value36;
        if (!(condition14 || condition17))
        {
            float3 transformed8 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio11 = transformed8.xy / transformed8.z;
            float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio11)))
            {
                value36 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio11) - 0.8) * 5.263158);
                value36 = 1.0 - max(factor6.y, factor6.x);
            }
            bool2 condition18 = ratio11 >= -1.0;
            bool2 condition19 = 1.0 >= ratio11;
            bool condition20 = condition18.y && condition18.x && condition19.y && condition19.x;
            value34 = condition20 ? mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value34;
            value35 = condition20 ? 2 : value35;
        }
        else
        {
            value36 = 1.0;
        }
        bool condition21 = value35 >= 0;
        float value37;
        if (condition21)
        {
            value37 = value36 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value34, 0.0, 0.0)).x;
        }
        else
        {
            value37 = 0.0;
        }
        float3 transformed15 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio15 = transformed15.xy / transformed15.z;
        bool2 condition32 = ratio15 >= -1.0;
        bool2 condition33 = 1.0 >= ratio15;
        bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
        float2 transformed16 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio16 = transformed17.xy / transformed17.z;
        bool2 condition35 = ratio16 >= -1.0;
        bool2 condition36 = 1.0 >= ratio16;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        float2 value42 = condition34 ? transformed16 : condition37
            ? mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value43 = condition34 ? (!condition34 ? -1 : 0) : condition37 ? 1 : !condition34 ? -1 : 0;
        float value44;
        if (!(condition34 || condition37))
        {
            float3 transformed18 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio17 = transformed18.xy / transformed18.z;
            float3 transformed19 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed19.xy / transformed19.z), normalize(ratio17)))
            {
                value44 = 1.0;
            }
            else
            {
                float2 factor8 = saturate((abs(ratio17) - 0.8) * 5.263158);
                value44 = 1.0 - max(factor8.y, factor8.x);
            }
            bool2 condition38 = ratio17 >= -1.0;
            bool2 condition39 = 1.0 >= ratio17;
            bool condition40 = condition38.y && condition38.x && condition39.y && condition39.x;
            value42 = condition40 ? mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value42;
            value43 = condition40 ? 2 : value43;
        }
        else
        {
            value44 = 1.0;
        }
        bool condition41 = value43 >= 0;
        float value45;
        if (condition41)
        {
            value45 = value44 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value42, 0.0, 0.0)).x;
        }
        else
        {
            value45 = 0.0;
        }
        float2 sum53 = sum - value33 * 1.0;
        float3 transformed10 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio12 = transformed10.xy / transformed10.z;
        bool2 condition22 = ratio12 >= -1.0;
        bool2 condition23 = 1.0 >= ratio12;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed11 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio13 = transformed12.xy / transformed12.z;
        bool2 condition25 = ratio13 >= -1.0;
        bool2 condition26 = 1.0 >= ratio13;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
        float2 value38 = condition24 ? transformed11 : condition27
            ? mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value39 = condition24 ? (!condition24 ? -1 : 0) : condition27 ? 1 : !condition24 ? -1 : 0;
        float value40;
        if (!(condition24 || condition27))
        {
            float3 transformed13 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio14 = transformed13.xy / transformed13.z;
            float3 transformed14 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed14.xy / transformed14.z), normalize(ratio14)))
            {
                value40 = 1.0;
            }
            else
            {
                float2 factor7 = saturate((abs(ratio14) - 0.8) * 5.263158);
                value40 = 1.0 - max(factor7.y, factor7.x);
            }
            bool2 condition28 = ratio14 >= -1.0;
            bool2 condition29 = 1.0 >= ratio14;
            bool condition30 = condition28.y && condition28.x && condition29.y && condition29.x;
            value38 = condition30 ? mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value38;
            value39 = condition30 ? 2 : value39;
        }
        else
        {
            value40 = 1.0;
        }
        bool condition31 = value39 >= 0;
        float value41;
        if (condition31)
        {
            value41 = value40 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value38, 0.0, 0.0)).x;
        }
        else
        {
            value41 = 0.0;
        }
        float3 transformed20 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio18 = transformed20.xy / transformed20.z;
        bool2 condition42 = ratio18 >= -1.0;
        bool2 condition43 = 1.0 >= ratio18;
        bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
        float2 transformed21 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio19 = transformed22.xy / transformed22.z;
        bool2 condition45 = ratio19 >= -1.0;
        bool2 condition46 = 1.0 >= ratio19;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        float2 value46 = condition44 ? transformed21 : condition47
            ? mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value47 = condition44 ? (!condition44 ? -1 : 0) : condition47 ? 1 : !condition44 ? -1 : 0;
        float value48;
        if (!(condition44 || condition47))
        {
            float3 transformed23 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio20 = transformed23.xy / transformed23.z;
            float3 transformed24 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed24.xy / transformed24.z), normalize(ratio20)))
            {
                value48 = 1.0;
            }
            else
            {
                float2 factor9 = saturate((abs(ratio20) - 0.8) * 5.263158);
                value48 = 1.0 - max(factor9.y, factor9.x);
            }
            bool2 condition48 = ratio20 >= -1.0;
            bool2 condition49 = 1.0 >= ratio20;
            bool condition50 = condition48.y && condition48.x && condition49.y && condition49.x;
            value46 = condition50 ? mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value46;
            value47 = condition50 ? 2 : value47;
        }
        else
        {
            value48 = 1.0;
        }
        bool condition51 = value47 >= 0;
        float value49;
        if (condition51)
        {
            value49 = value48 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value46, 0.0, 0.0)).x;
        }
        else
        {
            value49 = 0.0;
        }
        float sum54 = (condition21 ? value37 : 0.0) - (condition31 ? value41 : 0.0);
        float sum55 = (condition41 ? value45 : 0.0) - (condition51 ? value49 : 0.0);
        float3 direction10 = normalize(float3(0.0 * sum55 - value33 * sum54, 0.0 * sum54 - sum55 * value33, value33
            * value33 + -0.0));
        float dotProduct14 = dot(direction10.xy, direction10.xy);
        value50 = direction10.xy;
        value51 = (dotProduct14 < 0.1 ? dotProduct14 : 1.0) * direction10.z;
    }
    else
    {
        value50 = 0.0;
        if (!UseWave2)
        {
            value32 = 0.0;
        }
        value51 = 0.0;
    }
    float factor10 = saturate(product20 + 0.0);
    float power = pow(1.0 - factor10 * 0.7, 0.75);
    float sum74, sum35, value14, value15, dotProduct12, dotProduct13, sum33, sum32;
    float2 sum43, sum44;
    float3 direction8, direction9;
    if (UseWave2)
    {
        float value3 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));
        sum32 = product21 * (0.0 - dotProduct9 * value3) + direction2.z;
        sum33 = product21 * (0.0 - dotProduct8 * value3) + direction2.x;
        sum74 = product21 * (1.0 - direction.z * value3) + direction2.y;
        if (UseFlowmap)
        {
            float2 product23 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value13 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum34 = value13 + float2(0.5, -0.5);
            float2 product24 = -product23 * frac(sum34.x);
            float2 product25 = -product23 * value13;
            sum35 = abs(sum34.y) * 2.0;
            float sum41 = dot(product24.yx, g_textureRotation.zw) + sum36;
            float sum42 = dot(product24.yx, float2(product26, g_textureRotation.z)) + sum37;
            sum43 = tex2D(g_normalSampler21Sampler, float2(sum41, sum42)).yw * 2.0 - 1.0;
            value15 = sqrt(1.0 - dot(sum43.yx, sum43.yx));
            sum44 = tex2D(g_normalSampler22Sampler, float2(sum41, sum42)).yw * 2.0 - 1.0;
            sum36 += dot(product25.yx, g_textureRotation.zw);
            sum37 += dot(product25.yx, float2(product26, g_textureRotation.z));
        }
        float2 sum38 = tex2D(g_normalSampler21Sampler, float2(sum36, sum37)).yw * 2.0 - 1.0;
        float sum39 = 1.0 - dot(sum38.yx, sum38.yx);
        float2 sum40 = tex2D(g_normalSampler22Sampler, float2(sum36, sum37)).yw * 2.0 - 1.0;
        direction9 = normalize(float3(lerp(sum38.yx, sum40.yx, factor2),
            lerp(sqrt(sum39), sqrt(1.0 - dot(sum40.yx, sum40.yx)), factor2)));
        if (!UseFlowmap)
        {
            dotProduct12 = dot(float2(g_textureRotation.z, product26), direction9.xy);
            dotProduct13 = dot(g_textureRotation.wz, direction9.xy);
            value14 = rsqrt(dot(float3(dotProduct12, direction9.z, dotProduct13),
                float3(dotProduct12, direction9.z, dotProduct13)));
        }
    }
    else
    {
        direction8 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value7.z, dot(g_textureRotation.yx, value7.xy))), product14), direction5,
            product15), float3(0.0, 1.0, 0.0), product16), float3(0.0, 1.0, 0.0), product21));
    }
    float ratio4;
    float2 ratio3, sum48;
    if (UseWave2)
    {
        float value16, value17;
        float3 blended;
        if (UseFlowmap)
        {
            blended = lerp(direction9,
                normalize(float3(lerp(sum43.yx, sum44.yx, factor2),
                lerp(value15, sqrt(1.0 - dot(sum44.yx, sum44.yx)), factor2))), sum35);
            dotProduct12 = dot(float2(g_textureRotation.z, product26), blended.xy);
            dotProduct13 = dot(g_textureRotation.wz, blended.xy);
            value17 = rsqrt(dot(float3(dotProduct12, blended.z, dotProduct13),
                float3(dotProduct12, blended.z, dotProduct13)));
            value16 = blended.z;
        }
        else
        {
            value16 = direction9.z;
        }
        float2 value18;
        if (UseFlowmap)
        {
            value18 = normalize(float3(dotProduct12, blended.z, dotProduct13)).xz;
        }
        else
        {
            value18 = normalize(float3(dotProduct12, direction9.z, dotProduct13)).zx;
        }
        float value20;
        if (UseFlowmap)
        {
            value20 = -dotProduct12 * value17;
        }
        else
        {
            value20 = -dotProduct13 * value14;
        }
        float value21;
        if (UseFlowmap)
        {
            value21 = -dotProduct13 * value17;
        }
        else
        {
            value21 = -dotProduct12 * value14;
        }
        float value22;
        if (UseFlowmap)
        {
            value22 = -blended.z * value17;
        }
        else
        {
            value22 = -direction9.z * value14;
        }
        float sum45 = product30 * (value20 + 0.0) + value18.x;
        float sum46 = product30 * (value22 + 1.0) + normalize(float3(dotProduct12, value16, dotProduct13)).y;
        float sum47 = product30 * (value21 + 0.0) + value18.y;
        float value23;
        if (UseFlowmap)
        {
            value23 = sum45;
        }
        else
        {
            value23 = sum47;
        }
        float value24;
        if (UseFlowmap)
        {
            value24 = sum47;
        }
        else
        {
            value24 = sum45;
        }
        float2 value25;
        if (UseFlowmap)
        {
            value25 = normalize(float3(sum45, sum46, sum47)).xz;
        }
        else
        {
            value25 = normalize(float3(sum47, sum46, sum45)).xz;
        }
        ratio4 = normalize(float3(value23, sum46, value24)).y / max(g_scaleParameters2.w, 0.00001);
        ratio3 = value25 / 1.0;
        if (UseAmplitudes)
        {
            sum48 = flowMap1Sample1.y * (ratio3 + -0.0) + 0.0;
        }
    }
    if (FoamEnabled)
    {
        float2 sum59 = sum * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor14 = saturate((abs(mul(float4(float3(sum.x, sum1, sum.y), 1.0), worldToPlane).xz) - 0.5)
            * -19.999996);
        float2 product36 = factor14 * factor14 * (3.0 - factor14 * 2.0);
        float product37 = product36.y * product36.x;
        float value55;
        if (!condition6)
        {
            float3 transformed27 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio22 = transformed27.xy / transformed27.z;
            float3 transformed28 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed28.xy / transformed28.z), normalize(ratio22)))
            {
                value55 = 1.0;
            }
            else
            {
                float2 factor15 = saturate((abs(ratio22) - 0.8) * 5.263158);
                value55 = 1.0 - max(factor15.y, factor15.x);
            }
            bool2 condition52 = ratio22 >= -1.0;
            bool2 condition53 = 1.0 >= ratio22;
            bool condition54 = condition53.y && condition53.x && condition52.y && condition52.x;
            value26 = condition54 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value26;
            value27 = condition54 ? 2 : value27;
        }
        else
        {
            value55 = 1.0;
        }
        bool condition55 = value27 >= 0;
        float value56;
        if (condition55)
        {
            value56 = value55 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value26, 0.0, 0.0)).y;
        }
        else
        {
            value56 = 0.0;
        }
        float value57 = condition55 ? value56 : 0.0;
        float factor16 = saturate(vectorLength1 * (1.0 / (g_softDepth + 0.3)));
        float product38 = factor16 * factor16 * (3.0 - factor16 * 2.0);
        float product40 = product39 * product38;
        float factor12, value53, value54, sum62, factor13;
        float2 product35;
        if (UseAmplitudes || UseFlowmap)
        {
            float2 sum60 = product6 + sum;
            factor12 = saturate((sum60.x + product7.x) / sum2.x);
            factor13 = saturate((product7.y - sum60.y * 1.0) / sum2.y);
            if (UseFlowmap)
            {
                product35 = (tex2D(g_flowMapDirectionsSampler, float2(factor12, factor13)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;
                value53 = frac(g_foamScrollAndFlowParameters.z * g_time.x);
                float2 sum61 = value53 + float2(0.5, -0.5);
                value54 = frac(sum61.x);
                sum62 = abs(sum61.y) * 2.0;
            }
        }
        float flowMap1W;
        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor12, factor13)).w;
        }
        float coastFoamMapW;
        if (UseFlowmap)
        {
            coastFoamMapW = lerp(tex2D(coastFoamSampler, sum59 - product35.yx * value53).w,
                tex2D(coastFoamSampler, sum59 - product35.yx * value54).w, sum62);
        }
        else
        {
            coastFoamMapW = tex2D(coastFoamSampler, sum59).w;
        }
        float sum63 = coastFoamMapW + flowMap1W;
        if (UseAmplitudes)
        {
            sum63 -= 1.0;
        }
        product42 += saturate(product37 * saturate(sum63 * g_foamContrastScale.x) * product38 + value57 * product40);
    }
    float2 ratio23;
    if (Quality == 0)
    {
        ratio23 = vectorLength1 * g_DRRParams.xy * float2(6.0, 18.0) / length(ratio21 - g_cameraPos.xyz);
    }
    float sum67 = 1.0 - ((0.01 < product42 ? 1.0 : 0.0) * (0.1 - power * 0.75) + power * 0.75);
    float product43 = sum67 * sum67;
    float product44 = product43 * product43;
    float product45 = product44 * product44;
    float product46 = product44 * 0.5;
    float sum68 = 1.0 - product44 * 0.5;
    float blended1 = lerp(factor10, 1.0, saturate(product42 * 50.0));
    float sum70 = blended1 * 2.0;
    float value65;
    if (FoamEnabled)
    {
        value65 = -product42;
    }
    else
    {
        value65 = -product39 * foamParticlesY;
    }
    float sum71 = value65 + 1.0;
    float product47 = sum71 * sum71;
    float value73;
    if (UseWave2)
    {
        value73 = normalize(float3(sum33, sum74, sum32)).y;
    }
    else
    {
        value73 = direction8.y;
    }
    float2 value72;
    if (UseWave2)
    {
        value72 = normalize(float3(sum33, sum74, sum32)).xz;
    }
    else
    {
        value72 = direction8.zx;
    }
    float ratio26 = value73 / max(g_scaleParameters.w, 0.00001);
    float2 ratio25 = value72 / 1.0;
    float3 value75, product53;
    if (UseAmplitudes)
    {
        float sum76 = flowMap1Sample.x * (ratio26 - 1.0) + 1.0;
        float2 sum75 = flowMap1Sample.x * (ratio25 + -0.0) + 0.0;
        float3 value74;
        if (UseWave2)
        {
            value74 = normalize(float3(sum75.x, sum76, sum75.y));
        }
        else
        {
            value74 = normalize(float3(sum75.y, sum76, sum75.x));
        }
        product53 = flowMap1Sample.x * value74;
        if (UseWave2)
        {
            value75 = product53 + normalize(float3(sum48.x, flowMap1Sample1.y * (ratio4 - 1.0) + 1.0, sum48.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value75 = normalize(float3(ratio25.x, ratio26, ratio25.y)) + normalize(float3(ratio3.x, ratio4, ratio3.y));
    }
    float2 sum78, sum77;
    float3 direction12;
    if (UseWave2)
    {
        direction12 = normalize(value75 + float3(0.0, 0.00001, 0.0));
        sum78 = direction12.xz + value50;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product53 = normalize(float3(ratio25.y, ratio26, ratio25.x));
        }
        sum77 = product53.xz + value50 * value32 + 0.0;
    }
    float3 value76;
    if (UseWave2)
    {
        value76 = normalize(float3(sum78.x, direction12.y + value51, sum78.y));
    }
    else
    {
        value76 = normalize(float3(sum77.x, product53.y + value51 * value32 + 0.00001, sum77.y));
    }
    float dotProduct17 = dot(-g_sunLight.m_dir, value76);
    float3 product54 = underWaterSample.y * (saturate((dotProduct17 + 0.3) * 0.7692308) * product34);
    float sum79 = max(dot(g_sh9[0].wyz, value76) + g_sh9[0].x, 0.0001) * value76.y + product54.x;
    float sum80 = max(dot(g_sh9[1].wyz, value76) + g_sh9[1].x, 0.0001) * value76.y + product54.y;
    float sum81 = max(dot(g_sh9[2].wyz, value76) + g_sh9[2].x, 0.0001) * value76.y + product54.z;
    float dotProduct18 = dot(direction6, value76);
    float sum82 = 1.0 - abs(dotProduct18);
    float product55 = sum82 * sum82;
    float2 sum83 = ratio21.xz - value76.xz * g_DRRParams.xy * 0.25 * value60;
    float3 transformed31 = mul(float4(float3(sum83.x, -0.0 * value60 + ratio21.y, sum83.y), 1.0),
        g_jitteredViewProjMat).xyw;
    float2 value77 = min(value61,
        max(saturate(transformed31.xy / transformed31.z * float2(0.5, -0.5) + 0.5) * g_DRRParams.xy, 0.0));
    float4 transformed32 = mul(float4(float3(value77 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value77, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 ratio27 = transformed32.xyz / transformed32.w;
    if (input.texcoord0.y < ratio27.y)
    {
        value77 = product;
        ratio27 = ratio21;
    }
    float factor20 = saturate(dotProduct17);
    float factor21 = saturate(dot(value76, direction11));
    float sum90 = (factor21 * product45 - factor21) * factor21 + 1.0;
    float ratio30 = product45 / (sum90 * sum90 * 3.1415925);
    float sum91 = (abs(dotProduct18) * sum68 + product46) * (factor20 * sum68 + product46) + 1.1755e-38;
    float2 ratio31 = (value76.x * g_viewMat[0].xz + value76.z * g_viewMat[2].xz) * sqrt(max(value64, 1.0)) * 10.0
        / transformed29;
    float2 value82 = min(value61, max(input.sv_position0.xy * g_screen.zw + ratio31, 0.0));
    float4 transformed35 = mul(float4(float3(value82 - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value82) * g_DRRParams.xy, 0.0, 0.0)).x)), 1.0),
        g_worldReconstructionMat);
    float3 reflectionMapXyz;
    if (length(g_cameraPos.xyz - transformed35.xyz / transformed35.w) < vectorLength2)
    {
        float2 value83 = min(value61, max(product - ratio31 * 0.5, 0.0));
        float4 transformed36 = mul(float4(float3(value83 - g_TAAParams.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value83) * g_DRRParams.xy, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat);
        if (length(g_cameraPos.xyz - transformed36.xyz / transformed36.w) < vectorLength2)
        {
            reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(product, 0.0, sum70)).xyz;
        }
        else
        {
            reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(value83, 0.0, sum70)).xyz;
        }
    }
    else
    {
        reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(value82, 0.0, sum70)).xyz;
    }
    float3 product61 = underWaterSample.y
        * min(max(product34 * (factor20 * (0.25 / sum91 * ratio30 * sum69)), 0.0), 200000.0);
    if (Quality != 0)
    {
        if (!(input.texcoord0.y < ratio27.y))
        {
            product = value77;
            ratio21 = ratio27;
        }
        value77 = product;
        ratio27 = ratio21;
    }
    float4 bbCopy2Sample = tex2Dlod(bbCopy2LINEARSampler, float4(value77, 0.0, 0.0));
    float value79 = max(bbCopy2Sample.w, 0.00001);
    float ratio28 = bbCopy2Sample.x / value79;
    float4 factor19 = saturate((ratio27.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value81 = max(factor19.yw, factor19.xz);
    float sum87 = ratio27.y - g_cameraPos.y;
    float2 sum86 = ratio27.xz - g_cameraPos.xz;
    float dotProduct20 = dot(float3(sum86.x, sum87, sum86.y), float3(sum86.x, sum87, sum86.y));
    float product56 = (0.001 < abs(sum87) ? sum87 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio29 = (1.0 - exp2(-product56)) * g_fogParamsView.x / product56;
    float product57 = dotProduct20 * rsqrt(dotProduct20);
    float3 product58 = pow(saturate(dot(normalize(float3(sum86.x, sum87, sum86.y)), -g_sunLight.m_dir)), value62)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product59 = max(product57 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio29;
    float sum89 = ratio27.y - input.texcoord0.y;
    float2 sum88 = ratio27.xz - input.texcoord0.xz;
    float4 underWaterParticlesSample = tex2Dlod(g_underWaterParticlesSampler, float4(value77, 0.0, 0.0));
    float product60 = (normalize(float3(sum88.x, sum89, sum88.y)).y - 1.0) * g_fogColorAndInvDepth.w;
    float value84 = condition56 ? max(value81.y, value81.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - ratio27.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float blended3 = lerp(1.0
        - min(exp2(-(ratio29 * max(product57 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value84);
    float3 product62 = (g_fogParams.m_colorEdgeFog.xyz * blended3
        + lerp(1.0 - min(exp2(-product59), 1.0), 1.0, value84) * product58) * g_fogParams.m_scatterStartEnabled.y;
    float sum92 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    if (condition57)
    {
        float value86 = float(g_volumetricFogParams.fogTextureDepth);
        float product63 = log2(length(float3(sum86.x, sum87, sum86.y)) / g_volumetricFogParams.fogDistance * value86
            / g_volumetricFogParams.curveCConst + 1.0) * g_volumetricFogParams.curvePConst;
        float2 value85;
        float3 transformed37;
        if (Quality != 0)
        {
            transformed37 = mul(float4(ratio21, 1.0), g_jitteredViewProjMat).xyw;
        }
        else
        {
            float3 transformed38 = mul(float4(ratio27, 1.0), g_jitteredViewProjMat).xyw;
            value85 = transformed38.xy / transformed38.z;
        }
        if (Quality != 0)
        {
            value85 = transformed37.xy / transformed37.z;
        }
        float4 volumetricFogTextureSample1 = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(saturate(value85 * float2(0.5, -0.5) + 0.5), saturate(product63 * 1.0000002 / value86)), 0.0);
        product62 = product62 * volumetricFogTextureSample1.w + volumetricFogTextureSample1.xyz;
        sum92 *= volumetricFogTextureSample1.w;
    }
    float3 value87 = condition58 ? product62 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product62;
    float value88 = condition58 ? sum92 * g_localFogForwardParams.w : sum92;
    bool condition59 = value88 >= 0.01;
    float sum94 = input.texcoord0.y - ratio27.y;
    float3 power1 = pow(tex2Dlod(g_rampSampler,
        float4(float2(saturate((length(float3(sum88.x, sum89, sum88.y)) + sum94) / g_rampDepth), 0.5), 0.0, 0.0)).xyz,
        2.2);
    float2 sum93 = input.texcoord0.xz - ratio27.xz;
    float vectorLength3 = length(float3(sum93.x, sum94, sum93.y));
    float value89 = min(vectorLength3, 1.0);
    float sum95 = value89 * value89 * (3.0 - value89 * 2.0)
        * (g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value77, 0.0).x * 12.566371 - 1.0) + 1.0;
    float product64 = vectorLength3 * product60 * 1.442695;
    float3 product65 = (exp2(product64) - 1.0) / product60 * sum65 * product41 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float sum96 = lerp(sum95 * (condition59 ? (ratio28 - value87.x) / value88 : ratio28) * power1.x, sum79
        * underWaterParticlesSample.x, underWaterParticlesSample.w) * value59 + product65.x;
    float value80;
    float4 bbCopy2Sample1, bbCopy2Sample2;
    if (Quality == 0)
    {
        float2 sum84 = value77 - input.sv_position0.xy * g_screen.zw;
        float dotProduct19 = dot(sum84, sum84);
        float4 value78 = min(value61.xyxy,
            max(ratio23.xxyy * (dotProduct19 == 0.0 ? 0.0 : normalize(sum84).xyxy) * g_screen.zwzw + value77.xyxy,
            0.0));
        float4 sum85 = value78 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float2 transformed33 = mul(float4(float3(sum85.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value78.xy, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat).yw;
        float2 transformed34 = mul(float4(float3(sum85.zw, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value78.zw, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat).yw;
        bbCopy2Sample1 = tex2Dlod(bbCopy2LINEARSampler,
            float4(input.texcoord0.y < transformed33.x / transformed33.y ? value77 : value78.xy, 0.0, 0.0));
        bbCopy2Sample2 = tex2Dlod(bbCopy2LINEARSampler,
            float4(input.texcoord0.y < transformed34.x / transformed34.y ? value77 : value78.zw, 0.0, 0.0));
        value79 = max(bbCopy2Sample1.w, 0.00001);
        value80 = max(bbCopy2Sample2.w, 0.00001);
    }
    else
    {
        value80 = value79;
    }
    float bbCopy2Y;
    if (Quality == 0)
    {
        bbCopy2Y = bbCopy2Sample1.y;
    }
    else
    {
        bbCopy2Y = bbCopy2Sample.y;
    }
    float ratio32 = bbCopy2Y / value79;
    float bbCopy2Z;
    if (Quality == 0)
    {
        bbCopy2Z = bbCopy2Sample2.z;
    }
    else
    {
        bbCopy2Z = bbCopy2Sample.z;
    }
    float ratio33 = bbCopy2Z / value80;
    float sum97 = lerp(sum95 * (condition59 ? (ratio32 - value87.y) / value88 : ratio32) * power1.y, sum80
        * underWaterParticlesSample.y, underWaterParticlesSample.w) * value59 + product65.y;
    float sum98 = lerp(sum95 * (condition59 ? (ratio33 - value87.z) / value88 : ratio33) * power1.z, sum81
        * underWaterParticlesSample.z, underWaterParticlesSample.w) * value59 + product65.z;
    float3 sum99 = product61
        + lerp(float3(sum96, sum97, sum98), reflectionMapXyz, (product55 * product55 * sum82 * 0.98 + 0.02)
        * (product47 * product47));
    float blended4 = lerp(sum98, lerp(sum99.z, product61.z + sum81, product42), product32);
    float sum100 = lerp(sum96, lerp(sum99.x, product61.x + sum79, product42), product32) * value70 + value69.x;
    float sum101 = lerp(sum97, lerp(sum99.y, product61.y + sum80, product42), product32) * value70 + value69.y;
    output.sv_target0 = float4(min(max(sum100, 0.0), 100.0), min(max(sum101, 0.0), 100.0),
        min(max(blended4 * value70 + value69.z, 0.0), 100.0), value71);
    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    VS_OUTPUT output;
    bool2 condition = -0.49 >= input.position0.xz;
    bool4 condition1 = 0.0 < input.texcoord5;
    bool2 condition2 = condition && condition1.yx;
    bool2 condition3 = input.position0.xz >= 0.49;
    bool2 condition4 = condition1.zw && condition3.yx;
    bool condition5 = condition4.x || condition2.y || condition2.x || condition4.y;
    bool4 condition6 = 0.0 < input.texcoord6;
    bool condition7 = condition.y && condition.x && condition6.x;
    bool2 condition8 = condition6.yw && condition && condition3.yx;
    float value = condition8.y || condition6.z && condition3.y && condition3.x || condition8.x || condition7
        || condition5 ? 1.0 : 0.0;
    float2 sum = input.texcoord0 * value + input.position0.xz;
    float4 sum1 = sum.y * input.texcoord3
        + (sum.x * input.texcoord1 + (0.0 * value + input.position0.y) * input.texcoord2) + input.texcoord4;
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
    bool condition14 = condition13.y && condition13.x && condition12.y && condition12.x;
    float2 value1 = condition11 ? transformed1 : condition14
        ? mul(float4(sum1.xyz, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value2 = condition11 ? (!condition11 ? -1 : 0) : condition14 ? 1 : !condition11 ? -1 : 0;
    if (!(condition11 || condition14))
    {
        float3 transformed3 = mul(float4(sum1.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio2 = transformed3.xy / transformed3.z;
        bool2 condition15 = ratio2 >= -1.0;
        bool2 condition16 = 1.0 >= ratio2;
        bool condition17 = condition16.y && condition16.x && condition15.y && condition15.x;
        value1 = condition17 ? mul(float4(sum1.xyz, 1.0), g_afCascade3[2].textureMatrix).xy : value1;
        value2 = condition17 ? 2 : value2;
    }
    bool condition18 = value2 >= 0;
    float afAtlasTexture3X;
    if (condition18)
    {
        afAtlasTexture3X = tex2Dlod(g_afAtlasSampler3Sampler, float4(value1, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X = 0.0;
    }
    float value3 = condition18 ? afAtlasTexture3X : 0.0;
    float3 sum2 = sum1.xyz + float3(-1.0, 0.0, 1.0);
    float3 transformed4 = mul(float4(sum2, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio3 = transformed4.xy / transformed4.z;
    bool2 condition19 = ratio3 >= -1.0;
    bool2 condition20 = 1.0 >= ratio3;
    bool condition21 = condition20.y && condition20.x && condition19.y && condition19.x;
    float2 transformed5 = mul(float4(sum2, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed6 = mul(float4(sum2, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio4 = transformed6.xy / transformed6.z;
    bool2 condition22 = ratio4 >= -1.0;
    bool2 condition23 = 1.0 >= ratio4;
    bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
    float2 value4 = condition21 ? transformed5 : condition24 ? mul(float4(sum2, 1.0), g_afCascade3[1].textureMatrix).xy
        : transformed5;
    int value5 = condition21 ? (!condition21 ? -1 : 0) : condition24 ? 1 : !condition21 ? -1 : 0;
    if (!(condition21 || condition24))
    {
        float3 transformed7 = mul(float4(sum2, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio5 = transformed7.xy / transformed7.z;
        bool2 condition25 = ratio5 >= -1.0;
        bool2 condition26 = 1.0 >= ratio5;
        bool condition27 = condition26.y && condition26.x && condition25.y && condition25.x;
        value4 = condition27 ? mul(float4(sum2, 1.0), g_afCascade3[2].textureMatrix).xy : value4;
        value5 = condition27 ? 2 : value5;
    }
    bool condition28 = value5 >= 0;
    float afAtlasTexture3X1;
    if (condition28)
    {
        afAtlasTexture3X1 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value4, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X1 = 0.0;
    }
    float value6 = condition28 ? afAtlasTexture3X1 : 0.0;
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
    float2 value7 = condition31 ? transformed9 : condition34
        ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed9;
    int value8 = condition31 ? (!condition31 ? -1 : 0) : condition34 ? 1 : !condition31 ? -1 : 0;
    if (!(condition31 || condition34))
    {
        float3 transformed11 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed11.xy / transformed11.z;
        bool2 condition35 = ratio8 >= -1.0;
        bool2 condition36 = 1.0 >= ratio8;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        value7 = condition37 ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value7;
        value8 = condition37 ? 2 : value8;
    }
    bool condition38 = value8 >= 0;
    float afAtlasTexture3X2;
    if (condition38)
    {
        afAtlasTexture3X2 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value7, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X2 = 0.0;
    }
    float value9 = condition38 ? afAtlasTexture3X2 : 0.0;
    float value10 = min(min(value3, value6), value9);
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
    float2 value11 = condition41 ? transformed13 : condition44
        ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[1].textureMatrix).xy : transformed13;
    int value12 = condition41 ? (!condition41 ? -1 : 0) : condition44 ? 1 : !condition41 ? -1 : 0;
    if (!(condition41 || condition44))
    {
        float3 transformed15 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio11 = transformed15.xy / transformed15.z;
        bool2 condition45 = ratio11 >= -1.0;
        bool2 condition46 = 1.0 >= ratio11;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        value11 = condition47 ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].textureMatrix).xy : value11;
        value12 = condition47 ? 2 : value12;
    }
    bool condition48 = value12 >= 0;
    float afAtlasTexture3X3;
    if (condition48)
    {
        afAtlasTexture3X3 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value11, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X3 = 0.0;
    }
    float value13 = condition48 ? afAtlasTexture3X3 : 0.0;
    float value14 = max(max(max(value3, value6), value9), value13);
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
    float2 value15 = condition51 ? transformed17 : condition54
        ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed17;
    int value16 = condition51 ? (!condition51 ? -1 : 0) : condition54 ? 1 : !condition51 ? -1 : 0;
    if (!(condition51 || condition54))
    {
        float3 transformed19 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio14 = transformed19.xy / transformed19.z;
        bool2 condition55 = ratio14 >= -1.0;
        bool2 condition56 = 1.0 >= ratio14;
        bool condition57 = condition55.y && condition55.x && condition56.y && condition56.x;
        value15 = condition57 ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy : value15;
        value16 = condition57 ? 2 : value16;
    }
    bool condition58 = value16 >= 0;
    float afAtlasTexture3X4;
    if (condition58)
    {
        afAtlasTexture3X4 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value15, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X4 = 0.0;
    }
    float value17 = condition58 ? afAtlasTexture3X4 : 0.0;
    output.texcoord0 = sum1;
    output.texcoord1 = float4(0.0, 0.0, abs(max(value14, value17) - min(min(value10, value13), value17)),
        exp2(value * 2.0) * input.texcoord7.x);
    output.sv_position0 = mul(float4(sum1.xyz, 1.0), g_jitteredViewProjMat);
    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool FoamEnabled, uniform int Quality, uniform bool UseAmplitudes,
    uniform bool UseFlowmap, uniform bool UseWave2)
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
    float factor1 = saturate(animationInterpolator);
    float3 sum30 = g_cameraPos.xyz - input.texcoord0.xyz;
    float3 direction6 = normalize(sum30);
    float3 gradientX2 = ddx(input.texcoord0.xyz);
    float3 gradientY2 = ddy(input.texcoord0.xyz);
    float3 direction7 = normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx);
    float value9;
    if (FoamEnabled)
    {
        value9 = dot(direction7, direction6);
    }
    else
    {
        value9 = dot(direction7.yxz, direction6.yxz);
    }
    float factor3 = saturate(value9);
    float product17 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float product18 = product17 * product17;
    float3 sum31 = input.texcoord0.xyz - g_cameraPos.xyz;
    float dotProduct11 = dot(sum31, sum31);
    float vectorLength = length(sum31);
    float value10 = max(g_projMat[0].x, g_projMat[1].y);
    float value11 = max(g_screen.y, g_screen.x);
    float ratio1 = dot((1.0 / value10).xx, vectorLength.xx) / value11;
    float product19 = ratio1 * ratio1;
    float2 value12 = min(log2(max(sqrt(product19 / (factor3 * product18)), 1.0)) * float2(0.2, 0.25), 1.0);
    float product20 = saturate(g_scaleParameters.w) * value12.x;
    float product21 = value12.y * value12.y;
    float3 transformed = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed.xy / transformed.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition.y && condition.x && condition1.y && condition1.x;
    float2 transformed1 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    bool condition6 = condition2 || condition5;
    float2 value26 = condition2 ? transformed1 : condition5
        ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value27 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value28;
    float2 value29;
    int value30;
    if (!condition6)
    {
        float3 transformed3 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed3.xy / transformed3.z;
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio7)))
        {
            value28 = 1.0;
        }
        else
        {
            float2 factor5 = saturate((abs(ratio7) - 0.8) * 5.263158);
            value28 = 1.0 - max(factor5.y, factor5.x);
        }
        bool2 condition7 = ratio7 >= -1.0;
        bool2 condition8 = 1.0 >= ratio7;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;
        value29 = condition9 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy : value26;
        value30 = condition9 ? 2 : value27;
    }
    else
    {
        value28 = 1.0;
        value29 = value26;
        value30 = value27;
    }
    bool condition10 = value30 >= 0;
    float value31;
    if (condition10)
    {
        value31 = value28 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value29, 0.0, 0.0)).x;
    }
    else
    {
        value31 = 0.0;
    }
    bool condition11 = abs(condition10 ? value31 : 0.0) < 0.00001;
    float3 transformed25 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_jitteredViewProjMat).xyw;
    float2 sum56 = transformed25.xy / transformed25.z * float2(0.5, -0.5) + 0.5;
    float4 transformed26 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 ratio21 = transformed26.xyz / transformed26.w;
    float3 sum57 = input.texcoord0.xyz - ratio21;
    float vectorLength1 = length(sum57);
    float vectorLength2 = length(sum30);
    float factor11 = saturate(vectorLength1 * (1.0 / g_softDepth));
    float product32 = factor11 * factor11 * (3.0 - factor11 * 2.0);
    float2 sum58 = 1.0 - g_DRRParams.zw;
    float2 value52;
    if (UseAmplitudes && UseFlowmap && UseWave2 || !UseAmplitudes && (!UseFlowmap || !UseWave2) || !FoamEnabled)
    {
        value52 = min(sum56, sum58);
    }
    else
    {
        value52 = min(sum58, sum56);
    }
    float2 product33 = value52 * g_DRRParams.xy;
    float4 underWaterSample = g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product33, 0.0);
    float3 product34 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value58 = min(saturate(direction6.y) * 5.0, 1.0);
    float product39 = value58 * value58 * (3.0 - value58 * 2.0);
    float value59 = min(exp2(-(vectorLength1 + sum57.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 sum64 = ratio21 - input.texcoord0.xyz;
    float value60 = dot(sum64, sum64) == 0.0 ? 0.0 : length(sum64);
    float2 value61 = g_DRRParams.xy < 1.0 ? (1.0 - g_DRRParams.zw * 2.0) * g_DRRParams.xy : 1.0;
    bool condition56 = 0.0 != g_fogParams.m_colorEdgeFog.w;
    float value62 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    bool condition57 = g_volumetricFogParams.fogEnabled != 0u;
    bool condition58 = 0.0 != g_localFogForwardEnable.x;
    float dotProduct15 = dot(direction6, g_sunLight.m_dir);
    float sum65 = 0.27749997 / pow(1.7225001 - dotProduct15 * 1.7, 1.5) + (dotProduct15 * dotProduct15 + 1.0);
    float3 product41 = (underWaterSample.y * 0.75 + 0.25) * (saturate(-g_sunLight.m_dir.y) * product34);
    float sum66 = 0.5 - transformed25.y * 0.5 / transformed25.z * 0.5;
    float foamParticlesY;
    if (0.999 >= sum66)
    {
        float value63;
        if (UseAmplitudes && UseFlowmap && UseWave2 || !UseAmplitudes && (!UseFlowmap || !UseWave2) || !FoamEnabled)
        {
            value63 = min(sum58.x, sum56.x) * g_DRRParams.x;
        }
        else
        {
            value63 = product33.x;
        }
        foamParticlesY = tex2Dlod(g_foamParticlesSampler,
            float4(float2(value63, min(sum58.y, sum66) * g_DRRParams.y), 0.0, 0.0)).y;
    }
    else
    {
        foamParticlesY = 0.0;
    }
    float product42 = product39 * foamParticlesY;
    float3 direction11 = normalize(direction6 - g_sunLight.m_dir);
    float dotProduct16 = dot(-g_sunLight.m_dir, direction11);
    float sum69 = exp2(dotProduct16 * (dotProduct16 * -5.55473 - 6.98316)) * 0.9800256 + 0.0199744;
    float transformed29 = mul(float4(input.texcoord0.xyz, 1.0), g_viewMat).z;
    float value64 = min(g_projMat[0].x, g_projMat[1].y);
    float4 factor17 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value66 = max(factor17.yw, factor17.xz);
    float value67 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value66.y, value66.x) : 0.0;
    float product48 = (0.001 < abs(sum31.y) ? sum31.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio24 = (1.0 - exp2(-product48)) * g_fogParamsView.x / product48;
    float product49 = dotProduct11 * rsqrt(dotProduct11);
    float3 product50 = pow(saturate(dot(normalize(sum31), -g_sunLight.m_dir)), value62)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product51 = max(product49 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio24;
    float blended2 = lerp(1.0
        - min(exp2(-(max(product49 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio24)), 1.0), 1.0,
        value67);
    float3 product52 = (g_fogParams.m_colorEdgeFog.xyz * blended2
        + lerp(1.0 - min(exp2(-product51), 1.0), 1.0, value67) * product50) * g_fogParams.m_scatterStartEnabled.y;
    float sum72 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;
    if (condition57)
    {
        float3 transformed30 = mul(float4(input.texcoord0.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor18 = saturate(transformed30.xy / transformed30.z * float2(0.5, -0.5) + 0.5);
        float value68 = float(g_volumetricFogParams.fogTextureDepth);
        float sum73 = vectorLength / g_volumetricFogParams.fogDistance * value68 / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor18, saturate(log2(sum73) * g_volumetricFogParams.curvePConst * 1.0000002 / value68)), 0.0);
        product52 = product52 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum72 *= volumetricFogTextureSample.w;
    }
    float3 value69 = condition58 ? product52 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product52;
    float value70 = condition58 ? sum72 * g_localFogForwardParams.w : sum72;
    float value71 = min(0.0, 100.0);
    float product14, product15, product16, value32;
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
            value32 = 0.0;
        }
        else
        {
            value32 = 1.0;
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
            product20 *= flowMap1Sample.x;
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
    float factor2, product26, sum37, product29, product30, sum36;
    float2 factor4;
    float4 flowMap1Sample1;
    if (UseWave2)
    {
        float2 product13 = g_scrollParameters.zw * g_time.x;
        factor2 = saturate(animationInterpolator2);
        float2 ratio2 = 1.0 / g_scaleParameters2.xz;
        float product22 = ratio2.y * ratio2.x;
        product26 = g_textureRotation.w * -1.0;
        sum36 = dot(input.texcoord0.xz, g_textureRotation.zw) * product22 + product13.x;
        sum37 = dot(input.texcoord0.xz, float2(product26, g_textureRotation.z)) * product22 + product13.y;
        float product27 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;
        float product28 = product27 * product27;
        float2 value19 = min(log2(max(sqrt(product19 / (factor3 * product28)), 1.0)) * float2(0.2, 0.25), 1.0);
        product29 = saturate(g_scaleParameters2.w) * value19.x;
        product30 = value19.y * value19.y;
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
            product20 = saturate(product20 + flowMap1Sample1.y * product29);
        }
        else
        {
            product20 = min(product20 + product29, 1.0);
        }
    }
    float value51;
    float2 value50;
    if (!condition11)
    {
        float2 sum49 = g_cameraPos.xz - sum;
        float ratio8 = length(float3(sum49.x, g_cameraPos.y - sum1, sum49.y)) / value10 / (value11 * 0.125);
        float value33 = max(ratio8 * 2.0, 0.1);
        float product31 = value33 * 0.0;
        float sum51 = product31 + sum1;
        float2 sum52 = product31 + sum;
        float2 sum50 = value33 + sum;
        float3 transformed5 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio9 = transformed5.xy / transformed5.z;
        bool2 condition12 = ratio9 >= -1.0;
        bool2 condition13 = 1.0 >= ratio9;
        bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
        float2 transformed6 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio10 = transformed7.xy / transformed7.z;
        bool2 condition15 = ratio10 >= -1.0;
        bool2 condition16 = 1.0 >= ratio10;
        bool condition17 = condition15.y && condition15.x && condition16.y && condition16.x;
        float2 value34 = condition14 ? transformed6 : condition17
            ? mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value35 = condition14 ? (!condition14 ? -1 : 0) : condition17 ? 1 : !condition14 ? -1 : 0;
        float value36;
        if (!(condition14 || condition17))
        {
            float3 transformed8 = mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio11 = transformed8.xy / transformed8.z;
            float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio11)))
            {
                value36 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio11) - 0.8) * 5.263158);
                value36 = 1.0 - max(factor6.y, factor6.x);
            }
            bool2 condition18 = ratio11 >= -1.0;
            bool2 condition19 = 1.0 >= ratio11;
            bool condition20 = condition18.y && condition18.x && condition19.y && condition19.x;
            value34 = condition20 ? mul(float4(float3(sum50.x, sum51, sum52.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value34;
            value35 = condition20 ? 2 : value35;
        }
        else
        {
            value36 = 1.0;
        }
        bool condition21 = value35 >= 0;
        float value37;
        if (condition21)
        {
            value37 = value36 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value34, 0.0, 0.0)).x;
        }
        else
        {
            value37 = 0.0;
        }
        float3 transformed15 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio15 = transformed15.xy / transformed15.z;
        bool2 condition32 = ratio15 >= -1.0;
        bool2 condition33 = 1.0 >= ratio15;
        bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
        float2 transformed16 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio16 = transformed17.xy / transformed17.z;
        bool2 condition35 = ratio16 >= -1.0;
        bool2 condition36 = 1.0 >= ratio16;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        float2 value42 = condition34 ? transformed16 : condition37
            ? mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value43 = condition34 ? (!condition34 ? -1 : 0) : condition37 ? 1 : !condition34 ? -1 : 0;
        float value44;
        if (!(condition34 || condition37))
        {
            float3 transformed18 = mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio17 = transformed18.xy / transformed18.z;
            float3 transformed19 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed19.xy / transformed19.z), normalize(ratio17)))
            {
                value44 = 1.0;
            }
            else
            {
                float2 factor8 = saturate((abs(ratio17) - 0.8) * 5.263158);
                value44 = 1.0 - max(factor8.y, factor8.x);
            }
            bool2 condition38 = ratio17 >= -1.0;
            bool2 condition39 = 1.0 >= ratio17;
            bool condition40 = condition38.y && condition38.x && condition39.y && condition39.x;
            value42 = condition40 ? mul(float4(float3(sum52.x, sum51, sum50.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value42;
            value43 = condition40 ? 2 : value43;
        }
        else
        {
            value44 = 1.0;
        }
        bool condition41 = value43 >= 0;
        float value45;
        if (condition41)
        {
            value45 = value44 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value42, 0.0, 0.0)).x;
        }
        else
        {
            value45 = 0.0;
        }
        float2 sum53 = sum - value33 * 1.0;
        float3 transformed10 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio12 = transformed10.xy / transformed10.z;
        bool2 condition22 = ratio12 >= -1.0;
        bool2 condition23 = 1.0 >= ratio12;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed11 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio13 = transformed12.xy / transformed12.z;
        bool2 condition25 = ratio13 >= -1.0;
        bool2 condition26 = 1.0 >= ratio13;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
        float2 value38 = condition24 ? transformed11 : condition27
            ? mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value39 = condition24 ? (!condition24 ? -1 : 0) : condition27 ? 1 : !condition24 ? -1 : 0;
        float value40;
        if (!(condition24 || condition27))
        {
            float3 transformed13 = mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio14 = transformed13.xy / transformed13.z;
            float3 transformed14 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed14.xy / transformed14.z), normalize(ratio14)))
            {
                value40 = 1.0;
            }
            else
            {
                float2 factor7 = saturate((abs(ratio14) - 0.8) * 5.263158);
                value40 = 1.0 - max(factor7.y, factor7.x);
            }
            bool2 condition28 = ratio14 >= -1.0;
            bool2 condition29 = 1.0 >= ratio14;
            bool condition30 = condition28.y && condition28.x && condition29.y && condition29.x;
            value38 = condition30 ? mul(float4(float3(sum53.x, sum51, sum52.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value38;
            value39 = condition30 ? 2 : value39;
        }
        else
        {
            value40 = 1.0;
        }
        bool condition31 = value39 >= 0;
        float value41;
        if (condition31)
        {
            value41 = value40 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value38, 0.0, 0.0)).x;
        }
        else
        {
            value41 = 0.0;
        }
        float3 transformed20 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio18 = transformed20.xy / transformed20.z;
        bool2 condition42 = ratio18 >= -1.0;
        bool2 condition43 = 1.0 >= ratio18;
        bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
        float2 transformed21 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio19 = transformed22.xy / transformed22.z;
        bool2 condition45 = ratio19 >= -1.0;
        bool2 condition46 = 1.0 >= ratio19;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        float2 value46 = condition44 ? transformed21 : condition47
            ? mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value47 = condition44 ? (!condition44 ? -1 : 0) : condition47 ? 1 : !condition44 ? -1 : 0;
        float value48;
        if (!(condition44 || condition47))
        {
            float3 transformed23 = mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio20 = transformed23.xy / transformed23.z;
            float3 transformed24 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed24.xy / transformed24.z), normalize(ratio20)))
            {
                value48 = 1.0;
            }
            else
            {
                float2 factor9 = saturate((abs(ratio20) - 0.8) * 5.263158);
                value48 = 1.0 - max(factor9.y, factor9.x);
            }
            bool2 condition48 = ratio20 >= -1.0;
            bool2 condition49 = 1.0 >= ratio20;
            bool condition50 = condition48.y && condition48.x && condition49.y && condition49.x;
            value46 = condition50 ? mul(float4(float3(sum52.x, sum51, sum53.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value46;
            value47 = condition50 ? 2 : value47;
        }
        else
        {
            value48 = 1.0;
        }
        bool condition51 = value47 >= 0;
        float value49;
        if (condition51)
        {
            value49 = value48 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value46, 0.0, 0.0)).x;
        }
        else
        {
            value49 = 0.0;
        }
        float sum54 = (condition21 ? value37 : 0.0) - (condition31 ? value41 : 0.0);
        float sum55 = (condition41 ? value45 : 0.0) - (condition51 ? value49 : 0.0);
        float3 direction10 = normalize(float3(0.0 * sum55 - value33 * sum54, 0.0 * sum54 - sum55 * value33, value33
            * value33 + -0.0));
        float dotProduct14 = dot(direction10.xy, direction10.xy);
        value50 = direction10.xy;
        value51 = (dotProduct14 < 0.1 ? dotProduct14 : 1.0) * direction10.z;
    }
    else
    {
        value50 = 0.0;
        if (!UseWave2)
        {
            value32 = 0.0;
        }
        value51 = 0.0;
    }
    float factor10 = saturate(product20 + 0.0);
    float power = pow(1.0 - factor10 * 0.7, 0.75);
    float sum74, sum35, value14, value15, dotProduct12, dotProduct13, sum33, sum32;
    float2 sum43, sum44;
    float3 direction8, direction9;
    if (UseWave2)
    {
        float value3 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));
        sum32 = product21 * (0.0 - dotProduct9 * value3) + direction2.z;
        sum33 = product21 * (0.0 - dotProduct8 * value3) + direction2.x;
        sum74 = product21 * (1.0 - direction.z * value3) + direction2.y;
        if (UseFlowmap)
        {
            float2 product23 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value13 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum34 = value13 + float2(0.5, -0.5);
            float2 product24 = -product23 * frac(sum34.x);
            float2 product25 = -product23 * value13;
            sum35 = abs(sum34.y) * 2.0;
            float sum41 = dot(product24.yx, g_textureRotation.zw) + sum36;
            float sum42 = dot(product24.yx, float2(product26, g_textureRotation.z)) + sum37;
            sum43 = tex2D(g_normalSampler21Sampler, float2(sum41, sum42)).yw * 2.0 - 1.0;
            value15 = sqrt(1.0 - dot(sum43.yx, sum43.yx));
            sum44 = tex2D(g_normalSampler22Sampler, float2(sum41, sum42)).yw * 2.0 - 1.0;
            sum36 += dot(product25.yx, g_textureRotation.zw);
            sum37 += dot(product25.yx, float2(product26, g_textureRotation.z));
        }
        float2 sum38 = tex2D(g_normalSampler21Sampler, float2(sum36, sum37)).yw * 2.0 - 1.0;
        float sum39 = 1.0 - dot(sum38.yx, sum38.yx);
        float2 sum40 = tex2D(g_normalSampler22Sampler, float2(sum36, sum37)).yw * 2.0 - 1.0;
        direction9 = normalize(float3(lerp(sum38.yx, sum40.yx, factor2),
            lerp(sqrt(sum39), sqrt(1.0 - dot(sum40.yx, sum40.yx)), factor2)));
        if (!UseFlowmap)
        {
            dotProduct12 = dot(float2(g_textureRotation.z, product26), direction9.xy);
            dotProduct13 = dot(g_textureRotation.wz, direction9.xy);
            value14 = rsqrt(dot(float3(dotProduct12, direction9.z, dotProduct13),
                float3(dotProduct12, direction9.z, dotProduct13)));
        }
    }
    else
    {
        direction8 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value7.z, dot(g_textureRotation.yx, value7.xy))), product14), direction5,
            product15), float3(0.0, 1.0, 0.0), product16), float3(0.0, 1.0, 0.0), product21));
    }
    float ratio4;
    float2 ratio3, sum48;
    if (UseWave2)
    {
        float value16, value17;
        float3 blended;
        if (UseFlowmap)
        {
            blended = lerp(direction9,
                normalize(float3(lerp(sum43.yx, sum44.yx, factor2),
                lerp(value15, sqrt(1.0 - dot(sum44.yx, sum44.yx)), factor2))), sum35);
            dotProduct12 = dot(float2(g_textureRotation.z, product26), blended.xy);
            dotProduct13 = dot(g_textureRotation.wz, blended.xy);
            value17 = rsqrt(dot(float3(dotProduct12, blended.z, dotProduct13),
                float3(dotProduct12, blended.z, dotProduct13)));
            value16 = blended.z;
        }
        else
        {
            value16 = direction9.z;
        }
        float2 value18;
        if (UseFlowmap)
        {
            value18 = normalize(float3(dotProduct12, blended.z, dotProduct13)).xz;
        }
        else
        {
            value18 = normalize(float3(dotProduct12, direction9.z, dotProduct13)).zx;
        }
        float value20;
        if (UseFlowmap)
        {
            value20 = -dotProduct12 * value17;
        }
        else
        {
            value20 = -dotProduct13 * value14;
        }
        float value21;
        if (UseFlowmap)
        {
            value21 = -dotProduct13 * value17;
        }
        else
        {
            value21 = -dotProduct12 * value14;
        }
        float value22;
        if (UseFlowmap)
        {
            value22 = -blended.z * value17;
        }
        else
        {
            value22 = -direction9.z * value14;
        }
        float sum45 = product30 * (value20 + 0.0) + value18.x;
        float sum46 = product30 * (value22 + 1.0) + normalize(float3(dotProduct12, value16, dotProduct13)).y;
        float sum47 = product30 * (value21 + 0.0) + value18.y;
        float value23;
        if (UseFlowmap)
        {
            value23 = sum45;
        }
        else
        {
            value23 = sum47;
        }
        float value24;
        if (UseFlowmap)
        {
            value24 = sum47;
        }
        else
        {
            value24 = sum45;
        }
        float2 value25;
        if (UseFlowmap)
        {
            value25 = normalize(float3(sum45, sum46, sum47)).xz;
        }
        else
        {
            value25 = normalize(float3(sum47, sum46, sum45)).xz;
        }
        ratio4 = normalize(float3(value23, sum46, value24)).y / max(g_scaleParameters2.w, 0.00001);
        ratio3 = value25 / 1.0;
        if (UseAmplitudes)
        {
            sum48 = flowMap1Sample1.y * (ratio3 + -0.0) + 0.0;
        }
    }
    if (FoamEnabled)
    {
        float2 sum59 = sum * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor14 = saturate((abs(mul(float4(float3(sum.x, sum1, sum.y), 1.0), worldToPlane).xz) - 0.5)
            * -19.999996);
        float2 product36 = factor14 * factor14 * (3.0 - factor14 * 2.0);
        float product37 = product36.y * product36.x;
        float value55;
        if (!condition6)
        {
            float3 transformed27 = mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio22 = transformed27.xy / transformed27.z;
            float3 transformed28 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
            if (0.0 < dot(normalize(transformed28.xy / transformed28.z), normalize(ratio22)))
            {
                value55 = 1.0;
            }
            else
            {
                float2 factor15 = saturate((abs(ratio22) - 0.8) * 5.263158);
                value55 = 1.0 - max(factor15.y, factor15.x);
            }
            bool2 condition52 = ratio22 >= -1.0;
            bool2 condition53 = 1.0 >= ratio22;
            bool condition54 = condition53.y && condition53.x && condition52.y && condition52.x;
            value26 = condition54 ? mul(float4(float3(sum.x, sum1, sum.y), 1.0), g_afCascade3[2].textureMatrix).xy
                : value26;
            value27 = condition54 ? 2 : value27;
        }
        else
        {
            value55 = 1.0;
        }
        bool condition55 = value27 >= 0;
        float value56;
        if (condition55)
        {
            value56 = value55 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value26, 0.0, 0.0)).y;
        }
        else
        {
            value56 = 0.0;
        }
        float value57 = condition55 ? value56 : 0.0;
        float factor16 = saturate(vectorLength1 * (1.0 / (g_softDepth + 0.3)));
        float product38 = factor16 * factor16 * (3.0 - factor16 * 2.0);
        float product40 = product39 * product38;
        float factor12, value53, value54, sum62, factor13;
        float2 product35;
        if (UseAmplitudes || UseFlowmap)
        {
            float2 sum60 = product6 + sum;
            factor12 = saturate((sum60.x + product7.x) / sum2.x);
            factor13 = saturate((product7.y - sum60.y * 1.0) / sum2.y);
            if (UseFlowmap)
            {
                product35 = (tex2D(g_flowMapDirectionsSampler, float2(factor12, factor13)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;
                value53 = frac(g_foamScrollAndFlowParameters.z * g_time.x);
                float2 sum61 = value53 + float2(0.5, -0.5);
                value54 = frac(sum61.x);
                sum62 = abs(sum61.y) * 2.0;
            }
        }
        float flowMap1W;
        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor12, factor13)).w;
        }
        float coastFoamMapW;
        if (UseFlowmap)
        {
            coastFoamMapW = lerp(tex2D(coastFoamSampler, sum59 - product35.yx * value53).w,
                tex2D(coastFoamSampler, sum59 - product35.yx * value54).w, sum62);
        }
        else
        {
            coastFoamMapW = tex2D(coastFoamSampler, sum59).w;
        }
        float sum63 = coastFoamMapW + flowMap1W;
        if (UseAmplitudes)
        {
            sum63 -= 1.0;
        }
        product42 += saturate(product37 * saturate(sum63 * g_foamContrastScale.x) * product38 + value57 * product40);
    }
    float2 ratio23;
    if (Quality == 0)
    {
        ratio23 = vectorLength1 * g_DRRParams.xy * float2(6.0, 18.0) / length(ratio21 - g_cameraPos.xyz);
    }
    float sum67 = 1.0 - ((0.01 < product42 ? 1.0 : 0.0) * (0.1 - power * 0.75) + power * 0.75);
    float product43 = sum67 * sum67;
    float product44 = product43 * product43;
    float product45 = product44 * product44;
    float product46 = product44 * 0.5;
    float sum68 = 1.0 - product44 * 0.5;
    float blended1 = lerp(factor10, 1.0, saturate(product42 * 50.0));
    float sum70 = blended1 * 2.0;
    float value65;
    if (FoamEnabled)
    {
        value65 = -product42;
    }
    else
    {
        value65 = -product39 * foamParticlesY;
    }
    float sum71 = value65 + 1.0;
    float product47 = sum71 * sum71;
    float value73;
    if (UseWave2)
    {
        value73 = normalize(float3(sum33, sum74, sum32)).y;
    }
    else
    {
        value73 = direction8.y;
    }
    float2 value72;
    if (UseWave2)
    {
        value72 = normalize(float3(sum33, sum74, sum32)).xz;
    }
    else
    {
        value72 = direction8.zx;
    }
    float ratio26 = value73 / max(g_scaleParameters.w, 0.00001);
    float2 ratio25 = value72 / 1.0;
    float3 value75, product53;
    if (UseAmplitudes)
    {
        float sum76 = flowMap1Sample.x * (ratio26 - 1.0) + 1.0;
        float2 sum75 = flowMap1Sample.x * (ratio25 + -0.0) + 0.0;
        float3 value74;
        if (UseWave2)
        {
            value74 = normalize(float3(sum75.x, sum76, sum75.y));
        }
        else
        {
            value74 = normalize(float3(sum75.y, sum76, sum75.x));
        }
        product53 = flowMap1Sample.x * value74;
        if (UseWave2)
        {
            value75 = product53 + normalize(float3(sum48.x, flowMap1Sample1.y * (ratio4 - 1.0) + 1.0, sum48.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value75 = normalize(float3(ratio25.x, ratio26, ratio25.y)) + normalize(float3(ratio3.x, ratio4, ratio3.y));
    }
    float2 sum78, sum77;
    float3 direction12;
    if (UseWave2)
    {
        direction12 = normalize(value75 + float3(0.0, 0.00001, 0.0));
        sum78 = direction12.xz + value50;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product53 = normalize(float3(ratio25.y, ratio26, ratio25.x));
        }
        sum77 = product53.xz + value50 * value32 + 0.0;
    }
    float3 value76;
    if (UseWave2)
    {
        value76 = normalize(float3(sum78.x, direction12.y + value51, sum78.y));
    }
    else
    {
        value76 = normalize(float3(sum77.x, product53.y + value51 * value32 + 0.00001, sum77.y));
    }
    float dotProduct17 = dot(-g_sunLight.m_dir, value76);
    float3 product54 = underWaterSample.y * (saturate((dotProduct17 + 0.3) * 0.7692308) * product34);
    float sum79 = max(dot(g_sh9[0].wyz, value76) + g_sh9[0].x, 0.0001) * value76.y + product54.x;
    float sum80 = max(dot(g_sh9[1].wyz, value76) + g_sh9[1].x, 0.0001) * value76.y + product54.y;
    float sum81 = max(dot(g_sh9[2].wyz, value76) + g_sh9[2].x, 0.0001) * value76.y + product54.z;
    float dotProduct18 = dot(direction6, value76);
    float sum82 = 1.0 - abs(dotProduct18);
    float product55 = sum82 * sum82;
    float2 sum83 = ratio21.xz - value76.xz * g_DRRParams.xy * 0.25 * value60;
    float3 transformed31 = mul(float4(float3(sum83.x, -0.0 * value60 + ratio21.y, sum83.y), 1.0),
        g_jitteredViewProjMat).xyw;
    float2 value77 = min(value61,
        max(saturate(transformed31.xy / transformed31.z * float2(0.5, -0.5) + 0.5) * g_DRRParams.xy, 0.0));
    float4 transformed32 = mul(float4(float3(value77 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value77, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 ratio27 = transformed32.xyz / transformed32.w;
    if (input.texcoord0.y < ratio27.y)
    {
        value77 = product;
        ratio27 = ratio21;
    }
    float factor20 = saturate(dotProduct17);
    float factor21 = saturate(dot(value76, direction11));
    float sum90 = (factor21 * product45 - factor21) * factor21 + 1.0;
    float ratio30 = product45 / (sum90 * sum90 * 3.1415925);
    float sum91 = (abs(dotProduct18) * sum68 + product46) * (factor20 * sum68 + product46) + 1.1755e-38;
    float2 ratio31 = (value76.x * g_viewMat[0].xz + value76.z * g_viewMat[2].xz) * sqrt(max(value64, 1.0)) * 10.0
        / transformed29;
    float2 value82 = min(value61, max(input.sv_position0.xy * g_screen.zw + ratio31, 0.0));
    float4 transformed35 = mul(float4(float3(value82 - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value82) * g_DRRParams.xy, 0.0, 0.0)).x)), 1.0),
        g_worldReconstructionMat);
    float3 reflectionMapXyz;
    if (length(g_cameraPos.xyz - transformed35.xyz / transformed35.w) < vectorLength2)
    {
        float2 value83 = min(value61, max(product - ratio31 * 0.5, 0.0));
        float4 transformed36 = mul(float4(float3(value83 - g_TAAParams.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value83) * g_DRRParams.xy, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat);
        if (length(g_cameraPos.xyz - transformed36.xyz / transformed36.w) < vectorLength2)
        {
            reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(product, 0.0, sum70)).xyz;
        }
        else
        {
            reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(value83, 0.0, sum70)).xyz;
        }
    }
    else
    {
        reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(value82, 0.0, sum70)).xyz;
    }
    float3 product61 = underWaterSample.y
        * min(max(product34 * (factor20 * (0.25 / sum91 * ratio30 * sum69)), 0.0), 200000.0);
    if (Quality != 0)
    {
        if (!(input.texcoord0.y < ratio27.y))
        {
            product = value77;
            ratio21 = ratio27;
        }
        value77 = product;
        ratio27 = ratio21;
    }
    float4 bbCopy2Sample = tex2Dlod(bbCopy2LINEARSampler, float4(value77, 0.0, 0.0));
    float value79 = max(bbCopy2Sample.w, 0.00001);
    float ratio28 = bbCopy2Sample.x / value79;
    float4 factor19 = saturate((ratio27.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value81 = max(factor19.yw, factor19.xz);
    float sum87 = ratio27.y - g_cameraPos.y;
    float2 sum86 = ratio27.xz - g_cameraPos.xz;
    float dotProduct20 = dot(float3(sum86.x, sum87, sum86.y), float3(sum86.x, sum87, sum86.y));
    float product56 = (0.001 < abs(sum87) ? sum87 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio29 = (1.0 - exp2(-product56)) * g_fogParamsView.x / product56;
    float product57 = dotProduct20 * rsqrt(dotProduct20);
    float3 product58 = pow(saturate(dot(normalize(float3(sum86.x, sum87, sum86.y)), -g_sunLight.m_dir)), value62)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product59 = max(product57 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio29;
    float sum89 = ratio27.y - input.texcoord0.y;
    float2 sum88 = ratio27.xz - input.texcoord0.xz;
    float4 underWaterParticlesSample = tex2Dlod(g_underWaterParticlesSampler, float4(value77, 0.0, 0.0));
    float product60 = (normalize(float3(sum88.x, sum89, sum88.y)).y - 1.0) * g_fogColorAndInvDepth.w;
    float value84 = condition56 ? max(value81.y, value81.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - ratio27.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float blended3 = lerp(1.0
        - min(exp2(-(ratio29 * max(product57 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value84);
    float3 product62 = (g_fogParams.m_colorEdgeFog.xyz * blended3
        + lerp(1.0 - min(exp2(-product59), 1.0), 1.0, value84) * product58) * g_fogParams.m_scatterStartEnabled.y;
    float sum92 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;
    if (condition57)
    {
        float value86 = float(g_volumetricFogParams.fogTextureDepth);
        float product63 = log2(length(float3(sum86.x, sum87, sum86.y)) / g_volumetricFogParams.fogDistance * value86
            / g_volumetricFogParams.curveCConst + 1.0) * g_volumetricFogParams.curvePConst;
        float2 value85;
        float3 transformed37;
        if (Quality != 0)
        {
            transformed37 = mul(float4(ratio21, 1.0), g_jitteredViewProjMat).xyw;
        }
        else
        {
            float3 transformed38 = mul(float4(ratio27, 1.0), g_jitteredViewProjMat).xyw;
            value85 = transformed38.xy / transformed38.z;
        }
        if (Quality != 0)
        {
            value85 = transformed37.xy / transformed37.z;
        }
        float4 volumetricFogTextureSample1 = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(saturate(value85 * float2(0.5, -0.5) + 0.5), saturate(product63 * 1.0000002 / value86)), 0.0);
        product62 = product62 * volumetricFogTextureSample1.w + volumetricFogTextureSample1.xyz;
        sum92 *= volumetricFogTextureSample1.w;
    }
    float3 value87 = condition58 ? product62 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product62;
    float value88 = condition58 ? sum92 * g_localFogForwardParams.w : sum92;
    bool condition59 = value88 >= 0.01;
    float sum94 = input.texcoord0.y - ratio27.y;
    float3 power1 = pow(tex2Dlod(g_rampSampler,
        float4(float2(saturate((length(float3(sum88.x, sum89, sum88.y)) + sum94) / g_rampDepth), 0.5), 0.0, 0.0)).xyz,
        2.2);
    float2 sum93 = input.texcoord0.xz - ratio27.xz;
    float vectorLength3 = length(float3(sum93.x, sum94, sum93.y));
    float value89 = min(vectorLength3, 1.0);
    float sum95 = value89 * value89 * (3.0 - value89 * 2.0)
        * (g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value77, 0.0).x * 12.566371 - 1.0) + 1.0;
    float product64 = vectorLength3 * product60 * 1.442695;
    float3 product65 = (exp2(product64) - 1.0) / product60 * sum65 * product41 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float sum96 = lerp(sum95 * (condition59 ? (ratio28 - value87.x) / value88 : ratio28) * power1.x, sum79
        * underWaterParticlesSample.x, underWaterParticlesSample.w) * value59 + product65.x;
    float value80;
    float4 bbCopy2Sample1, bbCopy2Sample2;
    if (Quality == 0)
    {
        float2 sum84 = value77 - input.sv_position0.xy * g_screen.zw;
        float dotProduct19 = dot(sum84, sum84);
        float4 value78 = min(value61.xyxy,
            max(ratio23.xxyy * (dotProduct19 == 0.0 ? 0.0 : normalize(sum84).xyxy) * g_screen.zwzw + value77.xyxy,
            0.0));
        float4 sum85 = value78 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float2 transformed33 = mul(float4(float3(sum85.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value78.xy, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat).yw;
        float2 transformed34 = mul(float4(float3(sum85.zw, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value78.zw, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat).yw;
        bbCopy2Sample1 = tex2Dlod(bbCopy2LINEARSampler,
            float4(input.texcoord0.y < transformed33.x / transformed33.y ? value77 : value78.xy, 0.0, 0.0));
        bbCopy2Sample2 = tex2Dlod(bbCopy2LINEARSampler,
            float4(input.texcoord0.y < transformed34.x / transformed34.y ? value77 : value78.zw, 0.0, 0.0));
        value79 = max(bbCopy2Sample1.w, 0.00001);
        value80 = max(bbCopy2Sample2.w, 0.00001);
    }
    else
    {
        value80 = value79;
    }
    float bbCopy2Y;
    if (Quality == 0)
    {
        bbCopy2Y = bbCopy2Sample1.y;
    }
    else
    {
        bbCopy2Y = bbCopy2Sample.y;
    }
    float ratio32 = bbCopy2Y / value79;
    float bbCopy2Z;
    if (Quality == 0)
    {
        bbCopy2Z = bbCopy2Sample2.z;
    }
    else
    {
        bbCopy2Z = bbCopy2Sample.z;
    }
    float ratio33 = bbCopy2Z / value80;
    float sum97 = lerp(sum95 * (condition59 ? (ratio32 - value87.y) / value88 : ratio32) * power1.y, sum80
        * underWaterParticlesSample.y, underWaterParticlesSample.w) * value59 + product65.y;
    float sum98 = lerp(sum95 * (condition59 ? (ratio33 - value87.z) / value88 : ratio33) * power1.z, sum81
        * underWaterParticlesSample.z, underWaterParticlesSample.w) * value59 + product65.z;
    float3 sum99 = product61
        + lerp(float3(sum96, sum97, sum98), reflectionMapXyz, (product55 * product55 * sum82 * 0.98 + 0.02)
        * (product47 * product47));
    float blended4 = lerp(sum98, lerp(sum99.z, product61.z + sum81, product42), product32);
    float sum100 = lerp(sum96, lerp(sum99.x, product61.x + sum79, product42), product32) * value70 + value69.x;
    float sum101 = lerp(sum97, lerp(sum99.y, product61.y + sum80, product42), product32) * value70 + value69.y;
    output.sv_target0 = float4(min(max(sum100, 0.0), 100.0), min(max(sum101, 0.0), 100.0),
        min(max(blended4 * value70 + value69.z, 0.0), 100.0), value71);
    return output;
}


[domain("tri")]
fxo_tess_output_145 fxo_entry4(fxo_tess_patch_145 patchConstants, float3 domainLocation : SV_DomainLocation, const OutputPatch<fxo_tess_input_145, 3> vertices, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    float4 v0[3];
    float4 v1[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    fxo_tess_output_145 stageVertex;
    float4 patch0 = 0;
    float4 patch1 = 0;
    float4 patch2 = 0;
    float4 patch3 = 0;
    float4 domainPoint = float4(domainLocation, 0.0f);
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    if (UseWave2 == true) {
        uint4 r5 = 0u;
        uint4 r6 = 0u;
        if (UseFlowmap == true) {
            uint4 r7 = 0u;
            uint4 r8 = 0u;
            uint4 r9 = 0u;
            if (UseAmplitudes == true) {
                uint4 r10 = 0u;

                v0[0].xyzw = vertices[0].field0;
                v0[1].xyzw = vertices[1].field0;
                v0[2].xyzw = vertices[2].field0;
                v1[0].xyzw = vertices[0].field1;
                v1[1].xyzw = vertices[1].field1;
                v1[2].xyzw = vertices[2].field1;
                patch0.x = patchConstants.SV_TessFactor[0];
                patch1.x = patchConstants.SV_TessFactor[1];
                patch2.x = patchConstants.SV_TessFactor[2];
                patch3.x = patchConstants.SV_InsideTessFactor[0];

                precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v0[1].xyzx);
                uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
                precise float4 fxo_tmp_precise_s3 = mad(v0[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
                uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
                precise float4 fxo_tmp_precise_s5 = mad(v0[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
                uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
                precise float4 fxo_tmp_precise_s7 = (domainPoint.yyyy * v1[1]);
                precise float4 fxo_tmp_precise_s8 = mad(v1[0], domainPoint.xxxx, fxo_tmp_precise_s7);
                precise float4 fxo_tmp_precise_s9 = mad(v1[2], domainPoint.zzzz, fxo_tmp_precise_s8);
                precise float4 fxo_tmp_precise_s10 = mad(fxo_tmp_precise_s9.zzzz, (5.0f).xxxx, (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
                uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).w;
                precise float4 fxo_tmp_precise_s13 = (fxo_tmp_precise_s9.wwww / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
                uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
                uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s6).y;
                precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * float4(g_positionToTexture[1][0], g_positionToTexture[1][1], g_positionToTexture[1][2], g_positionToTexture[1][3]).xzxx);
                uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
                uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s6).x;
                precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)), float4(g_positionToTexture[0][0], g_positionToTexture[0][1], g_positionToTexture[0][2], g_positionToTexture[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)));
                uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
                uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s6).z;
                precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)), float4(g_positionToTexture[2][0], g_positionToTexture[2][1], g_positionToTexture[2][2], g_positionToTexture[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).x)));
                uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
                precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)) + float4(g_positionToTexture[3][0], g_positionToTexture[3][1], g_positionToTexture[3][2], g_positionToTexture[3][3]).xzxx);
                uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
                uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(g_waterDepthSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
                precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y)), (0.00390625f).xxxx, asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
                uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
                uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).x;
                precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z)), (1.5258789e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)));
                uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
                precise float4 fxo_tmp_precise_s32 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).xxzx);
                uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
                uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
                precise float4 fxo_tmp_precise_s35 = (asfloat(uint4(fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z)) * asfloat(uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y)));
                uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
                precise float4 fxo_expr_6 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_250 = ((-fxo_expr_6.xyxx) + fxo_expr_6.zwzz);
                uint4 fxo_ssa_250_0 = asuint((fxo_precise_250));
                precise float4 fxo_expr_7 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_260 = (fxo_expr_7.xxxy + fxo_expr_7.zzzw);
                uint4 fxo_ssa_260_0 = asuint((fxo_precise_260));
                precise float4 fxo_precise_269 = mad((-asfloat(uint4(asuint(fxo_ssa_260_0).z, asuint(fxo_ssa_260_0).z, asuint(fxo_ssa_260_0).z, asuint(fxo_ssa_260_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z)));
                uint4 fxo_ssa_269_0 = asuint((fxo_precise_269));
                precise float4 fxo_precise_282 = (asfloat(uint4(asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).y, asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_ssa_282_0 = asuint((fxo_precise_282));
                precise float4 fxo_precise_292 = mad(float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).xxxy, asfloat(uint4(asuint(fxo_ssa_269_0).z, asuint(fxo_ssa_269_0).z, asuint(fxo_ssa_269_0).z, asuint(fxo_ssa_269_0).w)), asfloat(uint4(asuint(fxo_ssa_282_0).x, asuint(fxo_ssa_282_0).x, asuint(fxo_ssa_282_0).x, asuint(fxo_ssa_282_0).y)));
                uint4 fxo_ssa_292_0 = asuint((fxo_precise_292));
                precise float4 fxo_precise_302 = saturate((asfloat(uint4(asuint(fxo_ssa_292_0).z, asuint(fxo_ssa_292_0).z, asuint(fxo_ssa_292_0).z, asuint(fxo_ssa_292_0).w)) / asfloat(uint4(asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).y))));
                uint4 fxo_ssa_302_0 = asuint((fxo_precise_302));
                uint4 fxo_ssa_309_0 = asuint((tex2Dlod(g_flowMapAmplitudesSampler, float4(asfloat(uint4(asuint(fxo_ssa_302_0).z, asuint(fxo_ssa_302_0).w, asuint(fxo_ssa_302_0).z, asuint(fxo_ssa_302_0).z)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
                uint4 fxo_ssa_322_0 = asuint((tex2Dlod(g_flowMapDirectionsSampler, float4(asfloat(uint4(asuint(fxo_ssa_302_0).z, asuint(fxo_ssa_302_0).w, asuint(fxo_ssa_302_0).z, asuint(fxo_ssa_302_0).z)).xy, 0.0f, (0.0f).xxxx.x)).xzyw));
                precise float4 fxo_precise_335 = mad(asfloat(uint4(fxo_ssa_322_0.w, fxo_ssa_322_0.w, fxo_ssa_322_0.w, fxo_ssa_322_0.z)), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                uint4 fxo_ssa_335_0 = asuint((fxo_precise_335));
                precise float4 fxo_precise_350 = (asfloat(uint4(asuint(fxo_ssa_335_0).z, asuint(fxo_ssa_335_0).z, asuint(fxo_ssa_335_0).z, asuint(fxo_ssa_335_0).w)) * float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).wwww);
                uint4 fxo_ssa_350_0 = asuint((fxo_precise_350));
                precise float4 fxo_tmp_precise_s56 = (float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
                uint fxo_tmp_expr_s58 = asuint(fxo_tmp_ssa_s57).x;
                uint4 fxo_tmp_ssa_s59 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s58, fxo_tmp_expr_s58, fxo_tmp_expr_s58, fxo_tmp_expr_s58)))));
                precise float4 fxo_tmp_precise_s60 = (asfloat(uint4(fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x)) + float4(0.0f, 0.5f, -0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s61 = asuint((fxo_tmp_precise_s60));
                uint fxo_tmp_expr_s62 = asuint(fxo_tmp_ssa_s61).y;
                uint4 fxo_tmp_ssa_s63 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s62, fxo_tmp_expr_s62, fxo_tmp_expr_s62, fxo_tmp_expr_s62)))));
                precise float4 fxo_precise_387 = ((-asfloat(uint4(asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).w))) * asfloat(uint4(fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.y, fxo_tmp_ssa_s63.y)));
                uint4 fxo_ssa_387_0 = asuint((fxo_precise_387));
                precise float4 fxo_precise_395 = ((-asfloat(uint4(asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).w))) * asfloat(uint4(fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s59.x)));
                uint4 fxo_ssa_395_0 = asuint((fxo_precise_395));
                uint4 fxo_tmp_expr_s68 = asuint(fxo_tmp_ssa_s61);
                uint4 fxo_tmp_expr_s69 = uint4(fxo_tmp_expr_s68.z, fxo_tmp_expr_s68.z, fxo_tmp_expr_s68.z, fxo_tmp_expr_s68.z);
                precise float4 fxo_tmp_precise_s70 = (abs(asfloat(fxo_tmp_expr_s69)) + abs(asfloat(fxo_tmp_expr_s69)));
                uint4 fxo_tmp_ssa_s71 = asuint((fxo_tmp_precise_s70));
                uint4 fxo_ssa_412_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_387_0).y, asuint(fxo_ssa_387_0).w, asuint(fxo_ssa_387_0).y, asuint(fxo_ssa_387_0).y)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s73 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yxwz * float4(-1.0f, 1.0f, -1.0f, 1.0f));
                uint4 fxo_ssa_438_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_395_0).z, asuint(fxo_ssa_395_0).w, asuint(fxo_ssa_395_0).z, asuint(fxo_ssa_395_0).z)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_precise_453 = (asfloat(uint4(fxo_ssa_309_0.w, fxo_ssa_309_0.w, fxo_ssa_309_0.w, fxo_ssa_309_0.w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).wwww);
                uint4 fxo_ssa_453_0 = asuint((fxo_precise_453));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s78 = (fxo_tmp_expr_s77.zzzz * fxo_tmp_expr_s77.xxxx);
                uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
                precise float4 fxo_tmp_precise_s80 = (asfloat(uint4(asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).z, asuint(fxo_tmp_ssa_s79).z)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s81 = asuint((fxo_tmp_precise_s80));
                uint4 fxo_tmp_ssa_s82 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w)))));
                precise float4 fxo_tmp_precise_s83 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s81).z, asuint(fxo_tmp_ssa_s81).z, asuint(fxo_tmp_ssa_s81).z, asuint(fxo_tmp_ssa_s81).z))));
                uint4 fxo_tmp_ssa_s84 = asuint((fxo_tmp_precise_s83));
                uint4 fxo_tmp_ssa_s85 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s84).z, asuint(fxo_tmp_ssa_s84).z, asuint(fxo_tmp_ssa_s84).z, asuint(fxo_tmp_ssa_s84).z)))));
                uint4 fxo_tmp_ssa_s86 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s85.z)), (0.0f).xxxx)));
                precise float4 fxo_tmp_precise_s87 = (float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s89 = mad(asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y, fxo_tmp_ssa_s88.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)), fxo_tmp_precise_s87.xxyx);
                uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
                precise float4 fxo_precise_535 = (asfloat(uint4(fxo_ssa_438_0.x, fxo_ssa_438_0.x, fxo_ssa_438_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_395_0).z, asuint(fxo_ssa_395_0).w, asuint(fxo_ssa_395_0).z, asuint(fxo_ssa_395_0).z)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y)) + asfloat(uint4(asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).z)));
                uint4 fxo_ssa_535_0 = asuint((fxo_precise_535));
                uint4 fxo_ssa_542_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_535_0).z, asuint(fxo_ssa_535_0).w, asuint(fxo_ssa_535_0).z, asuint(fxo_ssa_535_0).z)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z)).x)).xwyz));
                precise float4 fxo_precise_555 = mad(asfloat(uint4(fxo_ssa_542_0.y, fxo_ssa_542_0.y, fxo_ssa_542_0.y, fxo_ssa_542_0.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_555_0 = asuint((fxo_precise_555));
                uint4 fxo_ssa_564_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_535_0).z, asuint(fxo_ssa_535_0).w, asuint(fxo_ssa_535_0).z, asuint(fxo_ssa_535_0).z)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z)).x)).xyzw));
                precise float4 fxo_precise_577 = mad(asfloat(uint4(fxo_ssa_564_0.w, fxo_ssa_564_0.w, fxo_ssa_564_0.w, fxo_ssa_564_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_577_0 = asuint((fxo_precise_577));
                precise float4 fxo_precise_586 = ((-asfloat(uint4(asuint(fxo_ssa_555_0).y, asuint(fxo_ssa_555_0).y, asuint(fxo_ssa_555_0).y, asuint(fxo_ssa_555_0).y))) + asfloat(uint4(asuint(fxo_ssa_577_0).w, asuint(fxo_ssa_577_0).w, asuint(fxo_ssa_577_0).w, asuint(fxo_ssa_577_0).w)));
                uint4 fxo_ssa_586_0 = asuint((fxo_precise_586));
                precise float4 fxo_precise_594 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_586_0).w, asuint(fxo_ssa_586_0).w, asuint(fxo_ssa_586_0).w, asuint(fxo_ssa_586_0).w)), asfloat(uint4(asuint(fxo_ssa_555_0).y, asuint(fxo_ssa_555_0).y, asuint(fxo_ssa_555_0).y, asuint(fxo_ssa_555_0).y)));
                uint4 fxo_ssa_594_0 = asuint((fxo_precise_594));
                precise float4 fxo_precise_604 = (asfloat(uint4(fxo_ssa_412_0.x, fxo_ssa_412_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_387_0).y, asuint(fxo_ssa_387_0).w, asuint(fxo_ssa_387_0).y, asuint(fxo_ssa_387_0).y)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y, fxo_ssa_412_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).z, asuint(fxo_tmp_ssa_s90).y)));
                uint4 fxo_ssa_604_0 = asuint((fxo_precise_604));
                uint4 fxo_ssa_611_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_604_0).y, asuint(fxo_ssa_604_0).z, asuint(fxo_ssa_604_0).y, asuint(fxo_ssa_604_0).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z)).x)).xyzw));
                precise float4 fxo_precise_624 = mad(asfloat(uint4(fxo_ssa_611_0.w, fxo_ssa_611_0.w, fxo_ssa_611_0.w, fxo_ssa_611_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_624_0 = asuint((fxo_precise_624));
                uint4 fxo_ssa_633_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_604_0).y, asuint(fxo_ssa_604_0).z, asuint(fxo_ssa_604_0).y, asuint(fxo_ssa_604_0).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s86.z)).x)).xywz));
                precise float4 fxo_precise_646 = mad(asfloat(uint4(fxo_ssa_633_0.z, fxo_ssa_633_0.z, fxo_ssa_633_0.z, fxo_ssa_633_0.z)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_646_0 = asuint((fxo_precise_646));
                precise float4 fxo_precise_655 = ((-asfloat(uint4(asuint(fxo_ssa_624_0).w, asuint(fxo_ssa_624_0).w, asuint(fxo_ssa_624_0).w, asuint(fxo_ssa_624_0).w))) + asfloat(uint4(asuint(fxo_ssa_646_0).z, asuint(fxo_ssa_646_0).z, asuint(fxo_ssa_646_0).z, asuint(fxo_ssa_646_0).z)));
                uint4 fxo_ssa_655_0 = asuint((fxo_precise_655));
                precise float4 fxo_precise_663 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_655_0).z, asuint(fxo_ssa_655_0).z, asuint(fxo_ssa_655_0).z, asuint(fxo_ssa_655_0).z)), asfloat(uint4(asuint(fxo_ssa_624_0).w, asuint(fxo_ssa_624_0).w, asuint(fxo_ssa_624_0).w, asuint(fxo_ssa_624_0).w)));
                uint4 fxo_ssa_663_0 = asuint((fxo_precise_663));
                precise float4 fxo_precise_673 = ((-asfloat(uint4(asuint(fxo_ssa_594_0).y, asuint(fxo_ssa_594_0).y, asuint(fxo_ssa_594_0).y, asuint(fxo_ssa_594_0).y))) + asfloat(uint4(asuint(fxo_ssa_663_0).z, asuint(fxo_ssa_663_0).z, asuint(fxo_ssa_663_0).z, asuint(fxo_ssa_663_0).z)));
                uint4 fxo_ssa_673_0 = asuint((fxo_precise_673));
                precise float4 fxo_precise_681 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s71).x, asuint(fxo_tmp_ssa_s71).x, asuint(fxo_tmp_ssa_s71).x, asuint(fxo_tmp_ssa_s71).x)), asfloat(uint4(asuint(fxo_ssa_673_0).z, asuint(fxo_ssa_673_0).z, asuint(fxo_ssa_673_0).z, asuint(fxo_ssa_673_0).z)), asfloat(uint4(asuint(fxo_ssa_594_0).y, asuint(fxo_ssa_594_0).y, asuint(fxo_ssa_594_0).y, asuint(fxo_ssa_594_0).y)));
                uint4 fxo_ssa_681_0 = asuint((fxo_precise_681));
                precise float4 fxo_precise_690 = (asfloat(uint4(asuint(fxo_ssa_453_0).w, asuint(fxo_ssa_453_0).w, asuint(fxo_ssa_453_0).w, asuint(fxo_ssa_453_0).w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).yyyy);
                uint4 fxo_ssa_690_0 = asuint((fxo_precise_690));
                precise float4 fxo_precise_698 = (asfloat(uint4(asuint(fxo_ssa_690_0).w, asuint(fxo_ssa_690_0).w, asuint(fxo_ssa_690_0).w, asuint(fxo_ssa_690_0).w)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_ssa_698_0 = asuint((fxo_precise_698));
                precise float4 fxo_tmp_precise_s123 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).xxxz);
                uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
                uint4 fxo_tmp_expr_s125 = asuint(fxo_tmp_ssa_s124);
                precise float4 fxo_tmp_precise_s126 = (asfloat(uint4(fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w)) * asfloat(uint4(fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z)));
                uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
                precise float4 fxo_precise_723 = mad(float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).xxxy, asfloat(uint4(asuint(fxo_ssa_269_0).z, asuint(fxo_ssa_269_0).z, asuint(fxo_ssa_269_0).z, asuint(fxo_ssa_269_0).w)), asfloat(uint4(asuint(fxo_ssa_282_0).x, asuint(fxo_ssa_282_0).x, asuint(fxo_ssa_282_0).x, asuint(fxo_ssa_282_0).y)));
                uint4 fxo_ssa_723_0 = asuint((fxo_precise_723));
                precise float4 fxo_precise_733 = saturate((asfloat(uint4(asuint(fxo_ssa_723_0).z, asuint(fxo_ssa_723_0).w, asuint(fxo_ssa_723_0).z, asuint(fxo_ssa_723_0).z)) / asfloat(uint4(asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).y, asuint(fxo_ssa_250_0).x, asuint(fxo_ssa_250_0).x))));
                uint4 fxo_ssa_733_0 = asuint((fxo_precise_733));
                uint4 fxo_ssa_740_0 = asuint((tex2Dlod(g_flowMapAmplitudesSampler, float4(asfloat(uint4(asuint(fxo_ssa_733_0).x, asuint(fxo_ssa_733_0).y, asuint(fxo_ssa_733_0).x, asuint(fxo_ssa_733_0).x)).xy, 0.0f, (0.0f).xxxx.x)).xzyw));
                uint4 fxo_ssa_753_0 = asuint((tex2Dlod(g_flowMapDirectionsSampler, float4(asfloat(uint4(asuint(fxo_ssa_733_0).x, asuint(fxo_ssa_733_0).y, asuint(fxo_ssa_733_0).x, asuint(fxo_ssa_733_0).x)).xy, 0.0f, (0.0f).xxxx.x)).ywxz));
                precise float4 fxo_precise_766 = mad(asfloat(uint4(fxo_ssa_753_0.y, fxo_ssa_753_0.x, fxo_ssa_753_0.y, fxo_ssa_753_0.y)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                uint4 fxo_ssa_766_0 = asuint((fxo_precise_766));
                precise float4 fxo_precise_781 = (asfloat(uint4(asuint(fxo_ssa_766_0).x, asuint(fxo_ssa_766_0).y, asuint(fxo_ssa_766_0).x, asuint(fxo_ssa_766_0).x)) * float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).wwww);
                uint4 fxo_ssa_781_0 = asuint((fxo_precise_781));
                precise float4 fxo_tmp_precise_s138 = (float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
                uint4 fxo_tmp_ssa_s140 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s139).w, asuint(fxo_tmp_ssa_s139).w, asuint(fxo_tmp_ssa_s139).w, asuint(fxo_tmp_ssa_s139).w)))));
                precise float4 fxo_tmp_precise_s141 = (asfloat(uint4(fxo_tmp_ssa_s140.w, fxo_tmp_ssa_s140.w, fxo_tmp_ssa_s140.w, fxo_tmp_ssa_s140.w)) + float4(0.5f, -0.5f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
                uint4 fxo_tmp_ssa_s143 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).x)))));
                precise float4 fxo_precise_818 = ((-asfloat(uint4(asuint(fxo_ssa_781_0).x, asuint(fxo_ssa_781_0).x, asuint(fxo_ssa_781_0).y, asuint(fxo_ssa_781_0).x))) * asfloat(uint4(fxo_tmp_ssa_s143.x, fxo_tmp_ssa_s143.x, fxo_tmp_ssa_s143.x, fxo_tmp_ssa_s143.x)));
                uint4 fxo_ssa_818_0 = asuint((fxo_precise_818));
                precise float4 fxo_precise_826 = (asfloat(uint4(fxo_tmp_ssa_s140.w, fxo_tmp_ssa_s140.w, fxo_tmp_ssa_s140.w, fxo_tmp_ssa_s140.w)) * (-asfloat(uint4(asuint(fxo_ssa_781_0).x, asuint(fxo_ssa_781_0).y, asuint(fxo_ssa_781_0).x, asuint(fxo_ssa_781_0).x))));
                uint4 fxo_ssa_826_0 = asuint((fxo_precise_826));
                uint4 fxo_tmp_expr_s148 = asuint(fxo_tmp_ssa_s142);
                uint4 fxo_tmp_expr_s149 = uint4(fxo_tmp_expr_s148.y, fxo_tmp_expr_s148.y, fxo_tmp_expr_s148.y, fxo_tmp_expr_s148.y);
                precise float4 fxo_tmp_precise_s150 = (abs(asfloat(fxo_tmp_expr_s149)) + abs(asfloat(fxo_tmp_expr_s149)));
                uint4 fxo_tmp_ssa_s151 = asuint((fxo_tmp_precise_s150));
                uint4 fxo_ssa_843_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).z, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                uint4 fxo_ssa_858_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_826_0).x, asuint(fxo_ssa_826_0).y, asuint(fxo_ssa_826_0).x, asuint(fxo_ssa_826_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                precise float4 fxo_precise_873 = (asfloat(uint4(fxo_ssa_740_0.z, fxo_ssa_740_0.z, fxo_ssa_740_0.z, fxo_ssa_740_0.z)) * float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).wwww);
                uint4 fxo_ssa_873_0 = asuint((fxo_precise_873));
                precise float4 fxo_tmp_expr_s156 = float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w);
                precise float4 fxo_tmp_precise_s157 = (fxo_tmp_expr_s156.zzzz * fxo_tmp_expr_s156.xxxx);
                uint4 fxo_tmp_ssa_s158 = asuint((fxo_tmp_precise_s157));
                precise float4 fxo_tmp_precise_s159 = (asfloat(uint4(asuint(fxo_tmp_ssa_s158).y, asuint(fxo_tmp_ssa_s158).y, asuint(fxo_tmp_ssa_s158).y, asuint(fxo_tmp_ssa_s158).y)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
                precise float4 fxo_tmp_precise_s161 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s160).y, asuint(fxo_tmp_ssa_s160).y, asuint(fxo_tmp_ssa_s160).y, asuint(fxo_tmp_ssa_s160).y))));
                uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
                uint4 fxo_tmp_ssa_s163 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w)))));
                uint4 fxo_tmp_ssa_s164 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s165 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                precise float4 fxo_tmp_precise_s166 = mad(asfloat(uint4(fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y, fxo_tmp_ssa_s165.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w)), fxo_tmp_precise_s87.zzwz);
                uint4 fxo_tmp_ssa_s167 = asuint((fxo_tmp_precise_s166));
                precise float4 fxo_precise_941 = (asfloat(uint4(fxo_ssa_858_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_826_0).x, asuint(fxo_ssa_826_0).y, asuint(fxo_ssa_826_0).x, asuint(fxo_ssa_826_0).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y, fxo_ssa_858_0.x, fxo_ssa_858_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).y)));
                uint4 fxo_ssa_941_0 = asuint((fxo_precise_941));
                uint4 fxo_ssa_948_0 = asuint((tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(asfloat(uint4(asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)).x)).xyzw));
                precise float4 fxo_precise_961 = mad(asfloat(uint4(fxo_ssa_948_0.w, fxo_ssa_948_0.w, fxo_ssa_948_0.w, fxo_ssa_948_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_961_0 = asuint((fxo_precise_961));
                uint4 fxo_ssa_970_0 = asuint((tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(asfloat(uint4(asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).y, asuint(fxo_ssa_941_0).x, asuint(fxo_ssa_941_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)).x)).wxyz));
                precise float4 fxo_precise_983 = mad(asfloat(uint4(fxo_ssa_970_0.x, fxo_ssa_970_0.x, fxo_ssa_970_0.x, fxo_ssa_970_0.x)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_983_0 = asuint((fxo_precise_983));
                precise float4 fxo_precise_992 = ((-asfloat(uint4(asuint(fxo_ssa_961_0).w, asuint(fxo_ssa_961_0).w, asuint(fxo_ssa_961_0).w, asuint(fxo_ssa_961_0).w))) + asfloat(uint4(asuint(fxo_ssa_983_0).x, asuint(fxo_ssa_983_0).x, asuint(fxo_ssa_983_0).x, asuint(fxo_ssa_983_0).x)));
                uint4 fxo_ssa_992_0 = asuint((fxo_precise_992));
                precise float4 fxo_precise_1000 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).yyyy, asfloat(uint4(asuint(fxo_ssa_992_0).x, asuint(fxo_ssa_992_0).x, asuint(fxo_ssa_992_0).x, asuint(fxo_ssa_992_0).x)), asfloat(uint4(asuint(fxo_ssa_961_0).w, asuint(fxo_ssa_961_0).w, asuint(fxo_ssa_961_0).w, asuint(fxo_ssa_961_0).w)));
                uint4 fxo_ssa_1000_0 = asuint((fxo_precise_1000));
                precise float4 fxo_precise_1010 = (asfloat(uint4(fxo_ssa_843_0.x, fxo_ssa_843_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).z, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y, fxo_ssa_843_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).y, asuint(fxo_tmp_ssa_s167).z, asuint(fxo_tmp_ssa_s167).y)));
                uint4 fxo_ssa_1010_0 = asuint((fxo_precise_1010));
                uint4 fxo_ssa_1017_0 = asuint((tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(asfloat(uint4(asuint(fxo_ssa_1010_0).y, asuint(fxo_ssa_1010_0).z, asuint(fxo_ssa_1010_0).y, asuint(fxo_ssa_1010_0).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)).x)).wxyz));
                precise float4 fxo_precise_1030 = mad(asfloat(uint4(fxo_ssa_1017_0.x, fxo_ssa_1017_0.x, fxo_ssa_1017_0.x, fxo_ssa_1017_0.x)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_1030_0 = asuint((fxo_precise_1030));
                uint4 fxo_ssa_1039_0 = asuint((tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(asfloat(uint4(asuint(fxo_ssa_1010_0).y, asuint(fxo_ssa_1010_0).z, asuint(fxo_ssa_1010_0).y, asuint(fxo_ssa_1010_0).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)).x)).xyzw));
                precise float4 fxo_precise_1052 = mad(asfloat(uint4(fxo_ssa_1039_0.w, fxo_ssa_1039_0.w, fxo_ssa_1039_0.w, fxo_ssa_1039_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_1052_0 = asuint((fxo_precise_1052));
                uint fxo_expr_17 = asuint(fxo_ssa_1030_0).x;
                uint fxo_expr_18 = asuint(fxo_ssa_1052_0).w;
                precise float4 fxo_precise_1061 = ((-asfloat(uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17))) + asfloat(uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18)));
                uint4 fxo_ssa_1061_0 = asuint((fxo_precise_1061));
                uint fxo_expr_19 = asuint(fxo_ssa_1061_0).w;
                uint fxo_expr_20 = asuint(fxo_ssa_1030_0).x;
                precise float4 fxo_precise_1069 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).yyyy, asfloat(uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_19)), asfloat(uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20)));
                uint4 fxo_ssa_1069_0 = asuint((fxo_precise_1069));
                uint fxo_expr_21 = asuint(fxo_ssa_1000_0).w;
                uint fxo_expr_22 = asuint(fxo_ssa_1069_0).w;
                precise float4 fxo_precise_1079 = ((-asfloat(uint4(fxo_expr_21, fxo_expr_21, fxo_expr_21, fxo_expr_21))) + asfloat(uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_22)));
                uint4 fxo_ssa_1079_0 = asuint((fxo_precise_1079));
                uint fxo_expr_23 = asuint(fxo_ssa_1079_0).w;
                uint fxo_expr_24 = asuint(fxo_ssa_1000_0).w;
                precise float4 fxo_precise_1087 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s151).w, asuint(fxo_tmp_ssa_s151).w, asuint(fxo_tmp_ssa_s151).w, asuint(fxo_tmp_ssa_s151).w)), asfloat(uint4(fxo_expr_23, fxo_expr_23, fxo_expr_23, fxo_expr_23)), asfloat(uint4(fxo_expr_24, fxo_expr_24, fxo_expr_24, fxo_expr_24)));
                uint4 fxo_ssa_1087_0 = asuint((fxo_precise_1087));
                precise float4 fxo_precise_1096 = (asfloat(uint4(asuint(fxo_ssa_873_0).x, asuint(fxo_ssa_873_0).x, asuint(fxo_ssa_873_0).x, asuint(fxo_ssa_873_0).x)) * float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).yyyy);
                uint4 fxo_ssa_1096_0 = asuint((fxo_precise_1096));
                uint fxo_expr_25 = asuint(fxo_ssa_1096_0).w;
                precise float4 fxo_precise_1104 = (asfloat(uint4(fxo_expr_25, fxo_expr_25, fxo_expr_25, fxo_expr_25)) / asfloat(uint4(asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w)));
                uint4 fxo_ssa_1104_0 = asuint((fxo_precise_1104));
                uint fxo_expr_26 = asuint(fxo_ssa_1087_0).w;
                uint fxo_expr_27 = asuint(fxo_ssa_1104_0).w;
                precise float4 fxo_precise_1111 = (asfloat(uint4(fxo_expr_26, fxo_expr_26, fxo_expr_26, fxo_expr_26)) * asfloat(uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27)));
                uint4 fxo_ssa_1111_0 = asuint((fxo_precise_1111));
                uint fxo_expr_28 = asuint(fxo_ssa_1111_0).w;
                precise float4 fxo_precise_1118 = mad(asfloat(uint4(asuint(fxo_ssa_698_0).z, asuint(fxo_ssa_698_0).z, asuint(fxo_ssa_698_0).z, asuint(fxo_ssa_698_0).z)), asfloat(uint4(asuint(fxo_ssa_681_0).y, asuint(fxo_ssa_681_0).y, asuint(fxo_ssa_681_0).y, asuint(fxo_ssa_681_0).y)), asfloat(uint4(fxo_expr_28, fxo_expr_28, fxo_expr_28, fxo_expr_28)));
                uint4 fxo_ssa_1118_0 = asuint((fxo_precise_1118));
                precise float4 fxo_tmp_precise_s214 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xxyw);
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                precise float4 fxo_tmp_precise_s216 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).w)));
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).z, asuint(fxo_tmp_ssa_s217).w)));
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                precise float4 fxo_tmp_precise_s220 = (asfloat(uint4(asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).z, asuint(fxo_tmp_ssa_s219).w)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xxyw);
                uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                uint4 fxo_tmp_expr_s222 = asuint(fxo_tmp_ssa_s221);
                precise float4 fxo_tmp_precise_s223 = (asfloat(uint4(fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.z, fxo_tmp_expr_s222.y)) / asfloat(uint4(fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w)));
                uint4 fxo_tmp_ssa_s224 = asuint((fxo_tmp_precise_s223));
                uint4 fxo_tmp_ssa_s225 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).z, asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).y)) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
                uint4 fxo_tmp_ssa_s226 = asuint((asfloat(((float4(0.0f, 1.0f, 1.0f, 0.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).z, asuint(fxo_tmp_ssa_s224).y)))) ? 0xffffffffu : 0u)));
                uint fxo_tmp_expr_s227 = fxo_tmp_ssa_s226.z;
                uint4 fxo_tmp_expr_s228 = uint4(fxo_tmp_expr_s227, fxo_tmp_expr_s227, fxo_tmp_expr_s227, fxo_tmp_expr_s227);
                uint fxo_tmp_expr_s229 = fxo_tmp_ssa_s226.y;
                uint4 fxo_tmp_expr_s230 = uint4(fxo_tmp_expr_s229, fxo_tmp_expr_s229, fxo_tmp_expr_s229, fxo_tmp_expr_s229);
                uint4 fxo_tmp_expr_s231 = (fxo_tmp_expr_s228 & fxo_tmp_expr_s230);
                uint fxo_tmp_expr_s232 = fxo_tmp_ssa_s225.y;
                uint4 fxo_tmp_expr_s233 = uint4(fxo_tmp_expr_s232, fxo_tmp_expr_s232, fxo_tmp_expr_s232, fxo_tmp_expr_s232);
                uint fxo_tmp_expr_s234 = fxo_tmp_ssa_s225.x;
                uint4 fxo_tmp_expr_s235 = uint4(fxo_tmp_expr_s234, fxo_tmp_expr_s234, fxo_tmp_expr_s234, fxo_tmp_expr_s234);
                uint4 fxo_tmp_expr_s236 = (fxo_tmp_expr_s233 & fxo_tmp_expr_s235);
                uint4 fxo_expr_40 = uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y);
                uint4 fxo_expr_41 = uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w);
                uint4 fxo_expr_42 = (fxo_expr_40 & fxo_expr_41);
                uint4 fxo_ssa_1211_0 = ((uint4)(~asuint(uint4(fxo_expr_42.y, fxo_expr_42.y, fxo_expr_42.y, fxo_expr_42.y))));
                precise float4 fxo_tmp_precise_s241 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xxxy);
                uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
                precise float4 fxo_tmp_precise_s243 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).w)));
                uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
                precise float4 fxo_tmp_precise_s245 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).w)));
                uint4 fxo_tmp_ssa_s246 = asuint((fxo_tmp_precise_s245));
                precise float4 fxo_tmp_precise_s247 = (asfloat(uint4(asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).w, asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).z)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s258 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                uint4 fxo_tmp_ssa_s260 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z)) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
                uint4 fxo_tmp_ssa_s261 = asuint((asfloat(((float4(0.0f, 0.0f, 1.0f, 1.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w)))) ? 0xffffffffu : 0u)));
                uint fxo_tmp_expr_s262 = fxo_tmp_ssa_s261.w;
                uint4 fxo_tmp_expr_s263 = uint4(fxo_tmp_expr_s262, fxo_tmp_expr_s262, fxo_tmp_expr_s262, fxo_tmp_expr_s262);
                uint fxo_tmp_expr_s264 = fxo_tmp_ssa_s261.z;
                uint4 fxo_tmp_expr_s265 = uint4(fxo_tmp_expr_s264, fxo_tmp_expr_s264, fxo_tmp_expr_s264, fxo_tmp_expr_s264);
                uint4 fxo_tmp_expr_s266 = (fxo_tmp_expr_s263 & fxo_tmp_expr_s265);
                uint fxo_tmp_expr_s267 = fxo_tmp_ssa_s260.y;
                uint4 fxo_tmp_expr_s268 = uint4(fxo_tmp_expr_s267, fxo_tmp_expr_s267, fxo_tmp_expr_s267, fxo_tmp_expr_s267);
                uint fxo_tmp_expr_s269 = fxo_tmp_ssa_s260.x;
                uint4 fxo_tmp_expr_s270 = uint4(fxo_tmp_expr_s269, fxo_tmp_expr_s269, fxo_tmp_expr_s269, fxo_tmp_expr_s269);
                uint4 fxo_tmp_expr_s271 = (fxo_tmp_expr_s268 & fxo_tmp_expr_s270);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_54 = uint4(fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z);
                uint4 fxo_expr_55 = uint4(fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w);
                uint4 fxo_expr_56 = (fxo_expr_54 & fxo_expr_55);
                uint4 fxo_ssa_1377_0 = asuint((asuint(asfloat(uint4(fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_1211_0.z, asuint(fxo_tmp_ssa_s248).x))));
                uint4 fxo_expr_57 = uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y);
                uint4 fxo_expr_58 = uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w);
                uint4 fxo_expr_59 = (fxo_expr_57 & fxo_expr_58);
                uint4 fxo_expr_60 = uint4(fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z);
                uint4 fxo_expr_61 = uint4(fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w);
                uint4 fxo_expr_62 = (fxo_expr_60 & fxo_expr_61);
                uint4 fxo_expr_63 = uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y);
                uint4 fxo_expr_64 = uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w);
                uint4 fxo_expr_65 = (fxo_expr_63 & fxo_expr_64);
                uint4 fxo_ssa_1393_0 = asuint((asuint(asfloat(uint4(fxo_expr_65.y, fxo_expr_65.y, fxo_expr_65.y, fxo_expr_65.y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_1211_0.z, asuint(fxo_tmp_ssa_s248).x)) : asfloat(uint4(fxo_ssa_1377_0.x, fxo_ssa_1377_0.y, fxo_ssa_1377_0.z, fxo_ssa_1377_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_ssa_1118_0).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = (uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y) & uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w)).y;
                r2.z = (asuint(uint4(fxo_expr_59.y, fxo_expr_59.y, fxo_expr_59.y, fxo_expr_59.y)) | asuint(uint4(fxo_expr_62.z, fxo_expr_62.z, fxo_expr_62.z, fxo_expr_62.z))).z;
                r2.w = fxo_tmp_ssa_s261.w;
                r3.xyz = fxo_ssa_1393_0.xyz;
                r3.w = (uint4(fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s260.y) & uint4(fxo_tmp_ssa_s260.x, fxo_tmp_ssa_s260.x, fxo_tmp_ssa_s260.x, fxo_tmp_ssa_s260.x)).w;
                r4.xyz = fxo_ssa_1377_0.xyz;
                r4.w = asuint(fxo_tmp_ssa_s124).w;
                r5.x = fxo_ssa_843_0.x;
                r5.y = asuint(dot(asfloat(uint4(asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).z, asuint(fxo_ssa_818_0).x, asuint(fxo_ssa_818_0).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y;
                r5.z = asuint(fxo_ssa_604_0).z;
                r5.w = asuint(fxo_ssa_387_0).w;
                r6.x = fxo_tmp_ssa_s165.x;
                r6.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y;
                r6.zw = asuint(fxo_ssa_535_0).zw;
                r7.xyzw = asuint(fxo_tmp_precise_s73).xyzw;
                r8.x = fxo_ssa_438_0.x;
                r8.y = asuint(dot(asfloat(uint4(asuint(fxo_ssa_395_0).z, asuint(fxo_ssa_395_0).w, asuint(fxo_ssa_395_0).z, asuint(fxo_ssa_395_0).z)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y;
                r9.xyzw = asuint(fxo_tmp_precise_s87).xyzw;
                r10.x = fxo_tmp_ssa_s88.x;
                r10.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y;
            }
            else {
            }
            if (UseAmplitudes == false) {

                v0[0].xyzw = vertices[0].field0;
                v0[1].xyzw = vertices[1].field0;
                v0[2].xyzw = vertices[2].field0;
                v1[0].xyzw = vertices[0].field1;
                v1[1].xyzw = vertices[1].field1;
                v1[2].xyzw = vertices[2].field1;
                patch0.x = patchConstants.SV_TessFactor[0];
                patch1.x = patchConstants.SV_TessFactor[1];
                patch2.x = patchConstants.SV_TessFactor[2];
                patch3.x = patchConstants.SV_InsideTessFactor[0];

                precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v0[1].xyzx);
                uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
                precise float4 fxo_tmp_precise_s3 = mad(v0[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
                uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
                precise float4 fxo_tmp_precise_s5 = mad(v0[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
                uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
                precise float4 fxo_tmp_precise_s7 = (domainPoint.yyyy * v1[1]);
                precise float4 fxo_tmp_precise_s8 = mad(v1[0], domainPoint.xxxx, fxo_tmp_precise_s7);
                precise float4 fxo_tmp_precise_s9 = mad(v1[2], domainPoint.zzzz, fxo_tmp_precise_s8);
                precise float4 fxo_tmp_precise_s10 = mad(fxo_tmp_precise_s9.zzzz, (5.0f).xxxx, (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
                uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).w;
                precise float4 fxo_tmp_precise_s13 = (fxo_tmp_precise_s9.wwww / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
                uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
                uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s6).y;
                precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * float4(g_positionToTexture[1][0], g_positionToTexture[1][1], g_positionToTexture[1][2], g_positionToTexture[1][3]).xzxx);
                uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
                uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s6).x;
                precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)), float4(g_positionToTexture[0][0], g_positionToTexture[0][1], g_positionToTexture[0][2], g_positionToTexture[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)));
                uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
                uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s6).z;
                precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)), float4(g_positionToTexture[2][0], g_positionToTexture[2][1], g_positionToTexture[2][2], g_positionToTexture[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).x)));
                uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
                precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)) + float4(g_positionToTexture[3][0], g_positionToTexture[3][1], g_positionToTexture[3][2], g_positionToTexture[3][3]).xzxx);
                uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
                uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(g_waterDepthSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
                precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y)), (0.00390625f).xxxx, asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
                uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
                uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).x;
                precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z)), (1.5258789e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)));
                uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
                precise float4 fxo_tmp_precise_s32 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).xxzx);
                uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
                uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
                precise float4 fxo_tmp_precise_s35 = (asfloat(uint4(fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z)) * asfloat(uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y)));
                uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
                precise float4 fxo_expr_6 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_243 = ((-fxo_expr_6.xyxx) + fxo_expr_6.zwzz);
                uint4 fxo_ssa_243_0 = asuint((fxo_precise_243));
                precise float4 fxo_expr_7 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_253 = (fxo_expr_7.xxxy + fxo_expr_7.zzzw);
                uint4 fxo_ssa_253_0 = asuint((fxo_precise_253));
                precise float4 fxo_precise_262 = mad((-asfloat(uint4(asuint(fxo_ssa_253_0).z, asuint(fxo_ssa_253_0).z, asuint(fxo_ssa_253_0).z, asuint(fxo_ssa_253_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z)));
                uint4 fxo_ssa_262_0 = asuint((fxo_precise_262));
                precise float4 fxo_precise_275 = (asfloat(uint4(asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).y, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_ssa_275_0 = asuint((fxo_precise_275));
                precise float4 fxo_precise_285 = mad(float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).xxxy, asfloat(uint4(asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).w)), asfloat(uint4(asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).y)));
                uint4 fxo_ssa_285_0 = asuint((fxo_precise_285));
                precise float4 fxo_precise_295 = saturate((asfloat(uint4(asuint(fxo_ssa_285_0).z, asuint(fxo_ssa_285_0).z, asuint(fxo_ssa_285_0).z, asuint(fxo_ssa_285_0).w)) / asfloat(uint4(asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).y))));
                uint4 fxo_ssa_295_0 = asuint((fxo_precise_295));
                uint4 fxo_ssa_302_0 = asuint((tex2Dlod(g_flowMapDirectionsSampler, float4(asfloat(uint4(asuint(fxo_ssa_295_0).z, asuint(fxo_ssa_295_0).w, asuint(fxo_ssa_295_0).z, asuint(fxo_ssa_295_0).z)).xy, 0.0f, (0.0f).xxxx.x)).xzyw));
                precise float4 fxo_precise_315 = mad(asfloat(uint4(fxo_ssa_302_0.w, fxo_ssa_302_0.w, fxo_ssa_302_0.w, fxo_ssa_302_0.z)), float4(0.0f, 0.0f, 2.0f, 2.0f), float4(0.0f, 0.0f, -1.0f, -1.0f));
                uint4 fxo_ssa_315_0 = asuint((fxo_precise_315));
                precise float4 fxo_precise_330 = (asfloat(uint4(asuint(fxo_ssa_315_0).z, asuint(fxo_ssa_315_0).z, asuint(fxo_ssa_315_0).z, asuint(fxo_ssa_315_0).w)) * float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).wwww);
                uint4 fxo_ssa_330_0 = asuint((fxo_precise_330));
                precise float4 fxo_tmp_precise_s56 = (float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
                uint fxo_tmp_expr_s377 = asuint(fxo_tmp_ssa_s57).w;
                uint4 fxo_tmp_ssa_s378 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s377, fxo_tmp_expr_s377, fxo_tmp_expr_s377, fxo_tmp_expr_s377)))));
                precise float4 fxo_tmp_precise_s379 = (asfloat(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) + float4(0.5f, -0.5f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s380 = asuint((fxo_tmp_precise_s379));
                uint fxo_tmp_expr_s381 = asuint(fxo_tmp_ssa_s380).x;
                uint4 fxo_tmp_ssa_s382 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s381, fxo_tmp_expr_s381, fxo_tmp_expr_s381, fxo_tmp_expr_s381)))));
                precise float4 fxo_precise_367 = ((-asfloat(uint4(asuint(fxo_ssa_330_0).z, asuint(fxo_ssa_330_0).z, asuint(fxo_ssa_330_0).w, asuint(fxo_ssa_330_0).z))) * asfloat(uint4(fxo_tmp_ssa_s382.x, fxo_tmp_ssa_s382.x, fxo_tmp_ssa_s382.x, fxo_tmp_ssa_s382.x)));
                uint4 fxo_ssa_367_0 = asuint((fxo_precise_367));
                precise float4 fxo_precise_375 = (asfloat(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) * (-asfloat(uint4(asuint(fxo_ssa_330_0).z, asuint(fxo_ssa_330_0).z, asuint(fxo_ssa_330_0).z, asuint(fxo_ssa_330_0).w))));
                uint4 fxo_ssa_375_0 = asuint((fxo_precise_375));
                uint4 fxo_tmp_expr_s387 = asuint(fxo_tmp_ssa_s380);
                uint4 fxo_tmp_expr_s388 = uint4(fxo_tmp_expr_s387.y, fxo_tmp_expr_s387.y, fxo_tmp_expr_s387.y, fxo_tmp_expr_s387.y);
                precise float4 fxo_tmp_precise_s389 = (abs(asfloat(fxo_tmp_expr_s388)) + abs(asfloat(fxo_tmp_expr_s388)));
                uint4 fxo_tmp_ssa_s390 = asuint((fxo_tmp_precise_s389));
                uint4 fxo_ssa_392_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_367_0).x, asuint(fxo_ssa_367_0).z, asuint(fxo_ssa_367_0).x, asuint(fxo_ssa_367_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s73 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yxwz * float4(-1.0f, 1.0f, -1.0f, 1.0f));
                uint4 fxo_ssa_418_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_375_0).z, asuint(fxo_ssa_375_0).w, asuint(fxo_ssa_375_0).z, asuint(fxo_ssa_375_0).z)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s393 = (fxo_tmp_expr_s77.zzzy * fxo_tmp_expr_s77.xxxw);
                uint4 fxo_tmp_ssa_s394 = asuint((fxo_tmp_precise_s393));
                precise float4 fxo_tmp_precise_s395 = (asfloat(uint4(asuint(fxo_tmp_ssa_s394).z, asuint(fxo_tmp_ssa_s394).z, asuint(fxo_tmp_ssa_s394).z, asuint(fxo_tmp_ssa_s394).z)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s396 = asuint((fxo_tmp_precise_s395));
                uint4 fxo_tmp_ssa_s82 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w)))));
                precise float4 fxo_tmp_precise_s397 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s396).z, asuint(fxo_tmp_ssa_s396).z, asuint(fxo_tmp_ssa_s396).z, asuint(fxo_tmp_ssa_s396).z))));
                uint4 fxo_tmp_ssa_s398 = asuint((fxo_tmp_precise_s397));
                uint4 fxo_tmp_ssa_s399 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s398).z, asuint(fxo_tmp_ssa_s398).z, asuint(fxo_tmp_ssa_s398).z, asuint(fxo_tmp_ssa_s398).z)))));
                uint4 fxo_tmp_ssa_s400 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s399.z, fxo_tmp_ssa_s399.z, fxo_tmp_ssa_s399.z, fxo_tmp_ssa_s399.z)), (0.0f).xxxx)));
                precise float4 fxo_tmp_precise_s87 = (float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s401 = mad(asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)), fxo_tmp_precise_s87.xxxy);
                uint4 fxo_tmp_ssa_s402 = asuint((fxo_tmp_precise_s401));
                precise float4 fxo_precise_507 = (asfloat(uint4(fxo_ssa_418_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_375_0).z, asuint(fxo_ssa_375_0).w, asuint(fxo_ssa_375_0).z, asuint(fxo_ssa_375_0).z)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y, fxo_ssa_418_0.x, fxo_ssa_418_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s402).z, asuint(fxo_tmp_ssa_s402).w, asuint(fxo_tmp_ssa_s402).z, asuint(fxo_tmp_ssa_s402).z)));
                uint4 fxo_ssa_507_0 = asuint((fxo_precise_507));
                uint4 fxo_ssa_514_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_507_0).x, asuint(fxo_ssa_507_0).y, asuint(fxo_ssa_507_0).x, asuint(fxo_ssa_507_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z)).x)).xwyz));
                precise float4 fxo_precise_527 = mad(asfloat(uint4(fxo_ssa_514_0.y, fxo_ssa_514_0.y, fxo_ssa_514_0.y, fxo_ssa_514_0.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_527_0 = asuint((fxo_precise_527));
                uint4 fxo_ssa_536_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_507_0).x, asuint(fxo_ssa_507_0).y, asuint(fxo_ssa_507_0).x, asuint(fxo_ssa_507_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z)).x)).wxyz));
                precise float4 fxo_precise_549 = mad(asfloat(uint4(fxo_ssa_536_0.x, fxo_ssa_536_0.x, fxo_ssa_536_0.x, fxo_ssa_536_0.x)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_549_0 = asuint((fxo_precise_549));
                precise float4 fxo_precise_558 = ((-asfloat(uint4(asuint(fxo_ssa_527_0).y, asuint(fxo_ssa_527_0).y, asuint(fxo_ssa_527_0).y, asuint(fxo_ssa_527_0).y))) + asfloat(uint4(asuint(fxo_ssa_549_0).x, asuint(fxo_ssa_549_0).x, asuint(fxo_ssa_549_0).x, asuint(fxo_ssa_549_0).x)));
                uint4 fxo_ssa_558_0 = asuint((fxo_precise_558));
                precise float4 fxo_precise_566 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_558_0).x, asuint(fxo_ssa_558_0).x, asuint(fxo_ssa_558_0).x, asuint(fxo_ssa_558_0).x)), asfloat(uint4(asuint(fxo_ssa_527_0).y, asuint(fxo_ssa_527_0).y, asuint(fxo_ssa_527_0).y, asuint(fxo_ssa_527_0).y)));
                uint4 fxo_ssa_566_0 = asuint((fxo_precise_566));
                precise float4 fxo_precise_576 = (asfloat(uint4(fxo_ssa_392_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_367_0).x, asuint(fxo_ssa_367_0).z, asuint(fxo_ssa_367_0).x, asuint(fxo_ssa_367_0).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y, fxo_ssa_392_0.x, fxo_ssa_392_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s402).z, asuint(fxo_tmp_ssa_s402).w, asuint(fxo_tmp_ssa_s402).z, asuint(fxo_tmp_ssa_s402).z)));
                uint4 fxo_ssa_576_0 = asuint((fxo_precise_576));
                uint4 fxo_ssa_583_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_576_0).x, asuint(fxo_ssa_576_0).y, asuint(fxo_ssa_576_0).x, asuint(fxo_ssa_576_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z)).x)).xywz));
                precise float4 fxo_precise_596 = mad(asfloat(uint4(fxo_ssa_583_0.z, fxo_ssa_583_0.z, fxo_ssa_583_0.z, fxo_ssa_583_0.z)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_596_0 = asuint((fxo_precise_596));
                uint4 fxo_ssa_605_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_576_0).x, asuint(fxo_ssa_576_0).y, asuint(fxo_ssa_576_0).x, asuint(fxo_ssa_576_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z, fxo_tmp_ssa_s400.z)).x)).xywz));
                precise float4 fxo_precise_618 = mad(asfloat(uint4(fxo_ssa_605_0.z, fxo_ssa_605_0.z, fxo_ssa_605_0.z, fxo_ssa_605_0.z)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_618_0 = asuint((fxo_precise_618));
                precise float4 fxo_precise_627 = ((-asfloat(uint4(asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).z))) + asfloat(uint4(asuint(fxo_ssa_618_0).z, asuint(fxo_ssa_618_0).z, asuint(fxo_ssa_618_0).z, asuint(fxo_ssa_618_0).z)));
                uint4 fxo_ssa_627_0 = asuint((fxo_precise_627));
                precise float4 fxo_precise_635 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_627_0).z, asuint(fxo_ssa_627_0).z, asuint(fxo_ssa_627_0).z, asuint(fxo_ssa_627_0).z)), asfloat(uint4(asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).z)));
                uint4 fxo_ssa_635_0 = asuint((fxo_precise_635));
                precise float4 fxo_precise_645 = ((-asfloat(uint4(asuint(fxo_ssa_566_0).y, asuint(fxo_ssa_566_0).y, asuint(fxo_ssa_566_0).y, asuint(fxo_ssa_566_0).y))) + asfloat(uint4(asuint(fxo_ssa_635_0).z, asuint(fxo_ssa_635_0).z, asuint(fxo_ssa_635_0).z, asuint(fxo_ssa_635_0).z)));
                uint4 fxo_ssa_645_0 = asuint((fxo_precise_645));
                precise float4 fxo_precise_653 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s390).w, asuint(fxo_tmp_ssa_s390).w, asuint(fxo_tmp_ssa_s390).w, asuint(fxo_tmp_ssa_s390).w)), asfloat(uint4(asuint(fxo_ssa_645_0).z, asuint(fxo_ssa_645_0).z, asuint(fxo_ssa_645_0).z, asuint(fxo_ssa_645_0).z)), asfloat(uint4(asuint(fxo_ssa_566_0).y, asuint(fxo_ssa_566_0).y, asuint(fxo_ssa_566_0).y, asuint(fxo_ssa_566_0).y)));
                uint4 fxo_ssa_653_0 = asuint((fxo_precise_653));
                precise float4 fxo_tmp_precise_s431 = (asfloat(uint4(asuint(fxo_tmp_ssa_s394).w, asuint(fxo_tmp_ssa_s394).w, asuint(fxo_tmp_ssa_s394).w, asuint(fxo_tmp_ssa_s394).w)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_tmp_ssa_s432 = asuint((fxo_tmp_precise_s431));
                precise float4 fxo_tmp_precise_s123 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).xxxz);
                uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
                uint4 fxo_tmp_expr_s125 = asuint(fxo_tmp_ssa_s124);
                precise float4 fxo_tmp_precise_s126 = (asfloat(uint4(fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w)) * asfloat(uint4(fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z)));
                uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
                precise float4 fxo_precise_687 = mad(float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).xxxy, asfloat(uint4(asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).w)), asfloat(uint4(asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).y)));
                uint4 fxo_ssa_687_0 = asuint((fxo_precise_687));
                precise float4 fxo_precise_697 = saturate((asfloat(uint4(asuint(fxo_ssa_687_0).z, asuint(fxo_ssa_687_0).w, asuint(fxo_ssa_687_0).z, asuint(fxo_ssa_687_0).z)) / asfloat(uint4(asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).y, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x))));
                uint4 fxo_ssa_697_0 = asuint((fxo_precise_697));
                uint4 fxo_ssa_704_0 = asuint((tex2Dlod(g_flowMapDirectionsSampler, float4(asfloat(uint4(asuint(fxo_ssa_697_0).x, asuint(fxo_ssa_697_0).y, asuint(fxo_ssa_697_0).x, asuint(fxo_ssa_697_0).x)).xy, 0.0f, (0.0f).xxxx.x)).ywxz));
                precise float4 fxo_precise_717 = mad(asfloat(uint4(fxo_ssa_704_0.y, fxo_ssa_704_0.x, fxo_ssa_704_0.y, fxo_ssa_704_0.y)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                uint4 fxo_ssa_717_0 = asuint((fxo_precise_717));
                precise float4 fxo_precise_732 = (asfloat(uint4(asuint(fxo_ssa_717_0).x, asuint(fxo_ssa_717_0).y, asuint(fxo_ssa_717_0).x, asuint(fxo_ssa_717_0).x)) * float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).wwww);
                uint4 fxo_ssa_732_0 = asuint((fxo_precise_732));
                precise float4 fxo_tmp_precise_s138 = (float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s139 = asuint((fxo_tmp_precise_s138));
                uint4 fxo_tmp_ssa_s433 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).z, asuint(fxo_tmp_ssa_s139).z)))));
                precise float4 fxo_tmp_precise_s434 = (asfloat(uint4(fxo_tmp_ssa_s433.z, fxo_tmp_ssa_s433.z, fxo_tmp_ssa_s433.z, fxo_tmp_ssa_s433.z)) + float4(0.5f, -0.5f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s435 = asuint((fxo_tmp_precise_s434));
                uint4 fxo_tmp_ssa_s436 = asuint((frac(asfloat(uint4(asuint(fxo_tmp_ssa_s435).x, asuint(fxo_tmp_ssa_s435).x, asuint(fxo_tmp_ssa_s435).x, asuint(fxo_tmp_ssa_s435).x)))));
                precise float4 fxo_precise_769 = (asfloat(uint4(fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w, fxo_tmp_ssa_s436.w)) * (-asfloat(uint4(asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).y, asuint(fxo_ssa_732_0).x))));
                uint4 fxo_ssa_769_0 = asuint((fxo_precise_769));
                precise float4 fxo_precise_777 = (asfloat(uint4(fxo_tmp_ssa_s433.z, fxo_tmp_ssa_s433.z, fxo_tmp_ssa_s433.z, fxo_tmp_ssa_s433.z)) * (-asfloat(uint4(asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).y, asuint(fxo_ssa_732_0).x, asuint(fxo_ssa_732_0).x))));
                uint4 fxo_ssa_777_0 = asuint((fxo_precise_777));
                uint4 fxo_tmp_expr_s441 = asuint(fxo_tmp_ssa_s435);
                uint4 fxo_tmp_expr_s442 = uint4(fxo_tmp_expr_s441.y, fxo_tmp_expr_s441.y, fxo_tmp_expr_s441.y, fxo_tmp_expr_s441.y);
                precise float4 fxo_tmp_precise_s443 = (abs(asfloat(fxo_tmp_expr_s442)) + abs(asfloat(fxo_tmp_expr_s442)));
                uint4 fxo_tmp_ssa_s444 = asuint((fxo_tmp_precise_s443));
                uint4 fxo_ssa_794_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).z, asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                uint4 fxo_ssa_809_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_777_0).x, asuint(fxo_ssa_777_0).y, asuint(fxo_ssa_777_0).x, asuint(fxo_ssa_777_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                precise float4 fxo_tmp_expr_s156 = float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w);
                precise float4 fxo_tmp_precise_s447 = (fxo_tmp_expr_s156.zyzz * fxo_tmp_expr_s156.xwxx);
                uint4 fxo_tmp_ssa_s448 = asuint((fxo_tmp_precise_s447));
                precise float4 fxo_tmp_precise_s449 = (asfloat(uint4(asuint(fxo_tmp_ssa_s448).x, asuint(fxo_tmp_ssa_s448).x, asuint(fxo_tmp_ssa_s448).x, asuint(fxo_tmp_ssa_s448).x)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s450 = asuint((fxo_tmp_precise_s449));
                precise float4 fxo_tmp_precise_s451 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s450).x, asuint(fxo_tmp_ssa_s450).x, asuint(fxo_tmp_ssa_s450).x, asuint(fxo_tmp_ssa_s450).x))));
                uint4 fxo_tmp_ssa_s452 = asuint((fxo_tmp_precise_s451));
                uint4 fxo_tmp_ssa_s453 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s452).w, asuint(fxo_tmp_ssa_s452).w, asuint(fxo_tmp_ssa_s452).w, asuint(fxo_tmp_ssa_s452).w)))));
                uint4 fxo_tmp_ssa_s454 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s453.w, fxo_tmp_ssa_s453.w, fxo_tmp_ssa_s453.w, fxo_tmp_ssa_s453.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s165 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                precise float4 fxo_tmp_precise_s455 = mad(asfloat(uint4(fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w)), fxo_tmp_precise_s87.zzzw);
                uint4 fxo_tmp_ssa_s456 = asuint((fxo_tmp_precise_s455));
                precise float4 fxo_precise_884 = (asfloat(uint4(fxo_ssa_809_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_777_0).x, asuint(fxo_ssa_777_0).y, asuint(fxo_ssa_777_0).x, asuint(fxo_ssa_777_0).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y, fxo_ssa_809_0.x, fxo_ssa_809_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s456).x, asuint(fxo_tmp_ssa_s456).w, asuint(fxo_tmp_ssa_s456).x, asuint(fxo_tmp_ssa_s456).x)));
                uint4 fxo_ssa_884_0 = asuint((fxo_precise_884));
                uint4 fxo_ssa_891_0 = asuint((tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(asfloat(uint4(asuint(fxo_ssa_884_0).x, asuint(fxo_ssa_884_0).y, asuint(fxo_ssa_884_0).x, asuint(fxo_ssa_884_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w)).x)).xyzw));
                precise float4 fxo_precise_904 = mad(asfloat(uint4(fxo_ssa_891_0.w, fxo_ssa_891_0.w, fxo_ssa_891_0.w, fxo_ssa_891_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_904_0 = asuint((fxo_precise_904));
                uint4 fxo_ssa_913_0 = asuint((tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(asfloat(uint4(asuint(fxo_ssa_884_0).x, asuint(fxo_ssa_884_0).y, asuint(fxo_ssa_884_0).x, asuint(fxo_ssa_884_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w)).x)).wxyz));
                precise float4 fxo_precise_926 = mad(asfloat(uint4(fxo_ssa_913_0.x, fxo_ssa_913_0.x, fxo_ssa_913_0.x, fxo_ssa_913_0.x)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_926_0 = asuint((fxo_precise_926));
                precise float4 fxo_precise_935 = ((-asfloat(uint4(asuint(fxo_ssa_904_0).w, asuint(fxo_ssa_904_0).w, asuint(fxo_ssa_904_0).w, asuint(fxo_ssa_904_0).w))) + asfloat(uint4(asuint(fxo_ssa_926_0).x, asuint(fxo_ssa_926_0).x, asuint(fxo_ssa_926_0).x, asuint(fxo_ssa_926_0).x)));
                uint4 fxo_ssa_935_0 = asuint((fxo_precise_935));
                precise float4 fxo_precise_943 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).yyyy, asfloat(uint4(asuint(fxo_ssa_935_0).x, asuint(fxo_ssa_935_0).x, asuint(fxo_ssa_935_0).x, asuint(fxo_ssa_935_0).x)), asfloat(uint4(asuint(fxo_ssa_904_0).w, asuint(fxo_ssa_904_0).w, asuint(fxo_ssa_904_0).w, asuint(fxo_ssa_904_0).w)));
                uint4 fxo_ssa_943_0 = asuint((fxo_precise_943));
                precise float4 fxo_precise_953 = (asfloat(uint4(fxo_ssa_794_0.x, fxo_ssa_794_0.x, fxo_ssa_794_0.x, asuint(dot(asfloat(uint4(asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).z, asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y)) + asfloat(uint4(asuint(fxo_tmp_ssa_s456).x, asuint(fxo_tmp_ssa_s456).x, asuint(fxo_tmp_ssa_s456).x, asuint(fxo_tmp_ssa_s456).w)));
                uint4 fxo_ssa_953_0 = asuint((fxo_precise_953));
                uint4 fxo_ssa_960_0 = asuint((tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(asfloat(uint4(asuint(fxo_ssa_953_0).x, asuint(fxo_ssa_953_0).w, asuint(fxo_ssa_953_0).x, asuint(fxo_ssa_953_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w)).x)).wxyz));
                precise float4 fxo_precise_973 = mad(asfloat(uint4(fxo_ssa_960_0.x, fxo_ssa_960_0.x, fxo_ssa_960_0.x, fxo_ssa_960_0.x)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_973_0 = asuint((fxo_precise_973));
                uint4 fxo_ssa_982_0 = asuint((tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(asfloat(uint4(asuint(fxo_ssa_953_0).x, asuint(fxo_ssa_953_0).w, asuint(fxo_ssa_953_0).x, asuint(fxo_ssa_953_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w, fxo_tmp_ssa_s454.w)).x)).xyzw));
                precise float4 fxo_precise_995 = mad(asfloat(uint4(fxo_ssa_982_0.w, fxo_ssa_982_0.w, fxo_ssa_982_0.w, fxo_ssa_982_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_995_0 = asuint((fxo_precise_995));
                precise float4 fxo_precise_1004 = ((-asfloat(uint4(asuint(fxo_ssa_973_0).x, asuint(fxo_ssa_973_0).x, asuint(fxo_ssa_973_0).x, asuint(fxo_ssa_973_0).x))) + asfloat(uint4(asuint(fxo_ssa_995_0).w, asuint(fxo_ssa_995_0).w, asuint(fxo_ssa_995_0).w, asuint(fxo_ssa_995_0).w)));
                uint4 fxo_ssa_1004_0 = asuint((fxo_precise_1004));
                uint fxo_expr_17 = asuint(fxo_ssa_1004_0).w;
                precise float4 fxo_precise_1012 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).yyyy, asfloat(uint4(fxo_expr_17, fxo_expr_17, fxo_expr_17, fxo_expr_17)), asfloat(uint4(asuint(fxo_ssa_973_0).x, asuint(fxo_ssa_973_0).x, asuint(fxo_ssa_973_0).x, asuint(fxo_ssa_973_0).x)));
                uint4 fxo_ssa_1012_0 = asuint((fxo_precise_1012));
                uint fxo_expr_18 = asuint(fxo_ssa_1012_0).w;
                precise float4 fxo_precise_1022 = ((-asfloat(uint4(asuint(fxo_ssa_943_0).w, asuint(fxo_ssa_943_0).w, asuint(fxo_ssa_943_0).w, asuint(fxo_ssa_943_0).w))) + asfloat(uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18)));
                uint4 fxo_ssa_1022_0 = asuint((fxo_precise_1022));
                uint fxo_expr_19 = asuint(fxo_ssa_1022_0).w;
                precise float4 fxo_precise_1030 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s444).z, asuint(fxo_tmp_ssa_s444).z, asuint(fxo_tmp_ssa_s444).z, asuint(fxo_tmp_ssa_s444).z)), asfloat(uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_19)), asfloat(uint4(asuint(fxo_ssa_943_0).w, asuint(fxo_ssa_943_0).w, asuint(fxo_ssa_943_0).w, asuint(fxo_ssa_943_0).w)));
                uint4 fxo_ssa_1030_0 = asuint((fxo_precise_1030));
                precise float4 fxo_tmp_precise_s488 = (asfloat(uint4(asuint(fxo_tmp_ssa_s448).y, asuint(fxo_tmp_ssa_s448).y, asuint(fxo_tmp_ssa_s448).y, asuint(fxo_tmp_ssa_s448).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w)));
                uint4 fxo_tmp_ssa_s489 = asuint((fxo_tmp_precise_s488));
                uint fxo_expr_20 = asuint(fxo_ssa_1030_0).w;
                uint fxo_tmp_expr_s491 = asuint(fxo_tmp_ssa_s489).w;
                precise float4 fxo_precise_1046 = (asfloat(uint4(fxo_expr_20, fxo_expr_20, fxo_expr_20, fxo_expr_20)) * asfloat(uint4(fxo_tmp_expr_s491, fxo_tmp_expr_s491, fxo_tmp_expr_s491, fxo_tmp_expr_s491)));
                uint4 fxo_ssa_1046_0 = asuint((fxo_precise_1046));
                uint fxo_expr_22 = asuint(fxo_ssa_1046_0).w;
                precise float4 fxo_precise_1053 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s432).z, asuint(fxo_tmp_ssa_s432).z, asuint(fxo_tmp_ssa_s432).z, asuint(fxo_tmp_ssa_s432).z)), asfloat(uint4(asuint(fxo_ssa_653_0).y, asuint(fxo_ssa_653_0).y, asuint(fxo_ssa_653_0).y, asuint(fxo_ssa_653_0).y)), asfloat(uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_22)));
                uint4 fxo_ssa_1053_0 = asuint((fxo_precise_1053));
                precise float4 fxo_tmp_precise_s214 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xxyw);
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                precise float4 fxo_tmp_precise_s216 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).w)));
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).z, asuint(fxo_tmp_ssa_s217).w)));
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                precise float4 fxo_tmp_precise_s220 = (asfloat(uint4(asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).z, asuint(fxo_tmp_ssa_s219).w)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xxyw);
                uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                uint4 fxo_tmp_expr_s222 = asuint(fxo_tmp_ssa_s221);
                precise float4 fxo_tmp_precise_s223 = (asfloat(uint4(fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.z, fxo_tmp_expr_s222.y)) / asfloat(uint4(fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w)));
                uint4 fxo_tmp_ssa_s224 = asuint((fxo_tmp_precise_s223));
                uint4 fxo_tmp_ssa_s225 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).z, asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).y)) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
                uint4 fxo_tmp_ssa_s226 = asuint((asfloat(((float4(0.0f, 1.0f, 1.0f, 0.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).y, asuint(fxo_tmp_ssa_s224).z, asuint(fxo_tmp_ssa_s224).y)))) ? 0xffffffffu : 0u)));
                uint fxo_tmp_expr_s227 = fxo_tmp_ssa_s226.z;
                uint4 fxo_tmp_expr_s228 = uint4(fxo_tmp_expr_s227, fxo_tmp_expr_s227, fxo_tmp_expr_s227, fxo_tmp_expr_s227);
                uint fxo_tmp_expr_s229 = fxo_tmp_ssa_s226.y;
                uint4 fxo_tmp_expr_s230 = uint4(fxo_tmp_expr_s229, fxo_tmp_expr_s229, fxo_tmp_expr_s229, fxo_tmp_expr_s229);
                uint4 fxo_tmp_expr_s231 = (fxo_tmp_expr_s228 & fxo_tmp_expr_s230);
                uint fxo_tmp_expr_s232 = fxo_tmp_ssa_s225.y;
                uint4 fxo_tmp_expr_s233 = uint4(fxo_tmp_expr_s232, fxo_tmp_expr_s232, fxo_tmp_expr_s232, fxo_tmp_expr_s232);
                uint fxo_tmp_expr_s234 = fxo_tmp_ssa_s225.x;
                uint4 fxo_tmp_expr_s235 = uint4(fxo_tmp_expr_s234, fxo_tmp_expr_s234, fxo_tmp_expr_s234, fxo_tmp_expr_s234);
                uint4 fxo_tmp_expr_s236 = (fxo_tmp_expr_s233 & fxo_tmp_expr_s235);
                uint4 fxo_expr_34 = uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y);
                uint4 fxo_expr_35 = uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w);
                uint4 fxo_expr_36 = (fxo_expr_34 & fxo_expr_35);
                uint4 fxo_ssa_1146_0 = ((uint4)(~asuint(uint4(fxo_expr_36.y, fxo_expr_36.y, fxo_expr_36.y, fxo_expr_36.y))));
                precise float4 fxo_tmp_precise_s241 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xxxy);
                uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
                precise float4 fxo_tmp_precise_s243 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).w)));
                uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
                precise float4 fxo_tmp_precise_s245 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).w)));
                uint4 fxo_tmp_ssa_s246 = asuint((fxo_tmp_precise_s245));
                precise float4 fxo_tmp_precise_s247 = (asfloat(uint4(asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).w, asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).z)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s258 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                uint4 fxo_tmp_ssa_s260 = asuint((asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z)) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u)));
                uint4 fxo_tmp_ssa_s261 = asuint((asfloat(((float4(0.0f, 0.0f, 1.0f, 1.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w)))) ? 0xffffffffu : 0u)));
                uint fxo_tmp_expr_s262 = fxo_tmp_ssa_s261.w;
                uint4 fxo_tmp_expr_s263 = uint4(fxo_tmp_expr_s262, fxo_tmp_expr_s262, fxo_tmp_expr_s262, fxo_tmp_expr_s262);
                uint fxo_tmp_expr_s264 = fxo_tmp_ssa_s261.z;
                uint4 fxo_tmp_expr_s265 = uint4(fxo_tmp_expr_s264, fxo_tmp_expr_s264, fxo_tmp_expr_s264, fxo_tmp_expr_s264);
                uint4 fxo_tmp_expr_s266 = (fxo_tmp_expr_s263 & fxo_tmp_expr_s265);
                uint fxo_tmp_expr_s267 = fxo_tmp_ssa_s260.y;
                uint4 fxo_tmp_expr_s268 = uint4(fxo_tmp_expr_s267, fxo_tmp_expr_s267, fxo_tmp_expr_s267, fxo_tmp_expr_s267);
                uint fxo_tmp_expr_s269 = fxo_tmp_ssa_s260.x;
                uint4 fxo_tmp_expr_s270 = uint4(fxo_tmp_expr_s269, fxo_tmp_expr_s269, fxo_tmp_expr_s269, fxo_tmp_expr_s269);
                uint4 fxo_tmp_expr_s271 = (fxo_tmp_expr_s268 & fxo_tmp_expr_s270);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_48 = uint4(fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z);
                uint4 fxo_expr_49 = uint4(fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w);
                uint4 fxo_expr_50 = (fxo_expr_48 & fxo_expr_49);
                uint4 fxo_ssa_1312_0 = asuint((asuint(asfloat(uint4(fxo_expr_50.z, fxo_expr_50.z, fxo_expr_50.z, fxo_expr_50.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_1146_0.z, asuint(fxo_tmp_ssa_s248).x))));
                uint4 fxo_expr_51 = uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y);
                uint4 fxo_expr_52 = uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w);
                uint4 fxo_expr_53 = (fxo_expr_51 & fxo_expr_52);
                uint4 fxo_expr_54 = uint4(fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z, fxo_tmp_expr_s266.z);
                uint4 fxo_expr_55 = uint4(fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w, fxo_tmp_expr_s271.w);
                uint4 fxo_expr_56 = (fxo_expr_54 & fxo_expr_55);
                uint4 fxo_expr_57 = uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y);
                uint4 fxo_expr_58 = uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w);
                uint4 fxo_expr_59 = (fxo_expr_57 & fxo_expr_58);
                uint4 fxo_ssa_1328_0 = asuint((asuint(asfloat(uint4(fxo_expr_59.y, fxo_expr_59.y, fxo_expr_59.y, fxo_expr_59.y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_1146_0.z, asuint(fxo_tmp_ssa_s248).x)) : asfloat(uint4(fxo_ssa_1312_0.x, fxo_ssa_1312_0.y, fxo_ssa_1312_0.z, fxo_ssa_1312_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_ssa_1053_0).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = (uint4(fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y, fxo_tmp_expr_s231.y) & uint4(fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w, fxo_tmp_expr_s236.w)).y;
                r2.z = (asuint(uint4(fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y, fxo_expr_53.y)) | asuint(uint4(fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z, fxo_expr_56.z))).z;
                r2.w = fxo_tmp_ssa_s261.w;
                r3.xyz = fxo_ssa_1328_0.xyz;
                r3.w = (uint4(fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s260.y, fxo_tmp_ssa_s260.y) & uint4(fxo_tmp_ssa_s260.x, fxo_tmp_ssa_s260.x, fxo_tmp_ssa_s260.x, fxo_tmp_ssa_s260.x)).w;
                r4.xyz = fxo_ssa_1312_0.xyz;
                r4.w = asuint(fxo_tmp_ssa_s124).w;
                r5.x = fxo_ssa_794_0.x;
                r5.y = asuint(dot(asfloat(uint4(asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).z, asuint(fxo_ssa_769_0).x, asuint(fxo_ssa_769_0).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y;
                r5.z = asuint(fxo_ssa_596_0).z;
                r5.w = asuint(fxo_tmp_ssa_s402).w;
                r6.x = fxo_tmp_ssa_s165.x;
                r6.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y;
                r7.xyzw = asuint(fxo_tmp_precise_s73).xyzw;
                r8.xyzw = asuint(fxo_tmp_precise_s87).xyzw;
                r9.x = fxo_tmp_ssa_s88.x;
                r9.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y;
            }
        }
        else {
            if (UseAmplitudes == true) {
                uint4 r7 = 0u;

                v0[0].xyzw = vertices[0].field0;
                v0[1].xyzw = vertices[1].field0;
                v0[2].xyzw = vertices[2].field0;
                v1[0].xyzw = vertices[0].field1;
                v1[1].xyzw = vertices[1].field1;
                v1[2].xyzw = vertices[2].field1;
                patch0.x = patchConstants.SV_TessFactor[0];
                patch1.x = patchConstants.SV_TessFactor[1];
                patch2.x = patchConstants.SV_TessFactor[2];
                patch3.x = patchConstants.SV_InsideTessFactor[0];

                precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v0[1].xyzx);
                uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
                precise float4 fxo_tmp_precise_s3 = mad(v0[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
                uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
                precise float4 fxo_tmp_precise_s5 = mad(v0[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
                uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
                precise float4 fxo_tmp_precise_s7 = (domainPoint.yyyy * v1[1]);
                precise float4 fxo_tmp_precise_s8 = mad(v1[0], domainPoint.xxxx, fxo_tmp_precise_s7);
                precise float4 fxo_tmp_precise_s9 = mad(v1[2], domainPoint.zzzz, fxo_tmp_precise_s8);
                precise float4 fxo_tmp_precise_s10 = mad(fxo_tmp_precise_s9.zzzz, (5.0f).xxxx, (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
                uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).w;
                precise float4 fxo_tmp_precise_s13 = (fxo_tmp_precise_s9.wwww / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
                uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
                uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s6).y;
                precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * float4(g_positionToTexture[1][0], g_positionToTexture[1][1], g_positionToTexture[1][2], g_positionToTexture[1][3]).xzxx);
                uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
                uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s6).x;
                precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)), float4(g_positionToTexture[0][0], g_positionToTexture[0][1], g_positionToTexture[0][2], g_positionToTexture[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)));
                uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
                uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s6).z;
                precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)), float4(g_positionToTexture[2][0], g_positionToTexture[2][1], g_positionToTexture[2][2], g_positionToTexture[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).x)));
                uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
                precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)) + float4(g_positionToTexture[3][0], g_positionToTexture[3][1], g_positionToTexture[3][2], g_positionToTexture[3][3]).xzxx);
                uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
                uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(g_waterDepthSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
                precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y)), (0.00390625f).xxxx, asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
                uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
                uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).x;
                precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z)), (1.5258789e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)));
                uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
                precise float4 fxo_tmp_precise_s32 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).xxzx);
                uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
                uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
                precise float4 fxo_tmp_precise_s35 = (asfloat(uint4(fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z)) * asfloat(uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y)));
                uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
                precise float4 fxo_expr_6 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_243 = ((-fxo_expr_6.xyxx) + fxo_expr_6.zwzz);
                uint4 fxo_ssa_243_0 = asuint((fxo_precise_243));
                precise float4 fxo_expr_7 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_253 = (fxo_expr_7.xxxy + fxo_expr_7.zzzw);
                uint4 fxo_ssa_253_0 = asuint((fxo_precise_253));
                precise float4 fxo_precise_262 = mad((-asfloat(uint4(asuint(fxo_ssa_253_0).z, asuint(fxo_ssa_253_0).z, asuint(fxo_ssa_253_0).z, asuint(fxo_ssa_253_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z)));
                uint4 fxo_ssa_262_0 = asuint((fxo_precise_262));
                precise float4 fxo_precise_275 = (asfloat(uint4(asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).y, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_ssa_275_0 = asuint((fxo_precise_275));
                precise float4 fxo_precise_285 = mad(float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).xxxy, asfloat(uint4(asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).w)), asfloat(uint4(asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).y)));
                uint4 fxo_ssa_285_0 = asuint((fxo_precise_285));
                precise float4 fxo_precise_295 = saturate((asfloat(uint4(asuint(fxo_ssa_285_0).z, asuint(fxo_ssa_285_0).z, asuint(fxo_ssa_285_0).z, asuint(fxo_ssa_285_0).w)) / asfloat(uint4(asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).y))));
                uint4 fxo_ssa_295_0 = asuint((fxo_precise_295));
                uint4 fxo_ssa_302_0 = asuint((tex2Dlod(g_flowMapAmplitudesSampler, float4(asfloat(uint4(asuint(fxo_ssa_295_0).z, asuint(fxo_ssa_295_0).w, asuint(fxo_ssa_295_0).z, asuint(fxo_ssa_295_0).z)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
                precise float4 fxo_precise_315 = (asfloat(uint4(fxo_ssa_302_0.w, fxo_ssa_302_0.w, fxo_ssa_302_0.w, fxo_ssa_302_0.w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).wwww);
                uint4 fxo_ssa_315_0 = asuint((fxo_precise_315));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s78 = (fxo_tmp_expr_s77.zzzz * fxo_tmp_expr_s77.xxxx);
                uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
                uint fxo_tmp_expr_s537 = asuint(fxo_tmp_ssa_s79).z;
                precise float4 fxo_tmp_precise_s538 = (asfloat(uint4(fxo_tmp_expr_s537, fxo_tmp_expr_s537, fxo_tmp_expr_s537, fxo_tmp_expr_s537)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s539 = asuint((fxo_tmp_precise_s538));
                uint4 fxo_tmp_ssa_s82 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w)))));
                precise float4 fxo_tmp_precise_s540 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s539).z, asuint(fxo_tmp_ssa_s539).z, asuint(fxo_tmp_ssa_s539).z, asuint(fxo_tmp_ssa_s539).z))));
                uint4 fxo_tmp_ssa_s541 = asuint((fxo_tmp_precise_s540));
                uint4 fxo_tmp_ssa_s542 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s541).z, asuint(fxo_tmp_ssa_s541).z, asuint(fxo_tmp_ssa_s541).z, asuint(fxo_tmp_ssa_s541).z)))));
                uint4 fxo_tmp_ssa_s543 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s542.z, fxo_tmp_ssa_s542.z, fxo_tmp_ssa_s542.z, fxo_tmp_ssa_s542.z)), (0.0f).xxxx)));
                precise float4 fxo_tmp_precise_s87 = (float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s73 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yxwz * float4(-1.0f, 1.0f, -1.0f, 1.0f));
                precise float4 fxo_tmp_precise_s544 = mad(asfloat(uint4(fxo_tmp_ssa_s88.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)), fxo_tmp_precise_s87.xyxx);
                uint4 fxo_tmp_ssa_s545 = asuint((fxo_tmp_precise_s544));
                uint4 fxo_tmp_ssa_s546 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s545).x, asuint(fxo_tmp_ssa_s545).y, asuint(fxo_tmp_ssa_s545).x, asuint(fxo_tmp_ssa_s545).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s543.z, fxo_tmp_ssa_s543.z, fxo_tmp_ssa_s543.z, fxo_tmp_ssa_s543.z)).x)).xwyz));
                precise float4 fxo_tmp_precise_s547 = mad(asfloat(uint4(fxo_tmp_ssa_s546.y, fxo_tmp_ssa_s546.y, fxo_tmp_ssa_s546.y, fxo_tmp_ssa_s546.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s548 = asuint((fxo_tmp_precise_s547));
                uint4 fxo_tmp_ssa_s549 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s545).x, asuint(fxo_tmp_ssa_s545).y, asuint(fxo_tmp_ssa_s545).x, asuint(fxo_tmp_ssa_s545).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s543.z, fxo_tmp_ssa_s543.z, fxo_tmp_ssa_s543.z, fxo_tmp_ssa_s543.z)).x)).xywz));
                precise float4 fxo_tmp_precise_s550 = mad(asfloat(uint4(fxo_tmp_ssa_s549.z, fxo_tmp_ssa_s549.z, fxo_tmp_ssa_s549.z, fxo_tmp_ssa_s549.z)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s551 = asuint((fxo_tmp_precise_s550));
                precise float4 fxo_tmp_precise_s552 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s548).y, asuint(fxo_tmp_ssa_s548).y, asuint(fxo_tmp_ssa_s548).y, asuint(fxo_tmp_ssa_s548).y))) + asfloat(uint4(asuint(fxo_tmp_ssa_s551).z, asuint(fxo_tmp_ssa_s551).z, asuint(fxo_tmp_ssa_s551).z, asuint(fxo_tmp_ssa_s551).z)));
                uint4 fxo_tmp_ssa_s553 = asuint((fxo_tmp_precise_s552));
                precise float4 fxo_tmp_precise_s554 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s553).z, asuint(fxo_tmp_ssa_s553).z, asuint(fxo_tmp_ssa_s553).z, asuint(fxo_tmp_ssa_s553).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s548).y, asuint(fxo_tmp_ssa_s548).y, asuint(fxo_tmp_ssa_s548).y, asuint(fxo_tmp_ssa_s548).y)));
                uint4 fxo_tmp_ssa_s555 = asuint((fxo_tmp_precise_s554));
                precise float4 fxo_precise_470 = (asfloat(uint4(asuint(fxo_ssa_315_0).w, asuint(fxo_ssa_315_0).w, asuint(fxo_ssa_315_0).w, asuint(fxo_ssa_315_0).w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).yyyy);
                uint4 fxo_ssa_470_0 = asuint((fxo_precise_470));
                precise float4 fxo_precise_478 = (asfloat(uint4(asuint(fxo_ssa_470_0).w, asuint(fxo_ssa_470_0).w, asuint(fxo_ssa_470_0).w, asuint(fxo_ssa_470_0).w)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_ssa_478_0 = asuint((fxo_precise_478));
                precise float4 fxo_tmp_precise_s123 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).xxxz);
                uint4 fxo_tmp_ssa_s124 = asuint((fxo_tmp_precise_s123));
                uint4 fxo_tmp_expr_s125 = asuint(fxo_tmp_ssa_s124);
                precise float4 fxo_tmp_precise_s126 = (asfloat(uint4(fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w, fxo_tmp_expr_s125.w)) * asfloat(uint4(fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z, fxo_tmp_expr_s125.z)));
                uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
                precise float4 fxo_precise_503 = mad(float4(g_flowMapParameters2.x, g_flowMapParameters2.y, g_flowMapParameters2.z, g_flowMapParameters2.w).xxxy, asfloat(uint4(asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).z, asuint(fxo_ssa_262_0).w)), asfloat(uint4(asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).x, asuint(fxo_ssa_275_0).y)));
                uint4 fxo_ssa_503_0 = asuint((fxo_precise_503));
                precise float4 fxo_precise_513 = saturate((asfloat(uint4(asuint(fxo_ssa_503_0).z, asuint(fxo_ssa_503_0).w, asuint(fxo_ssa_503_0).z, asuint(fxo_ssa_503_0).z)) / asfloat(uint4(asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).y, asuint(fxo_ssa_243_0).x, asuint(fxo_ssa_243_0).x))));
                uint4 fxo_ssa_513_0 = asuint((fxo_precise_513));
                uint4 fxo_ssa_520_0 = asuint((tex2Dlod(g_flowMapAmplitudesSampler, float4(asfloat(uint4(asuint(fxo_ssa_513_0).x, asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).x, asuint(fxo_ssa_513_0).x)).xy, 0.0f, (0.0f).xxxx.x)).yxzw));
                precise float4 fxo_precise_533 = (asfloat(uint4(fxo_ssa_520_0.x, fxo_ssa_520_0.x, fxo_ssa_520_0.x, fxo_ssa_520_0.x)) * float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).wwww);
                uint4 fxo_ssa_533_0 = asuint((fxo_precise_533));
                precise float4 fxo_tmp_expr_s156 = float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w);
                precise float4 fxo_tmp_precise_s157 = (fxo_tmp_expr_s156.zzzz * fxo_tmp_expr_s156.xxxx);
                uint4 fxo_tmp_ssa_s158 = asuint((fxo_tmp_precise_s157));
                precise float4 fxo_tmp_precise_s159 = (asfloat(uint4(asuint(fxo_tmp_ssa_s158).y, asuint(fxo_tmp_ssa_s158).y, asuint(fxo_tmp_ssa_s158).y, asuint(fxo_tmp_ssa_s158).y)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s160 = asuint((fxo_tmp_precise_s159));
                precise float4 fxo_tmp_precise_s161 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s160).y, asuint(fxo_tmp_ssa_s160).y, asuint(fxo_tmp_ssa_s160).y, asuint(fxo_tmp_ssa_s160).y))));
                uint4 fxo_tmp_ssa_s162 = asuint((fxo_tmp_precise_s161));
                uint4 fxo_tmp_ssa_s163 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w, asuint(fxo_tmp_ssa_s162).w)))));
                uint4 fxo_tmp_ssa_s164 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w, fxo_tmp_ssa_s163.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s165 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                precise float4 fxo_tmp_precise_s559 = mad(asfloat(uint4(fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y, fxo_tmp_ssa_s165.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w, asuint(fxo_tmp_ssa_s127).w)), asfloat(uint4(asuint(fxo_tmp_precise_s87).z, asuint(fxo_tmp_precise_s87).z, asuint(fxo_tmp_precise_s87).w, asuint(fxo_tmp_precise_s87).z)));
                uint4 fxo_tmp_ssa_s560 = asuint((fxo_tmp_precise_s559));
                uint4 fxo_tmp_ssa_s561 = asuint((tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s560).y, asuint(fxo_tmp_ssa_s560).z, asuint(fxo_tmp_ssa_s560).y, asuint(fxo_tmp_ssa_s560).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s562 = mad(asfloat(uint4(fxo_tmp_ssa_s561.w, fxo_tmp_ssa_s561.w, fxo_tmp_ssa_s561.w, fxo_tmp_ssa_s561.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s563 = asuint((fxo_tmp_precise_s562));
                uint4 fxo_tmp_ssa_s564 = asuint((tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s560).y, asuint(fxo_tmp_ssa_s560).z, asuint(fxo_tmp_ssa_s560).y, asuint(fxo_tmp_ssa_s560).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w, fxo_tmp_ssa_s164.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s565 = mad(asfloat(uint4(fxo_tmp_ssa_s564.w, fxo_tmp_ssa_s564.w, fxo_tmp_ssa_s564.w, fxo_tmp_ssa_s564.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s566 = asuint((fxo_tmp_precise_s565));
                precise float4 fxo_tmp_precise_s567 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s563).w, asuint(fxo_tmp_ssa_s563).w, asuint(fxo_tmp_ssa_s563).w, asuint(fxo_tmp_ssa_s563).w))) + asfloat(uint4(asuint(fxo_tmp_ssa_s566).w, asuint(fxo_tmp_ssa_s566).w, asuint(fxo_tmp_ssa_s566).w, asuint(fxo_tmp_ssa_s566).w)));
                uint4 fxo_tmp_ssa_s568 = asuint((fxo_tmp_precise_s567));
                precise float4 fxo_tmp_precise_s569 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).yyyy, asfloat(uint4(asuint(fxo_tmp_ssa_s568).w, asuint(fxo_tmp_ssa_s568).w, asuint(fxo_tmp_ssa_s568).w, asuint(fxo_tmp_ssa_s568).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s563).w, asuint(fxo_tmp_ssa_s563).w, asuint(fxo_tmp_ssa_s563).w, asuint(fxo_tmp_ssa_s563).w)));
                uint4 fxo_tmp_ssa_s570 = asuint((fxo_tmp_precise_s569));
                precise float4 fxo_precise_663 = (asfloat(uint4(asuint(fxo_ssa_533_0).x, asuint(fxo_ssa_533_0).x, asuint(fxo_ssa_533_0).x, asuint(fxo_ssa_533_0).x)) * float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).yyyy);
                uint4 fxo_ssa_663_0 = asuint((fxo_precise_663));
                precise float4 fxo_precise_671 = (asfloat(uint4(asuint(fxo_ssa_663_0).w, asuint(fxo_ssa_663_0).w, asuint(fxo_ssa_663_0).w, asuint(fxo_ssa_663_0).w)) / asfloat(uint4(asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w, asuint(fxo_tmp_ssa_s124).w)));
                uint4 fxo_ssa_671_0 = asuint((fxo_precise_671));
                precise float4 fxo_precise_678 = (asfloat(uint4(asuint(fxo_tmp_ssa_s570).w, asuint(fxo_tmp_ssa_s570).w, asuint(fxo_tmp_ssa_s570).w, asuint(fxo_tmp_ssa_s570).w)) * asfloat(uint4(asuint(fxo_ssa_671_0).w, asuint(fxo_ssa_671_0).w, asuint(fxo_ssa_671_0).w, asuint(fxo_ssa_671_0).w)));
                uint4 fxo_ssa_678_0 = asuint((fxo_precise_678));
                precise float4 fxo_precise_685 = mad(asfloat(uint4(asuint(fxo_ssa_478_0).z, asuint(fxo_ssa_478_0).z, asuint(fxo_ssa_478_0).z, asuint(fxo_ssa_478_0).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s555).y, asuint(fxo_tmp_ssa_s555).y, asuint(fxo_tmp_ssa_s555).y, asuint(fxo_tmp_ssa_s555).y)), asfloat(uint4(asuint(fxo_ssa_678_0).w, asuint(fxo_ssa_678_0).w, asuint(fxo_ssa_678_0).w, asuint(fxo_ssa_678_0).w)));
                uint4 fxo_ssa_685_0 = asuint((fxo_precise_685));
                precise float4 fxo_tmp_precise_s214 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xxyw);
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                precise float4 fxo_tmp_precise_s216 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).w)));
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).z, asuint(fxo_tmp_ssa_s217).w)));
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                precise float4 fxo_tmp_precise_s220 = (asfloat(uint4(asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).z, asuint(fxo_tmp_ssa_s219).w)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xxyw);
                uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                uint4 fxo_tmp_expr_s222 = asuint(fxo_tmp_ssa_s221);
                precise float4 fxo_tmp_precise_s223 = (asfloat(uint4(fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.z, fxo_tmp_expr_s222.y)) / asfloat(uint4(fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w)));
                uint4 fxo_tmp_ssa_s224 = asuint((fxo_tmp_precise_s223));
                uint4 fxo_expr_13 = asuint(fxo_tmp_ssa_s224);
                uint fxo_expr_14 = fxo_expr_13.y;
                uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_13.z, fxo_expr_14, fxo_expr_14);
                float4 fxo_expr_16 = asfloat(fxo_expr_15);
                bool4 fxo_expr_17 = (fxo_expr_16 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_18 = asfloat((fxo_expr_17) ? 0xffffffffu : 0u);
                uint4 fxo_expr_19 = asuint(fxo_expr_18);
                uint4 fxo_expr_20 = asuint(fxo_tmp_ssa_s224);
                uint fxo_expr_21 = fxo_expr_20.y;
                uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_20.z, fxo_expr_21);
                float4 fxo_expr_23 = asfloat(fxo_expr_22);
                bool4 fxo_expr_24 = (float4(0.0f, 1.0f, 1.0f, 0.0f) >= fxo_expr_23);
                float4 fxo_expr_25 = asfloat((fxo_expr_24) ? 0xffffffffu : 0u);
                uint4 fxo_expr_26 = asuint(fxo_expr_25);
                uint4 fxo_expr_27 = uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z);
                uint4 fxo_expr_28 = uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y);
                uint4 fxo_expr_29 = (fxo_expr_27 & fxo_expr_28);
                uint4 fxo_expr_30 = uint4(fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y);
                uint4 fxo_expr_31 = uint4(fxo_expr_19.x, fxo_expr_19.x, fxo_expr_19.x, fxo_expr_19.x);
                uint4 fxo_expr_32 = (fxo_expr_30 & fxo_expr_31);
                uint4 fxo_expr_33 = uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y);
                uint4 fxo_expr_34 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
                uint4 fxo_expr_35 = (fxo_expr_33 & fxo_expr_34);
                uint4 fxo_ssa_778_0 = ((uint4)(~asuint(uint4(fxo_expr_35.y, fxo_expr_35.y, fxo_expr_35.y, fxo_expr_35.y))));
                precise float4 fxo_tmp_precise_s241 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xxxy);
                uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
                precise float4 fxo_tmp_precise_s243 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).w)));
                uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
                precise float4 fxo_tmp_precise_s245 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).w)));
                uint4 fxo_tmp_ssa_s246 = asuint((fxo_tmp_precise_s245));
                precise float4 fxo_tmp_precise_s247 = (asfloat(uint4(asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).w, asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).z)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s258 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                uint4 fxo_expr_37 = asuint(fxo_tmp_ssa_s259);
                uint fxo_expr_38 = fxo_expr_37.z;
                uint4 fxo_expr_39 = uint4(fxo_expr_38, fxo_expr_37.w, fxo_expr_38, fxo_expr_38);
                float4 fxo_expr_40 = asfloat(fxo_expr_39);
                bool4 fxo_expr_41 = (fxo_expr_40 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_42 = asfloat((fxo_expr_41) ? 0xffffffffu : 0u);
                uint4 fxo_expr_43 = asuint(fxo_expr_42);
                uint4 fxo_expr_44 = asuint(fxo_tmp_ssa_s259);
                uint fxo_expr_45 = fxo_expr_44.z;
                uint4 fxo_expr_46 = uint4(fxo_expr_45, fxo_expr_45, fxo_expr_45, fxo_expr_44.w);
                float4 fxo_expr_47 = asfloat(fxo_expr_46);
                bool4 fxo_expr_48 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_47);
                float4 fxo_expr_49 = asfloat((fxo_expr_48) ? 0xffffffffu : 0u);
                uint4 fxo_expr_50 = asuint(fxo_expr_49);
                uint4 fxo_expr_51 = uint4(fxo_expr_50.w, fxo_expr_50.w, fxo_expr_50.w, fxo_expr_50.w);
                uint4 fxo_expr_52 = uint4(fxo_expr_50.z, fxo_expr_50.z, fxo_expr_50.z, fxo_expr_50.z);
                uint4 fxo_expr_53 = (fxo_expr_51 & fxo_expr_52);
                uint4 fxo_expr_54 = uint4(fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y);
                uint4 fxo_expr_55 = uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x);
                uint4 fxo_expr_56 = (fxo_expr_54 & fxo_expr_55);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_57 = uint4(fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z);
                uint4 fxo_expr_58 = uint4(fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w);
                uint4 fxo_expr_59 = (fxo_expr_57 & fxo_expr_58);
                uint4 fxo_ssa_944_0 = asuint((asuint(asfloat(uint4(fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_778_0.z, asuint(fxo_tmp_ssa_s248).x))));
                uint4 fxo_expr_60 = uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y);
                uint4 fxo_expr_61 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
                uint4 fxo_expr_62 = (fxo_expr_60 & fxo_expr_61);
                uint4 fxo_expr_63 = uint4(fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z);
                uint4 fxo_expr_64 = uint4(fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w);
                uint4 fxo_expr_65 = (fxo_expr_63 & fxo_expr_64);
                uint4 fxo_expr_66 = uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y);
                uint4 fxo_expr_67 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
                uint4 fxo_expr_68 = (fxo_expr_66 & fxo_expr_67);
                uint4 fxo_ssa_960_0 = asuint((asuint(asfloat(uint4(fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_778_0.z, asuint(fxo_tmp_ssa_s248).x)) : asfloat(uint4(fxo_ssa_944_0.x, fxo_ssa_944_0.y, fxo_ssa_944_0.z, fxo_ssa_944_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_ssa_685_0).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = (uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y) & uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w)).y;
                r2.z = (asuint(uint4(fxo_expr_62.y, fxo_expr_62.y, fxo_expr_62.y, fxo_expr_62.y)) | asuint(uint4(fxo_expr_65.z, fxo_expr_65.z, fxo_expr_65.z, fxo_expr_65.z))).z;
                r2.w = asuint(asfloat(((float4(0.0f, 0.0f, 1.0f, 1.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w)))) ? 0xffffffffu : 0u)).w;
                r3.xyz = fxo_ssa_960_0.xyz;
                r3.w = (uint4(fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y) & uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x)).w;
                r4.xyz = fxo_ssa_944_0.xyz;
                r4.w = asuint(fxo_tmp_ssa_s124).w;
                r5.xy = asuint(fxo_tmp_ssa_s545).xy;
                r5.zw = asuint(fxo_tmp_precise_s87).zw;
                r6.x = fxo_tmp_ssa_s88.x;
                r6.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y;
                r7.xyzw = asuint(fxo_tmp_precise_s73).xyzw;
            }
        }
        if (UseFlowmap == false) {
            if (UseAmplitudes == false) {

                v0[0].xyzw = vertices[0].field0;
                v0[1].xyzw = vertices[1].field0;
                v0[2].xyzw = vertices[2].field0;
                v1[0].xyzw = vertices[0].field1;
                v1[1].xyzw = vertices[1].field1;
                v1[2].xyzw = vertices[2].field1;
                patch0.x = patchConstants.SV_TessFactor[0];
                patch1.x = patchConstants.SV_TessFactor[1];
                patch2.x = patchConstants.SV_TessFactor[2];
                patch3.x = patchConstants.SV_InsideTessFactor[0];

                precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v0[1].xyzx);
                uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
                precise float4 fxo_tmp_precise_s3 = mad(v0[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
                uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
                precise float4 fxo_tmp_precise_s5 = mad(v0[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
                uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
                precise float4 fxo_tmp_precise_s7 = (domainPoint.yyyy * v1[1]);
                precise float4 fxo_tmp_precise_s8 = mad(v1[0], domainPoint.xxxx, fxo_tmp_precise_s7);
                precise float4 fxo_tmp_precise_s9 = mad(v1[2], domainPoint.zzzz, fxo_tmp_precise_s8);
                precise float4 fxo_tmp_precise_s10 = mad(fxo_tmp_precise_s9.zzzz, (5.0f).xxxx, (1.0f).xxxx);
                uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
                uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).w;
                precise float4 fxo_tmp_precise_s13 = (fxo_tmp_precise_s9.wwww / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
                uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
                uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s6).y;
                precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * float4(g_positionToTexture[1][0], g_positionToTexture[1][1], g_positionToTexture[1][2], g_positionToTexture[1][3]).xzxx);
                uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
                uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s6).x;
                precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)), float4(g_positionToTexture[0][0], g_positionToTexture[0][1], g_positionToTexture[0][2], g_positionToTexture[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)));
                uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
                uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s6).z;
                precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)), float4(g_positionToTexture[2][0], g_positionToTexture[2][1], g_positionToTexture[2][2], g_positionToTexture[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).x)));
                uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
                precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)) + float4(g_positionToTexture[3][0], g_positionToTexture[3][1], g_positionToTexture[3][2], g_positionToTexture[3][3]).xzxx);
                uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
                uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(g_waterDepthSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
                precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y)), (0.00390625f).xxxx, asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
                uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
                uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).x;
                precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z)), (1.5258789e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)));
                uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
                precise float4 fxo_tmp_precise_s32 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).xxzx);
                uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
                uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
                precise float4 fxo_tmp_precise_s35 = (asfloat(uint4(fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z)) * asfloat(uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y)));
                uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s664 = (fxo_tmp_expr_s77.zyzz * fxo_tmp_expr_s77.xwxx);
                uint4 fxo_tmp_ssa_s665 = asuint((fxo_tmp_precise_s664));
                uint fxo_tmp_expr_s666 = asuint(fxo_tmp_ssa_s665).x;
                precise float4 fxo_tmp_precise_s667 = (asfloat(uint4(fxo_tmp_expr_s666, fxo_tmp_expr_s666, fxo_tmp_expr_s666, fxo_tmp_expr_s666)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s668 = asuint((fxo_tmp_precise_s667));
                uint fxo_tmp_expr_s669 = asuint(fxo_tmp_ssa_s14).w;
                uint4 fxo_tmp_ssa_s670 = asuint((sqrt(asfloat(uint4(fxo_tmp_expr_s669, fxo_tmp_expr_s669, fxo_tmp_expr_s669, fxo_tmp_expr_s669)))));
                uint fxo_tmp_expr_s671 = asuint(fxo_tmp_ssa_s668).w;
                precise float4 fxo_tmp_precise_s672 = (asfloat(uint4(fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w)) / abs(asfloat(uint4(fxo_tmp_expr_s671, fxo_tmp_expr_s671, fxo_tmp_expr_s671, fxo_tmp_expr_s671))));
                uint4 fxo_tmp_ssa_s673 = asuint((fxo_tmp_precise_s672));
                uint4 fxo_tmp_ssa_s674 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s673).w, asuint(fxo_tmp_ssa_s673).w, asuint(fxo_tmp_ssa_s673).w, asuint(fxo_tmp_ssa_s673).w)))));
                uint4 fxo_tmp_ssa_s675 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s674.w, fxo_tmp_ssa_s674.w, fxo_tmp_ssa_s674.w, fxo_tmp_ssa_s674.w)), (0.0f).xxxx)));
                precise float4 fxo_tmp_precise_s87 = (float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s73 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yxwz * float4(-1.0f, 1.0f, -1.0f, 1.0f));
                precise float4 fxo_tmp_precise_s89 = mad(asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y, fxo_tmp_ssa_s88.x)), asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)), fxo_tmp_precise_s87.xxyx);
                uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
                uint4 fxo_tmp_ssa_s676 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).z, asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w)).x)).xwyz));
                precise float4 fxo_tmp_precise_s677 = mad(asfloat(uint4(fxo_tmp_ssa_s676.y, fxo_tmp_ssa_s676.y, fxo_tmp_ssa_s676.y, fxo_tmp_ssa_s676.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s678 = asuint((fxo_tmp_precise_s677));
                uint4 fxo_tmp_ssa_s679 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).z, asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s680 = mad(asfloat(uint4(fxo_tmp_ssa_s679.w, fxo_tmp_ssa_s679.w, fxo_tmp_ssa_s679.w, fxo_tmp_ssa_s679.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s681 = asuint((fxo_tmp_precise_s680));
                precise float4 fxo_tmp_precise_s682 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s678).y, asuint(fxo_tmp_ssa_s678).y, asuint(fxo_tmp_ssa_s678).y, asuint(fxo_tmp_ssa_s678).y))) + asfloat(uint4(asuint(fxo_tmp_ssa_s681).w, asuint(fxo_tmp_ssa_s681).w, asuint(fxo_tmp_ssa_s681).w, asuint(fxo_tmp_ssa_s681).w)));
                uint4 fxo_tmp_ssa_s683 = asuint((fxo_tmp_precise_s682));
                precise float4 fxo_tmp_precise_s684 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s683).w, asuint(fxo_tmp_ssa_s683).w, asuint(fxo_tmp_ssa_s683).w, asuint(fxo_tmp_ssa_s683).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s678).y, asuint(fxo_tmp_ssa_s678).y, asuint(fxo_tmp_ssa_s678).y, asuint(fxo_tmp_ssa_s678).y)));
                uint4 fxo_tmp_ssa_s685 = asuint((fxo_tmp_precise_s684));
                precise float4 fxo_tmp_precise_s686 = (asfloat(uint4(asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_tmp_ssa_s687 = asuint((fxo_tmp_precise_s686));
                precise float4 fxo_tmp_precise_s688 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w).xzxx);
                uint4 fxo_tmp_ssa_s689 = asuint((fxo_tmp_precise_s688));
                uint4 fxo_tmp_expr_s690 = asuint(fxo_tmp_ssa_s689);
                precise float4 fxo_tmp_precise_s691 = (asfloat(uint4(fxo_tmp_expr_s690.y, fxo_tmp_expr_s690.y, fxo_tmp_expr_s690.y, fxo_tmp_expr_s690.y)) * asfloat(uint4(fxo_tmp_expr_s690.x, fxo_tmp_expr_s690.x, fxo_tmp_expr_s690.x, fxo_tmp_expr_s690.x)));
                uint4 fxo_tmp_ssa_s692 = asuint((fxo_tmp_precise_s691));
                precise float4 fxo_tmp_expr_s156 = float4(g_scaleParameters2.x, g_scaleParameters2.y, g_scaleParameters2.z, g_scaleParameters2.w);
                precise float4 fxo_tmp_precise_s693 = (fxo_tmp_expr_s156.zzyz * fxo_tmp_expr_s156.xxwx);
                uint4 fxo_tmp_ssa_s694 = asuint((fxo_tmp_precise_s693));
                precise float4 fxo_tmp_precise_s695 = (asfloat(uint4(asuint(fxo_tmp_ssa_s694).x, asuint(fxo_tmp_ssa_s694).x, asuint(fxo_tmp_ssa_s694).x, asuint(fxo_tmp_ssa_s694).x)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s696 = asuint((fxo_tmp_precise_s695));
                precise float4 fxo_tmp_precise_s697 = (asfloat(uint4(fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s696).x, asuint(fxo_tmp_ssa_s696).x, asuint(fxo_tmp_ssa_s696).x, asuint(fxo_tmp_ssa_s696).x))));
                uint4 fxo_tmp_ssa_s698 = asuint((fxo_tmp_precise_s697));
                uint4 fxo_tmp_ssa_s699 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s698).w, asuint(fxo_tmp_ssa_s698).w, asuint(fxo_tmp_ssa_s698).w, asuint(fxo_tmp_ssa_s698).w)))));
                uint4 fxo_tmp_ssa_s700 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s699.w, fxo_tmp_ssa_s699.w, fxo_tmp_ssa_s699.w, fxo_tmp_ssa_s699.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s165 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).zwzz.xy).xxxx));
                precise float4 fxo_tmp_precise_s701 = mad(asfloat(uint4(fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.x, fxo_tmp_ssa_s165.x, asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.zwzz.xy).xxxx).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s692).w, asuint(fxo_tmp_ssa_s692).w, asuint(fxo_tmp_ssa_s692).w, asuint(fxo_tmp_ssa_s692).w)), asfloat(uint4(asuint(fxo_tmp_precise_s87).z, asuint(fxo_tmp_precise_s87).z, asuint(fxo_tmp_precise_s87).z, asuint(fxo_tmp_precise_s87).w)));
                uint4 fxo_tmp_ssa_s702 = asuint((fxo_tmp_precise_s701));
                uint4 fxo_tmp_ssa_s703 = asuint((tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s702).x, asuint(fxo_tmp_ssa_s702).w, asuint(fxo_tmp_ssa_s702).x, asuint(fxo_tmp_ssa_s702).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s700.w, fxo_tmp_ssa_s700.w, fxo_tmp_ssa_s700.w, fxo_tmp_ssa_s700.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s704 = mad(asfloat(uint4(fxo_tmp_ssa_s703.w, fxo_tmp_ssa_s703.w, fxo_tmp_ssa_s703.w, fxo_tmp_ssa_s703.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s705 = asuint((fxo_tmp_precise_s704));
                uint4 fxo_tmp_ssa_s706 = asuint((tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s702).x, asuint(fxo_tmp_ssa_s702).w, asuint(fxo_tmp_ssa_s702).x, asuint(fxo_tmp_ssa_s702).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s700.w, fxo_tmp_ssa_s700.w, fxo_tmp_ssa_s700.w, fxo_tmp_ssa_s700.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s707 = mad(asfloat(uint4(fxo_tmp_ssa_s706.w, fxo_tmp_ssa_s706.w, fxo_tmp_ssa_s706.w, fxo_tmp_ssa_s706.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s708 = asuint((fxo_tmp_precise_s707));
                precise float4 fxo_tmp_precise_s709 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w))) + asfloat(uint4(asuint(fxo_tmp_ssa_s708).w, asuint(fxo_tmp_ssa_s708).w, asuint(fxo_tmp_ssa_s708).w, asuint(fxo_tmp_ssa_s708).w)));
                uint4 fxo_tmp_ssa_s710 = asuint((fxo_tmp_precise_s709));
                precise float4 fxo_tmp_precise_s711 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).yyyy, asfloat(uint4(asuint(fxo_tmp_ssa_s710).w, asuint(fxo_tmp_ssa_s710).w, asuint(fxo_tmp_ssa_s710).w, asuint(fxo_tmp_ssa_s710).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w, asuint(fxo_tmp_ssa_s705).w)));
                uint4 fxo_tmp_ssa_s712 = asuint((fxo_tmp_precise_s711));
                precise float4 fxo_tmp_precise_s713 = (asfloat(uint4(asuint(fxo_tmp_ssa_s694).z, asuint(fxo_tmp_ssa_s694).z, asuint(fxo_tmp_ssa_s694).z, asuint(fxo_tmp_ssa_s694).z)) / asfloat(uint4(asuint(fxo_tmp_ssa_s689).y, asuint(fxo_tmp_ssa_s689).y, asuint(fxo_tmp_ssa_s689).y, asuint(fxo_tmp_ssa_s689).y)));
                uint4 fxo_tmp_ssa_s714 = asuint((fxo_tmp_precise_s713));
                precise float4 fxo_tmp_precise_s715 = (asfloat(uint4(asuint(fxo_tmp_ssa_s712).w, asuint(fxo_tmp_ssa_s712).w, asuint(fxo_tmp_ssa_s712).w, asuint(fxo_tmp_ssa_s712).w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s714).w, asuint(fxo_tmp_ssa_s714).w, asuint(fxo_tmp_ssa_s714).w, asuint(fxo_tmp_ssa_s714).w)));
                uint4 fxo_tmp_ssa_s716 = asuint((fxo_tmp_precise_s715));
                precise float4 fxo_tmp_precise_s717 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s687).z, asuint(fxo_tmp_ssa_s687).z, asuint(fxo_tmp_ssa_s687).z, asuint(fxo_tmp_ssa_s687).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s685).y, asuint(fxo_tmp_ssa_s685).y, asuint(fxo_tmp_ssa_s685).y, asuint(fxo_tmp_ssa_s685).y)), asfloat(uint4(asuint(fxo_tmp_ssa_s716).w, asuint(fxo_tmp_ssa_s716).w, asuint(fxo_tmp_ssa_s716).w, asuint(fxo_tmp_ssa_s716).w)));
                uint4 fxo_tmp_ssa_s718 = asuint((fxo_tmp_precise_s717));
                precise float4 fxo_tmp_precise_s214 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xxyw);
                uint4 fxo_tmp_ssa_s215 = asuint((fxo_tmp_precise_s214));
                precise float4 fxo_tmp_precise_s216 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).y, asuint(fxo_tmp_ssa_s215).z, asuint(fxo_tmp_ssa_s215).w)));
                uint4 fxo_tmp_ssa_s217 = asuint((fxo_tmp_precise_s216));
                precise float4 fxo_tmp_precise_s218 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xxyw, asfloat(uint4(asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).y, asuint(fxo_tmp_ssa_s217).z, asuint(fxo_tmp_ssa_s217).w)));
                uint4 fxo_tmp_ssa_s219 = asuint((fxo_tmp_precise_s218));
                precise float4 fxo_tmp_precise_s220 = (asfloat(uint4(asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).y, asuint(fxo_tmp_ssa_s219).z, asuint(fxo_tmp_ssa_s219).w)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xxyw);
                uint4 fxo_tmp_ssa_s221 = asuint((fxo_tmp_precise_s220));
                uint4 fxo_tmp_expr_s222 = asuint(fxo_tmp_ssa_s221);
                precise float4 fxo_tmp_precise_s223 = (asfloat(uint4(fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.y, fxo_tmp_expr_s222.z, fxo_tmp_expr_s222.y)) / asfloat(uint4(fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w, fxo_tmp_expr_s222.w)));
                uint4 fxo_tmp_ssa_s224 = asuint((fxo_tmp_precise_s223));
                uint4 fxo_expr_13 = asuint(fxo_tmp_ssa_s224);
                uint fxo_expr_14 = fxo_expr_13.y;
                uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_13.z, fxo_expr_14, fxo_expr_14);
                float4 fxo_expr_16 = asfloat(fxo_expr_15);
                bool4 fxo_expr_17 = (fxo_expr_16 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_18 = asfloat((fxo_expr_17) ? 0xffffffffu : 0u);
                uint4 fxo_expr_19 = asuint(fxo_expr_18);
                uint4 fxo_expr_20 = asuint(fxo_tmp_ssa_s224);
                uint fxo_expr_21 = fxo_expr_20.y;
                uint4 fxo_expr_22 = uint4(fxo_expr_21, fxo_expr_21, fxo_expr_20.z, fxo_expr_21);
                float4 fxo_expr_23 = asfloat(fxo_expr_22);
                bool4 fxo_expr_24 = (float4(0.0f, 1.0f, 1.0f, 0.0f) >= fxo_expr_23);
                float4 fxo_expr_25 = asfloat((fxo_expr_24) ? 0xffffffffu : 0u);
                uint4 fxo_expr_26 = asuint(fxo_expr_25);
                uint4 fxo_expr_27 = uint4(fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z, fxo_expr_26.z);
                uint4 fxo_expr_28 = uint4(fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y, fxo_expr_26.y);
                uint4 fxo_expr_29 = (fxo_expr_27 & fxo_expr_28);
                uint4 fxo_expr_30 = uint4(fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y, fxo_expr_19.y);
                uint4 fxo_expr_31 = uint4(fxo_expr_19.x, fxo_expr_19.x, fxo_expr_19.x, fxo_expr_19.x);
                uint4 fxo_expr_32 = (fxo_expr_30 & fxo_expr_31);
                uint4 fxo_expr_33 = uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y);
                uint4 fxo_expr_34 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
                uint4 fxo_expr_35 = (fxo_expr_33 & fxo_expr_34);
                uint4 fxo_ssa_637_0 = ((uint4)(~asuint(uint4(fxo_expr_35.y, fxo_expr_35.y, fxo_expr_35.y, fxo_expr_35.y))));
                precise float4 fxo_tmp_precise_s241 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xxxy);
                uint4 fxo_tmp_ssa_s242 = asuint((fxo_tmp_precise_s241));
                precise float4 fxo_tmp_precise_s243 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).z, asuint(fxo_tmp_ssa_s242).w)));
                uint4 fxo_tmp_ssa_s244 = asuint((fxo_tmp_precise_s243));
                precise float4 fxo_tmp_precise_s245 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xxxy, asfloat(uint4(asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).z, asuint(fxo_tmp_ssa_s244).w)));
                uint4 fxo_tmp_ssa_s246 = asuint((fxo_tmp_precise_s245));
                precise float4 fxo_tmp_precise_s247 = (asfloat(uint4(asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).w, asuint(fxo_tmp_ssa_s246).z, asuint(fxo_tmp_ssa_s246).z)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s248 = asuint((fxo_tmp_precise_s247));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s258 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s259 = asuint((fxo_tmp_precise_s258));
                uint4 fxo_expr_37 = asuint(fxo_tmp_ssa_s259);
                uint fxo_expr_38 = fxo_expr_37.z;
                uint4 fxo_expr_39 = uint4(fxo_expr_38, fxo_expr_37.w, fxo_expr_38, fxo_expr_38);
                float4 fxo_expr_40 = asfloat(fxo_expr_39);
                bool4 fxo_expr_41 = (fxo_expr_40 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_42 = asfloat((fxo_expr_41) ? 0xffffffffu : 0u);
                uint4 fxo_expr_43 = asuint(fxo_expr_42);
                uint4 fxo_expr_44 = asuint(fxo_tmp_ssa_s259);
                uint fxo_expr_45 = fxo_expr_44.z;
                uint4 fxo_expr_46 = uint4(fxo_expr_45, fxo_expr_45, fxo_expr_45, fxo_expr_44.w);
                float4 fxo_expr_47 = asfloat(fxo_expr_46);
                bool4 fxo_expr_48 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_47);
                float4 fxo_expr_49 = asfloat((fxo_expr_48) ? 0xffffffffu : 0u);
                uint4 fxo_expr_50 = asuint(fxo_expr_49);
                uint4 fxo_expr_51 = uint4(fxo_expr_50.w, fxo_expr_50.w, fxo_expr_50.w, fxo_expr_50.w);
                uint4 fxo_expr_52 = uint4(fxo_expr_50.z, fxo_expr_50.z, fxo_expr_50.z, fxo_expr_50.z);
                uint4 fxo_expr_53 = (fxo_expr_51 & fxo_expr_52);
                uint4 fxo_expr_54 = uint4(fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y);
                uint4 fxo_expr_55 = uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x);
                uint4 fxo_expr_56 = (fxo_expr_54 & fxo_expr_55);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_57 = uint4(fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z);
                uint4 fxo_expr_58 = uint4(fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w);
                uint4 fxo_expr_59 = (fxo_expr_57 & fxo_expr_58);
                uint4 fxo_ssa_803_0 = asuint((asuint(asfloat(uint4(fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z, fxo_expr_59.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_637_0.z, asuint(fxo_tmp_ssa_s248).x))));
                uint4 fxo_expr_60 = uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y);
                uint4 fxo_expr_61 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
                uint4 fxo_expr_62 = (fxo_expr_60 & fxo_expr_61);
                uint4 fxo_expr_63 = uint4(fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z, fxo_expr_53.z);
                uint4 fxo_expr_64 = uint4(fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w, fxo_expr_56.w);
                uint4 fxo_expr_65 = (fxo_expr_63 & fxo_expr_64);
                uint4 fxo_expr_66 = uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y);
                uint4 fxo_expr_67 = uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w);
                uint4 fxo_expr_68 = (fxo_expr_66 & fxo_expr_67);
                uint4 fxo_ssa_819_0 = asuint((asuint(asfloat(uint4(fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y, fxo_expr_68.y))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s248).x, asuint(fxo_tmp_ssa_s248).y, fxo_ssa_637_0.z, asuint(fxo_tmp_ssa_s248).x)) : asfloat(uint4(fxo_ssa_803_0.x, fxo_ssa_803_0.y, fxo_ssa_803_0.z, fxo_ssa_803_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_tmp_ssa_s718).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = (uint4(fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y, fxo_expr_29.y) & uint4(fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w, fxo_expr_32.w)).y;
                r2.z = (asuint(uint4(fxo_expr_62.y, fxo_expr_62.y, fxo_expr_62.y, fxo_expr_62.y)) | asuint(uint4(fxo_expr_65.z, fxo_expr_65.z, fxo_expr_65.z, fxo_expr_65.z))).z;
                r2.w = asuint(asfloat(((float4(0.0f, 0.0f, 1.0f, 1.0f) >= asfloat(uint4(asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).z, asuint(fxo_tmp_ssa_s259).w)))) ? 0xffffffffu : 0u)).w;
                r3.xyz = fxo_ssa_819_0.xyz;
                r3.w = (uint4(fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y, fxo_expr_43.y) & uint4(fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x, fxo_expr_43.x)).w;
                r4.xyz = fxo_ssa_803_0.xyz;
                r4.w = asuint(fxo_tmp_precise_s87).w;
                r5.x = fxo_tmp_ssa_s88.x;
                r5.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, fxo_tmp_precise_s73.xyxx.xy).xxxx).y;
                r6.xyzw = asuint(fxo_tmp_precise_s73).xyzw;
            }
        }
    }
    else {
        if (UseFlowmap == true) {
            uint4 r5 = 0u;
            uint4 r6 = 0u;

            v0[0].xyzw = vertices[0].field0;
            v0[1].xyzw = vertices[1].field0;
            v0[2].xyzw = vertices[2].field0;
            v1[0].xyzw = vertices[0].field1;
            v1[1].xyzw = vertices[1].field1;
            v1[2].xyzw = vertices[2].field1;
            patch0.x = patchConstants.SV_TessFactor[0];
            patch1.x = patchConstants.SV_TessFactor[1];
            patch2.x = patchConstants.SV_TessFactor[2];
            patch3.x = patchConstants.SV_InsideTessFactor[0];

            precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v0[1].xyzx);
            uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
            precise float4 fxo_tmp_precise_s3 = mad(v0[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
            uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
            precise float4 fxo_tmp_precise_s5 = mad(v0[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
            uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
            precise float4 fxo_tmp_precise_s7 = (domainPoint.yyyy * v1[1]);
            precise float4 fxo_tmp_precise_s8 = mad(v1[0], domainPoint.xxxx, fxo_tmp_precise_s7);
            precise float4 fxo_tmp_precise_s9 = mad(v1[2], domainPoint.zzzz, fxo_tmp_precise_s8);
            precise float4 fxo_tmp_precise_s10 = mad(fxo_tmp_precise_s9.zzzz, (5.0f).xxxx, (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
            uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).w;
            precise float4 fxo_tmp_precise_s13 = (fxo_tmp_precise_s9.wwww / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
            uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
            uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s6).y;
            precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * float4(g_positionToTexture[1][0], g_positionToTexture[1][1], g_positionToTexture[1][2], g_positionToTexture[1][3]).xzxx);
            uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
            uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s6).x;
            precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)), float4(g_positionToTexture[0][0], g_positionToTexture[0][1], g_positionToTexture[0][2], g_positionToTexture[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)));
            uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
            uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s6).z;
            precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)), float4(g_positionToTexture[2][0], g_positionToTexture[2][1], g_positionToTexture[2][2], g_positionToTexture[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).x)));
            uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
            precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)) + float4(g_positionToTexture[3][0], g_positionToTexture[3][1], g_positionToTexture[3][2], g_positionToTexture[3][3]).xzxx);
            uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
            uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(g_waterDepthSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
            precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y)), (0.00390625f).xxxx, asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
            uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
            uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).x;
            precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z)), (1.5258789e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)));
            uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
            precise float4 fxo_tmp_precise_s32 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).xxzx);
            uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
            uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
            precise float4 fxo_tmp_precise_s35 = (asfloat(uint4(fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z)) * asfloat(uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y)));
            uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
            precise float4 fxo_expr_6 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
            if (UseAmplitudes == true) {
                precise float4 fxo_precise_236 = ((-fxo_expr_6.xyxx) + fxo_expr_6.zwzz);
                uint4 fxo_ssa_236_0 = asuint((fxo_precise_236));
                precise float4 fxo_expr_7 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_246 = (fxo_expr_7.xxxy + fxo_expr_7.zzzw);
                uint4 fxo_ssa_246_0 = asuint((fxo_precise_246));
                precise float4 fxo_precise_255 = mad((-asfloat(uint4(asuint(fxo_ssa_246_0).z, asuint(fxo_ssa_246_0).z, asuint(fxo_ssa_246_0).z, asuint(fxo_ssa_246_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z)));
                uint4 fxo_ssa_255_0 = asuint((fxo_precise_255));
                precise float4 fxo_precise_268 = (asfloat(uint4(asuint(fxo_ssa_236_0).x, asuint(fxo_ssa_236_0).y, asuint(fxo_ssa_236_0).x, asuint(fxo_ssa_236_0).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_ssa_268_0 = asuint((fxo_precise_268));
                precise float4 fxo_precise_278 = mad(float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).xxxy, asfloat(uint4(asuint(fxo_ssa_255_0).z, asuint(fxo_ssa_255_0).z, asuint(fxo_ssa_255_0).z, asuint(fxo_ssa_255_0).w)), asfloat(uint4(asuint(fxo_ssa_268_0).x, asuint(fxo_ssa_268_0).x, asuint(fxo_ssa_268_0).x, asuint(fxo_ssa_268_0).y)));
                uint4 fxo_ssa_278_0 = asuint((fxo_precise_278));
                precise float4 fxo_precise_288 = saturate((asfloat(uint4(asuint(fxo_ssa_278_0).z, asuint(fxo_ssa_278_0).w, asuint(fxo_ssa_278_0).z, asuint(fxo_ssa_278_0).z)) / asfloat(uint4(asuint(fxo_ssa_236_0).x, asuint(fxo_ssa_236_0).y, asuint(fxo_ssa_236_0).x, asuint(fxo_ssa_236_0).x))));
                uint4 fxo_ssa_288_0 = asuint((fxo_precise_288));
                uint4 fxo_ssa_295_0 = asuint((tex2Dlod(g_flowMapAmplitudesSampler, float4(asfloat(uint4(asuint(fxo_ssa_288_0).x, asuint(fxo_ssa_288_0).y, asuint(fxo_ssa_288_0).x, asuint(fxo_ssa_288_0).x)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
                uint4 fxo_ssa_308_0 = asuint((tex2Dlod(g_flowMapDirectionsSampler, float4(asfloat(uint4(asuint(fxo_ssa_288_0).x, asuint(fxo_ssa_288_0).y, asuint(fxo_ssa_288_0).x, asuint(fxo_ssa_288_0).x)).xy, 0.0f, (0.0f).xxxx.x)).ywxz));
                precise float4 fxo_precise_321 = mad(asfloat(uint4(fxo_ssa_308_0.y, fxo_ssa_308_0.x, fxo_ssa_308_0.y, fxo_ssa_308_0.y)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                uint4 fxo_ssa_321_0 = asuint((fxo_precise_321));
                precise float4 fxo_precise_336 = (asfloat(uint4(asuint(fxo_ssa_321_0).x, asuint(fxo_ssa_321_0).y, asuint(fxo_ssa_321_0).x, asuint(fxo_ssa_321_0).x)) * float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).wwww);
                uint4 fxo_ssa_336_0 = asuint((fxo_precise_336));
                precise float4 fxo_tmp_precise_s56 = (float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
                uint fxo_tmp_expr_s767 = asuint(fxo_tmp_ssa_s57).z;
                uint4 fxo_tmp_ssa_s768 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s767, fxo_tmp_expr_s767, fxo_tmp_expr_s767, fxo_tmp_expr_s767)))));
                precise float4 fxo_tmp_precise_s769 = (asfloat(uint4(fxo_tmp_ssa_s768.z, fxo_tmp_ssa_s768.z, fxo_tmp_ssa_s768.z, fxo_tmp_ssa_s768.z)) + float4(0.5f, -0.5f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s770 = asuint((fxo_tmp_precise_s769));
                uint fxo_tmp_expr_s771 = asuint(fxo_tmp_ssa_s770).x;
                uint4 fxo_tmp_ssa_s772 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s771, fxo_tmp_expr_s771, fxo_tmp_expr_s771, fxo_tmp_expr_s771)))));
                precise float4 fxo_precise_373 = (asfloat(uint4(fxo_tmp_ssa_s772.w, fxo_tmp_ssa_s772.w, fxo_tmp_ssa_s772.w, fxo_tmp_ssa_s772.w)) * (-asfloat(uint4(asuint(fxo_ssa_336_0).x, asuint(fxo_ssa_336_0).x, asuint(fxo_ssa_336_0).y, asuint(fxo_ssa_336_0).x))));
                uint4 fxo_ssa_373_0 = asuint((fxo_precise_373));
                precise float4 fxo_precise_381 = (asfloat(uint4(fxo_tmp_ssa_s768.z, fxo_tmp_ssa_s768.z, fxo_tmp_ssa_s768.z, fxo_tmp_ssa_s768.z)) * (-asfloat(uint4(asuint(fxo_ssa_336_0).x, asuint(fxo_ssa_336_0).y, asuint(fxo_ssa_336_0).x, asuint(fxo_ssa_336_0).x))));
                uint4 fxo_ssa_381_0 = asuint((fxo_precise_381));
                uint4 fxo_tmp_expr_s777 = asuint(fxo_tmp_ssa_s770);
                uint4 fxo_tmp_expr_s778 = uint4(fxo_tmp_expr_s777.y, fxo_tmp_expr_s777.y, fxo_tmp_expr_s777.y, fxo_tmp_expr_s777.y);
                precise float4 fxo_tmp_precise_s779 = (abs(asfloat(fxo_tmp_expr_s778)) + abs(asfloat(fxo_tmp_expr_s778)));
                uint4 fxo_tmp_ssa_s780 = asuint((fxo_tmp_precise_s779));
                uint4 fxo_ssa_398_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_373_0).x, asuint(fxo_ssa_373_0).z, asuint(fxo_ssa_373_0).x, asuint(fxo_ssa_373_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s782 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yyyx * float4(0.0f, -1.0f, 0.0f, 1.0f));
                uint4 fxo_tmp_ssa_s783 = asuint((fxo_tmp_precise_s782));
                uint4 fxo_ssa_417_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_373_0).x, asuint(fxo_ssa_373_0).z, asuint(fxo_ssa_373_0).x, asuint(fxo_ssa_373_0).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s783).y, asuint(fxo_tmp_ssa_s783).w, asuint(fxo_tmp_ssa_s783).y, asuint(fxo_tmp_ssa_s783).y)).xy).xxxx));
                uint4 fxo_ssa_424_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_381_0).x, asuint(fxo_ssa_381_0).y, asuint(fxo_ssa_381_0).x, asuint(fxo_ssa_381_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                uint4 fxo_ssa_432_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_381_0).x, asuint(fxo_ssa_381_0).y, asuint(fxo_ssa_381_0).x, asuint(fxo_ssa_381_0).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s783).y, asuint(fxo_tmp_ssa_s783).w, asuint(fxo_tmp_ssa_s783).y, asuint(fxo_tmp_ssa_s783).y)).xy).xxxx));
                precise float4 fxo_precise_439 = (asfloat(uint4(fxo_ssa_295_0.w, fxo_ssa_295_0.w, fxo_ssa_295_0.w, fxo_ssa_295_0.w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).wwww);
                uint4 fxo_ssa_439_0 = asuint((fxo_precise_439));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s78 = (fxo_tmp_expr_s77.zzzz * fxo_tmp_expr_s77.xxxx);
                uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
                precise float4 fxo_tmp_precise_s789 = (asfloat(uint4(asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).x, asuint(fxo_tmp_ssa_s79).x)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s790 = asuint((fxo_tmp_precise_s789));
                uint4 fxo_tmp_ssa_s82 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w)))));
                precise float4 fxo_tmp_precise_s791 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s790).x, asuint(fxo_tmp_ssa_s790).x, asuint(fxo_tmp_ssa_s790).x, asuint(fxo_tmp_ssa_s790).x))));
                uint4 fxo_tmp_ssa_s792 = asuint((fxo_tmp_precise_s791));
                uint4 fxo_tmp_ssa_s793 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s792).w, asuint(fxo_tmp_ssa_s792).w, asuint(fxo_tmp_ssa_s792).w, asuint(fxo_tmp_ssa_s792).w)))));
                uint4 fxo_tmp_ssa_s794 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s793.w, fxo_tmp_ssa_s793.w, fxo_tmp_ssa_s793.w, fxo_tmp_ssa_s793.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                uint4 fxo_tmp_ssa_s795 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s783).y, asuint(fxo_tmp_ssa_s783).w, asuint(fxo_tmp_ssa_s783).y, asuint(fxo_tmp_ssa_s783).y)).xy).xxxx));
                precise float4 fxo_tmp_precise_s796 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)) * asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s795.y, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x)));
                uint4 fxo_tmp_ssa_s797 = asuint((fxo_tmp_precise_s796));
                precise float4 fxo_tmp_precise_s798 = mad(float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w).xyxx, float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s797).x, asuint(fxo_tmp_ssa_s797).y, asuint(fxo_tmp_ssa_s797).x, asuint(fxo_tmp_ssa_s797).x)));
                uint4 fxo_tmp_ssa_s799 = asuint((fxo_tmp_precise_s798));
                precise float4 fxo_precise_521 = (asfloat(uint4(fxo_ssa_424_0.x, fxo_ssa_432_0.y, fxo_ssa_424_0.x, fxo_ssa_424_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s799).x, asuint(fxo_tmp_ssa_s799).y, asuint(fxo_tmp_ssa_s799).x, asuint(fxo_tmp_ssa_s799).x)));
                uint4 fxo_ssa_521_0 = asuint((fxo_precise_521));
                uint4 fxo_ssa_528_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_521_0).x, asuint(fxo_ssa_521_0).y, asuint(fxo_ssa_521_0).x, asuint(fxo_ssa_521_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w)).x)).xwyz));
                precise float4 fxo_precise_541 = mad(asfloat(uint4(fxo_ssa_528_0.y, fxo_ssa_528_0.y, fxo_ssa_528_0.y, fxo_ssa_528_0.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_541_0 = asuint((fxo_precise_541));
                uint4 fxo_ssa_550_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_521_0).x, asuint(fxo_ssa_521_0).y, asuint(fxo_ssa_521_0).x, asuint(fxo_ssa_521_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w)).x)).xyzw));
                precise float4 fxo_precise_563 = mad(asfloat(uint4(fxo_ssa_550_0.w, fxo_ssa_550_0.w, fxo_ssa_550_0.w, fxo_ssa_550_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_563_0 = asuint((fxo_precise_563));
                precise float4 fxo_precise_572 = ((-asfloat(uint4(asuint(fxo_ssa_541_0).y, asuint(fxo_ssa_541_0).y, asuint(fxo_ssa_541_0).y, asuint(fxo_ssa_541_0).y))) + asfloat(uint4(asuint(fxo_ssa_563_0).w, asuint(fxo_ssa_563_0).w, asuint(fxo_ssa_563_0).w, asuint(fxo_ssa_563_0).w)));
                uint4 fxo_ssa_572_0 = asuint((fxo_precise_572));
                precise float4 fxo_precise_580 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_572_0).w, asuint(fxo_ssa_572_0).w, asuint(fxo_ssa_572_0).w, asuint(fxo_ssa_572_0).w)), asfloat(uint4(asuint(fxo_ssa_541_0).y, asuint(fxo_ssa_541_0).y, asuint(fxo_ssa_541_0).y, asuint(fxo_ssa_541_0).y)));
                uint4 fxo_ssa_580_0 = asuint((fxo_precise_580));
                precise float4 fxo_precise_590 = (asfloat(uint4(fxo_ssa_398_0.x, fxo_ssa_417_0.y, fxo_ssa_398_0.x, fxo_ssa_398_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s799).x, asuint(fxo_tmp_ssa_s799).y, asuint(fxo_tmp_ssa_s799).x, asuint(fxo_tmp_ssa_s799).x)));
                uint4 fxo_ssa_590_0 = asuint((fxo_precise_590));
                uint4 fxo_ssa_597_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_590_0).x, asuint(fxo_ssa_590_0).y, asuint(fxo_ssa_590_0).x, asuint(fxo_ssa_590_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w)).x)).xyzw));
                precise float4 fxo_precise_610 = mad(asfloat(uint4(fxo_ssa_597_0.w, fxo_ssa_597_0.w, fxo_ssa_597_0.w, fxo_ssa_597_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_610_0 = asuint((fxo_precise_610));
                uint4 fxo_ssa_619_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_590_0).x, asuint(fxo_ssa_590_0).y, asuint(fxo_ssa_590_0).x, asuint(fxo_ssa_590_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w, fxo_tmp_ssa_s794.w)).x)).xyzw));
                precise float4 fxo_precise_632 = mad(asfloat(uint4(fxo_ssa_619_0.w, fxo_ssa_619_0.w, fxo_ssa_619_0.w, fxo_ssa_619_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_632_0 = asuint((fxo_precise_632));
                precise float4 fxo_precise_641 = ((-asfloat(uint4(asuint(fxo_ssa_610_0).w, asuint(fxo_ssa_610_0).w, asuint(fxo_ssa_610_0).w, asuint(fxo_ssa_610_0).w))) + asfloat(uint4(asuint(fxo_ssa_632_0).w, asuint(fxo_ssa_632_0).w, asuint(fxo_ssa_632_0).w, asuint(fxo_ssa_632_0).w)));
                uint4 fxo_ssa_641_0 = asuint((fxo_precise_641));
                precise float4 fxo_precise_649 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_641_0).w, asuint(fxo_ssa_641_0).w, asuint(fxo_ssa_641_0).w, asuint(fxo_ssa_641_0).w)), asfloat(uint4(asuint(fxo_ssa_610_0).w, asuint(fxo_ssa_610_0).w, asuint(fxo_ssa_610_0).w, asuint(fxo_ssa_610_0).w)));
                uint4 fxo_ssa_649_0 = asuint((fxo_precise_649));
                precise float4 fxo_precise_659 = ((-asfloat(uint4(asuint(fxo_ssa_580_0).y, asuint(fxo_ssa_580_0).y, asuint(fxo_ssa_580_0).y, asuint(fxo_ssa_580_0).y))) + asfloat(uint4(asuint(fxo_ssa_649_0).w, asuint(fxo_ssa_649_0).w, asuint(fxo_ssa_649_0).w, asuint(fxo_ssa_649_0).w)));
                uint4 fxo_ssa_659_0 = asuint((fxo_precise_659));
                precise float4 fxo_precise_667 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s780).z, asuint(fxo_tmp_ssa_s780).z, asuint(fxo_tmp_ssa_s780).z, asuint(fxo_tmp_ssa_s780).z)), asfloat(uint4(asuint(fxo_ssa_659_0).w, asuint(fxo_ssa_659_0).w, asuint(fxo_ssa_659_0).w, asuint(fxo_ssa_659_0).w)), asfloat(uint4(asuint(fxo_ssa_580_0).y, asuint(fxo_ssa_580_0).y, asuint(fxo_ssa_580_0).y, asuint(fxo_ssa_580_0).y)));
                uint4 fxo_ssa_667_0 = asuint((fxo_precise_667));
                precise float4 fxo_precise_676 = (asfloat(uint4(asuint(fxo_ssa_439_0).w, asuint(fxo_ssa_439_0).w, asuint(fxo_ssa_439_0).w, asuint(fxo_ssa_439_0).w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).yyyy);
                uint4 fxo_ssa_676_0 = asuint((fxo_precise_676));
                precise float4 fxo_precise_684 = (asfloat(uint4(asuint(fxo_ssa_676_0).y, asuint(fxo_ssa_676_0).y, asuint(fxo_ssa_676_0).y, asuint(fxo_ssa_676_0).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_ssa_684_0 = asuint((fxo_precise_684));
                precise float4 fxo_tmp_precise_s832 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s833 = asuint((fxo_tmp_precise_s832));
                precise float4 fxo_tmp_precise_s834 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s833).x, asuint(fxo_tmp_ssa_s833).y, asuint(fxo_tmp_ssa_s833).z, asuint(fxo_tmp_ssa_s833).x)));
                uint4 fxo_tmp_ssa_s835 = asuint((fxo_tmp_precise_s834));
                precise float4 fxo_tmp_precise_s836 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s835).x, asuint(fxo_tmp_ssa_s835).y, asuint(fxo_tmp_ssa_s835).z, asuint(fxo_tmp_ssa_s835).x)));
                uint4 fxo_tmp_ssa_s837 = asuint((fxo_tmp_precise_s836));
                precise float4 fxo_tmp_precise_s838 = (asfloat(uint4(asuint(fxo_tmp_ssa_s837).x, asuint(fxo_tmp_ssa_s837).y, asuint(fxo_tmp_ssa_s837).z, asuint(fxo_tmp_ssa_s837).x)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s839 = asuint((fxo_tmp_precise_s838));
                uint4 fxo_tmp_expr_s840 = asuint(fxo_tmp_ssa_s839);
                precise float4 fxo_tmp_precise_s841 = (asfloat(uint4(fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.y)) / asfloat(uint4(fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z)));
                uint4 fxo_tmp_ssa_s842 = asuint((fxo_tmp_precise_s841));
                uint4 fxo_expr_14 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_15 = fxo_expr_14.z;
                uint4 fxo_expr_16 = uint4(fxo_expr_15, fxo_expr_14.w, fxo_expr_15, fxo_expr_15);
                float4 fxo_expr_17 = asfloat(fxo_expr_16);
                bool4 fxo_expr_18 = (fxo_expr_17 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_19 = asfloat((fxo_expr_18) ? 0xffffffffu : 0u);
                uint4 fxo_expr_20 = asuint(fxo_expr_19);
                uint4 fxo_expr_21 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_22 = fxo_expr_21.z;
                uint4 fxo_expr_23 = uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_21.w);
                float4 fxo_expr_24 = asfloat(fxo_expr_23);
                bool4 fxo_expr_25 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_24);
                float4 fxo_expr_26 = asfloat((fxo_expr_25) ? 0xffffffffu : 0u);
                uint4 fxo_expr_27 = asuint(fxo_expr_26);
                uint4 fxo_expr_28 = uint4(fxo_expr_27.w, fxo_expr_27.w, fxo_expr_27.w, fxo_expr_27.w);
                uint4 fxo_expr_29 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_30 = (fxo_expr_28 & fxo_expr_29);
                uint4 fxo_expr_31 = uint4(fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y);
                uint4 fxo_expr_32 = uint4(fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x);
                uint4 fxo_expr_33 = (fxo_expr_31 & fxo_expr_32);
                uint4 fxo_expr_34 = uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z);
                uint4 fxo_expr_35 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
                uint4 fxo_expr_36 = (fxo_expr_34 & fxo_expr_35);
                uint4 fxo_ssa_775_0 = ((uint4)(~asuint(uint4(fxo_expr_36.z, fxo_expr_36.z, fxo_expr_36.z, fxo_expr_36.z))));
                precise float4 fxo_tmp_precise_s865 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s866 = asuint((fxo_tmp_precise_s865));
                precise float4 fxo_tmp_precise_s867 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).y, asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).x)));
                uint4 fxo_tmp_ssa_s868 = asuint((fxo_tmp_precise_s867));
                precise float4 fxo_tmp_precise_s869 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).y, asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).x)));
                uint4 fxo_tmp_ssa_s870 = asuint((fxo_tmp_precise_s869));
                precise float4 fxo_tmp_precise_s871 = (asfloat(uint4(asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).y, asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).x)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s872 = asuint((fxo_tmp_precise_s871));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s873 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s874 = asuint((fxo_tmp_precise_s873));
                uint4 fxo_expr_38 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_39 = fxo_expr_38.x;
                uint4 fxo_expr_40 = uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_38.y);
                float4 fxo_expr_41 = asfloat(fxo_expr_40);
                bool4 fxo_expr_42 = (fxo_expr_41 >= float4(0.0f, 0.0f, -1.0f, -1.0f));
                float4 fxo_expr_43 = asfloat((fxo_expr_42) ? 0xffffffffu : 0u);
                uint4 fxo_expr_44 = asuint(fxo_expr_43);
                uint4 fxo_expr_45 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_46 = fxo_expr_45.x;
                uint4 fxo_expr_47 = uint4(fxo_expr_46, fxo_expr_45.y, fxo_expr_46, fxo_expr_46);
                float4 fxo_expr_48 = asfloat(fxo_expr_47);
                bool4 fxo_expr_49 = (float4(1.0f, 1.0f, 0.0f, 0.0f) >= fxo_expr_48);
                float4 fxo_expr_50 = asfloat((fxo_expr_49) ? 0xffffffffu : 0u);
                uint4 fxo_expr_51 = asuint(fxo_expr_50);
                uint4 fxo_expr_52 = uint4(fxo_expr_44.w, fxo_expr_44.w, fxo_expr_44.w, fxo_expr_44.w);
                uint4 fxo_expr_53 = uint4(fxo_expr_44.z, fxo_expr_44.z, fxo_expr_44.z, fxo_expr_44.z);
                uint4 fxo_expr_54 = (fxo_expr_52 & fxo_expr_53);
                uint4 fxo_expr_55 = uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y);
                uint4 fxo_expr_56 = uint4(fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x);
                uint4 fxo_expr_57 = (fxo_expr_55 & fxo_expr_56);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_58 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_59 = uint4(fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w);
                uint4 fxo_expr_60 = (fxo_expr_58 & fxo_expr_59);
                uint4 fxo_ssa_941_0 = asuint((asuint(asfloat(uint4(fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_775_0.z, asuint(fxo_tmp_ssa_s872).x))));
                uint4 fxo_expr_61 = uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z);
                uint4 fxo_expr_62 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
                uint4 fxo_expr_63 = (fxo_expr_61 & fxo_expr_62);
                uint4 fxo_expr_64 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_65 = uint4(fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w);
                uint4 fxo_expr_66 = (fxo_expr_64 & fxo_expr_65);
                uint4 fxo_expr_67 = uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z);
                uint4 fxo_expr_68 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
                uint4 fxo_expr_69 = (fxo_expr_67 & fxo_expr_68);
                uint4 fxo_ssa_957_0 = asuint((asuint(asfloat(uint4(fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_775_0.z, asuint(fxo_tmp_ssa_s872).x)) : asfloat(uint4(fxo_ssa_941_0.x, fxo_ssa_941_0.y, fxo_ssa_941_0.z, fxo_ssa_941_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_ssa_667_0).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = asuint(fxo_ssa_684_0).y;
                r2.z = (uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z) & uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x)).z;
                r2.w = (asuint(uint4(fxo_expr_63.z, fxo_expr_63.z, fxo_expr_63.z, fxo_expr_63.z)) | asuint(uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w))).w;
                r3.xyz = fxo_ssa_957_0.xyz;
                r3.w = (uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y) & uint4(fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x)).w;
                r4.xyz = fxo_ssa_941_0.xyz;
                r4.w = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).y)) >= float4(0.0f, 0.0f, -1.0f, -1.0f))) ? 0xffffffffu : 0u)).w;
                r5.x = fxo_ssa_398_0.x;
                r5.y = fxo_ssa_417_0.y;
                r6.x = fxo_ssa_424_0.x;
                r6.y = fxo_ssa_432_0.y;
            }
            else {
                precise float4 fxo_precise_229 = ((-fxo_expr_6.xyxx) + fxo_expr_6.zwzz);
                uint4 fxo_ssa_229_0 = asuint((fxo_precise_229));
                precise float4 fxo_expr_7 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_239 = (fxo_expr_7.xxxy + fxo_expr_7.zzzw);
                uint4 fxo_ssa_239_0 = asuint((fxo_precise_239));
                precise float4 fxo_precise_248 = mad((-asfloat(uint4(asuint(fxo_ssa_239_0).z, asuint(fxo_ssa_239_0).z, asuint(fxo_ssa_239_0).z, asuint(fxo_ssa_239_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z)));
                uint4 fxo_ssa_248_0 = asuint((fxo_precise_248));
                precise float4 fxo_precise_261 = (asfloat(uint4(asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).y, asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
                precise float4 fxo_precise_271 = mad(float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).xxxy, asfloat(uint4(asuint(fxo_ssa_248_0).z, asuint(fxo_ssa_248_0).z, asuint(fxo_ssa_248_0).z, asuint(fxo_ssa_248_0).w)), asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y)));
                uint4 fxo_ssa_271_0 = asuint((fxo_precise_271));
                precise float4 fxo_precise_281 = saturate((asfloat(uint4(asuint(fxo_ssa_271_0).z, asuint(fxo_ssa_271_0).w, asuint(fxo_ssa_271_0).z, asuint(fxo_ssa_271_0).z)) / asfloat(uint4(asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).y, asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).x))));
                uint4 fxo_ssa_281_0 = asuint((fxo_precise_281));
                uint4 fxo_ssa_288_0 = asuint((tex2Dlod(g_flowMapDirectionsSampler, float4(asfloat(uint4(asuint(fxo_ssa_281_0).x, asuint(fxo_ssa_281_0).y, asuint(fxo_ssa_281_0).x, asuint(fxo_ssa_281_0).x)).xy, 0.0f, (0.0f).xxxx.x)).ywxz));
                precise float4 fxo_precise_301 = mad(asfloat(uint4(fxo_ssa_288_0.y, fxo_ssa_288_0.x, fxo_ssa_288_0.y, fxo_ssa_288_0.y)), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                uint4 fxo_ssa_301_0 = asuint((fxo_precise_301));
                precise float4 fxo_precise_316 = (asfloat(uint4(asuint(fxo_ssa_301_0).x, asuint(fxo_ssa_301_0).y, asuint(fxo_ssa_301_0).x, asuint(fxo_ssa_301_0).x)) * float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).wwww);
                uint4 fxo_ssa_316_0 = asuint((fxo_precise_316));
                precise float4 fxo_tmp_precise_s56 = (float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).zzzz * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
                uint4 fxo_tmp_ssa_s57 = asuint((fxo_tmp_precise_s56));
                uint fxo_tmp_expr_s377 = asuint(fxo_tmp_ssa_s57).w;
                uint4 fxo_tmp_ssa_s378 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s377, fxo_tmp_expr_s377, fxo_tmp_expr_s377, fxo_tmp_expr_s377)))));
                precise float4 fxo_tmp_precise_s958 = (asfloat(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) + float4(0.0f, 0.0f, 0.5f, -0.5f));
                uint4 fxo_tmp_ssa_s959 = asuint((fxo_tmp_precise_s958));
                uint fxo_tmp_expr_s960 = asuint(fxo_tmp_ssa_s959).z;
                uint4 fxo_tmp_ssa_s961 = asuint((frac(asfloat(uint4(fxo_tmp_expr_s960, fxo_tmp_expr_s960, fxo_tmp_expr_s960, fxo_tmp_expr_s960)))));
                precise float4 fxo_precise_353 = (asfloat(uint4(fxo_tmp_ssa_s961.z, fxo_tmp_ssa_s961.z, fxo_tmp_ssa_s961.z, fxo_tmp_ssa_s961.z)) * (-asfloat(uint4(asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).y, asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).x))));
                uint4 fxo_ssa_353_0 = asuint((fxo_precise_353));
                precise float4 fxo_precise_361 = (asfloat(uint4(fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w, fxo_tmp_ssa_s378.w)) * (-asfloat(uint4(asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).y, asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).x))));
                uint4 fxo_ssa_361_0 = asuint((fxo_precise_361));
                uint4 fxo_tmp_expr_s966 = asuint(fxo_tmp_ssa_s959);
                uint4 fxo_tmp_expr_s967 = uint4(fxo_tmp_expr_s966.w, fxo_tmp_expr_s966.w, fxo_tmp_expr_s966.w, fxo_tmp_expr_s966.w);
                precise float4 fxo_tmp_precise_s968 = (abs(asfloat(fxo_tmp_expr_s967)) + abs(asfloat(fxo_tmp_expr_s967)));
                uint4 fxo_tmp_ssa_s969 = asuint((fxo_tmp_precise_s968));
                uint4 fxo_ssa_378_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_353_0).x, asuint(fxo_ssa_353_0).y, asuint(fxo_ssa_353_0).x, asuint(fxo_ssa_353_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s971 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yyyx * float4(0.0f, 0.0f, -1.0f, 1.0f));
                uint4 fxo_tmp_ssa_s972 = asuint((fxo_tmp_precise_s971));
                uint4 fxo_ssa_397_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_353_0).x, asuint(fxo_ssa_353_0).y, asuint(fxo_ssa_353_0).x, asuint(fxo_ssa_353_0).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).w, asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).z)).xy).xxxx));
                uint4 fxo_ssa_404_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_361_0).x, asuint(fxo_ssa_361_0).y, asuint(fxo_ssa_361_0).x, asuint(fxo_ssa_361_0).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                uint4 fxo_ssa_412_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_361_0).x, asuint(fxo_ssa_361_0).y, asuint(fxo_ssa_361_0).x, asuint(fxo_ssa_361_0).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).w, asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).z)).xy).xxxx));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s664 = (fxo_tmp_expr_s77.zyzz * fxo_tmp_expr_s77.xwxx);
                uint4 fxo_tmp_ssa_s665 = asuint((fxo_tmp_precise_s664));
                precise float4 fxo_tmp_precise_s976 = (asfloat(uint4(asuint(fxo_tmp_ssa_s665).x, asuint(fxo_tmp_ssa_s665).x, asuint(fxo_tmp_ssa_s665).x, asuint(fxo_tmp_ssa_s665).x)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s977 = asuint((fxo_tmp_precise_s976));
                uint4 fxo_tmp_ssa_s82 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w)))));
                precise float4 fxo_tmp_precise_s978 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s977).x, asuint(fxo_tmp_ssa_s977).x, asuint(fxo_tmp_ssa_s977).x, asuint(fxo_tmp_ssa_s977).x))));
                uint4 fxo_tmp_ssa_s979 = asuint((fxo_tmp_precise_s978));
                uint4 fxo_tmp_ssa_s980 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s979).w, asuint(fxo_tmp_ssa_s979).w, asuint(fxo_tmp_ssa_s979).w, asuint(fxo_tmp_ssa_s979).w)))));
                uint4 fxo_tmp_ssa_s981 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s980.w, fxo_tmp_ssa_s980.w, fxo_tmp_ssa_s980.w, fxo_tmp_ssa_s980.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                uint4 fxo_tmp_ssa_s982 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).w, asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).z)).xy).xxxx));
                precise float4 fxo_tmp_precise_s983 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)) * asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s982.y, fxo_tmp_ssa_s88.x)));
                uint4 fxo_tmp_ssa_s984 = asuint((fxo_tmp_precise_s983));
                precise float4 fxo_tmp_precise_s985 = mad(float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w).xxyx, float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s984).x, asuint(fxo_tmp_ssa_s984).x, asuint(fxo_tmp_ssa_s984).z, asuint(fxo_tmp_ssa_s984).x)));
                uint4 fxo_tmp_ssa_s986 = asuint((fxo_tmp_precise_s985));
                precise float4 fxo_precise_493 = (asfloat(uint4(fxo_ssa_404_0.x, fxo_ssa_412_0.y, fxo_ssa_404_0.x, fxo_ssa_404_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s986).x, asuint(fxo_tmp_ssa_s986).z, asuint(fxo_tmp_ssa_s986).x, asuint(fxo_tmp_ssa_s986).x)));
                uint4 fxo_ssa_493_0 = asuint((fxo_precise_493));
                uint4 fxo_ssa_500_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_493_0).x, asuint(fxo_ssa_493_0).y, asuint(fxo_ssa_493_0).x, asuint(fxo_ssa_493_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w)).x)).xwyz));
                precise float4 fxo_precise_513 = mad(asfloat(uint4(fxo_ssa_500_0.y, fxo_ssa_500_0.y, fxo_ssa_500_0.y, fxo_ssa_500_0.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_513_0 = asuint((fxo_precise_513));
                uint4 fxo_ssa_522_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_493_0).x, asuint(fxo_ssa_493_0).y, asuint(fxo_ssa_493_0).x, asuint(fxo_ssa_493_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w)).x)).xyzw));
                precise float4 fxo_precise_535 = mad(asfloat(uint4(fxo_ssa_522_0.w, fxo_ssa_522_0.w, fxo_ssa_522_0.w, fxo_ssa_522_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_535_0 = asuint((fxo_precise_535));
                precise float4 fxo_precise_544 = ((-asfloat(uint4(asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).y))) + asfloat(uint4(asuint(fxo_ssa_535_0).w, asuint(fxo_ssa_535_0).w, asuint(fxo_ssa_535_0).w, asuint(fxo_ssa_535_0).w)));
                uint4 fxo_ssa_544_0 = asuint((fxo_precise_544));
                precise float4 fxo_precise_552 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_544_0).w, asuint(fxo_ssa_544_0).w, asuint(fxo_ssa_544_0).w, asuint(fxo_ssa_544_0).w)), asfloat(uint4(asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).y, asuint(fxo_ssa_513_0).y)));
                uint4 fxo_ssa_552_0 = asuint((fxo_precise_552));
                precise float4 fxo_precise_562 = (asfloat(uint4(fxo_ssa_378_0.x, fxo_ssa_378_0.x, fxo_ssa_397_0.y, fxo_ssa_378_0.x)) + asfloat(uint4(asuint(fxo_tmp_ssa_s986).x, asuint(fxo_tmp_ssa_s986).x, asuint(fxo_tmp_ssa_s986).z, asuint(fxo_tmp_ssa_s986).x)));
                uint4 fxo_ssa_562_0 = asuint((fxo_precise_562));
                uint4 fxo_ssa_569_0 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_ssa_562_0).x, asuint(fxo_ssa_562_0).z, asuint(fxo_ssa_562_0).x, asuint(fxo_ssa_562_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w)).x)).xyzw));
                precise float4 fxo_precise_582 = mad(asfloat(uint4(fxo_ssa_569_0.w, fxo_ssa_569_0.w, fxo_ssa_569_0.w, fxo_ssa_569_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_582_0 = asuint((fxo_precise_582));
                uint4 fxo_ssa_591_0 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_ssa_562_0).x, asuint(fxo_ssa_562_0).z, asuint(fxo_ssa_562_0).x, asuint(fxo_ssa_562_0).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w, fxo_tmp_ssa_s981.w)).x)).xyzw));
                precise float4 fxo_precise_604 = mad(asfloat(uint4(fxo_ssa_591_0.w, fxo_ssa_591_0.w, fxo_ssa_591_0.w, fxo_ssa_591_0.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_ssa_604_0 = asuint((fxo_precise_604));
                precise float4 fxo_precise_613 = ((-asfloat(uint4(asuint(fxo_ssa_582_0).w, asuint(fxo_ssa_582_0).w, asuint(fxo_ssa_582_0).w, asuint(fxo_ssa_582_0).w))) + asfloat(uint4(asuint(fxo_ssa_604_0).w, asuint(fxo_ssa_604_0).w, asuint(fxo_ssa_604_0).w, asuint(fxo_ssa_604_0).w)));
                uint4 fxo_ssa_613_0 = asuint((fxo_precise_613));
                precise float4 fxo_precise_621 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_ssa_613_0).w, asuint(fxo_ssa_613_0).w, asuint(fxo_ssa_613_0).w, asuint(fxo_ssa_613_0).w)), asfloat(uint4(asuint(fxo_ssa_582_0).w, asuint(fxo_ssa_582_0).w, asuint(fxo_ssa_582_0).w, asuint(fxo_ssa_582_0).w)));
                uint4 fxo_ssa_621_0 = asuint((fxo_precise_621));
                precise float4 fxo_precise_631 = ((-asfloat(uint4(asuint(fxo_ssa_552_0).y, asuint(fxo_ssa_552_0).y, asuint(fxo_ssa_552_0).y, asuint(fxo_ssa_552_0).y))) + asfloat(uint4(asuint(fxo_ssa_621_0).w, asuint(fxo_ssa_621_0).w, asuint(fxo_ssa_621_0).w, asuint(fxo_ssa_621_0).w)));
                uint4 fxo_ssa_631_0 = asuint((fxo_precise_631));
                precise float4 fxo_precise_639 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s969).w, asuint(fxo_tmp_ssa_s969).w, asuint(fxo_tmp_ssa_s969).w, asuint(fxo_tmp_ssa_s969).w)), asfloat(uint4(asuint(fxo_ssa_631_0).w, asuint(fxo_ssa_631_0).w, asuint(fxo_ssa_631_0).w, asuint(fxo_ssa_631_0).w)), asfloat(uint4(asuint(fxo_ssa_552_0).y, asuint(fxo_ssa_552_0).y, asuint(fxo_ssa_552_0).y, asuint(fxo_ssa_552_0).y)));
                uint4 fxo_ssa_639_0 = asuint((fxo_precise_639));
                precise float4 fxo_tmp_precise_s686 = (asfloat(uint4(asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_tmp_ssa_s687 = asuint((fxo_tmp_precise_s686));
                precise float4 fxo_tmp_precise_s832 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s833 = asuint((fxo_tmp_precise_s832));
                precise float4 fxo_tmp_precise_s834 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s833).x, asuint(fxo_tmp_ssa_s833).y, asuint(fxo_tmp_ssa_s833).z, asuint(fxo_tmp_ssa_s833).x)));
                uint4 fxo_tmp_ssa_s835 = asuint((fxo_tmp_precise_s834));
                precise float4 fxo_tmp_precise_s836 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s835).x, asuint(fxo_tmp_ssa_s835).y, asuint(fxo_tmp_ssa_s835).z, asuint(fxo_tmp_ssa_s835).x)));
                uint4 fxo_tmp_ssa_s837 = asuint((fxo_tmp_precise_s836));
                precise float4 fxo_tmp_precise_s838 = (asfloat(uint4(asuint(fxo_tmp_ssa_s837).x, asuint(fxo_tmp_ssa_s837).y, asuint(fxo_tmp_ssa_s837).z, asuint(fxo_tmp_ssa_s837).x)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s839 = asuint((fxo_tmp_precise_s838));
                uint4 fxo_tmp_expr_s840 = asuint(fxo_tmp_ssa_s839);
                precise float4 fxo_tmp_precise_s841 = (asfloat(uint4(fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.y)) / asfloat(uint4(fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z)));
                uint4 fxo_tmp_ssa_s842 = asuint((fxo_tmp_precise_s841));
                uint4 fxo_expr_14 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_15 = fxo_expr_14.z;
                uint4 fxo_expr_16 = uint4(fxo_expr_15, fxo_expr_14.w, fxo_expr_15, fxo_expr_15);
                float4 fxo_expr_17 = asfloat(fxo_expr_16);
                bool4 fxo_expr_18 = (fxo_expr_17 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_19 = asfloat((fxo_expr_18) ? 0xffffffffu : 0u);
                uint4 fxo_expr_20 = asuint(fxo_expr_19);
                uint4 fxo_expr_21 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_22 = fxo_expr_21.z;
                uint4 fxo_expr_23 = uint4(fxo_expr_22, fxo_expr_22, fxo_expr_22, fxo_expr_21.w);
                float4 fxo_expr_24 = asfloat(fxo_expr_23);
                bool4 fxo_expr_25 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_24);
                float4 fxo_expr_26 = asfloat((fxo_expr_25) ? 0xffffffffu : 0u);
                uint4 fxo_expr_27 = asuint(fxo_expr_26);
                uint4 fxo_expr_28 = uint4(fxo_expr_27.w, fxo_expr_27.w, fxo_expr_27.w, fxo_expr_27.w);
                uint4 fxo_expr_29 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_30 = (fxo_expr_28 & fxo_expr_29);
                uint4 fxo_expr_31 = uint4(fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y, fxo_expr_20.y);
                uint4 fxo_expr_32 = uint4(fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x, fxo_expr_20.x);
                uint4 fxo_expr_33 = (fxo_expr_31 & fxo_expr_32);
                uint4 fxo_expr_34 = uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z);
                uint4 fxo_expr_35 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
                uint4 fxo_expr_36 = (fxo_expr_34 & fxo_expr_35);
                uint4 fxo_ssa_739_0 = ((uint4)(~asuint(uint4(fxo_expr_36.z, fxo_expr_36.z, fxo_expr_36.z, fxo_expr_36.z))));
                precise float4 fxo_tmp_precise_s865 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s866 = asuint((fxo_tmp_precise_s865));
                precise float4 fxo_tmp_precise_s867 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).y, asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).x)));
                uint4 fxo_tmp_ssa_s868 = asuint((fxo_tmp_precise_s867));
                precise float4 fxo_tmp_precise_s869 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).y, asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).x)));
                uint4 fxo_tmp_ssa_s870 = asuint((fxo_tmp_precise_s869));
                precise float4 fxo_tmp_precise_s871 = (asfloat(uint4(asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).y, asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).x)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s872 = asuint((fxo_tmp_precise_s871));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s873 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s874 = asuint((fxo_tmp_precise_s873));
                uint4 fxo_expr_38 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_39 = fxo_expr_38.x;
                uint4 fxo_expr_40 = uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_38.y);
                float4 fxo_expr_41 = asfloat(fxo_expr_40);
                bool4 fxo_expr_42 = (fxo_expr_41 >= float4(0.0f, 0.0f, -1.0f, -1.0f));
                float4 fxo_expr_43 = asfloat((fxo_expr_42) ? 0xffffffffu : 0u);
                uint4 fxo_expr_44 = asuint(fxo_expr_43);
                uint4 fxo_expr_45 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_46 = fxo_expr_45.x;
                uint4 fxo_expr_47 = uint4(fxo_expr_46, fxo_expr_45.y, fxo_expr_46, fxo_expr_46);
                float4 fxo_expr_48 = asfloat(fxo_expr_47);
                bool4 fxo_expr_49 = (float4(1.0f, 1.0f, 0.0f, 0.0f) >= fxo_expr_48);
                float4 fxo_expr_50 = asfloat((fxo_expr_49) ? 0xffffffffu : 0u);
                uint4 fxo_expr_51 = asuint(fxo_expr_50);
                uint4 fxo_expr_52 = uint4(fxo_expr_44.w, fxo_expr_44.w, fxo_expr_44.w, fxo_expr_44.w);
                uint4 fxo_expr_53 = uint4(fxo_expr_44.z, fxo_expr_44.z, fxo_expr_44.z, fxo_expr_44.z);
                uint4 fxo_expr_54 = (fxo_expr_52 & fxo_expr_53);
                uint4 fxo_expr_55 = uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y);
                uint4 fxo_expr_56 = uint4(fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x);
                uint4 fxo_expr_57 = (fxo_expr_55 & fxo_expr_56);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_58 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_59 = uint4(fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w);
                uint4 fxo_expr_60 = (fxo_expr_58 & fxo_expr_59);
                uint4 fxo_ssa_905_0 = asuint((asuint(asfloat(uint4(fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_739_0.z, asuint(fxo_tmp_ssa_s872).x))));
                uint4 fxo_expr_61 = uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z);
                uint4 fxo_expr_62 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
                uint4 fxo_expr_63 = (fxo_expr_61 & fxo_expr_62);
                uint4 fxo_expr_64 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_65 = uint4(fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w);
                uint4 fxo_expr_66 = (fxo_expr_64 & fxo_expr_65);
                uint4 fxo_expr_67 = uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z);
                uint4 fxo_expr_68 = uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x);
                uint4 fxo_expr_69 = (fxo_expr_67 & fxo_expr_68);
                uint4 fxo_ssa_921_0 = asuint((asuint(asfloat(uint4(fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z, fxo_expr_69.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_739_0.z, asuint(fxo_tmp_ssa_s872).x)) : asfloat(uint4(fxo_ssa_905_0.x, fxo_ssa_905_0.y, fxo_ssa_905_0.z, fxo_ssa_905_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_ssa_639_0).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = asuint(fxo_tmp_ssa_s687).y;
                r2.z = (uint4(fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z, fxo_expr_30.z) & uint4(fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x, fxo_expr_33.x)).z;
                r2.w = (asuint(uint4(fxo_expr_63.z, fxo_expr_63.z, fxo_expr_63.z, fxo_expr_63.z)) | asuint(uint4(fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w, fxo_expr_66.w))).w;
                r3.xyz = fxo_ssa_921_0.xyz;
                r3.w = (uint4(fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y, fxo_expr_51.y) & uint4(fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x, fxo_expr_51.x)).w;
                r4.xyz = fxo_ssa_905_0.xyz;
                r4.w = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).y)) >= float4(0.0f, 0.0f, -1.0f, -1.0f))) ? 0xffffffffu : 0u)).w;
                r5.x = fxo_ssa_378_0.x;
                r5.y = fxo_ssa_397_0.y;
                r6.x = fxo_tmp_ssa_s88.x;
                r6.y = fxo_tmp_ssa_s982.y;
            }
        }
    }
    if (UseWave2 == true) {
        if (asuint((r2.zzzz).x) == 0u) {
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s337 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xxyw);
                    uint4 fxo_tmp_ssa_s338 = asuint((fxo_tmp_precise_s337));
                    r2.yzw = fxo_tmp_ssa_s338.yzw;
                    precise float4 fxo_tmp_precise_s339 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s340 = asuint((fxo_tmp_precise_s339));
                    r2.yzw = fxo_tmp_ssa_s340.yzw;
                    precise float4 fxo_tmp_precise_s341 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s342 = asuint((fxo_tmp_precise_s341));
                    r2.yzw = fxo_tmp_ssa_s342.yzw;
                    precise float4 fxo_tmp_precise_s343 = (asfloat(r2.yyzw) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xxyw);
                    uint4 fxo_tmp_ssa_s344 = asuint((fxo_tmp_precise_s343));
                    r2.yzw = fxo_tmp_ssa_s344.yzw;
                    precise float4 fxo_tmp_precise_s345 = (asfloat(r2.yyzy) / asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s346 = asuint((fxo_tmp_precise_s345));
                    r2.yz = fxo_tmp_ssa_s346.yz;
                    precise float4 fxo_tmp_precise_s347 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s348 = asuint((fxo_tmp_precise_s347));
                    r4.xyz = fxo_tmp_ssa_s348.xyz;
                    precise float4 fxo_tmp_precise_s349 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s350 = asuint((fxo_tmp_precise_s349));
                    r4.xyz = fxo_tmp_ssa_s350.xyz;
                    precise float4 fxo_tmp_precise_s351 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s352 = asuint((fxo_tmp_precise_s351));
                    r4.xyz = fxo_tmp_ssa_s352.xyz;
                    precise float4 fxo_tmp_precise_s353 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_tmp_ssa_s354 = asuint((fxo_tmp_precise_s353));
                    r4.xyz = fxo_tmp_ssa_s354.xyz;
                    precise float4 fxo_tmp_precise_s355 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s356 = asuint((fxo_tmp_precise_s355));
                    r4.xy = fxo_tmp_ssa_s356.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s497 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xxyw);
                    uint4 fxo_tmp_ssa_s498 = asuint((fxo_tmp_precise_s497));
                    r2.yzw = fxo_tmp_ssa_s498.yzw;
                    precise float4 fxo_tmp_precise_s499 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s500 = asuint((fxo_tmp_precise_s499));
                    r2.yzw = fxo_tmp_ssa_s500.yzw;
                    precise float4 fxo_tmp_precise_s501 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s502 = asuint((fxo_tmp_precise_s501));
                    r2.yzw = fxo_tmp_ssa_s502.yzw;
                    precise float4 fxo_tmp_precise_s503 = (asfloat(r2.yyzw) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xxyw);
                    uint4 fxo_tmp_ssa_s504 = asuint((fxo_tmp_precise_s503));
                    r2.yzw = fxo_tmp_ssa_s504.yzw;
                    precise float4 fxo_tmp_precise_s505 = (asfloat(r2.yyzy) / asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s506 = asuint((fxo_tmp_precise_s505));
                    r2.yz = fxo_tmp_ssa_s506.yz;
                    precise float4 fxo_tmp_precise_s507 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s508 = asuint((fxo_tmp_precise_s507));
                    r4.xyz = fxo_tmp_ssa_s508.xyz;
                    precise float4 fxo_tmp_precise_s509 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s510 = asuint((fxo_tmp_precise_s509));
                    r4.xyz = fxo_tmp_ssa_s510.xyz;
                    precise float4 fxo_tmp_precise_s511 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s512 = asuint((fxo_tmp_precise_s511));
                    r4.xyz = fxo_tmp_ssa_s512.xyz;
                    precise float4 fxo_tmp_precise_s513 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_tmp_ssa_s514 = asuint((fxo_tmp_precise_s513));
                    r4.xyz = fxo_tmp_ssa_s514.xyz;
                    precise float4 fxo_tmp_precise_s515 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s516 = asuint((fxo_tmp_precise_s515));
                    r4.xy = fxo_tmp_ssa_s516.xy;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s624 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xxyw);
                    uint4 fxo_tmp_ssa_s625 = asuint((fxo_tmp_precise_s624));
                    r2.yzw = fxo_tmp_ssa_s625.yzw;
                    precise float4 fxo_tmp_precise_s626 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s627 = asuint((fxo_tmp_precise_s626));
                    r2.yzw = fxo_tmp_ssa_s627.yzw;
                    precise float4 fxo_tmp_precise_s628 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s629 = asuint((fxo_tmp_precise_s628));
                    r2.yzw = fxo_tmp_ssa_s629.yzw;
                    precise float4 fxo_tmp_precise_s630 = (asfloat(r2.yyzw) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xxyw);
                    uint4 fxo_tmp_ssa_s631 = asuint((fxo_tmp_precise_s630));
                    r2.yzw = fxo_tmp_ssa_s631.yzw;
                    precise float4 fxo_tmp_precise_s632 = (asfloat(r2.yyzy) / asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s633 = asuint((fxo_tmp_precise_s632));
                    r2.yz = fxo_tmp_ssa_s633.yz;
                    precise float4 fxo_tmp_precise_s634 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s635 = asuint((fxo_tmp_precise_s634));
                    r4.xyz = fxo_tmp_ssa_s635.xyz;
                    precise float4 fxo_tmp_precise_s636 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s637 = asuint((fxo_tmp_precise_s636));
                    r4.xyz = fxo_tmp_ssa_s637.xyz;
                    precise float4 fxo_tmp_precise_s638 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s639 = asuint((fxo_tmp_precise_s638));
                    r4.xyz = fxo_tmp_ssa_s639.xyz;
                    precise float4 fxo_tmp_precise_s640 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_tmp_ssa_s641 = asuint((fxo_tmp_precise_s640));
                    r4.xyz = fxo_tmp_ssa_s641.xyz;
                    precise float4 fxo_tmp_precise_s642 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s643 = asuint((fxo_tmp_precise_s642));
                    r4.xy = fxo_tmp_ssa_s643.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s719 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xxyw);
                    uint4 fxo_tmp_ssa_s720 = asuint((fxo_tmp_precise_s719));
                    r2.yzw = fxo_tmp_ssa_s720.yzw;
                    precise float4 fxo_tmp_precise_s721 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s722 = asuint((fxo_tmp_precise_s721));
                    r2.yzw = fxo_tmp_ssa_s722.yzw;
                    precise float4 fxo_tmp_precise_s723 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xxyw, asfloat(r2.yyzw));
                    uint4 fxo_tmp_ssa_s724 = asuint((fxo_tmp_precise_s723));
                    r2.yzw = fxo_tmp_ssa_s724.yzw;
                    precise float4 fxo_tmp_precise_s725 = (asfloat(r2.yyzw) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xxyw);
                    uint4 fxo_tmp_ssa_s726 = asuint((fxo_tmp_precise_s725));
                    r2.yzw = fxo_tmp_ssa_s726.yzw;
                    precise float4 fxo_tmp_precise_s727 = (asfloat(r2.yyzy) / asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s728 = asuint((fxo_tmp_precise_s727));
                    r2.yz = fxo_tmp_ssa_s728.yz;
                    precise float4 fxo_tmp_precise_s729 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s730 = asuint((fxo_tmp_precise_s729));
                    r4.xyz = fxo_tmp_ssa_s730.xyz;
                    precise float4 fxo_tmp_precise_s731 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s732 = asuint((fxo_tmp_precise_s731));
                    r4.xyz = fxo_tmp_ssa_s732.xyz;
                    precise float4 fxo_tmp_precise_s733 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s734 = asuint((fxo_tmp_precise_s733));
                    r4.xyz = fxo_tmp_ssa_s734.xyz;
                    precise float4 fxo_tmp_precise_s735 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_tmp_ssa_s736 = asuint((fxo_tmp_precise_s735));
                    r4.xyz = fxo_tmp_ssa_s736.xyz;
                    precise float4 fxo_tmp_precise_s737 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s738 = asuint((fxo_tmp_precise_s737));
                    r4.xy = fxo_tmp_ssa_s738.xy;
                }
            }
            r2.w = asuint((dot(asfloat(r4.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).w;
            r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s357 = (asfloat(r2.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s358 = asuint((fxo_tmp_precise_s357));
                    r4.xy = fxo_tmp_ssa_s358.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s517 = (asfloat(r2.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s518 = asuint((fxo_tmp_precise_s517));
                    r4.xy = fxo_tmp_ssa_s518.xy;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s644 = (asfloat(r2.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s645 = asuint((fxo_tmp_precise_s644));
                    r4.xy = fxo_tmp_ssa_s645.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s739 = (asfloat(r2.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s740 = asuint((fxo_tmp_precise_s739));
                    r4.xy = fxo_tmp_ssa_s740.xy;
                }
            }
            r2.w = asuint((dot(asfloat(r2.yzyy).xy, asfloat(r2.yzyy).xy).xxxx)).w;
            r2.w = asuint((rsqrt(asfloat(r2.wwww)))).w;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s359 = (asfloat(r2.wwww) * asfloat(r2.yyyz));
                    uint4 fxo_tmp_ssa_s360 = asuint((fxo_tmp_precise_s359));
                    r4.zw = fxo_tmp_ssa_s360.zw;
                }
                else {
                    precise float4 fxo_tmp_precise_s519 = (asfloat(r2.wwww) * asfloat(r2.yyyz));
                    uint4 fxo_tmp_ssa_s520 = asuint((fxo_tmp_precise_s519));
                    r4.zw = fxo_tmp_ssa_s520.zw;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s646 = (asfloat(r2.wwww) * asfloat(r2.yyyz));
                    uint4 fxo_tmp_ssa_s647 = asuint((fxo_tmp_precise_s646));
                    r4.zw = fxo_tmp_ssa_s647.zw;
                }
                else {
                    precise float4 fxo_tmp_precise_s741 = (asfloat(r2.wwww) * asfloat(r2.yyyz));
                    uint4 fxo_tmp_ssa_s742 = asuint((fxo_tmp_precise_s741));
                    r4.zw = fxo_tmp_ssa_s742.zw;
                }
            }
            r2.w = asuint((dot(asfloat(r4.xyxx).xy, asfloat(r4.zwzz).xy).xxxx)).w;
            r2.w = asuint((asfloat((((0.0f).xxxx < asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((r2.wwww).x) != 0u) {
                r2.w = asuint(((1.0f).xxxx)).w;
            }
            else {
                if (UseFlowmap == true) {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s369 = (abs(asfloat(r2.yzyy)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s370 = asuint((fxo_tmp_precise_s369));
                        r4.xy = fxo_tmp_ssa_s370.xy;
                        precise float4 fxo_tmp_precise_s371 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s372 = asuint((fxo_tmp_precise_s371));
                        r4.xy = fxo_tmp_ssa_s372.xy;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s529 = (abs(asfloat(r2.yzyy)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s530 = asuint((fxo_tmp_precise_s529));
                        r4.xy = fxo_tmp_ssa_s530.xy;
                        precise float4 fxo_tmp_precise_s531 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s532 = asuint((fxo_tmp_precise_s531));
                        r4.xy = fxo_tmp_ssa_s532.xy;
                    }
                }
                else {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s656 = (abs(asfloat(r2.yzyy)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s657 = asuint((fxo_tmp_precise_s656));
                        r4.xy = fxo_tmp_ssa_s657.xy;
                        precise float4 fxo_tmp_precise_s658 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s659 = asuint((fxo_tmp_precise_s658));
                        r4.xy = fxo_tmp_ssa_s659.xy;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s751 = (abs(asfloat(r2.yzyy)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s752 = asuint((fxo_tmp_precise_s751));
                        r4.xy = fxo_tmp_ssa_s752.xy;
                        precise float4 fxo_tmp_precise_s753 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s754 = asuint((fxo_tmp_precise_s753));
                        r4.xy = fxo_tmp_ssa_s754.xy;
                    }
                }
                r3.w = asuint((max(asfloat(r4.yyyy), asfloat(r4.xxxx)))).w;
                if (UseFlowmap == true) {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s373 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s374 = asuint((fxo_tmp_precise_s373));
                        r2.w = fxo_tmp_ssa_s374.w;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s533 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s534 = asuint((fxo_tmp_precise_s533));
                        r2.w = fxo_tmp_ssa_s534.w;
                    }
                }
                else {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s660 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s661 = asuint((fxo_tmp_precise_s660));
                        r2.w = fxo_tmp_ssa_s661.w;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s755 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s756 = asuint((fxo_tmp_precise_s755));
                        r2.w = fxo_tmp_ssa_s756.w;
                    }
                }
            }
            r4.xy = asuint((asfloat(((asfloat(r2.yzyy) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r3.w = ((r4.yyyy & r4.xxxx)).w;
            r2.yz = asuint((asfloat(((float4(0.0f, 1.0f, 1.0f, 0.0f) >= asfloat(r2.yyzy))) ? 0xffffffffu : 0u))).yz;
            r2.y = ((r2.zzzz & r2.yyyy)).y;
            r2.y = ((r2.yyyy & r3.wwww)).y;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s361 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s362 = asuint((fxo_tmp_precise_s361));
                    r4.xy = fxo_tmp_ssa_s362.xy;
                    precise float4 fxo_tmp_precise_s363 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s364 = asuint((fxo_tmp_precise_s363));
                    r4.xy = fxo_tmp_ssa_s364.xy;
                    precise float4 fxo_tmp_precise_s365 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s366 = asuint((fxo_tmp_precise_s365));
                    r4.xy = fxo_tmp_ssa_s366.xy;
                    precise float4 fxo_tmp_precise_s367 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s368 = asuint((fxo_tmp_precise_s367));
                    r4.xy = fxo_tmp_ssa_s368.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s521 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s522 = asuint((fxo_tmp_precise_s521));
                    r4.xy = fxo_tmp_ssa_s522.xy;
                    precise float4 fxo_tmp_precise_s523 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s524 = asuint((fxo_tmp_precise_s523));
                    r4.xy = fxo_tmp_ssa_s524.xy;
                    precise float4 fxo_tmp_precise_s525 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s526 = asuint((fxo_tmp_precise_s525));
                    r4.xy = fxo_tmp_ssa_s526.xy;
                    precise float4 fxo_tmp_precise_s527 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s528 = asuint((fxo_tmp_precise_s527));
                    r4.xy = fxo_tmp_ssa_s528.xy;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s648 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s649 = asuint((fxo_tmp_precise_s648));
                    r4.xy = fxo_tmp_ssa_s649.xy;
                    precise float4 fxo_tmp_precise_s650 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s651 = asuint((fxo_tmp_precise_s650));
                    r4.xy = fxo_tmp_ssa_s651.xy;
                    precise float4 fxo_tmp_precise_s652 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s653 = asuint((fxo_tmp_precise_s652));
                    r4.xy = fxo_tmp_ssa_s653.xy;
                    precise float4 fxo_tmp_precise_s654 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s655 = asuint((fxo_tmp_precise_s654));
                    r4.xy = fxo_tmp_ssa_s655.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s743 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s744 = asuint((fxo_tmp_precise_s743));
                    r4.xy = fxo_tmp_ssa_s744.xy;
                    precise float4 fxo_tmp_precise_s745 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s746 = asuint((fxo_tmp_precise_s745));
                    r4.xy = fxo_tmp_ssa_s746.xy;
                    precise float4 fxo_tmp_precise_s747 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s748 = asuint((fxo_tmp_precise_s747));
                    r4.xy = fxo_tmp_ssa_s748.xy;
                    precise float4 fxo_tmp_precise_s749 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s750 = asuint((fxo_tmp_precise_s749));
                    r4.xy = fxo_tmp_ssa_s750.xy;
                }
            }
            r4.z = asuint(((asfloat(2u)).xxxx)).z;
            r3.xyz = asuint((asuint(asfloat(r2.yyyy)) != 0u ? asfloat(r4.xyzx) : asfloat(r3.xyzx))).xyz;
        }
        else {
            r2.w = asuint(((1.0f).xxxx)).w;
        }
        r2.y = asuint(asfloat(((asint(r3.zzzz) >= asint((0u).xxxx))) ? 0xffffffffu : 0u)).y;
        if (asuint((r2.yyyy).x) != 0u) {
            r2.z = asuint((tex2Dlod(g_afAtlasSampler3Sampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yzxw)).z;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s375 = (asfloat(r2.wwww) * asfloat(r2.zzzz));
                    uint4 fxo_tmp_ssa_s376 = asuint((fxo_tmp_precise_s375));
                    r2.z = fxo_tmp_ssa_s376.z;
                }
                else {
                    precise float4 fxo_tmp_precise_s535 = (asfloat(r2.wwww) * asfloat(r2.zzzz));
                    uint4 fxo_tmp_ssa_s536 = asuint((fxo_tmp_precise_s535));
                    r2.z = fxo_tmp_ssa_s536.z;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s662 = (asfloat(r2.wwww) * asfloat(r2.zzzz));
                    uint4 fxo_tmp_ssa_s663 = asuint((fxo_tmp_precise_s662));
                    r2.z = fxo_tmp_ssa_s663.z;
                }
                else {
                    precise float4 fxo_tmp_precise_s757 = (asfloat(r2.wwww) * asfloat(r2.zzzz));
                    uint4 fxo_tmp_ssa_s758 = asuint((fxo_tmp_precise_s757));
                    r2.z = fxo_tmp_ssa_s758.z;
                }
            }
        }
        uint4 fxo_tmp_ssa_s286 = (r2.zzzz & r2.yyyy);
        r2.y = fxo_tmp_ssa_s286.y;
        r2.z = asuint(asfloat(((abs(asfloat(uint4(fxo_tmp_ssa_s286.y, fxo_tmp_ssa_s286.y, fxo_tmp_ssa_s286.y, fxo_tmp_ssa_s286.y))) < (1e-05f).xxxx)) ? 0xffffffffu : 0u)).z;
        if (UseFlowmap == true) {
            if (UseAmplitudes == false) {
                if (asuint((r2.zzzz).x) != 0u) {
                    r2.w = r2.yyyy.w;
                }
                if (asuint((r2.zzzz).x) == 0u) {
                    r2.w = r2.yyyy.w;
                }
                precise float4 fxo_tmp_precise_s287 = (asfloat(r0.wwww) + asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
                precise float4 fxo_tmp_precise_s289 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * float4(worldToPlane[1][0], worldToPlane[1][1], worldToPlane[1][2], worldToPlane[1][3]).xxzx);
                uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
                precise float4 fxo_tmp_precise_s291 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(worldToPlane[0][0], worldToPlane[0][1], worldToPlane[0][2], worldToPlane[0][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).y)));
                uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
                precise float4 fxo_tmp_precise_s293 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(worldToPlane[2][0], worldToPlane[2][1], worldToPlane[2][2], worldToPlane[2][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).z, asuint(fxo_tmp_ssa_s292).y)));
                uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
                precise float4 fxo_tmp_precise_s295 = (asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).y)) + float4(worldToPlane[3][0], worldToPlane[3][1], worldToPlane[3][2], worldToPlane[3][3]).xxzx);
                uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
                precise float4 fxo_tmp_precise_s297 = (abs(asfloat(uint4(asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).y))) + float4(0.0f, -0.5f, -0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
                precise float4 fxo_tmp_precise_s299 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s298).y)) * float4(0.0f, -19.999996f, -19.999996f, 0.0f)));
                uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
                precise float4 fxo_tmp_precise_s301 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).z, asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).y)), float4(-2.0f, -2.0f, 0.0f, 0.0f), float4(3.0f, 3.0f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
                uint4 fxo_tmp_expr_s303 = asuint(fxo_tmp_ssa_s300);
                uint4 fxo_tmp_expr_s304 = uint4(fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.z, fxo_tmp_expr_s303.y);
                precise float4 fxo_tmp_precise_s305 = (asfloat(fxo_tmp_expr_s304) * asfloat(fxo_tmp_expr_s304));
                uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
                precise float4 fxo_tmp_precise_s307 = (asfloat(uint4(asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).z, asuint(fxo_tmp_ssa_s306).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).x)));
                uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
                uint4 fxo_tmp_expr_s309 = asuint(fxo_tmp_ssa_s308);
                precise float4 fxo_tmp_precise_s310 = (asfloat(uint4(fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z)) * asfloat(uint4(fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y)));
                uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
                uint fxo_tmp_expr_s312 = asuint(fxo_tmp_ssa_s288).w;
                uint fxo_tmp_expr_s313 = asuint(fxo_tmp_ssa_s311).y;
                precise float4 fxo_tmp_precise_s314 = (asfloat(uint4(fxo_tmp_expr_s312, fxo_tmp_expr_s312, fxo_tmp_expr_s312, fxo_tmp_expr_s312)) * asfloat(uint4(fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313)));
                uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
                uint fxo_expr_65 = asuint(fxo_tmp_ssa_s315).w;
                precise float4 fxo_tmp_precise_s317 = (asfloat(uint4(r2.x, r2.x, r2.x, r2.x)) * float4(16.0f, 0.0f, -16.0f, 0.0f));
                uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
                uint fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s318).x;
                uint fxo_expr_67 = asuint(fxo_tmp_ssa_s315).w;
                uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319);
                uint4 fxo_expr_69 = uint4(fxo_expr_67, fxo_expr_67, fxo_expr_67, fxo_expr_67);
                float4 fxo_expr_70 = abs(asfloat(fxo_expr_69));
                bool4 fxo_expr_71 = (asfloat(fxo_tmp_expr_s320) < fxo_expr_70);
                float4 fxo_expr_72 = asfloat((fxo_expr_71) ? 0xffffffffu : 0u);
                uint4 fxo_expr_73 = uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_expr_65);
                bool4 fxo_expr_74 = ((0.0f).xxxx >= asfloat(fxo_expr_73));
                float4 fxo_expr_75 = asfloat((fxo_expr_74) ? 0xffffffffu : 0u);
                uint4 fxo_ssa_1821_0 = ((uint4(asuint(fxo_expr_72).x, asuint(fxo_expr_72).x, asuint(fxo_expr_72).x, asuint(fxo_expr_72).x) & uint4(asuint(fxo_expr_75).y, asuint(fxo_expr_75).y, asuint(fxo_expr_75).y, asuint(fxo_expr_75).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_77 = asuint(fxo_tmp_ssa_s315).w;
                uint4 fxo_ssa_1828_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1821_0.x, fxo_ssa_1821_0.x, fxo_ssa_1821_0.x, fxo_ssa_1821_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77))));
                precise float4 fxo_precise_1837 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1828_0.w, fxo_ssa_1828_0.w, fxo_ssa_1828_0.w, fxo_ssa_1828_0.w)));
                uint4 fxo_ssa_1837_0 = asuint((fxo_precise_1837));
                uint fxo_expr_78 = asuint(fxo_ssa_1837_0).y;
                precise float4 fxo_precise_1844 = (asfloat(uint4(fxo_expr_78, fxo_expr_78, fxo_expr_78, fxo_expr_78)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1852 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1844);
                precise float4 fxo_precise_1862 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1852);
                precise float4 fxo_precise_1872 = (fxo_precise_1862 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1872).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s315).w;
                r2.x = fxo_ssa_1821_0.x;
                r2.y = asuint(fxo_ssa_1837_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1828_0.w;
                r3.xyzw = asuint(fxo_precise_1862).xyzw;
            }
        }
    }
    else {
        if (UseFlowmap == true) {
        }
        else {

            v0[0].xyzw = vertices[0].field0;
            v0[1].xyzw = vertices[1].field0;
            v0[2].xyzw = vertices[2].field0;
            v1[0].xyzw = vertices[0].field1;
            v1[1].xyzw = vertices[1].field1;
            v1[2].xyzw = vertices[2].field1;
            patch0.x = patchConstants.SV_TessFactor[0];
            patch1.x = patchConstants.SV_TessFactor[1];
            patch2.x = patchConstants.SV_TessFactor[2];
            patch3.x = patchConstants.SV_InsideTessFactor[0];

            precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v0[1].xyzx);
            uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
            precise float4 fxo_tmp_precise_s3 = mad(v0[0].xyzx, domainPoint.xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
            uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
            precise float4 fxo_tmp_precise_s5 = mad(v0[2].xyzx, domainPoint.zzzz, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
            uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
            precise float4 fxo_tmp_precise_s7 = (domainPoint.yyyy * v1[1]);
            precise float4 fxo_tmp_precise_s8 = mad(v1[0], domainPoint.xxxx, fxo_tmp_precise_s7);
            precise float4 fxo_tmp_precise_s9 = mad(v1[2], domainPoint.zzzz, fxo_tmp_precise_s8);
            precise float4 fxo_tmp_precise_s10 = mad(fxo_tmp_precise_s9.zzzz, (5.0f).xxxx, (1.0f).xxxx);
            uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
            uint fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11).w;
            precise float4 fxo_tmp_precise_s13 = (fxo_tmp_precise_s9.wwww / asfloat(uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12)));
            uint4 fxo_tmp_ssa_s14 = asuint((fxo_tmp_precise_s13));
            uint fxo_tmp_expr_s15 = asuint(fxo_tmp_ssa_s6).y;
            precise float4 fxo_tmp_precise_s16 = (asfloat(uint4(fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15, fxo_tmp_expr_s15)) * float4(g_positionToTexture[1][0], g_positionToTexture[1][1], g_positionToTexture[1][2], g_positionToTexture[1][3]).xzxx);
            uint4 fxo_tmp_ssa_s17 = asuint((fxo_tmp_precise_s16));
            uint fxo_tmp_expr_s18 = asuint(fxo_tmp_ssa_s6).x;
            precise float4 fxo_tmp_precise_s19 = mad(asfloat(uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18)), float4(g_positionToTexture[0][0], g_positionToTexture[0][1], g_positionToTexture[0][2], g_positionToTexture[0][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).y, asuint(fxo_tmp_ssa_s17).x, asuint(fxo_tmp_ssa_s17).x)));
            uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
            uint fxo_tmp_expr_s21 = asuint(fxo_tmp_ssa_s6).z;
            precise float4 fxo_tmp_precise_s22 = mad(asfloat(uint4(fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21, fxo_tmp_expr_s21)), float4(g_positionToTexture[2][0], g_positionToTexture[2][1], g_positionToTexture[2][2], g_positionToTexture[2][3]).xzxx, asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).x)));
            uint4 fxo_tmp_ssa_s23 = asuint((fxo_tmp_precise_s22));
            precise float4 fxo_tmp_precise_s24 = (asfloat(uint4(asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).y, asuint(fxo_tmp_ssa_s23).x, asuint(fxo_tmp_ssa_s23).x)) + float4(g_positionToTexture[3][0], g_positionToTexture[3][1], g_positionToTexture[3][2], g_positionToTexture[3][3]).xzxx);
            uint4 fxo_tmp_ssa_s25 = asuint((fxo_tmp_precise_s24));
            uint4 fxo_tmp_ssa_s26 = asuint((tex2Dlod(g_waterDepthSampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).y, asuint(fxo_tmp_ssa_s25).x, asuint(fxo_tmp_ssa_s25).x)).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
            precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y, fxo_tmp_ssa_s26.y)), (0.00390625f).xxxx, asfloat(uint4(fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x, fxo_tmp_ssa_s26.x)));
            uint4 fxo_tmp_ssa_s28 = asuint((fxo_tmp_precise_s27));
            uint fxo_tmp_expr_s29 = asuint(fxo_tmp_ssa_s28).x;
            precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z, fxo_tmp_ssa_s26.z)), (1.5258789e-05f).xxxx, asfloat(uint4(fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29, fxo_tmp_expr_s29)));
            uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
            precise float4 fxo_tmp_precise_s32 = (float4(1.0f, 1.0f, 1.0f, 1.0f) / float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).xxzx);
            uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
            uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
            precise float4 fxo_tmp_precise_s35 = (asfloat(uint4(fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.z)) * asfloat(uint4(fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y, fxo_tmp_expr_s34.y)));
            uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
            if (UseAmplitudes == true) {
                precise float4 fxo_expr_6 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_229 = ((-fxo_expr_6.xyxx) + fxo_expr_6.zwzz);
                uint4 fxo_ssa_229_0 = asuint((fxo_precise_229));
                precise float4 fxo_expr_7 = float4(g_spaceBounds.x, g_spaceBounds.y, g_spaceBounds.z, g_spaceBounds.w);
                precise float4 fxo_precise_239 = (fxo_expr_7.xxxy + fxo_expr_7.zzzw);
                uint4 fxo_ssa_239_0 = asuint((fxo_precise_239));
                precise float4 fxo_precise_248 = mad((-asfloat(uint4(asuint(fxo_ssa_239_0).z, asuint(fxo_ssa_239_0).z, asuint(fxo_ssa_239_0).z, asuint(fxo_ssa_239_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z)));
                uint4 fxo_ssa_248_0 = asuint((fxo_precise_248));
                precise float4 fxo_precise_261 = (asfloat(uint4(asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).y, asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).x)) * float4(0.5f, 0.5f, 0.0f, 0.0f));
                uint4 fxo_ssa_261_0 = asuint((fxo_precise_261));
                precise float4 fxo_precise_271 = mad(float4(g_flowMapParameters.x, g_flowMapParameters.y, g_flowMapParameters.z, g_flowMapParameters.w).xxxy, asfloat(uint4(asuint(fxo_ssa_248_0).z, asuint(fxo_ssa_248_0).z, asuint(fxo_ssa_248_0).z, asuint(fxo_ssa_248_0).w)), asfloat(uint4(asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).x, asuint(fxo_ssa_261_0).y)));
                uint4 fxo_ssa_271_0 = asuint((fxo_precise_271));
                precise float4 fxo_precise_281 = saturate((asfloat(uint4(asuint(fxo_ssa_271_0).z, asuint(fxo_ssa_271_0).w, asuint(fxo_ssa_271_0).z, asuint(fxo_ssa_271_0).z)) / asfloat(uint4(asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).y, asuint(fxo_ssa_229_0).x, asuint(fxo_ssa_229_0).x))));
                uint4 fxo_ssa_281_0 = asuint((fxo_precise_281));
                uint4 fxo_ssa_288_0 = asuint((tex2Dlod(g_flowMapAmplitudesSampler, float4(asfloat(uint4(asuint(fxo_ssa_281_0).x, asuint(fxo_ssa_281_0).y, asuint(fxo_ssa_281_0).x, asuint(fxo_ssa_281_0).x)).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
                precise float4 fxo_precise_301 = (asfloat(uint4(fxo_ssa_288_0.w, fxo_ssa_288_0.w, fxo_ssa_288_0.w, fxo_ssa_288_0.w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).wwww);
                uint4 fxo_ssa_301_0 = asuint((fxo_precise_301));
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s78 = (fxo_tmp_expr_s77.zzzz * fxo_tmp_expr_s77.xxxx);
                uint4 fxo_tmp_ssa_s79 = asuint((fxo_tmp_precise_s78));
                uint fxo_tmp_expr_s1053 = asuint(fxo_tmp_ssa_s79).x;
                precise float4 fxo_tmp_precise_s1054 = (asfloat(uint4(fxo_tmp_expr_s1053, fxo_tmp_expr_s1053, fxo_tmp_expr_s1053, fxo_tmp_expr_s1053)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s1055 = asuint((fxo_tmp_precise_s1054));
                uint4 fxo_tmp_ssa_s82 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w, asuint(fxo_tmp_ssa_s14).w)))));
                precise float4 fxo_tmp_precise_s1056 = (asfloat(uint4(fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w, fxo_tmp_ssa_s82.w)) / abs(asfloat(uint4(asuint(fxo_tmp_ssa_s1055).x, asuint(fxo_tmp_ssa_s1055).x, asuint(fxo_tmp_ssa_s1055).x, asuint(fxo_tmp_ssa_s1055).x))));
                uint4 fxo_tmp_ssa_s1057 = asuint((fxo_tmp_precise_s1056));
                uint4 fxo_tmp_ssa_s1058 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s1057).w, asuint(fxo_tmp_ssa_s1057).w, asuint(fxo_tmp_ssa_s1057).w, asuint(fxo_tmp_ssa_s1057).w)))));
                uint4 fxo_tmp_ssa_s1059 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s1058.w, fxo_tmp_ssa_s1058.w, fxo_tmp_ssa_s1058.w, fxo_tmp_ssa_s1058.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s971 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yyyx * float4(0.0f, 0.0f, -1.0f, 1.0f));
                uint4 fxo_tmp_ssa_s972 = asuint((fxo_tmp_precise_s971));
                uint4 fxo_tmp_ssa_s982 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).w, asuint(fxo_tmp_ssa_s972).z, asuint(fxo_tmp_ssa_s972).z)).xy).xxxx));
                precise float4 fxo_tmp_precise_s1060 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)) * asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s982.y, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x)));
                uint4 fxo_tmp_ssa_s1061 = asuint((fxo_tmp_precise_s1060));
                precise float4 fxo_tmp_precise_s1062 = mad(float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w).xyxx, float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s1061).x, asuint(fxo_tmp_ssa_s1061).y, asuint(fxo_tmp_ssa_s1061).x, asuint(fxo_tmp_ssa_s1061).x)));
                uint4 fxo_tmp_ssa_s1063 = asuint((fxo_tmp_precise_s1062));
                uint4 fxo_tmp_ssa_s1064 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s1063).x, asuint(fxo_tmp_ssa_s1063).y, asuint(fxo_tmp_ssa_s1063).x, asuint(fxo_tmp_ssa_s1063).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s1059.w, fxo_tmp_ssa_s1059.w, fxo_tmp_ssa_s1059.w, fxo_tmp_ssa_s1059.w)).x)).xwyz));
                precise float4 fxo_tmp_precise_s1065 = mad(asfloat(uint4(fxo_tmp_ssa_s1064.y, fxo_tmp_ssa_s1064.y, fxo_tmp_ssa_s1064.y, fxo_tmp_ssa_s1064.y)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1066 = asuint((fxo_tmp_precise_s1065));
                uint4 fxo_tmp_ssa_s1067 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s1063).x, asuint(fxo_tmp_ssa_s1063).y, asuint(fxo_tmp_ssa_s1063).x, asuint(fxo_tmp_ssa_s1063).x)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s1059.w, fxo_tmp_ssa_s1059.w, fxo_tmp_ssa_s1059.w, fxo_tmp_ssa_s1059.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s1068 = mad(asfloat(uint4(fxo_tmp_ssa_s1067.w, fxo_tmp_ssa_s1067.w, fxo_tmp_ssa_s1067.w, fxo_tmp_ssa_s1067.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1069 = asuint((fxo_tmp_precise_s1068));
                precise float4 fxo_tmp_precise_s1070 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s1066).y, asuint(fxo_tmp_ssa_s1066).y, asuint(fxo_tmp_ssa_s1066).y, asuint(fxo_tmp_ssa_s1066).y))) + asfloat(uint4(asuint(fxo_tmp_ssa_s1069).w, asuint(fxo_tmp_ssa_s1069).w, asuint(fxo_tmp_ssa_s1069).w, asuint(fxo_tmp_ssa_s1069).w)));
                uint4 fxo_tmp_ssa_s1071 = asuint((fxo_tmp_precise_s1070));
                precise float4 fxo_tmp_precise_s1072 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s1071).w, asuint(fxo_tmp_ssa_s1071).w, asuint(fxo_tmp_ssa_s1071).w, asuint(fxo_tmp_ssa_s1071).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s1066).y, asuint(fxo_tmp_ssa_s1066).y, asuint(fxo_tmp_ssa_s1066).y, asuint(fxo_tmp_ssa_s1066).y)));
                uint4 fxo_tmp_ssa_s1073 = asuint((fxo_tmp_precise_s1072));
                precise float4 fxo_precise_456 = (asfloat(uint4(asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w, asuint(fxo_ssa_301_0).w)) * float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w).yyyy);
                uint4 fxo_ssa_456_0 = asuint((fxo_precise_456));
                precise float4 fxo_precise_464 = (asfloat(uint4(asuint(fxo_ssa_456_0).y, asuint(fxo_ssa_456_0).y, asuint(fxo_ssa_456_0).y, asuint(fxo_ssa_456_0).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_ssa_464_0 = asuint((fxo_precise_464));
                precise float4 fxo_tmp_precise_s832 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s833 = asuint((fxo_tmp_precise_s832));
                precise float4 fxo_tmp_precise_s834 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s833).x, asuint(fxo_tmp_ssa_s833).y, asuint(fxo_tmp_ssa_s833).z, asuint(fxo_tmp_ssa_s833).x)));
                uint4 fxo_tmp_ssa_s835 = asuint((fxo_tmp_precise_s834));
                precise float4 fxo_tmp_precise_s836 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s835).x, asuint(fxo_tmp_ssa_s835).y, asuint(fxo_tmp_ssa_s835).z, asuint(fxo_tmp_ssa_s835).x)));
                uint4 fxo_tmp_ssa_s837 = asuint((fxo_tmp_precise_s836));
                precise float4 fxo_tmp_precise_s838 = (asfloat(uint4(asuint(fxo_tmp_ssa_s837).x, asuint(fxo_tmp_ssa_s837).y, asuint(fxo_tmp_ssa_s837).z, asuint(fxo_tmp_ssa_s837).x)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s839 = asuint((fxo_tmp_precise_s838));
                uint4 fxo_tmp_expr_s840 = asuint(fxo_tmp_ssa_s839);
                precise float4 fxo_tmp_precise_s841 = (asfloat(uint4(fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.y)) / asfloat(uint4(fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z)));
                uint4 fxo_tmp_ssa_s842 = asuint((fxo_tmp_precise_s841));
                uint4 fxo_expr_11 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_12 = fxo_expr_11.z;
                uint4 fxo_expr_13 = uint4(fxo_expr_12, fxo_expr_11.w, fxo_expr_12, fxo_expr_12);
                float4 fxo_expr_14 = asfloat(fxo_expr_13);
                bool4 fxo_expr_15 = (fxo_expr_14 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_16 = asfloat((fxo_expr_15) ? 0xffffffffu : 0u);
                uint4 fxo_expr_17 = asuint(fxo_expr_16);
                uint4 fxo_expr_18 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_19 = fxo_expr_18.z;
                uint4 fxo_expr_20 = uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_18.w);
                float4 fxo_expr_21 = asfloat(fxo_expr_20);
                bool4 fxo_expr_22 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_21);
                float4 fxo_expr_23 = asfloat((fxo_expr_22) ? 0xffffffffu : 0u);
                uint4 fxo_expr_24 = asuint(fxo_expr_23);
                uint4 fxo_expr_25 = uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w);
                uint4 fxo_expr_26 = uint4(fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z);
                uint4 fxo_expr_27 = (fxo_expr_25 & fxo_expr_26);
                uint4 fxo_expr_28 = uint4(fxo_expr_17.y, fxo_expr_17.y, fxo_expr_17.y, fxo_expr_17.y);
                uint4 fxo_expr_29 = uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x);
                uint4 fxo_expr_30 = (fxo_expr_28 & fxo_expr_29);
                uint4 fxo_expr_31 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_32 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
                uint4 fxo_expr_33 = (fxo_expr_31 & fxo_expr_32);
                uint4 fxo_ssa_555_0 = ((uint4)(~asuint(uint4(fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z))));
                precise float4 fxo_tmp_precise_s865 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s866 = asuint((fxo_tmp_precise_s865));
                precise float4 fxo_tmp_precise_s867 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).y, asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).x)));
                uint4 fxo_tmp_ssa_s868 = asuint((fxo_tmp_precise_s867));
                precise float4 fxo_tmp_precise_s869 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).y, asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).x)));
                uint4 fxo_tmp_ssa_s870 = asuint((fxo_tmp_precise_s869));
                precise float4 fxo_tmp_precise_s871 = (asfloat(uint4(asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).y, asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).x)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s872 = asuint((fxo_tmp_precise_s871));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s873 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s874 = asuint((fxo_tmp_precise_s873));
                uint4 fxo_expr_35 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_36 = fxo_expr_35.x;
                uint4 fxo_expr_37 = uint4(fxo_expr_36, fxo_expr_36, fxo_expr_36, fxo_expr_35.y);
                float4 fxo_expr_38 = asfloat(fxo_expr_37);
                bool4 fxo_expr_39 = (fxo_expr_38 >= float4(0.0f, 0.0f, -1.0f, -1.0f));
                float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
                uint4 fxo_expr_41 = asuint(fxo_expr_40);
                uint4 fxo_expr_42 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_43 = fxo_expr_42.x;
                uint4 fxo_expr_44 = uint4(fxo_expr_43, fxo_expr_42.y, fxo_expr_43, fxo_expr_43);
                float4 fxo_expr_45 = asfloat(fxo_expr_44);
                bool4 fxo_expr_46 = (float4(1.0f, 1.0f, 0.0f, 0.0f) >= fxo_expr_45);
                float4 fxo_expr_47 = asfloat((fxo_expr_46) ? 0xffffffffu : 0u);
                uint4 fxo_expr_48 = asuint(fxo_expr_47);
                uint4 fxo_expr_49 = uint4(fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w);
                uint4 fxo_expr_50 = uint4(fxo_expr_41.z, fxo_expr_41.z, fxo_expr_41.z, fxo_expr_41.z);
                uint4 fxo_expr_51 = (fxo_expr_49 & fxo_expr_50);
                uint4 fxo_expr_52 = uint4(fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y);
                uint4 fxo_expr_53 = uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x);
                uint4 fxo_expr_54 = (fxo_expr_52 & fxo_expr_53);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_55 = uint4(fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w);
                uint4 fxo_expr_56 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_57 = (fxo_expr_55 & fxo_expr_56);
                uint4 fxo_ssa_721_0 = asuint((asuint(asfloat(uint4(fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_555_0.z, asuint(fxo_tmp_ssa_s872).x))));
                uint4 fxo_expr_58 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_59 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
                uint4 fxo_expr_60 = (fxo_expr_58 & fxo_expr_59);
                uint4 fxo_expr_61 = uint4(fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w);
                uint4 fxo_expr_62 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_63 = (fxo_expr_61 & fxo_expr_62);
                uint4 fxo_expr_64 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_65 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
                uint4 fxo_expr_66 = (fxo_expr_64 & fxo_expr_65);
                uint4 fxo_ssa_737_0 = asuint((asuint(asfloat(uint4(fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_555_0.z, asuint(fxo_tmp_ssa_s872).x)) : asfloat(uint4(fxo_ssa_721_0.x, fxo_ssa_721_0.y, fxo_ssa_721_0.z, fxo_ssa_721_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_tmp_ssa_s1073).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = asuint(fxo_ssa_464_0).y;
                r2.z = (uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z) & uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x)).z;
                r2.w = (asuint(uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z)) | asuint(uint4(fxo_expr_63.w, fxo_expr_63.w, fxo_expr_63.w, fxo_expr_63.w))).w;
                r3.xyz = fxo_ssa_737_0.xyz;
                r3.w = (uint4(fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y) & uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x)).w;
                r4.xyz = fxo_ssa_721_0.xyz;
                r4.w = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).y)) >= float4(0.0f, 0.0f, -1.0f, -1.0f))) ? 0xffffffffu : 0u)).w;
            }
            else {
            }
            if (UseAmplitudes == false) {
                precise float4 fxo_tmp_expr_s77 = float4(g_scaleParameters.x, g_scaleParameters.y, g_scaleParameters.z, g_scaleParameters.w);
                precise float4 fxo_tmp_precise_s664 = (fxo_tmp_expr_s77.zyzz * fxo_tmp_expr_s77.xwxx);
                uint4 fxo_tmp_ssa_s665 = asuint((fxo_tmp_precise_s664));
                uint fxo_tmp_expr_s666 = asuint(fxo_tmp_ssa_s665).x;
                precise float4 fxo_tmp_precise_s667 = (asfloat(uint4(fxo_tmp_expr_s666, fxo_tmp_expr_s666, fxo_tmp_expr_s666, fxo_tmp_expr_s666)) * (0.00390625f).xxxx);
                uint4 fxo_tmp_ssa_s668 = asuint((fxo_tmp_precise_s667));
                uint fxo_tmp_expr_s669 = asuint(fxo_tmp_ssa_s14).w;
                uint4 fxo_tmp_ssa_s670 = asuint((sqrt(asfloat(uint4(fxo_tmp_expr_s669, fxo_tmp_expr_s669, fxo_tmp_expr_s669, fxo_tmp_expr_s669)))));
                uint fxo_tmp_expr_s671 = asuint(fxo_tmp_ssa_s668).w;
                precise float4 fxo_tmp_precise_s672 = (asfloat(uint4(fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w, fxo_tmp_ssa_s670.w)) / abs(asfloat(uint4(fxo_tmp_expr_s671, fxo_tmp_expr_s671, fxo_tmp_expr_s671, fxo_tmp_expr_s671))));
                uint4 fxo_tmp_ssa_s673 = asuint((fxo_tmp_precise_s672));
                uint4 fxo_tmp_ssa_s674 = asuint((log2(asfloat(uint4(asuint(fxo_tmp_ssa_s673).w, asuint(fxo_tmp_ssa_s673).w, asuint(fxo_tmp_ssa_s673).w, asuint(fxo_tmp_ssa_s673).w)))));
                uint4 fxo_tmp_ssa_s675 = asuint((max(asfloat(uint4(fxo_tmp_ssa_s674.w, fxo_tmp_ssa_s674.w, fxo_tmp_ssa_s674.w, fxo_tmp_ssa_s674.w)), (0.0f).xxxx)));
                uint4 fxo_tmp_ssa_s88 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).xyxx.xy).xxxx));
                precise float4 fxo_tmp_precise_s1112 = (float4(g_textureRotation.x, g_textureRotation.y, g_textureRotation.z, g_textureRotation.w).yyxy * float4(-1.0f, 0.0f, 1.0f, 0.0f));
                uint4 fxo_tmp_ssa_s1113 = asuint((fxo_tmp_precise_s1112));
                uint4 fxo_tmp_ssa_s1114 = asuint((dot(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)).xy, asfloat(uint4(asuint(fxo_tmp_ssa_s1113).x, asuint(fxo_tmp_ssa_s1113).z, asuint(fxo_tmp_ssa_s1113).x, asuint(fxo_tmp_ssa_s1113).x)).xy).xxxx));
                precise float4 fxo_tmp_precise_s1115 = (asfloat(uint4(asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y, asuint(fxo_tmp_ssa_s36).y)) * asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s1114.y)));
                uint4 fxo_tmp_ssa_s1116 = asuint((fxo_tmp_precise_s1115));
                precise float4 fxo_tmp_precise_s1117 = mad(float4(g_scrollParameters.x, g_scrollParameters.y, g_scrollParameters.z, g_scrollParameters.w).xxxy, float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s1116).y, asuint(fxo_tmp_ssa_s1116).y, asuint(fxo_tmp_ssa_s1116).y, asuint(fxo_tmp_ssa_s1116).w)));
                uint4 fxo_tmp_ssa_s1118 = asuint((fxo_tmp_precise_s1117));
                uint4 fxo_tmp_ssa_s1119 = asuint((tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s1118).y, asuint(fxo_tmp_ssa_s1118).w, asuint(fxo_tmp_ssa_s1118).y, asuint(fxo_tmp_ssa_s1118).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w)).x)).wxyz));
                precise float4 fxo_tmp_precise_s1120 = mad(asfloat(uint4(fxo_tmp_ssa_s1119.x, fxo_tmp_ssa_s1119.x, fxo_tmp_ssa_s1119.x, fxo_tmp_ssa_s1119.x)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1121 = asuint((fxo_tmp_precise_s1120));
                uint4 fxo_tmp_ssa_s1122 = asuint((tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(asfloat(uint4(asuint(fxo_tmp_ssa_s1118).y, asuint(fxo_tmp_ssa_s1118).w, asuint(fxo_tmp_ssa_s1118).y, asuint(fxo_tmp_ssa_s1118).y)).xy, 0.0f, asfloat(uint4(fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w, fxo_tmp_ssa_s675.w)).x)).xyzw));
                precise float4 fxo_tmp_precise_s1123 = mad(asfloat(uint4(fxo_tmp_ssa_s1122.w, fxo_tmp_ssa_s1122.w, fxo_tmp_ssa_s1122.w, fxo_tmp_ssa_s1122.w)), (2.0f).xxxx, (-1.0f).xxxx);
                uint4 fxo_tmp_ssa_s1124 = asuint((fxo_tmp_precise_s1123));
                precise float4 fxo_tmp_precise_s1125 = ((-asfloat(uint4(asuint(fxo_tmp_ssa_s1121).x, asuint(fxo_tmp_ssa_s1121).x, asuint(fxo_tmp_ssa_s1121).x, asuint(fxo_tmp_ssa_s1121).x))) + asfloat(uint4(asuint(fxo_tmp_ssa_s1124).w, asuint(fxo_tmp_ssa_s1124).w, asuint(fxo_tmp_ssa_s1124).w, asuint(fxo_tmp_ssa_s1124).w)));
                uint4 fxo_tmp_ssa_s1126 = asuint((fxo_tmp_precise_s1125));
                precise float4 fxo_tmp_precise_s1127 = mad(float4(animationInterpolator, animationInterpolator2, 0.0f, 0.0f).xxxx, asfloat(uint4(asuint(fxo_tmp_ssa_s1126).w, asuint(fxo_tmp_ssa_s1126).w, asuint(fxo_tmp_ssa_s1126).w, asuint(fxo_tmp_ssa_s1126).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s1121).x, asuint(fxo_tmp_ssa_s1121).x, asuint(fxo_tmp_ssa_s1121).x, asuint(fxo_tmp_ssa_s1121).x)));
                uint4 fxo_tmp_ssa_s1128 = asuint((fxo_tmp_precise_s1127));
                precise float4 fxo_tmp_precise_s686 = (asfloat(uint4(asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y, asuint(fxo_tmp_ssa_s665).y)) / asfloat(uint4(asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).z)));
                uint4 fxo_tmp_ssa_s687 = asuint((fxo_tmp_precise_s686));
                precise float4 fxo_tmp_precise_s832 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].cullMatrix[1][0], g_afCascade3[0].cullMatrix[1][1], g_afCascade3[0].cullMatrix[1][2], g_afCascade3[0].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s833 = asuint((fxo_tmp_precise_s832));
                precise float4 fxo_tmp_precise_s834 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].cullMatrix[0][0], g_afCascade3[0].cullMatrix[0][1], g_afCascade3[0].cullMatrix[0][2], g_afCascade3[0].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s833).x, asuint(fxo_tmp_ssa_s833).y, asuint(fxo_tmp_ssa_s833).z, asuint(fxo_tmp_ssa_s833).x)));
                uint4 fxo_tmp_ssa_s835 = asuint((fxo_tmp_precise_s834));
                precise float4 fxo_tmp_precise_s836 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].cullMatrix[2][0], g_afCascade3[0].cullMatrix[2][1], g_afCascade3[0].cullMatrix[2][2], g_afCascade3[0].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s835).x, asuint(fxo_tmp_ssa_s835).y, asuint(fxo_tmp_ssa_s835).z, asuint(fxo_tmp_ssa_s835).x)));
                uint4 fxo_tmp_ssa_s837 = asuint((fxo_tmp_precise_s836));
                precise float4 fxo_tmp_precise_s838 = (asfloat(uint4(asuint(fxo_tmp_ssa_s837).x, asuint(fxo_tmp_ssa_s837).y, asuint(fxo_tmp_ssa_s837).z, asuint(fxo_tmp_ssa_s837).x)) + float4(g_afCascade3[0].cullMatrix[3][0], g_afCascade3[0].cullMatrix[3][1], g_afCascade3[0].cullMatrix[3][2], g_afCascade3[0].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s839 = asuint((fxo_tmp_precise_s838));
                uint4 fxo_tmp_expr_s840 = asuint(fxo_tmp_ssa_s839);
                precise float4 fxo_tmp_precise_s841 = (asfloat(uint4(fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.x, fxo_tmp_expr_s840.y)) / asfloat(uint4(fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z, fxo_tmp_expr_s840.z)));
                uint4 fxo_tmp_ssa_s842 = asuint((fxo_tmp_precise_s841));
                uint4 fxo_expr_11 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_12 = fxo_expr_11.z;
                uint4 fxo_expr_13 = uint4(fxo_expr_12, fxo_expr_11.w, fxo_expr_12, fxo_expr_12);
                float4 fxo_expr_14 = asfloat(fxo_expr_13);
                bool4 fxo_expr_15 = (fxo_expr_14 >= float4(-1.0f, -1.0f, 0.0f, 0.0f));
                float4 fxo_expr_16 = asfloat((fxo_expr_15) ? 0xffffffffu : 0u);
                uint4 fxo_expr_17 = asuint(fxo_expr_16);
                uint4 fxo_expr_18 = asuint(fxo_tmp_ssa_s842);
                uint fxo_expr_19 = fxo_expr_18.z;
                uint4 fxo_expr_20 = uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_18.w);
                float4 fxo_expr_21 = asfloat(fxo_expr_20);
                bool4 fxo_expr_22 = (float4(0.0f, 0.0f, 1.0f, 1.0f) >= fxo_expr_21);
                float4 fxo_expr_23 = asfloat((fxo_expr_22) ? 0xffffffffu : 0u);
                uint4 fxo_expr_24 = asuint(fxo_expr_23);
                uint4 fxo_expr_25 = uint4(fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w, fxo_expr_24.w);
                uint4 fxo_expr_26 = uint4(fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z, fxo_expr_24.z);
                uint4 fxo_expr_27 = (fxo_expr_25 & fxo_expr_26);
                uint4 fxo_expr_28 = uint4(fxo_expr_17.y, fxo_expr_17.y, fxo_expr_17.y, fxo_expr_17.y);
                uint4 fxo_expr_29 = uint4(fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x, fxo_expr_17.x);
                uint4 fxo_expr_30 = (fxo_expr_28 & fxo_expr_29);
                uint4 fxo_expr_31 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_32 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
                uint4 fxo_expr_33 = (fxo_expr_31 & fxo_expr_32);
                uint4 fxo_ssa_460_0 = ((uint4)(~asuint(uint4(fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z, fxo_expr_33.z))));
                precise float4 fxo_tmp_precise_s865 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[0].textureMatrix[1][0], g_afCascade3[0].textureMatrix[1][1], g_afCascade3[0].textureMatrix[1][2], g_afCascade3[0].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s866 = asuint((fxo_tmp_precise_s865));
                precise float4 fxo_tmp_precise_s867 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[0].textureMatrix[0][0], g_afCascade3[0].textureMatrix[0][1], g_afCascade3[0].textureMatrix[0][2], g_afCascade3[0].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).y, asuint(fxo_tmp_ssa_s866).x, asuint(fxo_tmp_ssa_s866).x)));
                uint4 fxo_tmp_ssa_s868 = asuint((fxo_tmp_precise_s867));
                precise float4 fxo_tmp_precise_s869 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[0].textureMatrix[2][0], g_afCascade3[0].textureMatrix[2][1], g_afCascade3[0].textureMatrix[2][2], g_afCascade3[0].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).y, asuint(fxo_tmp_ssa_s868).x, asuint(fxo_tmp_ssa_s868).x)));
                uint4 fxo_tmp_ssa_s870 = asuint((fxo_tmp_precise_s869));
                precise float4 fxo_tmp_precise_s871 = (asfloat(uint4(asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).y, asuint(fxo_tmp_ssa_s870).x, asuint(fxo_tmp_ssa_s870).x)) + float4(g_afCascade3[0].textureMatrix[3][0], g_afCascade3[0].textureMatrix[3][1], g_afCascade3[0].textureMatrix[3][2], g_afCascade3[0].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s872 = asuint((fxo_tmp_precise_s871));
                precise float4 fxo_tmp_precise_s249 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].cullMatrix[1][0], g_afCascade3[1].cullMatrix[1][1], g_afCascade3[1].cullMatrix[1][2], g_afCascade3[1].cullMatrix[1][3]).xywx);
                uint4 fxo_tmp_ssa_s250 = asuint((fxo_tmp_precise_s249));
                precise float4 fxo_tmp_precise_s251 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].cullMatrix[0][0], g_afCascade3[1].cullMatrix[0][1], g_afCascade3[1].cullMatrix[0][2], g_afCascade3[1].cullMatrix[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s250).x, asuint(fxo_tmp_ssa_s250).y, asuint(fxo_tmp_ssa_s250).z, asuint(fxo_tmp_ssa_s250).x)));
                uint4 fxo_tmp_ssa_s252 = asuint((fxo_tmp_precise_s251));
                precise float4 fxo_tmp_precise_s253 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].cullMatrix[2][0], g_afCascade3[1].cullMatrix[2][1], g_afCascade3[1].cullMatrix[2][2], g_afCascade3[1].cullMatrix[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s252).x, asuint(fxo_tmp_ssa_s252).y, asuint(fxo_tmp_ssa_s252).z, asuint(fxo_tmp_ssa_s252).x)));
                uint4 fxo_tmp_ssa_s254 = asuint((fxo_tmp_precise_s253));
                precise float4 fxo_tmp_precise_s255 = (asfloat(uint4(asuint(fxo_tmp_ssa_s254).x, asuint(fxo_tmp_ssa_s254).y, asuint(fxo_tmp_ssa_s254).z, asuint(fxo_tmp_ssa_s254).x)) + float4(g_afCascade3[1].cullMatrix[3][0], g_afCascade3[1].cullMatrix[3][1], g_afCascade3[1].cullMatrix[3][2], g_afCascade3[1].cullMatrix[3][3]).xywx);
                uint4 fxo_tmp_ssa_s256 = asuint((fxo_tmp_precise_s255));
                uint4 fxo_tmp_expr_s257 = asuint(fxo_tmp_ssa_s256);
                precise float4 fxo_tmp_precise_s873 = (asfloat(uint4(fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.y, fxo_tmp_expr_s257.x, fxo_tmp_expr_s257.x)) / asfloat(uint4(fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z, fxo_tmp_expr_s257.z)));
                uint4 fxo_tmp_ssa_s874 = asuint((fxo_tmp_precise_s873));
                uint4 fxo_expr_35 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_36 = fxo_expr_35.x;
                uint4 fxo_expr_37 = uint4(fxo_expr_36, fxo_expr_36, fxo_expr_36, fxo_expr_35.y);
                float4 fxo_expr_38 = asfloat(fxo_expr_37);
                bool4 fxo_expr_39 = (fxo_expr_38 >= float4(0.0f, 0.0f, -1.0f, -1.0f));
                float4 fxo_expr_40 = asfloat((fxo_expr_39) ? 0xffffffffu : 0u);
                uint4 fxo_expr_41 = asuint(fxo_expr_40);
                uint4 fxo_expr_42 = asuint(fxo_tmp_ssa_s874);
                uint fxo_expr_43 = fxo_expr_42.x;
                uint4 fxo_expr_44 = uint4(fxo_expr_43, fxo_expr_42.y, fxo_expr_43, fxo_expr_43);
                float4 fxo_expr_45 = asfloat(fxo_expr_44);
                bool4 fxo_expr_46 = (float4(1.0f, 1.0f, 0.0f, 0.0f) >= fxo_expr_45);
                float4 fxo_expr_47 = asfloat((fxo_expr_46) ? 0xffffffffu : 0u);
                uint4 fxo_expr_48 = asuint(fxo_expr_47);
                uint4 fxo_expr_49 = uint4(fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w);
                uint4 fxo_expr_50 = uint4(fxo_expr_41.z, fxo_expr_41.z, fxo_expr_41.z, fxo_expr_41.z);
                uint4 fxo_expr_51 = (fxo_expr_49 & fxo_expr_50);
                uint4 fxo_expr_52 = uint4(fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y);
                uint4 fxo_expr_53 = uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x);
                uint4 fxo_expr_54 = (fxo_expr_52 & fxo_expr_53);
                precise float4 fxo_tmp_precise_s272 = (asfloat(uint4(asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).y)) * float4(g_afCascade3[1].textureMatrix[1][0], g_afCascade3[1].textureMatrix[1][1], g_afCascade3[1].textureMatrix[1][2], g_afCascade3[1].textureMatrix[1][3]).xyxx);
                uint4 fxo_tmp_ssa_s273 = asuint((fxo_tmp_precise_s272));
                precise float4 fxo_tmp_precise_s274 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).x)), float4(g_afCascade3[1].textureMatrix[0][0], g_afCascade3[1].textureMatrix[0][1], g_afCascade3[1].textureMatrix[0][2], g_afCascade3[1].textureMatrix[0][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).y, asuint(fxo_tmp_ssa_s273).x, asuint(fxo_tmp_ssa_s273).x)));
                uint4 fxo_tmp_ssa_s275 = asuint((fxo_tmp_precise_s274));
                precise float4 fxo_tmp_precise_s276 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).z)), float4(g_afCascade3[1].textureMatrix[2][0], g_afCascade3[1].textureMatrix[2][1], g_afCascade3[1].textureMatrix[2][2], g_afCascade3[1].textureMatrix[2][3]).xyxx, asfloat(uint4(asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).y, asuint(fxo_tmp_ssa_s275).x, asuint(fxo_tmp_ssa_s275).x)));
                uint4 fxo_tmp_ssa_s277 = asuint((fxo_tmp_precise_s276));
                precise float4 fxo_tmp_precise_s278 = (asfloat(uint4(asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).y, asuint(fxo_tmp_ssa_s277).x, asuint(fxo_tmp_ssa_s277).x)) + float4(g_afCascade3[1].textureMatrix[3][0], g_afCascade3[1].textureMatrix[3][1], g_afCascade3[1].textureMatrix[3][2], g_afCascade3[1].textureMatrix[3][3]).xyxx);
                uint4 fxo_tmp_ssa_s279 = asuint((fxo_tmp_precise_s278));
                uint4 fxo_tmp_ssa_s280 = asuint(((asfloat(1u)).xxxx));
                uint4 fxo_expr_55 = uint4(fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w);
                uint4 fxo_expr_56 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_57 = (fxo_expr_55 & fxo_expr_56);
                uint4 fxo_ssa_626_0 = asuint((asuint(asfloat(uint4(fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w, fxo_expr_57.w))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s279).x, asuint(fxo_tmp_ssa_s279).y, fxo_tmp_ssa_s280.z, asuint(fxo_tmp_ssa_s279).x)) : asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_460_0.z, asuint(fxo_tmp_ssa_s872).x))));
                uint4 fxo_expr_58 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_59 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
                uint4 fxo_expr_60 = (fxo_expr_58 & fxo_expr_59);
                uint4 fxo_expr_61 = uint4(fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w, fxo_expr_51.w);
                uint4 fxo_expr_62 = uint4(fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w, fxo_expr_54.w);
                uint4 fxo_expr_63 = (fxo_expr_61 & fxo_expr_62);
                uint4 fxo_expr_64 = uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z);
                uint4 fxo_expr_65 = uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x);
                uint4 fxo_expr_66 = (fxo_expr_64 & fxo_expr_65);
                uint4 fxo_ssa_642_0 = asuint((asuint(asfloat(uint4(fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z, fxo_expr_66.z))) != 0u ? asfloat(uint4(asuint(fxo_tmp_ssa_s872).x, asuint(fxo_tmp_ssa_s872).y, fxo_ssa_460_0.z, asuint(fxo_tmp_ssa_s872).x)) : asfloat(uint4(fxo_ssa_626_0.x, fxo_ssa_626_0.y, fxo_ssa_626_0.z, fxo_ssa_626_0.x))));
                r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
                r0.w = asuint(fxo_tmp_ssa_s1128).w;
                r1.xyzw = asuint(fxo_tmp_precise_s9).xyzw;
                r2.x = asuint(fxo_tmp_ssa_s31).x;
                r2.y = asuint(fxo_tmp_ssa_s687).y;
                r2.z = (uint4(fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z, fxo_expr_27.z) & uint4(fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x, fxo_expr_30.x)).z;
                r2.w = (asuint(uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z)) | asuint(uint4(fxo_expr_63.w, fxo_expr_63.w, fxo_expr_63.w, fxo_expr_63.w))).w;
                r3.xyz = fxo_ssa_642_0.xyz;
                r3.w = (uint4(fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y, fxo_expr_48.y) & uint4(fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x, fxo_expr_48.x)).w;
                r4.xyz = fxo_ssa_626_0.xyz;
                r4.w = asuint(asfloat(((asfloat(uint4(asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).x, asuint(fxo_tmp_ssa_s874).y)) >= float4(0.0f, 0.0f, -1.0f, -1.0f))) ? 0xffffffffu : 0u)).w;
            }
        }
        if (asuint((r2.wwww).x) == 0u) {
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s920 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s921 = asuint((fxo_tmp_precise_s920));
                    r4.xyz = fxo_tmp_ssa_s921.xyz;
                    precise float4 fxo_tmp_precise_s922 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s923 = asuint((fxo_tmp_precise_s922));
                    r4.xyz = fxo_tmp_ssa_s923.xyz;
                    precise float4 fxo_tmp_precise_s924 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s925 = asuint((fxo_tmp_precise_s924));
                    r4.xyz = fxo_tmp_ssa_s925.xyz;
                    precise float4 fxo_precise_997 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_997_0 = asuint((fxo_precise_997));
                    r4.xyz = fxo_ssa_997_0.xyz;
                    precise float4 fxo_tmp_precise_s928 = (asfloat(r4.xxxy) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s929 = asuint((fxo_tmp_precise_s928));
                    r2.zw = fxo_tmp_ssa_s929.zw;
                    precise float4 fxo_tmp_precise_s930 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s931 = asuint((fxo_tmp_precise_s930));
                    r4.xyz = fxo_tmp_ssa_s931.xyz;
                    precise float4 fxo_tmp_precise_s932 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s933 = asuint((fxo_tmp_precise_s932));
                    r4.xyz = fxo_tmp_ssa_s933.xyz;
                    precise float4 fxo_tmp_precise_s934 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s935 = asuint((fxo_tmp_precise_s934));
                    r4.xyz = fxo_tmp_ssa_s935.xyz;
                    precise float4 fxo_precise_1043 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_1043_0 = asuint((fxo_precise_1043));
                    r4.xyz = fxo_ssa_1043_0.xyz;
                    precise float4 fxo_tmp_precise_s936 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s937 = asuint((fxo_tmp_precise_s936));
                    r4.xy = fxo_tmp_ssa_s937.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s1015 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s1016 = asuint((fxo_tmp_precise_s1015));
                    r4.xyz = fxo_tmp_ssa_s1016.xyz;
                    precise float4 fxo_tmp_precise_s1017 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1018 = asuint((fxo_tmp_precise_s1017));
                    r4.xyz = fxo_tmp_ssa_s1018.xyz;
                    precise float4 fxo_tmp_precise_s1019 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1020 = asuint((fxo_tmp_precise_s1019));
                    r4.xyz = fxo_tmp_ssa_s1020.xyz;
                    precise float4 fxo_precise_961 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_961_0 = asuint((fxo_precise_961));
                    r4.xyz = fxo_ssa_961_0.xyz;
                    precise float4 fxo_tmp_precise_s1023 = (asfloat(r4.xxxy) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s1024 = asuint((fxo_tmp_precise_s1023));
                    r2.zw = fxo_tmp_ssa_s1024.zw;
                    precise float4 fxo_tmp_precise_s1025 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s1026 = asuint((fxo_tmp_precise_s1025));
                    r4.xyz = fxo_tmp_ssa_s1026.xyz;
                    precise float4 fxo_tmp_precise_s1027 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1028 = asuint((fxo_tmp_precise_s1027));
                    r4.xyz = fxo_tmp_ssa_s1028.xyz;
                    precise float4 fxo_tmp_precise_s1029 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1030 = asuint((fxo_tmp_precise_s1029));
                    r4.xyz = fxo_tmp_ssa_s1030.xyz;
                    precise float4 fxo_precise_1007 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_1007_0 = asuint((fxo_precise_1007));
                    r4.xyz = fxo_ssa_1007_0.xyz;
                    precise float4 fxo_tmp_precise_s1031 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s1032 = asuint((fxo_tmp_precise_s1031));
                    r4.xy = fxo_tmp_ssa_s1032.xy;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s1074 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s1075 = asuint((fxo_tmp_precise_s1074));
                    r4.xyz = fxo_tmp_ssa_s1075.xyz;
                    precise float4 fxo_tmp_precise_s1076 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1077 = asuint((fxo_tmp_precise_s1076));
                    r4.xyz = fxo_tmp_ssa_s1077.xyz;
                    precise float4 fxo_tmp_precise_s1078 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1079 = asuint((fxo_tmp_precise_s1078));
                    r4.xyz = fxo_tmp_ssa_s1079.xyz;
                    precise float4 fxo_precise_777 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_777_0 = asuint((fxo_precise_777));
                    r4.xyz = fxo_ssa_777_0.xyz;
                    precise float4 fxo_tmp_precise_s1082 = (asfloat(r4.xxxy) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s1083 = asuint((fxo_tmp_precise_s1082));
                    r2.zw = fxo_tmp_ssa_s1083.zw;
                    precise float4 fxo_tmp_precise_s1084 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s1085 = asuint((fxo_tmp_precise_s1084));
                    r4.xyz = fxo_tmp_ssa_s1085.xyz;
                    precise float4 fxo_tmp_precise_s1086 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1087 = asuint((fxo_tmp_precise_s1086));
                    r4.xyz = fxo_tmp_ssa_s1087.xyz;
                    precise float4 fxo_tmp_precise_s1088 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1089 = asuint((fxo_tmp_precise_s1088));
                    r4.xyz = fxo_tmp_ssa_s1089.xyz;
                    precise float4 fxo_precise_823 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_823_0 = asuint((fxo_precise_823));
                    r4.xyz = fxo_ssa_823_0.xyz;
                    precise float4 fxo_tmp_precise_s1090 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s1091 = asuint((fxo_tmp_precise_s1090));
                    r4.xy = fxo_tmp_ssa_s1091.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s1129 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s1130 = asuint((fxo_tmp_precise_s1129));
                    r4.xyz = fxo_tmp_ssa_s1130.xyz;
                    precise float4 fxo_tmp_precise_s1131 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1132 = asuint((fxo_tmp_precise_s1131));
                    r4.xyz = fxo_tmp_ssa_s1132.xyz;
                    precise float4 fxo_tmp_precise_s1133 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1134 = asuint((fxo_tmp_precise_s1133));
                    r4.xyz = fxo_tmp_ssa_s1134.xyz;
                    precise float4 fxo_precise_682 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_682_0 = asuint((fxo_precise_682));
                    r4.xyz = fxo_ssa_682_0.xyz;
                    precise float4 fxo_tmp_precise_s1137 = (asfloat(r4.xxxy) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s1138 = asuint((fxo_tmp_precise_s1137));
                    r2.zw = fxo_tmp_ssa_s1138.zw;
                    precise float4 fxo_tmp_precise_s1139 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).yyyy * float4(g_afCascade3[2].cullMatrix[1][0], g_afCascade3[2].cullMatrix[1][1], g_afCascade3[2].cullMatrix[1][2], g_afCascade3[2].cullMatrix[1][3]).xywx);
                    uint4 fxo_tmp_ssa_s1140 = asuint((fxo_tmp_precise_s1139));
                    r4.xyz = fxo_tmp_ssa_s1140.xyz;
                    precise float4 fxo_tmp_precise_s1141 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxxx, float4(g_afCascade3[2].cullMatrix[0][0], g_afCascade3[2].cullMatrix[0][1], g_afCascade3[2].cullMatrix[0][2], g_afCascade3[2].cullMatrix[0][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1142 = asuint((fxo_tmp_precise_s1141));
                    r4.xyz = fxo_tmp_ssa_s1142.xyz;
                    precise float4 fxo_tmp_precise_s1143 = mad(float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).zzzz, float4(g_afCascade3[2].cullMatrix[2][0], g_afCascade3[2].cullMatrix[2][1], g_afCascade3[2].cullMatrix[2][2], g_afCascade3[2].cullMatrix[2][3]).xywx, asfloat(r4.xyzx));
                    uint4 fxo_tmp_ssa_s1144 = asuint((fxo_tmp_precise_s1143));
                    r4.xyz = fxo_tmp_ssa_s1144.xyz;
                    precise float4 fxo_precise_728 = (asfloat(r4.xyzx) + float4(g_afCascade3[2].cullMatrix[3][0], g_afCascade3[2].cullMatrix[3][1], g_afCascade3[2].cullMatrix[3][2], g_afCascade3[2].cullMatrix[3][3]).xywx);
                    uint4 fxo_ssa_728_0 = asuint((fxo_precise_728));
                    r4.xyz = fxo_ssa_728_0.xyz;
                    precise float4 fxo_tmp_precise_s1145 = (asfloat(r4.xyxx) / asfloat(r4.zzzz));
                    uint4 fxo_tmp_ssa_s1146 = asuint((fxo_tmp_precise_s1145));
                    r4.xy = fxo_tmp_ssa_s1146.xy;
                }
            }
            r3.w = asuint((dot(asfloat(r4.xyxx).xy, asfloat(r4.xyxx).xy).xxxx)).w;
            r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s938 = (asfloat(r3.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s939 = asuint((fxo_tmp_precise_s938));
                    r4.xy = fxo_tmp_ssa_s939.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s1033 = (asfloat(r3.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1034 = asuint((fxo_tmp_precise_s1033));
                    r4.xy = fxo_tmp_ssa_s1034.xy;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s1092 = (asfloat(r3.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1093 = asuint((fxo_tmp_precise_s1092));
                    r4.xy = fxo_tmp_ssa_s1093.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s1147 = (asfloat(r3.wwww) * asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1148 = asuint((fxo_tmp_precise_s1147));
                    r4.xy = fxo_tmp_ssa_s1148.xy;
                }
            }
            r3.w = asuint((dot(asfloat(r2.zwzz).xy, asfloat(r2.zwzz).xy).xxxx)).w;
            r3.w = asuint((rsqrt(asfloat(r3.wwww)))).w;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s940 = (asfloat(r2.zzzw) * asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s941 = asuint((fxo_tmp_precise_s940));
                    r4.zw = fxo_tmp_ssa_s941.zw;
                }
                else {
                    precise float4 fxo_tmp_precise_s1035 = (asfloat(r2.zzzw) * asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s1036 = asuint((fxo_tmp_precise_s1035));
                    r4.zw = fxo_tmp_ssa_s1036.zw;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s1094 = (asfloat(r2.zzzw) * asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s1095 = asuint((fxo_tmp_precise_s1094));
                    r4.zw = fxo_tmp_ssa_s1095.zw;
                }
                else {
                    precise float4 fxo_tmp_precise_s1149 = (asfloat(r2.zzzw) * asfloat(r3.wwww));
                    uint4 fxo_tmp_ssa_s1150 = asuint((fxo_tmp_precise_s1149));
                    r4.zw = fxo_tmp_ssa_s1150.zw;
                }
            }
            r3.w = asuint((dot(asfloat(r4.xyxx).xy, asfloat(r4.zwzz).xy).xxxx)).w;
            r3.w = asuint((asfloat((((0.0f).xxxx < asfloat(r3.wwww))) ? 0xffffffffu : 0u))).w;
            if (asuint((r3.wwww).x) != 0u) {
                r3.w = asuint(((1.0f).xxxx)).w;
            }
            else {
                if (UseFlowmap == true) {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s950 = (abs(asfloat(r2.zwzz)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s951 = asuint((fxo_tmp_precise_s950));
                        r4.xy = fxo_tmp_ssa_s951.xy;
                        precise float4 fxo_tmp_precise_s952 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s953 = asuint((fxo_tmp_precise_s952));
                        r4.xy = fxo_tmp_ssa_s953.xy;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s1045 = (abs(asfloat(r2.zwzz)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s1046 = asuint((fxo_tmp_precise_s1045));
                        r4.xy = fxo_tmp_ssa_s1046.xy;
                        precise float4 fxo_tmp_precise_s1047 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s1048 = asuint((fxo_tmp_precise_s1047));
                        r4.xy = fxo_tmp_ssa_s1048.xy;
                    }
                }
                else {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s1104 = (abs(asfloat(r2.zwzz)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s1105 = asuint((fxo_tmp_precise_s1104));
                        r4.xy = fxo_tmp_ssa_s1105.xy;
                        precise float4 fxo_tmp_precise_s1106 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s1107 = asuint((fxo_tmp_precise_s1106));
                        r4.xy = fxo_tmp_ssa_s1107.xy;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s1159 = (abs(asfloat(r2.zwzz)) + float4(-0.8f, -0.8f, 0.0f, 0.0f));
                        uint4 fxo_tmp_ssa_s1160 = asuint((fxo_tmp_precise_s1159));
                        r4.xy = fxo_tmp_ssa_s1160.xy;
                        precise float4 fxo_tmp_precise_s1161 = saturate((asfloat(r4.xyxx) * float4(5.263158f, 5.263158f, 0.0f, 0.0f)));
                        uint4 fxo_tmp_ssa_s1162 = asuint((fxo_tmp_precise_s1161));
                        r4.xy = fxo_tmp_ssa_s1162.xy;
                    }
                }
                r4.x = asuint((max(asfloat(r4.yyyy), asfloat(r4.xxxx)))).x;
                if (UseFlowmap == true) {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s954 = ((-asfloat(r4.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s955 = asuint((fxo_tmp_precise_s954));
                        r3.w = fxo_tmp_ssa_s955.w;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s1049 = ((-asfloat(r4.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s1050 = asuint((fxo_tmp_precise_s1049));
                        r3.w = fxo_tmp_ssa_s1050.w;
                    }
                }
                else {
                    if (UseAmplitudes == true) {
                        precise float4 fxo_tmp_precise_s1108 = ((-asfloat(r4.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s1109 = asuint((fxo_tmp_precise_s1108));
                        r3.w = fxo_tmp_ssa_s1109.w;
                    }
                    else {
                        precise float4 fxo_tmp_precise_s1163 = ((-asfloat(r4.xxxx)) + (1.0f).xxxx);
                        uint4 fxo_tmp_ssa_s1164 = asuint((fxo_tmp_precise_s1163));
                        r3.w = fxo_tmp_ssa_s1164.w;
                    }
                }
            }
            r4.xy = asuint((asfloat(((asfloat(r2.zwzz) >= float4(-1.0f, -1.0f, 0.0f, 0.0f))) ? 0xffffffffu : 0u))).xy;
            r4.x = ((r4.yyyy & r4.xxxx)).x;
            r2.zw = asuint((asfloat(((float4(0.0f, 0.0f, 1.0f, 1.0f) >= asfloat(r2.zzzw))) ? 0xffffffffu : 0u))).zw;
            r2.z = ((r2.wwww & r2.zzzz)).z;
            r2.z = ((r2.zzzz & r4.xxxx)).z;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s942 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s943 = asuint((fxo_tmp_precise_s942));
                    r4.xy = fxo_tmp_ssa_s943.xy;
                    precise float4 fxo_tmp_precise_s944 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s945 = asuint((fxo_tmp_precise_s944));
                    r4.xy = fxo_tmp_ssa_s945.xy;
                    precise float4 fxo_tmp_precise_s946 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s947 = asuint((fxo_tmp_precise_s946));
                    r4.xy = fxo_tmp_ssa_s947.xy;
                    precise float4 fxo_tmp_precise_s948 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s949 = asuint((fxo_tmp_precise_s948));
                    r4.xy = fxo_tmp_ssa_s949.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s1037 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s1038 = asuint((fxo_tmp_precise_s1037));
                    r4.xy = fxo_tmp_ssa_s1038.xy;
                    precise float4 fxo_tmp_precise_s1039 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1040 = asuint((fxo_tmp_precise_s1039));
                    r4.xy = fxo_tmp_ssa_s1040.xy;
                    precise float4 fxo_tmp_precise_s1041 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1042 = asuint((fxo_tmp_precise_s1041));
                    r4.xy = fxo_tmp_ssa_s1042.xy;
                    precise float4 fxo_tmp_precise_s1043 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s1044 = asuint((fxo_tmp_precise_s1043));
                    r4.xy = fxo_tmp_ssa_s1044.xy;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s1096 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s1097 = asuint((fxo_tmp_precise_s1096));
                    r4.xy = fxo_tmp_ssa_s1097.xy;
                    precise float4 fxo_tmp_precise_s1098 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1099 = asuint((fxo_tmp_precise_s1098));
                    r4.xy = fxo_tmp_ssa_s1099.xy;
                    precise float4 fxo_tmp_precise_s1100 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1101 = asuint((fxo_tmp_precise_s1100));
                    r4.xy = fxo_tmp_ssa_s1101.xy;
                    precise float4 fxo_tmp_precise_s1102 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s1103 = asuint((fxo_tmp_precise_s1102));
                    r4.xy = fxo_tmp_ssa_s1103.xy;
                }
                else {
                    precise float4 fxo_tmp_precise_s1151 = (asfloat(r0.yyyy) * float4(g_afCascade3[2].textureMatrix[1][0], g_afCascade3[2].textureMatrix[1][1], g_afCascade3[2].textureMatrix[1][2], g_afCascade3[2].textureMatrix[1][3]).xyxx);
                    uint4 fxo_tmp_ssa_s1152 = asuint((fxo_tmp_precise_s1151));
                    r4.xy = fxo_tmp_ssa_s1152.xy;
                    precise float4 fxo_tmp_precise_s1153 = mad(asfloat(r0.xxxx), float4(g_afCascade3[2].textureMatrix[0][0], g_afCascade3[2].textureMatrix[0][1], g_afCascade3[2].textureMatrix[0][2], g_afCascade3[2].textureMatrix[0][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1154 = asuint((fxo_tmp_precise_s1153));
                    r4.xy = fxo_tmp_ssa_s1154.xy;
                    precise float4 fxo_tmp_precise_s1155 = mad(asfloat(r0.zzzz), float4(g_afCascade3[2].textureMatrix[2][0], g_afCascade3[2].textureMatrix[2][1], g_afCascade3[2].textureMatrix[2][2], g_afCascade3[2].textureMatrix[2][3]).xyxx, asfloat(r4.xyxx));
                    uint4 fxo_tmp_ssa_s1156 = asuint((fxo_tmp_precise_s1155));
                    r4.xy = fxo_tmp_ssa_s1156.xy;
                    precise float4 fxo_tmp_precise_s1157 = (asfloat(r4.xyxx) + float4(g_afCascade3[2].textureMatrix[3][0], g_afCascade3[2].textureMatrix[3][1], g_afCascade3[2].textureMatrix[3][2], g_afCascade3[2].textureMatrix[3][3]).xyxx);
                    uint4 fxo_tmp_ssa_s1158 = asuint((fxo_tmp_precise_s1157));
                    r4.xy = fxo_tmp_ssa_s1158.xy;
                }
            }
            r4.z = asuint(((asfloat(2u)).xxxx)).z;
            r3.xyz = asuint((asuint(asfloat(r2.zzzz)) != 0u ? asfloat(r4.xyzx) : asfloat(r3.xyzx))).xyz;
        }
        else {
            r3.w = asuint(((1.0f).xxxx)).w;
        }
        r2.z = asuint(asfloat(((asint(r3.zzzz) >= asint((0u).xxxx))) ? 0xffffffffu : 0u)).z;
    }
    if (UseWave2 == true) {
        if (UseFlowmap == true) {
            if (UseAmplitudes == true) {
                if (asuint((r2.zzzz).x) != 0u) {
                    r2.w = r2.yyyy.w;
                }
                if (asuint((r2.zzzz).x) == 0u) {
                    r2.w = r2.yyyy.w;
                }
                precise float4 fxo_tmp_precise_s287 = (asfloat(r0.wwww) + asfloat(r2.wwww));
                uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
                precise float4 fxo_tmp_precise_s289 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * float4(worldToPlane[1][0], worldToPlane[1][1], worldToPlane[1][2], worldToPlane[1][3]).xxzx);
                uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
                precise float4 fxo_tmp_precise_s291 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(worldToPlane[0][0], worldToPlane[0][1], worldToPlane[0][2], worldToPlane[0][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).y)));
                uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
                precise float4 fxo_tmp_precise_s293 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(worldToPlane[2][0], worldToPlane[2][1], worldToPlane[2][2], worldToPlane[2][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).z, asuint(fxo_tmp_ssa_s292).y)));
                uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
                precise float4 fxo_tmp_precise_s295 = (asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).y)) + float4(worldToPlane[3][0], worldToPlane[3][1], worldToPlane[3][2], worldToPlane[3][3]).xxzx);
                uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
                precise float4 fxo_tmp_precise_s297 = (abs(asfloat(uint4(asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).y))) + float4(0.0f, -0.5f, -0.5f, 0.0f));
                uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
                precise float4 fxo_tmp_precise_s299 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s298).y)) * float4(0.0f, -19.999996f, -19.999996f, 0.0f)));
                uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
                precise float4 fxo_tmp_precise_s301 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).z, asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).y)), float4(-2.0f, -2.0f, 0.0f, 0.0f), float4(3.0f, 3.0f, 0.0f, 0.0f));
                uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
                uint4 fxo_tmp_expr_s303 = asuint(fxo_tmp_ssa_s300);
                uint4 fxo_tmp_expr_s304 = uint4(fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.z, fxo_tmp_expr_s303.y);
                precise float4 fxo_tmp_precise_s305 = (asfloat(fxo_tmp_expr_s304) * asfloat(fxo_tmp_expr_s304));
                uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
                precise float4 fxo_tmp_precise_s307 = (asfloat(uint4(asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).z, asuint(fxo_tmp_ssa_s306).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).x)));
                uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
                uint4 fxo_tmp_expr_s309 = asuint(fxo_tmp_ssa_s308);
                precise float4 fxo_tmp_precise_s310 = (asfloat(uint4(fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z)) * asfloat(uint4(fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y)));
                uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
                uint fxo_tmp_expr_s312 = asuint(fxo_tmp_ssa_s288).w;
                uint fxo_tmp_expr_s313 = asuint(fxo_tmp_ssa_s311).y;
                precise float4 fxo_tmp_precise_s314 = (asfloat(uint4(fxo_tmp_expr_s312, fxo_tmp_expr_s312, fxo_tmp_expr_s312, fxo_tmp_expr_s312)) * asfloat(uint4(fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313)));
                uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
                uint fxo_expr_71 = asuint(fxo_tmp_ssa_s315).w;
                precise float4 fxo_tmp_precise_s317 = (asfloat(uint4(r2.x, r2.x, r2.x, r2.x)) * float4(16.0f, 0.0f, -16.0f, 0.0f));
                uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
                uint fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s318).x;
                uint fxo_expr_73 = asuint(fxo_tmp_ssa_s315).w;
                uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319);
                uint4 fxo_expr_75 = uint4(fxo_expr_73, fxo_expr_73, fxo_expr_73, fxo_expr_73);
                float4 fxo_expr_76 = abs(asfloat(fxo_expr_75));
                bool4 fxo_expr_77 = (asfloat(fxo_tmp_expr_s320) < fxo_expr_76);
                float4 fxo_expr_78 = asfloat((fxo_expr_77) ? 0xffffffffu : 0u);
                uint4 fxo_expr_79 = uint4(fxo_expr_71, fxo_expr_71, fxo_expr_71, fxo_expr_71);
                bool4 fxo_expr_80 = ((0.0f).xxxx >= asfloat(fxo_expr_79));
                float4 fxo_expr_81 = asfloat((fxo_expr_80) ? 0xffffffffu : 0u);
                uint4 fxo_ssa_1886_0 = ((uint4(asuint(fxo_expr_78).x, asuint(fxo_expr_78).x, asuint(fxo_expr_78).x, asuint(fxo_expr_78).x) & uint4(asuint(fxo_expr_81).y, asuint(fxo_expr_81).y, asuint(fxo_expr_81).y, asuint(fxo_expr_81).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_83 = asuint(fxo_tmp_ssa_s315).w;
                uint4 fxo_ssa_1893_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1886_0.x, fxo_ssa_1886_0.x, fxo_ssa_1886_0.x, fxo_ssa_1886_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_83, fxo_expr_83, fxo_expr_83, fxo_expr_83))));
                precise float4 fxo_precise_1902 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1893_0.w, fxo_ssa_1893_0.w, fxo_ssa_1893_0.w, fxo_ssa_1893_0.w)));
                uint4 fxo_ssa_1902_0 = asuint((fxo_precise_1902));
                uint fxo_expr_84 = asuint(fxo_ssa_1902_0).y;
                precise float4 fxo_precise_1909 = (asfloat(uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1917 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1909);
                precise float4 fxo_precise_1927 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1917);
                precise float4 fxo_precise_1937 = (fxo_precise_1927 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1937).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s315).w;
                r2.x = fxo_ssa_1886_0.x;
                r2.y = asuint(fxo_ssa_1902_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1893_0.w;
                r3.xyzw = asuint(fxo_precise_1927).xyzw;
            }
        }
        else {
            if (asuint((r2.zzzz).x) != 0u) {
                r2.w = r2.yyyy.w;
            }
            if (asuint((r2.zzzz).x) == 0u) {
                r2.w = r2.yyyy.w;
            }
            precise float4 fxo_tmp_precise_s287 = (asfloat(r0.wwww) + asfloat(r2.wwww));
            uint4 fxo_tmp_ssa_s288 = asuint((fxo_tmp_precise_s287));
            precise float4 fxo_tmp_precise_s289 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * float4(worldToPlane[1][0], worldToPlane[1][1], worldToPlane[1][2], worldToPlane[1][3]).xxzx);
            uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
            precise float4 fxo_tmp_precise_s291 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(worldToPlane[0][0], worldToPlane[0][1], worldToPlane[0][2], worldToPlane[0][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).y)));
            uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
            precise float4 fxo_tmp_precise_s293 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(worldToPlane[2][0], worldToPlane[2][1], worldToPlane[2][2], worldToPlane[2][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).z, asuint(fxo_tmp_ssa_s292).y)));
            uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
            precise float4 fxo_tmp_precise_s295 = (asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).y)) + float4(worldToPlane[3][0], worldToPlane[3][1], worldToPlane[3][2], worldToPlane[3][3]).xxzx);
            uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
            precise float4 fxo_tmp_precise_s297 = (abs(asfloat(uint4(asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).y))) + float4(0.0f, -0.5f, -0.5f, 0.0f));
            uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
            precise float4 fxo_tmp_precise_s299 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s298).y)) * float4(0.0f, -19.999996f, -19.999996f, 0.0f)));
            uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
            precise float4 fxo_tmp_precise_s301 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).z, asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).y)), float4(-2.0f, -2.0f, 0.0f, 0.0f), float4(3.0f, 3.0f, 0.0f, 0.0f));
            uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
            uint4 fxo_tmp_expr_s303 = asuint(fxo_tmp_ssa_s300);
            uint4 fxo_tmp_expr_s304 = uint4(fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.z, fxo_tmp_expr_s303.y);
            precise float4 fxo_tmp_precise_s305 = (asfloat(fxo_tmp_expr_s304) * asfloat(fxo_tmp_expr_s304));
            uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
            precise float4 fxo_tmp_precise_s307 = (asfloat(uint4(asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).z, asuint(fxo_tmp_ssa_s306).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).x)));
            uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
            uint4 fxo_tmp_expr_s309 = asuint(fxo_tmp_ssa_s308);
            precise float4 fxo_tmp_precise_s310 = (asfloat(uint4(fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z)) * asfloat(uint4(fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y)));
            uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
            uint fxo_tmp_expr_s312 = asuint(fxo_tmp_ssa_s288).w;
            uint fxo_tmp_expr_s313 = asuint(fxo_tmp_ssa_s311).y;
            precise float4 fxo_tmp_precise_s314 = (asfloat(uint4(fxo_tmp_expr_s312, fxo_tmp_expr_s312, fxo_tmp_expr_s312, fxo_tmp_expr_s312)) * asfloat(uint4(fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313)));
            uint4 fxo_tmp_ssa_s315 = asuint((fxo_tmp_precise_s314));
            uint fxo_expr_74 = asuint(fxo_tmp_ssa_s315).w;
            precise float4 fxo_tmp_precise_s317 = (asfloat(uint4(r2.x, r2.x, r2.x, r2.x)) * float4(16.0f, 0.0f, -16.0f, 0.0f));
            uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
            uint fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s318).x;
            uint fxo_expr_76 = asuint(fxo_tmp_ssa_s315).w;
            uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319);
            uint4 fxo_expr_78 = uint4(fxo_expr_76, fxo_expr_76, fxo_expr_76, fxo_expr_76);
            float4 fxo_expr_79 = abs(asfloat(fxo_expr_78));
            bool4 fxo_expr_80 = (asfloat(fxo_tmp_expr_s320) < fxo_expr_79);
            float4 fxo_expr_81 = asfloat((fxo_expr_80) ? 0xffffffffu : 0u);
            uint4 fxo_expr_82 = uint4(fxo_expr_74, fxo_expr_74, fxo_expr_74, fxo_expr_74);
            bool4 fxo_expr_83 = ((0.0f).xxxx >= asfloat(fxo_expr_82));
            float4 fxo_expr_84 = asfloat((fxo_expr_83) ? 0xffffffffu : 0u);
            if (UseAmplitudes == true) {
                uint4 fxo_ssa_1453_0 = ((uint4(asuint(fxo_expr_81).x, asuint(fxo_expr_81).x, asuint(fxo_expr_81).x, asuint(fxo_expr_81).x) & uint4(asuint(fxo_expr_84).y, asuint(fxo_expr_84).y, asuint(fxo_expr_84).y, asuint(fxo_expr_84).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_86 = asuint(fxo_tmp_ssa_s315).w;
                uint4 fxo_ssa_1460_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1453_0.x, fxo_ssa_1453_0.x, fxo_ssa_1453_0.x, fxo_ssa_1453_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86))));
                precise float4 fxo_precise_1469 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1460_0.w, fxo_ssa_1460_0.w, fxo_ssa_1460_0.w, fxo_ssa_1460_0.w)));
                uint4 fxo_ssa_1469_0 = asuint((fxo_precise_1469));
                uint fxo_expr_87 = asuint(fxo_ssa_1469_0).y;
                precise float4 fxo_precise_1476 = (asfloat(uint4(fxo_expr_87, fxo_expr_87, fxo_expr_87, fxo_expr_87)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1484 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1476);
                precise float4 fxo_precise_1494 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1484);
                precise float4 fxo_precise_1504 = (fxo_precise_1494 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1504).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s315).w;
                r2.x = fxo_ssa_1453_0.x;
                r2.y = asuint(fxo_ssa_1469_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1460_0.w;
                r3.xyzw = asuint(fxo_precise_1494).xyzw;
            }
            else {
                uint4 fxo_ssa_1312_0 = ((uint4(asuint(fxo_expr_81).x, asuint(fxo_expr_81).x, asuint(fxo_expr_81).x, asuint(fxo_expr_81).x) & uint4(asuint(fxo_expr_84).y, asuint(fxo_expr_84).y, asuint(fxo_expr_84).y, asuint(fxo_expr_84).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_86 = asuint(fxo_tmp_ssa_s315).w;
                uint4 fxo_ssa_1319_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1312_0.x, fxo_ssa_1312_0.x, fxo_ssa_1312_0.x, fxo_ssa_1312_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86))));
                precise float4 fxo_precise_1328 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1319_0.w, fxo_ssa_1319_0.w, fxo_ssa_1319_0.w, fxo_ssa_1319_0.w)));
                uint4 fxo_ssa_1328_0 = asuint((fxo_precise_1328));
                uint fxo_expr_87 = asuint(fxo_ssa_1328_0).y;
                precise float4 fxo_precise_1335 = (asfloat(uint4(fxo_expr_87, fxo_expr_87, fxo_expr_87, fxo_expr_87)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1343 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1335);
                precise float4 fxo_precise_1353 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1343);
                precise float4 fxo_precise_1363 = (fxo_precise_1353 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1363).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s315).w;
                r2.x = fxo_ssa_1312_0.x;
                r2.y = asuint(fxo_ssa_1328_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1319_0.w;
                r3.xyzw = asuint(fxo_precise_1353).xyzw;
            }
        }
    }
    else {
        if (asuint((r2.zzzz).x) != 0u) {
            r2.w = asuint((tex2Dlod(g_afAtlasSampler3Sampler, float4(asfloat(r3.xyxx).xy, 0.0f, (0.0f).xxxx.x)).yzwx)).w;
            if (UseFlowmap == true) {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s956 = (asfloat(r3.wwww) * asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s957 = asuint((fxo_tmp_precise_s956));
                    r2.w = fxo_tmp_ssa_s957.w;
                }
                else {
                    precise float4 fxo_tmp_precise_s1051 = (asfloat(r3.wwww) * asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s1052 = asuint((fxo_tmp_precise_s1051));
                    r2.w = fxo_tmp_ssa_s1052.w;
                }
            }
            else {
                if (UseAmplitudes == true) {
                    precise float4 fxo_tmp_precise_s1110 = (asfloat(r3.wwww) * asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s1111 = asuint((fxo_tmp_precise_s1110));
                    r2.w = fxo_tmp_ssa_s1111.w;
                }
                else {
                    precise float4 fxo_tmp_precise_s1165 = (asfloat(r3.wwww) * asfloat(r2.wwww));
                    uint4 fxo_tmp_ssa_s1166 = asuint((fxo_tmp_precise_s1165));
                    r2.w = fxo_tmp_ssa_s1166.w;
                }
            }
        }
        uint4 fxo_tmp_ssa_s898 = (r2.wwww & r2.zzzz);
        r2.z = fxo_tmp_ssa_s898.z;
        r2.w = asuint(asfloat(((abs(asfloat(uint4(fxo_tmp_ssa_s898.z, fxo_tmp_ssa_s898.z, fxo_tmp_ssa_s898.z, fxo_tmp_ssa_s898.z))) < (1e-05f).xxxx)) ? 0xffffffffu : 0u)).w;
        if (asuint((r2.wwww).x) != 0u) {
            r3.x = r2.zzzz.x;
        }
        if (asuint((r2.wwww).x) == 0u) {
            r3.x = r2.zzzz.x;
        }
        precise float4 fxo_tmp_precise_s899 = mad(asfloat(r2.yyyy), asfloat(r0.wwww), asfloat(r3.xxxx));
        uint4 fxo_tmp_ssa_s900 = asuint((fxo_tmp_precise_s899));
        precise float4 fxo_tmp_precise_s289 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * float4(worldToPlane[1][0], worldToPlane[1][1], worldToPlane[1][2], worldToPlane[1][3]).xxzx);
        uint4 fxo_tmp_ssa_s290 = asuint((fxo_tmp_precise_s289));
        precise float4 fxo_tmp_precise_s291 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(worldToPlane[0][0], worldToPlane[0][1], worldToPlane[0][2], worldToPlane[0][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).y, asuint(fxo_tmp_ssa_s290).z, asuint(fxo_tmp_ssa_s290).y)));
        uint4 fxo_tmp_ssa_s292 = asuint((fxo_tmp_precise_s291));
        precise float4 fxo_tmp_precise_s293 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(worldToPlane[2][0], worldToPlane[2][1], worldToPlane[2][2], worldToPlane[2][3]).xxzx, asfloat(uint4(asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).y, asuint(fxo_tmp_ssa_s292).z, asuint(fxo_tmp_ssa_s292).y)));
        uint4 fxo_tmp_ssa_s294 = asuint((fxo_tmp_precise_s293));
        precise float4 fxo_tmp_precise_s295 = (asfloat(uint4(asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).y, asuint(fxo_tmp_ssa_s294).z, asuint(fxo_tmp_ssa_s294).y)) + float4(worldToPlane[3][0], worldToPlane[3][1], worldToPlane[3][2], worldToPlane[3][3]).xxzx);
        uint4 fxo_tmp_ssa_s296 = asuint((fxo_tmp_precise_s295));
        precise float4 fxo_tmp_precise_s297 = (abs(asfloat(uint4(asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).y, asuint(fxo_tmp_ssa_s296).z, asuint(fxo_tmp_ssa_s296).y))) + float4(0.0f, -0.5f, -0.5f, 0.0f));
        uint4 fxo_tmp_ssa_s298 = asuint((fxo_tmp_precise_s297));
        precise float4 fxo_tmp_precise_s299 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).y, asuint(fxo_tmp_ssa_s298).z, asuint(fxo_tmp_ssa_s298).y)) * float4(0.0f, -19.999996f, -19.999996f, 0.0f)));
        uint4 fxo_tmp_ssa_s300 = asuint((fxo_tmp_precise_s299));
        precise float4 fxo_tmp_precise_s301 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).z, asuint(fxo_tmp_ssa_s300).y, asuint(fxo_tmp_ssa_s300).y)), float4(-2.0f, -2.0f, 0.0f, 0.0f), float4(3.0f, 3.0f, 0.0f, 0.0f));
        uint4 fxo_tmp_ssa_s302 = asuint((fxo_tmp_precise_s301));
        uint4 fxo_tmp_expr_s303 = asuint(fxo_tmp_ssa_s300);
        uint4 fxo_tmp_expr_s304 = uint4(fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.y, fxo_tmp_expr_s303.z, fxo_tmp_expr_s303.y);
        precise float4 fxo_tmp_precise_s305 = (asfloat(fxo_tmp_expr_s304) * asfloat(fxo_tmp_expr_s304));
        uint4 fxo_tmp_ssa_s306 = asuint((fxo_tmp_precise_s305));
        precise float4 fxo_tmp_precise_s307 = (asfloat(uint4(asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).y, asuint(fxo_tmp_ssa_s306).z, asuint(fxo_tmp_ssa_s306).y)) * asfloat(uint4(asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).x, asuint(fxo_tmp_ssa_s302).y, asuint(fxo_tmp_ssa_s302).x)));
        uint4 fxo_tmp_ssa_s308 = asuint((fxo_tmp_precise_s307));
        uint4 fxo_tmp_expr_s309 = asuint(fxo_tmp_ssa_s308);
        precise float4 fxo_tmp_precise_s310 = (asfloat(uint4(fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z, fxo_tmp_expr_s309.z)) * asfloat(uint4(fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y, fxo_tmp_expr_s309.y)));
        uint4 fxo_tmp_ssa_s311 = asuint((fxo_tmp_precise_s310));
        uint fxo_tmp_expr_s901 = asuint(fxo_tmp_ssa_s900).w;
        uint fxo_tmp_expr_s313 = asuint(fxo_tmp_ssa_s311).y;
        precise float4 fxo_tmp_precise_s902 = (asfloat(uint4(fxo_tmp_expr_s901, fxo_tmp_expr_s901, fxo_tmp_expr_s901, fxo_tmp_expr_s901)) * asfloat(uint4(fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313, fxo_tmp_expr_s313)));
        uint4 fxo_tmp_ssa_s903 = asuint((fxo_tmp_precise_s902));
        if (UseFlowmap == true) {
            uint fxo_expr_75 = asuint(fxo_tmp_ssa_s903).w;
            precise float4 fxo_tmp_precise_s317 = (asfloat(uint4(r2.x, r2.x, r2.x, r2.x)) * float4(16.0f, 0.0f, -16.0f, 0.0f));
            uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
            uint fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s318).x;
            uint fxo_expr_77 = asuint(fxo_tmp_ssa_s903).w;
            uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319);
            uint4 fxo_expr_79 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
            float4 fxo_expr_80 = abs(asfloat(fxo_expr_79));
            bool4 fxo_expr_81 = (asfloat(fxo_tmp_expr_s320) < fxo_expr_80);
            float4 fxo_expr_82 = asfloat((fxo_expr_81) ? 0xffffffffu : 0u);
            uint4 fxo_expr_83 = uint4(fxo_expr_75, fxo_expr_75, fxo_expr_75, fxo_expr_75);
            bool4 fxo_expr_84 = ((0.0f).xxxx >= asfloat(fxo_expr_83));
            float4 fxo_expr_85 = asfloat((fxo_expr_84) ? 0xffffffffu : 0u);
            if (UseAmplitudes == true) {
                uint4 fxo_ssa_1452_0 = ((uint4(asuint(fxo_expr_82).x, asuint(fxo_expr_82).x, asuint(fxo_expr_82).x, asuint(fxo_expr_82).x) & uint4(asuint(fxo_expr_85).y, asuint(fxo_expr_85).y, asuint(fxo_expr_85).y, asuint(fxo_expr_85).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_87 = asuint(fxo_tmp_ssa_s903).w;
                uint4 fxo_ssa_1459_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1452_0.x, fxo_ssa_1452_0.x, fxo_ssa_1452_0.x, fxo_ssa_1452_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_87, fxo_expr_87, fxo_expr_87, fxo_expr_87))));
                precise float4 fxo_precise_1468 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1459_0.w, fxo_ssa_1459_0.w, fxo_ssa_1459_0.w, fxo_ssa_1459_0.w)));
                uint4 fxo_ssa_1468_0 = asuint((fxo_precise_1468));
                uint fxo_expr_88 = asuint(fxo_ssa_1468_0).y;
                precise float4 fxo_precise_1475 = (asfloat(uint4(fxo_expr_88, fxo_expr_88, fxo_expr_88, fxo_expr_88)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1483 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1475);
                precise float4 fxo_precise_1493 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1483);
                precise float4 fxo_precise_1503 = (fxo_precise_1493 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1503).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s903).w;
                r2.x = fxo_ssa_1452_0.x;
                r2.y = asuint(fxo_ssa_1468_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1459_0.w;
                r3.xyzw = asuint(fxo_precise_1493).xyzw;
            }
            else {
                uint4 fxo_ssa_1416_0 = ((uint4(asuint(fxo_expr_82).x, asuint(fxo_expr_82).x, asuint(fxo_expr_82).x, asuint(fxo_expr_82).x) & uint4(asuint(fxo_expr_85).y, asuint(fxo_expr_85).y, asuint(fxo_expr_85).y, asuint(fxo_expr_85).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_87 = asuint(fxo_tmp_ssa_s903).w;
                uint4 fxo_ssa_1423_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1416_0.x, fxo_ssa_1416_0.x, fxo_ssa_1416_0.x, fxo_ssa_1416_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_87, fxo_expr_87, fxo_expr_87, fxo_expr_87))));
                precise float4 fxo_precise_1432 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1423_0.w, fxo_ssa_1423_0.w, fxo_ssa_1423_0.w, fxo_ssa_1423_0.w)));
                uint4 fxo_ssa_1432_0 = asuint((fxo_precise_1432));
                uint fxo_expr_88 = asuint(fxo_ssa_1432_0).y;
                precise float4 fxo_precise_1439 = (asfloat(uint4(fxo_expr_88, fxo_expr_88, fxo_expr_88, fxo_expr_88)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1447 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1439);
                precise float4 fxo_precise_1457 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1447);
                precise float4 fxo_precise_1467 = (fxo_precise_1457 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1467).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s903).w;
                r2.x = fxo_ssa_1416_0.x;
                r2.y = asuint(fxo_ssa_1432_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1423_0.w;
                r3.xyzw = asuint(fxo_precise_1457).xyzw;
            }
        }
        else {
            uint fxo_expr_72 = asuint(fxo_tmp_ssa_s903).w;
            precise float4 fxo_tmp_precise_s317 = (asfloat(uint4(r2.x, r2.x, r2.x, r2.x)) * float4(16.0f, 0.0f, -16.0f, 0.0f));
            uint4 fxo_tmp_ssa_s318 = asuint((fxo_tmp_precise_s317));
            uint fxo_tmp_expr_s319 = asuint(fxo_tmp_ssa_s318).x;
            uint fxo_expr_74 = asuint(fxo_tmp_ssa_s903).w;
            uint4 fxo_tmp_expr_s320 = uint4(fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319, fxo_tmp_expr_s319);
            uint4 fxo_expr_76 = uint4(fxo_expr_74, fxo_expr_74, fxo_expr_74, fxo_expr_74);
            float4 fxo_expr_77 = abs(asfloat(fxo_expr_76));
            bool4 fxo_expr_78 = (asfloat(fxo_tmp_expr_s320) < fxo_expr_77);
            float4 fxo_expr_79 = asfloat((fxo_expr_78) ? 0xffffffffu : 0u);
            uint4 fxo_expr_80 = uint4(fxo_expr_72, fxo_expr_72, fxo_expr_72, fxo_expr_72);
            bool4 fxo_expr_81 = ((0.0f).xxxx >= asfloat(fxo_expr_80));
            float4 fxo_expr_82 = asfloat((fxo_expr_81) ? 0xffffffffu : 0u);
            if (UseAmplitudes == true) {
                uint4 fxo_ssa_1232_0 = ((uint4(asuint(fxo_expr_79).x, asuint(fxo_expr_79).x, asuint(fxo_expr_79).x, asuint(fxo_expr_79).x) & uint4(asuint(fxo_expr_82).y, asuint(fxo_expr_82).y, asuint(fxo_expr_82).y, asuint(fxo_expr_82).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_84 = asuint(fxo_tmp_ssa_s903).w;
                uint4 fxo_ssa_1239_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1232_0.x, fxo_ssa_1232_0.x, fxo_ssa_1232_0.x, fxo_ssa_1232_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84))));
                precise float4 fxo_precise_1248 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1239_0.w, fxo_ssa_1239_0.w, fxo_ssa_1239_0.w, fxo_ssa_1239_0.w)));
                uint4 fxo_ssa_1248_0 = asuint((fxo_precise_1248));
                uint fxo_expr_85 = asuint(fxo_ssa_1248_0).y;
                precise float4 fxo_precise_1255 = (asfloat(uint4(fxo_expr_85, fxo_expr_85, fxo_expr_85, fxo_expr_85)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1263 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1255);
                precise float4 fxo_precise_1273 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1263);
                precise float4 fxo_precise_1283 = (fxo_precise_1273 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1283).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s903).w;
                r2.x = fxo_ssa_1232_0.x;
                r2.y = asuint(fxo_ssa_1248_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1239_0.w;
                r3.xyzw = asuint(fxo_precise_1273).xyzw;
            }
            else {
                uint4 fxo_ssa_1137_0 = ((uint4(asuint(fxo_expr_79).x, asuint(fxo_expr_79).x, asuint(fxo_expr_79).x, asuint(fxo_expr_79).x) & uint4(asuint(fxo_expr_82).y, asuint(fxo_expr_82).y, asuint(fxo_expr_82).y, asuint(fxo_expr_82).y)));
                uint fxo_tmp_expr_s328 = asuint(fxo_tmp_ssa_s318).z;
                uint fxo_expr_84 = asuint(fxo_tmp_ssa_s903).w;
                uint4 fxo_ssa_1144_0 = asuint((asuint(asfloat(uint4(fxo_ssa_1137_0.x, fxo_ssa_1137_0.x, fxo_ssa_1137_0.x, fxo_ssa_1137_0.x))) != 0u ? asfloat(uint4(fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328, fxo_tmp_expr_s328)) : asfloat(uint4(fxo_expr_84, fxo_expr_84, fxo_expr_84, fxo_expr_84))));
                precise float4 fxo_precise_1153 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) + asfloat(uint4(fxo_ssa_1144_0.w, fxo_ssa_1144_0.w, fxo_ssa_1144_0.w, fxo_ssa_1144_0.w)));
                uint4 fxo_ssa_1153_0 = asuint((fxo_precise_1153));
                uint fxo_expr_85 = asuint(fxo_ssa_1153_0).y;
                precise float4 fxo_precise_1160 = (asfloat(uint4(fxo_expr_85, fxo_expr_85, fxo_expr_85, fxo_expr_85)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
                precise float4 fxo_precise_1168 = mad(asfloat(uint4(r0.x, r0.x, r0.x, r0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_1160);
                precise float4 fxo_precise_1178 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_1168);
                precise float4 fxo_precise_1188 = (fxo_precise_1178 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
                o2.xyzw = (fxo_precise_1188).xyzw;
                r0.w = asuint(fxo_tmp_ssa_s903).w;
                r2.x = fxo_ssa_1137_0.x;
                r2.y = asuint(fxo_ssa_1153_0).y;
                r2.z = asuint(fxo_tmp_ssa_s318).z;
                r2.w = fxo_ssa_1144_0.w;
                r3.xyzw = asuint(fxo_precise_1178).xyzw;
            }
        }
    }
    o0.xz = (asfloat(r0.xxzx)).xz;
    o0.yw = (asfloat(r2.yyyw)).yw;
    o1.xyzw = (asfloat(r1)).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyzw;
    stageVertex.field2 = o2.xyzw;
    return stageVertex;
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 15;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_foamEnabled, g_quality, g_useAmplitudes, g_useFlowmap, g_useWave2);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 15;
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
        PixelShader = compile ps_4_0 fxo_entry3(g_foamEnabled, g_quality, g_useAmplitudes, g_useFlowmap, g_useWave2);
        HullShader = compile hs_5_0 fxo_entry5();
        DomainShader = compile ds_5_0 fxo_entry4(g_useAmplitudes, g_useFlowmap, g_useWave2);
    }
}

