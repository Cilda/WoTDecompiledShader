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
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_lightMultipliersPacked < bool exposed = true; string xName = "Default"; string yName = "Default"; string zName = "Weather Dependent"; string wName = "Weather Dependent"; string xDesc = "The Glow mask1 light multiplier"; string yDesc = "The Glow mask2 light multiplier"; string zDesc = "The Glow mask1 light multiplier for environments with weather dependent emission turned on"; string wDesc = "The Glow mask2 light multiplier for environments with weather dependent emission turned on"; string xGroupName = "Glow Settings.Mask1.Light HDR multiplier"; string yGroupName = "Glow Settings.Mask2.Light HDR multiplier"; string zGroupName = "Glow Settings.Mask1.Light HDR multiplier"; string wGroupName = "Glow Settings.Mask2.Light HDR multiplier"; string control = "Sldier"; float4 range = {0, 10, 0.01, 2}; > = float4(1.0, 0.0, 1.0, 0.0);
float4 g_uvStretchPacked < bool exposed = true; string xName = "U stretch power %"; string yName = "V stretch power %"; string zName = "U stretch power %"; string wName = "V stretch power %"; string xyGroupName = "Glow Settings.Mask1"; string zwGroupName = "Glow Settings.Mask2"; string xyzwControl = "Slider"; float4 xyzwRange = {-100, 100, 0.1, 2}; >;
float4 g_uvSpeedPacked < bool exposed = true; string xyName = "UV speed"; string zwName = "UV speed"; string xyGroupName = "Glow Settings.Mask1"; string zwGroupName = "Glow Settings.Mask2"; >;
float4 g_glowColorMasked < bool exposed = true; string name = "Glow Color Masked"; string groupName = "Glow Settings"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_glowColorProcedural < bool exposed = true; string name = "Glow Color Procedural"; string groupName = "Glow Settings"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
int g_UVChannelMask1 < bool exposed = true; string name = "UV channel"; string desc = "UV channel index for mask 1"; string groupName = "Glow Settings.Mask1"; string control = "ComboBox"; string values = "('Channel1', 0);
('Channel2', 2)"; > = 2;
int g_UVChannelMask2 < bool exposed = true; string name = "UV channel"; string desc = "UV channel index for mask 2"; string groupName = "Glow Settings.Mask2"; string control = "ComboBox"; string values = "('Channel1', 0);
('Channel2', 2)"; > = 2;
bool g_useTimeForMask1 < bool exposed = true; string name = "Use time for mask"; string groupName = "Glow Settings.Mask1"; > = true;
bool g_useTimeForMask2 < bool exposed = true; string name = "Use time for mask"; string groupName = "Glow Settings.Mask2"; > = true;
bool g_useTimeForDistortionMask1 < bool exposed = true; string name = "Use time for distortion"; string groupName = "Glow Settings.Mask1.Distortion"; > = true;
bool g_useTimeForDistortionMask2 < bool exposed = true; string name = "Use time for distortion"; string groupName = "Glow Settings.Mask2.Distortion"; > = true;
float4 g_distortionUVSpeedPacked < bool exposed = true; string xyName = "Distortion UV Speed"; string zwName = "Distortion UV Speed"; string xyGroupName = "Glow Settings.Mask1.Distortion"; string zwGroupName = "Glow Settings.Mask2.Distortion"; >;
float4 g_distortionAmountPacked < bool exposed = true; string xName = "Distortion Amount U %"; string yName = "Distortion Amount V %"; string zName = "Distortion Amount U %"; string wName = "Distortion Amount V %"; string xyGroupName = "Glow Settings.Mask1.Distortion"; string zwGroupName = "Glow Settings.Mask2.Distortion"; float4 xyzwRange = {0, 100, 0.001, 2}; string xyzwControl = "Slider"; >;
float4 g_distortionUVScalePacked < bool exposed = true; string xyName = "Distortion UV Scale"; string zwName = "Distortion UV Scale"; string xyGroupName = "Glow Settings.Mask1.Distortion"; string zwGroupName = "Glow Settings.Mask2.Distortion"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_masksShimmerParamsPacked < bool exposed = true; string xName = "Shimmer value %"; string yName = "Shimmer speed"; string zName = "Shimmer value %"; string wName = "Shimmer speed"; string xyGroupName = "Glow Settings.Mask1"; string zwGroupName = "Glow Settings.Mask2"; float4 xRange = {0, 100, 0.1, 2}; float4 zRange = {0, 100, 0.1, 2}; string xzControl = "Slider"; >;
float g_shimmerAreaSize < bool exposed = true; string name = "Shimmer area size"; string desc = "The distance at which shimming will be similar"; string groupName = "Glow Settings"; > = 1000.0;
int g_maskBlending < bool exposed = true; string name = "Blending mode"; string desc = "Mask blending mode"; string groupName = "Glow Settings"; string control = "ComboBox"; string values = "('Add', 0);
('Multiply', 1)"; >;
float g_forwardMultiplier < bool exposed = true; string name = "Forward multiplier"; string desc = "Glow multiplier in forward pipeline"; string groupName = "Glow Settings"; > = 1.0;
float4 g_lightCenterOffsetAndMult < bool exposed = true; string xyzName = "Center offset"; string wName = "Light HDR multiplier"; string xyzwGroupName = "Glow Settings.Procedural Lighting"; string wControl = "Slider"; float4 wRange = {0, 10, 0.01, 2}; > = float4(0.0, 0.0, 0.0, 1.0);
float g_lightMultWeatherDependent < bool exposed = true; string name = "Weather Dependent HDR multiplier"; string groupName = "Glow Settings.Procedural Lighting"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
float4 g_pointLightingParamsPacked < bool exposed = true; string xName = "Sphere radius"; string yName = "Fade power %"; string zName = "Shimmer value %"; string wName = "Shimmer speed"; string xyzwGroupName = "Glow Settings.Procedural Lighting"; float4 yRange = {-100, 100, 0.1, 2}; float4 zRange = {0, 100, 0.1, 2}; string yzControl = "Slider"; >;
float4 g_columnLightingParamsPacked < bool exposed = true; string xName = "Horizontal ratio"; string xGroupName = "Glow Settings.Procedural Lighting"; float4 xRange = {0, 1, 0.01, 2}; string xControl = "Slider"; > = float4(1.0, 0.0, 0.0, 0.0);
float g_fogAdjustBlend < bool exposed = true; string name = "Fog Adjust Blend"; string groupName = "Fog Settings"; string control = "Slider"; string desc = "Влияние тумана, настроенного в Environment:

0 - туман влияет на эффект в полной мере
(рекомендуется для non-emissive эффектов - дымы, туманы etc).

1 - настройки тумана игнорируются эффектом 
(рекомендуется для emissive эффектов, например пламени)"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
float g_linZOffset < bool exposed = true; string name = "Linear Depth Offset"; string groupName = "Geometry Settings"; string desc = "Смещение модельки относительно дублирующей геометрии, устраняет Z конфликт с нижележайщей геометрией. 
Рекомендуемые значения от 0.1 до 1.0, но при необходимости можно задавать и значения больше и меньше"; > = 1.0;
float4 g_freshnelColor < bool exposed = true; string name = "Freshnel Color"; string control = "ColorPicker"; string alphaMode = "None"; string groupName = "Glow Settings.Freshnel light"; >;
bool g_useFreshnel < bool exposed = true; string name = "Use Freshnel"; string groupName = "Glow Settings.Freshnel light"; >;
float4 g_freshnelParamsPacked < bool exposed = true; string xName = "HDR color mult"; string yName = "Freshnel exponent"; string zName = "Weather Dependent HDR mult"; string xyzGroupName = "Glow Settings.Freshnel light"; float4 yRange = {1, 5, 0.01, 2}; string yControl = "Slider"; float4 xRange = {0, 10, 0.01, 2}; string xControl = "Slider"; float4 zRange = {0, 10, 0.01, 2}; string zControl = "Slider"; > = float4(1.0, 2.0, 1.0, 0.0);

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
selection bool g_useMask1 < bool exposed = true; string name = "Use the mask"; string groupName = "Glow Settings.Mask1"; > = true : [true, false];
selection bool g_useMask2 < bool exposed = true; string name = "Use the mask"; string groupName = "Glow Settings.Mask2"; > = true : [true, false];
selection bool g_useDistortionForMask1 < bool exposed = true; string name = "Use distortion"; string groupName = "Glow Settings.Mask1.Distortion"; > = true : [true, false];
selection bool g_useDistortionForMask2 < bool exposed = true; string name = "Use distortion"; string groupName = "Glow Settings.Mask2.Distortion"; > = true : [true, false];
selection bool g_useProceduralLighting < bool exposed = true; string name = "Enable"; string groupName = "Glow Settings.Procedural Lighting"; > = true : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
texture2D g_glowMask1Texture < bool exposed = true; string name = "Glow Mask1"; string desc = "The Glow mask1 texture"; string groupName = "Glow Settings.Mask1"; >;
texture2D g_glowMask2Texture < bool exposed = true; string name = "Glow Mask2"; string desc = "The Glow mask2 texture"; string groupName = "Glow Settings.Mask2"; >;
texture2D g_distortionMapTexture < bool exposed = true; string name = "Distortion Map"; string desc = "The distortion map for the material"; string groupName = "Glow Settings.Distortion Map"; >;

#define FXO_BLEND(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_COLOR : (x0 < 5) ? INV_SRC_COLOR : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_COLOR : (x0 < 11) ? INV_DEST_COLOR : SRC_ALPHA_SAT
#define FXO_BLENDALPHA(x0) (x0 < 6) ? (x0 < 3) ? (x0 < 2) ? ZERO : ONE : (x0 < 4) ? SRC_ALPHA : (x0 < 5) ? INV_SRC_ALPHA : SRC_ALPHA : (x0 < 9) ? (x0 < 7) ? INV_SRC_ALPHA : (x0 < 8) ? DEST_ALPHA : INV_DEST_ALPHA : (x0 < 10) ? DEST_ALPHA : (x0 < 11) ? INV_DEST_ALPHA : SRC_ALPHA_SAT

sampler g_diffuseSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_distortionSampler = sampler_state
{
    Texture = g_distortionMapTexture;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_glowMask1Sampler = sampler_state
{
    Texture = g_glowMask1Texture;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_glowMask2Sampler = sampler_state
{
    Texture = g_glowMask2Texture;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord2 : TEXCOORD2;
    float texcoord4 : TEXCOORD4;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord3 : TEXCOORD3;
    float3 texcoord5 : TEXCOORD5;
    float3 texcoord6 : TEXCOORD6;
    nointerpolation float3 texcoord7 : TEXCOORD7;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

static const float fxo_table0_0[4] = {
    0.0, 0.0, 0.0, 1.0
};
static const float fxo_table0_1[4] = {
    0.0, 0.0, 1.0, 0.0
};
static const float2 fxo_table0_2[4] = {
    float2(1.0, 0.0), float2(0.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0)
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseMask1, uniform bool UseMask2, uniform bool UseProceduralLighting)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = fxo_table0_0[g_UVChannelMask1] * input.texcoord1.y
        + (fxo_table0_1[g_UVChannelMask1] * input.texcoord1.x + dot(fxo_table0_2[g_UVChannelMask1], input.texcoord0));
    float sum4 = fxo_table0_1[g_UVChannelMask2] * input.texcoord1.x
        + dot(fxo_table0_2[g_UVChannelMask2], input.texcoord0);
    int value = g_UVChannelMask1 + 1;
    int value1 = g_UVChannelMask2 + 1;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value2 = max(factor.yw, factor.xz);
    float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value2.y, value2.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float3 sum5 = transformed - g_fogParams.m_centerPosition.xyz;
    float product = (0.001 < abs(sum5.y) ? sum5.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float dotProduct = dot(sum5, sum5);
    float product1 = dotProduct * rsqrt(dotProduct);
    float factor1 = saturate(dot(normalize(sum5), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(ratio * max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0))), 1.0),
        1.0, value3);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value3);

    output.sv_position0 = float4(transformed1.xy, (transformed1.w + g_linZOffset) / transformed1.w * transformed1.z,
        transformed1.w);
    output.texcoord0 = input.texcoord0;
    output.texcoord2 = pow(1.0
        - abs(dot(normalize(g_cameraPos.xyz - transformed),
        normalize(mul(float3(sum, sum1, sum2), (float3x3)g_world)))), g_freshnelParamsPacked.y);
    output.texcoord4 = transformed1.w;
    output.texcoord1 = float4(sum3, fxo_table0_0[value] * input.texcoord1.y
        + (fxo_table0_1[value] * input.texcoord1.x + dot(fxo_table0_2[value], input.texcoord0)),
        fxo_table0_0[g_UVChannelMask2] * input.texcoord1.y + sum4, fxo_table0_0[value1] * input.texcoord1.y
        + (fxo_table0_1[value1] * input.texcoord1.x + dot(fxo_table0_2[value1], input.texcoord0)));
    output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor1, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord5 = transformed;
    output.texcoord6 = g_world[3].xyz;

    float sum8, product2, sum10, value5, product3, product4, value6;

    if (UseMask1 || UseMask2 || UseProceduralLighting)
    {
        float ratio1 = (g_world[3].y + g_world[3].x + g_world[3].z) / g_shimmerAreaSize;

        if (UseProceduralLighting)
        {
            float sum6 = g_time.x * g_pointLightingParamsPacked.w + ratio1;
            float value4 = floor(sum6);
            float sum9 = value4 + 1.0;

            product2 = (value4 - sum6) * frac(sin(dot(value4.xxx, float3(127.1, 311.7, 783.089))) * 43758.547);
            sum10 = sum9 - sum6;
            value5 = frac(sum6);
            value6 = frac(sin(dot(sum9.xxx, float3(127.1, 311.7, 783.089))) * 43758.547);
            product3 = value5 * value5;
            product4 = product3 * product3;
        }

        float sum7;

        if (UseMask1)
        {
            sum7 = g_time.x * g_masksShimmerParamsPacked.y + ratio1 + 114.0;
        }

        if (UseMask2)
        {
            sum8 = g_time.x * g_masksShimmerParamsPacked.w + ratio1 + 77.35;
        }

        if (UseMask1)
        {
            output.texcoord7.x = sin(sum7 * 0.79 + 0.13287) * sin(sum7 * 1.7) * (g_masksShimmerParamsPacked.x * 0.01)
                + 1.0;
        }
    }

    if (!UseMask1)
    {
        output.texcoord7.x = 0.0;
    }

    if (UseMask2)
    {
        output.texcoord7.y = sin(sum8 * 0.79 + 0.13287) * sin(sum8 * 1.7) * (g_masksShimmerParamsPacked.z * 0.01) + 1.0;
    }
    else
    {
        output.texcoord7.y = 0.0;
    }

    if (UseProceduralLighting)
    {
        output.texcoord7.z = lerp(product2, value6 * sum10,
            frac(product3 * value5 * 10.0 + (value5 * product4 * 6.0 - product4 * 15.0)));
    }
    else
    {
        output.texcoord7.z = 0.0;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool UseDistortionForMask1, uniform bool UseDistortionForMask2,
    uniform bool UseMask1, uniform bool UseMask2, uniform bool UseProceduralLighting)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(g_diffuseSampler, input.texcoord0);
    float3 product13 = g_freshnelColor.xyz
        * (g_enableEnvironmentDependentEmission ? g_freshnelParamsPacked.z : g_freshnelParamsPacked.x);
    float sum10 = 1.0 - saturate(g_fogAdjustBlend);
    bool condition2;
    float product2;
    float3 sum, product3, power, product4;

    if (UseMask1 || UseMask2)
    {
        power = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
        sum = g_glowColorMasked.w * (g_glowColorMasked.xyz - power * g_glowColorMasked.xyz) + power
            * g_glowColorMasked.xyz;

        if (UseMask1)
        {
            float2 product;

            if (UseDistortionForMask1)
            {
                product = g_distortionAmountPacked.xy * 0.001;
            }

            float value = g_enableEnvironmentDependentEmission ? g_lightMultipliersPacked.z
                : g_lightMultipliersPacked.x;
            float value2 = g_useTimeForMask1 ? g_time.x : 1.0;
            bool2 condition = g_uvStretchPacked.xy != 0.0;
            float2 sum1 = abs(g_uvStretchPacked.xy * 0.01) * (g_uvStretchPacked.xy < 0.0 ? -0.9 : 9.0) + 1.0;
            float2 value5;

            if (UseDistortionForMask1)
            {
                value5 = (0.5 - tex2D(g_distortionSampler,
                    (g_distortionUVSpeedPacked.xy * (g_useTimeForDistortionMask1 ? g_time.x : 1.0)
                    + input.texcoord1.xy) * g_distortionUVScalePacked.xy).xy) * product + input.texcoord1.xy;
            }
            else
            {
                value5 = input.texcoord1.xy;
            }

            product2 = value * tex2D(g_glowMask1Sampler,
                pow(g_uvSpeedPacked.xy * value2 + value5, condition ? sum1 : 1.0)).x * input.texcoord7.x;

            if (UseMask2 || !UseProceduralLighting)
            {
                product3 = sum * product2;

                if (UseMask2)
                {
                    condition2 = g_maskBlending == 1;
                }
            }
        }

        if (UseMask2)
        {
            float value1 = g_enableEnvironmentDependentEmission ? g_lightMultipliersPacked.w
                : g_lightMultipliersPacked.y;
            float value3 = g_useTimeForMask2 ? g_time.x : 1.0;
            float2 value4 = g_uvStretchPacked.zw != 0.0 ? abs(g_uvStretchPacked.zw * 0.01)
                * (g_uvStretchPacked.zw < 0.0 ? -0.9 : 9.0) + 1.0 : 1.0;
            float2 value6;

            if (UseDistortionForMask2)
            {
                float2 product1 = g_distortionAmountPacked.zw * 0.001;

                value6 = (0.5 - tex2D(g_distortionSampler,
                    (g_distortionUVSpeedPacked.zw * (g_useTimeForDistortionMask2 ? g_time.x : 1.0)
                    + input.texcoord1.zw) * g_distortionUVScalePacked.zw).xy) * product1 + input.texcoord1.zw;
            }
            else
            {
                value6 = input.texcoord1.zw;
            }

            product4 = sum * (value1 * tex2D(g_glowMask2Sampler, pow(g_uvSpeedPacked.zw * value3 + value6, value4)).x
                * input.texcoord7.y);
        }
    }

    float3 value11;

    if (UseProceduralLighting)
    {
        if (0.0001 < g_pointLightingParamsPacked.x)
        {
            if (!UseMask1 && !UseMask2)
            {
                power = pow(diffuseMapSample.xyz, g_gammaCorrection.x);
            }

            float3 value7 = -power;
            float3 sum2 = g_glowColorProcedural.w * (value7 * g_glowColorProcedural.xyz + g_glowColorProcedural.xyz)
                + power * g_glowColorProcedural.xyz;
            float sum3 = abs(g_cameraDir.y) - 0.5;
            float factor = saturate(sum3 * 2.0);
            float product5 = factor * factor * (3.0 - factor * 2.0);
            bool condition1 = g_pointLightingParamsPacked.y != 0.0;
            float2 product6 = g_pointLightingParamsPacked.yz * 0.01;
            float value8 = g_pointLightingParamsPacked.y < 0.0 ? -0.5 : 6.0;
            float value9 = condition1 ? abs(product6.x) * value8 + 1.0 : 1.0;
            float value10 = g_enableEnvironmentDependentEmission ? g_lightMultWeatherDependent
                : g_lightCenterOffsetAndMult.w;
            float3 sum4 = input.texcoord6 + g_lightCenterOffsetAndMult.xyz;
            float3 direction = normalize(input.texcoord5 - g_cameraPos.xyz);
            float3 sum5 = sum4 - g_cameraPos.xyz;
            float product7 = (input.texcoord7.z * saturate(product6.y) + 1.0) * g_pointLightingParamsPacked.x;
            float sum6 = product5 * (g_columnLightingParamsPacked.x - 1.0) + 1.0;
            float product8 = product7 * sum6;
            float power1 = pow(1.0 - saturate(length(dot(direction, sum5) * direction - sum5) / product8), value9);

            if (g_columnLightingParamsPacked.x < 0.999)
            {
                float product9 = g_pointLightingParamsPacked.y * 0.024999999;
                float2 direction1 = normalize(direction.xz);
                float factor1 = saturate(length(dot(direction1, sum5.xz) * direction1 - sum5.xz)
                    * (1.0 / (product7 * g_columnLightingParamsPacked.x)));

                power1 *= pow(1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1), condition1 ? abs(product9) * value8
                    + 1.0 : 1.0);
            }

            float vectorLength = length(input.texcoord5 - sum4);
            float factor2 = saturate(1.0 / product8 * (length(g_cameraPos.xyz - sum4) - product7 * sum6));
            float blended = lerp(1.0 - (3.0 - factor2 * 2.0) * (factor2 * factor2), 1.0, product5);

            value11 = value10 * (sum2 * lerp(power1, pow(1.0 - saturate(vectorLength / product8), value9), blended));
        }
        else
        {
            value11 = 0.0;
        }
    }

    float product12, sum9;
    float2 product11, sum8;

    if (UseMask1 && (UseMask2 || UseProceduralLighting))
    {
        float3 product10 = product2 * sum;

        if (UseMask2)
        {
            float2 value12;

            if (UseDistortionForMask1 || UseProceduralLighting)
            {
                value12 = product3.xy;
            }
            else
            {
                value12 = product10.xy;
            }

            float2 value13;

            if (UseDistortionForMask1 || UseProceduralLighting)
            {
                value13 = product10.xy;
            }
            else
            {
                value13 = product3.xy;
            }

            product11 = value12 * product4.xy;
            sum8 = value13 + product4.xy;

            float value14;

            if (UseDistortionForMask1 || UseDistortionForMask2 || UseProceduralLighting)
            {
                value14 = product3.z;
            }
            else
            {
                value14 = product10.z;
            }

            float value15;

            if (UseDistortionForMask1 || UseDistortionForMask2 || UseProceduralLighting)
            {
                value15 = product10.z;
            }
            else
            {
                value15 = product3.z;
            }

            product12 = value14 * product4.z;
            sum9 = value15 + product4.z;
        }
        else
        {
            product4 = product10;
        }
    }

    float2 value16;
    float3 sum7;

    if (UseProceduralLighting)
    {
        if (UseMask1 && !UseMask2 || !UseMask1 && UseMask2)
        {
            sum7 = product4 + value11;
        }
        else if (UseMask2)
        {
            value16 = condition2 ? product11 + value11.xy : value11.xy + sum8;
        }

        if (UseMask1 && !UseMask2 || !UseMask1 && UseMask2)
        {
            value16 = sum7.xy;
        }
        else if (!UseMask2)
        {
            value16 = value11.xy;
        }
    }
    else if (UseMask2)
    {
        if (UseMask1)
        {
            value16 = condition2 ? product11 : sum8;
        }
        else
        {
            value16 = product4.xy;
        }
    }
    else if (UseMask1)
    {
        value16 = product3.xy;
    }

    float value17;

    if (UseProceduralLighting)
    {
        if (UseMask1 && UseMask2)
        {
            value17 = condition2 ? product12 + value11.z : value11.z + sum9;
        }
        else if (UseMask1 || UseMask2)
        {
            value17 = sum7.z;
        }
        else
        {
            value17 = value11.z;
        }
    }
    else if (UseMask2)
    {
        if (UseMask1)
        {
            value17 = condition2 ? product12 : sum9;
        }
        else
        {
            value17 = product4.z;
        }
    }
    else if (UseMask1)
    {
        value17 = product3.z;
    }

    float3 value18;

    if (UseMask1 || UseMask2 || UseProceduralLighting)
    {
        value18 = g_useFreshnel ? lerp(float3(value16, value17), product13, input.texcoord2) : float3(value16, value17);
    }
    else
    {
        value18 = g_useFreshnel ? product13 * input.texcoord2 : 0.0;
    }

    float3 product14 = value18 * input.texcoord3.w;

    output.sv_target0 = float4(lerp(value18.xy, product14.xy + input.texcoord3.xy, sum10),
        lerp(value18.z, product14.z + input.texcoord3.z, sum10), saturate(diffuseMapSample.w));

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = true; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = FXO_BLEND(srcBlend);
            DestBlend = FXO_BLEND(destBlend);
            BlendOp = ADD;
            SrcBlendAlpha = FXO_BLENDALPHA(srcBlend);
            DestBlendAlpha = FXO_BLENDALPHA(destBlend);
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_useMask1, g_useMask2, g_useProceduralLighting);
        PixelShader = compile ps_4_0 fxo_entry1(g_useDistortionForMask1, g_useDistortionForMask2, g_useMask1, g_useMask2, g_useProceduralLighting);
    }
}

