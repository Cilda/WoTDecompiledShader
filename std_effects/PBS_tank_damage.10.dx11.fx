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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
float4 g_projectionDecal1Tint < bool exposed = true; string name = "Tint Color"; string groupName = "Decals Settings.Decal 1"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_projectionDecal1PosDoubleSided < bool exposed = true; string name = "Position (x, y, z) / Double Sided (w - 0 or 1)"; string desc = "Decal position in object space"; string groupName = "Decals Settings.Decal 1"; >;
float4 g_projectionDecal1ScaleMaxAngleCos < bool exposed = true; string name = "Scale (x, y, z) / Max Angle Cosine (w)"; string desc = "Decal scale in decals local space / Cosine of max angle that allows projection"; string groupName = "Decals Settings.Decal 1"; > = float4(1.0, 10.0, 2.0, 1.0);
float4 g_projectionDecal1RotationQuaternion < bool exposed = true; string name = "Rotation"; string desc = "Decal rotation quaternion"; string groupName = "Decals Settings.Decal 1"; > = float4(0.0, 0.0, 0.0, 1.0);
bool g_decalUseEmission1 < bool exposed = true; string name = "Use emission"; string groupName = "Decals Settings.Decal 1"; >;
float g_decalForwardEmissionBrightness1 < bool exposed = true; string name = "Forward emission brightness"; string groupName = "Decals Settings.Decal 1"; > = 1.0;
float g_decalDeferredEmissionBrightness1 < bool exposed = true; string name = "Forward deferred brightness"; string groupName = "Decals Settings.Decal 1"; > = 1.0;
float g_decalEmissionAnimationSpeed1 < bool exposed = true; string name = "Emission animation speed"; string groupName = "Decals Settings.Decal 1"; > = 1.0;
float4 g_projectionDecal2Tint < bool exposed = true; string name = "Tint Color"; string groupName = "Decals Settings.Decal 2"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_projectionDecal2PosDoubleSided < bool exposed = true; string name = "Position (x, y, z) / Double Sided (w - 0 or 1)"; string desc = "Decal position in object space"; string groupName = "Decals Settings.Decal 2"; >;
float4 g_projectionDecal2ScaleMaxAngleCos < bool exposed = true; string name = "Scale (x, y, z) / Max Angle Cosine (w)"; string desc = "Decal scale in decals local space / Cosine of max angle that allows projection"; string groupName = "Decals Settings.Decal 2"; > = float4(1.0, 10.0, 2.0, 1.0);
float4 g_projectionDecal2RotationQuaternion < bool exposed = true; string name = "Rotation"; string desc = "Decal rotation quaternion"; string groupName = "Decals Settings.Decal 2"; > = float4(0.0, 0.0, 0.0, 1.0);
bool g_decalUseEmission2 < bool exposed = true; string name = "Use emission"; string groupName = "Decals Settings.Decal 2"; >;
float g_decalForwardEmissionBrightness2 < bool exposed = true; string name = "Forward emission brightness"; string groupName = "Decals Settings.Decal 2"; > = 1.0;
float g_decalDeferredEmissionBrightness2 < bool exposed = true; string name = "Forward deferred brightness"; string groupName = "Decals Settings.Decal 2"; > = 1.0;
float g_decalEmissionAnimationSpeed2 < bool exposed = true; string name = "Emission animation speed"; string groupName = "Decals Settings.Decal 2"; > = 1.0;
float4 g_projectionDecal3Tint < bool exposed = true; string name = "Tint Color"; string groupName = "Decals Settings.Decal 3"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_projectionDecal3PosDoubleSided < bool exposed = true; string name = "Position (x, y, z) / Double Sided (w - 0 or 1)"; string desc = "Decal position in object space"; string groupName = "Decals Settings.Decal 3"; >;
float4 g_projectionDecal3ScaleMaxAngleCos < bool exposed = true; string name = "Scale (x, y, z) / Max Angle Cosine (w)"; string desc = "Decal scale in decals local space / Cosine of max angle that allows projection"; string groupName = "Decals Settings.Decal 3"; > = float4(1.0, 10.0, 2.0, 1.0);
float4 g_projectionDecal3RotationQuaternion < bool exposed = true; string name = "Rotation"; string desc = "Decal rotation quaternion"; string groupName = "Decals Settings.Decal 3"; > = float4(0.0, 0.0, 0.0, 1.0);
bool g_decalUseEmission3 < bool exposed = true; string name = "Use emission"; string groupName = "Decals Settings.Decal 3"; >;
float g_decalForwardEmissionBrightness3 < bool exposed = true; string name = "Forward emission brightness"; string groupName = "Decals Settings.Decal 3"; > = 1.0;
float g_decalDeferredEmissionBrightness3 < bool exposed = true; string name = "Forward deferred brightness"; string groupName = "Decals Settings.Decal 3"; > = 1.0;
float g_decalEmissionAnimationSpeed3 < bool exposed = true; string name = "Emission animation speed"; string groupName = "Decals Settings.Decal 3"; > = 1.0;
bool g_isAlive < bool exposed = true; > = true;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 g_clampXYLocalCoords < bool exposed = true; string groupName = "Clamp"; string xName = "Min X"; string yName = "Max X"; string zName = "Min Y"; string wName = "Max Y"; string xyzwControl = "Slider"; float4 xyzwRange = {-10, 10, 0.1, 2}; > = float4(-5.0, 5.0, 2.0, 8.0);
float4 g_clampThresholdGlowDepthSettings < bool exposed = true; string xGroupName = "Clamp"; string yGroupName = "Material Settings.Shading"; string zGroupName = "Depth"; string wGroupName = "Depth"; string xName = "Threshold"; string yName = "Glow"; string zName = "X Depth Weight"; string wName = "Y Depth Weight"; string xyzwControl = "Slider"; float4 xRange = {0, 1, 0.1, 2}; float4 yRange = {0, 100, 0.5, 2}; float4 zRange = {0, 1, 0.5, 2}; float4 wRange = {0, 1, 0.5, 2}; > = float4(0.9, 50.0, 12.0, 8.0);
float g_ditherValue < bool exposed = true; string name = "Dither Value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 1, 0.001, 3}; > = 1.0;
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);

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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection int g_enabledProjectionDecalsCount < bool exposed = true; string name = "Enabled decals count"; string groupName = "Decals Settings"; > = 0 : [0, 1, 2, 3];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];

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
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_GMM"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_GM.png;*_GM.tga;*_GM.dds"; >;
Texture2D excludeMaskAndAOMap < bool exposed = true; string name = "AO and Exclude Mask Map"; string desc = "The exclude mask and AO map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_AO"; string fileFilter = "*_AO.png;*_AO.tga;*_AO.dds"; >;
Texture2D g_projectionDecalMap1 < bool exposed = true; string name = "Decal Texture"; string groupName = "Decals Settings.Decal 1"; >;
Texture2D g_projectionDecalGMMap1 < bool exposed = true; string name = "Decal Gloss"; string groupName = "Decals Settings.Decal 1"; >;
Texture2D g_decalEmissionMap1 < bool exposed = true; string name = "Emission map"; string groupName = "Decals Settings.Decal 1"; >;
Texture2D g_decalEmissionPatternMap1 < bool exposed = true; string name = "Emission pattern map"; string groupName = "Decals Settings.Decal 1"; >;
Texture2D g_projectionDecalMap2 < bool exposed = true; string name = "Decal Texture"; string groupName = "Decals Settings.Decal 2"; >;
Texture2D g_projectionDecalGMMap2 < bool exposed = true; string name = "Decal Gloss"; string groupName = "Decals Settings.Decal 2"; >;
Texture2D g_decalEmissionMap2 < bool exposed = true; string name = "Emission map"; string groupName = "Decals Settings.Decal 2"; >;
Texture2D g_decalEmissionPatternMap2 < bool exposed = true; string name = "Emission pattern map"; string groupName = "Decals Settings.Decal 2"; >;
Texture2D g_projectionDecalMap3 < bool exposed = true; string name = "Decal Texture"; string groupName = "Decals Settings.Decal 3"; >;
Texture2D g_projectionDecalGMMap3 < bool exposed = true; string name = "Decal Gloss"; string groupName = "Decals Settings.Decal 3"; >;
Texture2D g_decalEmissionMap3 < bool exposed = true; string name = "Emission map"; string groupName = "Decals Settings.Decal 3"; >;
Texture2D g_decalEmissionPatternMap3 < bool exposed = true; string name = "Emission pattern map"; string groupName = "Decals Settings.Decal 3"; >;
Texture2D metallicDetailMap < bool exposed = true; string name = "Metallic Detail Map"; string desc = "The detail map for metallic"; string groupName = "Detail Settings"; >;

SamplerState SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
sampler g_projectionDecalGMMap1Sampler = sampler_state
{
    Texture = g_projectionDecalGMMap1;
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

sampler g_projectionDecalGMMap2Sampler = sampler_state
{
    Texture = g_projectionDecalGMMap2;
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

sampler g_projectionDecalGMMap3Sampler = sampler_state
{
    Texture = g_projectionDecalGMMap3;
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

sampler g_projectionDecalMap1Sampler = sampler_state
{
    Texture = g_projectionDecalMap1;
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

sampler g_projectionDecalMap2Sampler = sampler_state
{
    Texture = g_projectionDecalMap2;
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

sampler g_projectionDecalMap3Sampler = sampler_state
{
    Texture = g_projectionDecalMap3;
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

sampler metallicDetailMapSampler = sampler_state
{
    Texture = metallicDetailMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord6 : TEXCOORD6;
    float3 texcoord7 : TEXCOORD7;
    float4 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
    float4 sv_target3 : SV_Target3;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int EnabledProjectionDecalsCount)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float3 direction = normalize(g_cameraPos.xyz - transformed);
    float sum = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float product = sum2 * sum5;
    float product1 = sum * sum6;
    float sum7 = sum6 * sum2 - sum1 * sum4;
    float3 direction1 = normalize(mul(float3(sum3 * sum7, sum3 * (sum4 * sum - product), sum3
        * (sum5 * sum1 - product1)), (float3x3)g_world));
    float3 direction2 = normalize(mul(float3(sum, sum1, sum2), (float3x3)g_world));
    float3 sum8 = (direction2 * (dot(direction2, direction) * g_clampThresholdGlowDepthSettings.z)
        + dot(direction1, direction) * g_clampThresholdGlowDepthSettings.w * direction1) * input.color0.w + transformed;
    float3 sum9 = g_clampXYLocalCoords.x * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.z + g_world[3].xyz;
    float3 sum10 = g_clampXYLocalCoords.y * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.w + g_world[3].xyz;
    float3 value = input.color0.w >= g_clampThresholdGlowDepthSettings.x
        ? min(max(sum9, sum10), max(sum8, min(sum9, sum10))) : sum8;

    output.sv_position0 = mul(float4(value, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum5, sum6, sum4), (float3x3)g_world));
    output.texcoord2 = direction2;
    output.texcoord3 = direction1;
    output.texcoord4 = g_writeGBufferVelocityBranch
        ? mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw : 0.0;
    output.texcoord6 = input.color0;
    output.texcoord7 = value;

    float sum35, sum40, sum43, dotProduct2, value2, sum44, ratio3, sum52, sum57, sum60, dotProduct4, value3, sum61,
        ratio5, sum42, sum59;
    float2 sum37, sum54;

    if (EnabledProjectionDecalsCount != 0)
    {
        float2 product2 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float sum11 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product2.y;
        float sum12 = product2.y + product2.x;
        float sum13 = sum12 * 2.0;
        float sum14 = sum11 * 2.0;
        float3 product3 = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float sum15 = 1.0 - (product3.y + product3.x) * 2.0;
        float2 product4 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum16 = product4.yyx + product3;
        float sum17 = product4.x - product3.z;
        float sum18 = sum17 * 2.0;
        float sum19 = sum16.z * 2.0;
        float2 sum20 = 1.0 - sum16.xy * 2.0;
        float2 ratio = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float product5 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float product6 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum21 = product6 - product5;
        float sum22 = product6 + product5;
        float sum23 = sum22 * 2.0;
        float sum24 = sum21 * 2.0;
        float sum25 = dot(float4(input.position0.xyz, 1.0),
            float4(sum20.y * ratio.x, sum24 * ratio.x, sum13 * ratio.x, ratio.x
            * -dot(float3(sum20.y, sum24, sum13), g_projectionDecal1PosDoubleSided.xyz))) * 0.5 + 0.5;
        float sum26 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum14 * ratio.y, -sum19 * ratio.y, -sum15 * ratio.y,
            -dot(float3(-sum14, -sum19, -sum15), g_projectionDecal1PosDoubleSided.xyz) * ratio.y)) * 0.5;
        float3 direction3 = normalize(float3(sum5, sum6, sum4));
        float dotProduct = dot(float3(sum23, sum20.x, sum18), g_projectionDecal1PosDoubleSided.xyz);
        float dotProduct1 = dot(-normalize(float3(sum23, sum20.x, sum18)), direction3);
        float value1 = 0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct1) : dotProduct1;
        float sum27 = 1.0 - g_projectionDecal1ScaleMaxAngleCos.w;
        float ratio1 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;

        if (EnabledProjectionDecalsCount >= 2)
        {
            float2 product7 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
            float sum28 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product7.y;
            float sum29 = product7.y + product7.x;
            float sum30 = sum29 * 2.0;
            float sum31 = sum28 * 2.0;
            float3 product8 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
            float sum32 = 1.0 - (product8.y + product8.x) * 2.0;
            float2 product9 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
            float3 sum33 = product9.yyx + product8;
            float sum34 = product9.x - product8.z;

            sum35 = sum34 * 2.0;

            float sum36 = sum33.z * 2.0;

            sum37 = 1.0 - sum33.xy * 2.0;

            float2 ratio2 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
            float product10 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
            float product11 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
            float sum38 = product11 - product10;
            float sum39 = product11 + product10;

            sum40 = sum39 * 2.0;

            float sum41 = sum38 * 2.0;

            sum42 = dot(float4(input.position0.xyz, 1.0),
                float4(sum37.y * ratio2.x, sum41 * ratio2.x, sum30 * ratio2.x, ratio2.x
                * -dot(float3(sum37.y, sum41, sum30), g_projectionDecal2PosDoubleSided.xyz))) * 0.5 + 0.5;
            sum43 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                float4(-sum31 * ratio2.y, -sum36 * ratio2.y, -sum32 * ratio2.y,
                -dot(float3(-sum31, -sum36, -sum32), g_projectionDecal2PosDoubleSided.xyz) * ratio2.y)) * 0.5;
            dotProduct2 = dot(float3(sum40, sum37.x, sum35), g_projectionDecal2PosDoubleSided.xyz);

            float dotProduct3 = dot(-normalize(float3(sum40, sum37.x, sum35)), direction3);

            value2 = 0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct3) : dotProduct3;
            sum44 = 1.0 - g_projectionDecal2ScaleMaxAngleCos.w;
            ratio3 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;

            if (EnabledProjectionDecalsCount == 3)
            {
                float2 product12 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
                float sum45 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z
                    - product12.y;
                float sum46 = product12.y + product12.x;
                float sum47 = sum46 * 2.0;
                float sum48 = sum45 * 2.0;
                float3 product13 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
                float sum49 = 1.0 - (product13.y + product13.x) * 2.0;
                float2 product14 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
                float3 sum50 = product14.yyx + product13;
                float sum51 = product14.x - product13.z;

                sum52 = sum51 * 2.0;

                float sum53 = sum50.z * 2.0;

                sum54 = 1.0 - sum50.xy * 2.0;

                float2 ratio4 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
                float product15 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
                float product16 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
                float sum55 = product16 - product15;
                float sum56 = product16 + product15;

                sum57 = sum56 * 2.0;

                float sum58 = sum55 * 2.0;

                sum59 = dot(float4(input.position0.xyz, 1.0),
                    float4(sum54.y * ratio4.x, sum58 * ratio4.x, sum47 * ratio4.x, ratio4.x
                    * -dot(float3(sum54.y, sum58, sum47), g_projectionDecal3PosDoubleSided.xyz))) * 0.5 + 0.5;
                sum60 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                    float4(-sum48 * ratio4.y, -sum53 * ratio4.y, -sum49 * ratio4.y,
                    -dot(float3(-sum48, -sum53, -sum49), g_projectionDecal3PosDoubleSided.xyz) * ratio4.y)) * 0.5;
                dotProduct4 = dot(float3(sum57, sum54.x, sum52), g_projectionDecal3PosDoubleSided.xyz);

                float dotProduct5 = dot(-normalize(float3(sum57, sum54.x, sum52)), direction3);

                value3 = 0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct5) : dotProduct5;
                sum61 = 1.0 - g_projectionDecal3ScaleMaxAngleCos.w;
                ratio5 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
            }
        }

        output.texcoord9 = float4(sum25, sum26,
            dot(float4(input.position0.xyz, 1.0),
            float4(sum23 * ratio1, sum20.x * ratio1, sum18 * ratio1,
            dot(float2(-dotProduct, 1.0), float2(ratio1, 0.5)))), value1 >= sum27 ? 1.0 : 0.0);
    }
    else
    {
        output.texcoord9 = 0.0;
    }

    if (EnabledProjectionDecalsCount <= 1)
    {
        output.texcoord10 = 0.0;
    }
    else
    {
        output.texcoord10 = float4(sum42, sum43,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio3 * sum40, sum37.x * ratio3, ratio3 * sum35,
            dot(float2(-dotProduct2, 1.0), float2(ratio3, 0.5)))), value2 >= sum44 ? 1.0 : 0.0);
    }

    if (EnabledProjectionDecalsCount != 3)
    {
        output.texcoord11 = 0.0;
    }
    else
    {
        output.texcoord11 = float4(sum59, sum60,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio5 * sum57, sum54.x * ratio5, ratio5 * sum52,
            dot(float2(-dotProduct4, 1.0), float2(ratio5, 0.5)))), value3 >= sum61 ? 1.0 : 0.0);
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input11 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int EnabledProjectionDecalsCount, uniform bool UseDetailMetallic)
{
    PS_OUTPUT output;
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float sum2 = (dynamicObject ? 5.0 : 4.0) + (g_isAlive ? 24.0 : 0.0);
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float3 sum6 = sum * input.texcoord2 + sum1 * input.texcoord3;
    float sum7 = 1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);

    output.sv_target0.zw = float2(0.0, (applyOverlay ? sum2 + 128.0 : sum2) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(sum7) * ((input11 ? 1.0 : -1.0) * input.texcoord1) + sum6) * 0.5 + 0.5,
        1.0 - excludeMaskAndAOMapSample.y);
    output.sv_target2.w = 0.0;
    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord4.xy / input.texcoord4.z : 0.0, 0.0, 0.0);

    if (AlphaTestEnable)
    {
        float product = frac(frac(dot(input.sv_position0.xy, float2(0.06711056, 0.00583715))) * 52.982918)
            * g_ditherValue;

        if ((1.0 - (g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) >= product ? 0.0 : 1.0)
            - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float product1, product4, product6;
    float3 factor, factor3, factor5;
    float4 projectionDecalMap1Sample, projectionDecalMap2Sample, projectionDecalMap3Sample;

    if (EnabledProjectionDecalsCount != 0)
    {
        bool3 condition = 0.0 < input.texcoord9.xyz;
        bool3 condition1 = input.texcoord9.xyz < 1.0;

        factor = saturate(input.texcoord9.xyw);
        product1 = (condition1.z && condition.z && condition1.y && condition.y && condition.x && condition1.x ? 1.0
            : 0.0) * factor.z;
        projectionDecalMap1Sample = tex2D(g_projectionDecalMap1Sampler, factor.xy);

        if (EnabledProjectionDecalsCount == 3)
        {
            bool3 condition2 = 0.0 < input.texcoord11.xyz;
            bool3 condition3 = input.texcoord11.xyz < 1.0;

            factor5 = saturate(input.texcoord11.xyw);
            product6 = (condition3.z && condition2.z && condition3.y && condition2.y && condition2.x && condition3.x
                ? 1.0 : 0.0) * factor5.z;
            projectionDecalMap3Sample = tex2D(g_projectionDecalMap3Sampler, factor5.xy);
        }

        if (EnabledProjectionDecalsCount >= 2)
        {
            bool3 condition4 = 0.0 < input.texcoord10.xyz;
            bool3 condition5 = input.texcoord10.xyz < 1.0;

            factor3 = saturate(input.texcoord10.xyw);
            product4 = (condition5.z && condition4.z && condition5.y && condition4.y && condition4.x && condition5.x
                ? 1.0 : 0.0) * factor3.z;
            projectionDecalMap2Sample = tex2D(g_projectionDecalMap2Sampler, factor3.xy);
        }
    }

    float metallicGlossMapY, metallicGlossMapX;
    float3 diffuseMapXyz;

    if (UseDetailMetallic)
    {
        float sum3 = metallicGlossMapSample.y - 0.22;
        float3 factor1 = saturate((float3(0.8, 0.77, 0.8) - metallicGlossMapSample.xyx) * float3(5.0, 5.0, 3.0));
        float3 sum4 = tex2D(metallicDetailMapSampler, input.texcoord0 * g_detailUVTiling.xy).xyz
            + float3(0.5, -0.5, -0.5);

        metallicGlossMapY = saturate(lerp(metallicGlossMapSample.y, metallicGlossMapSample.y * sum4.x, factor1.y
            * (factor1.x * sqrt(saturate(sum3))) * 5.0));

        float2 product2 = saturate(1.0 - (metallicGlossMapY - 0.24) * 10.0) * factor1.z * sum4.yz;

        metallicGlossMapX = product2.x * 0.35 + metallicGlossMapSample.x;
        diffuseMapXyz = product2.y * 0.11 + diffuseMapSample.xyz;
    }
    else if (EnabledProjectionDecalsCount != 0)
    {
        metallicGlossMapY = metallicGlossMapSample.y;
        metallicGlossMapX = metallicGlossMapSample.x;
    }

    float product7;
    float2 blended, blended1;
    float3 blended2, blended3;

    if (EnabledProjectionDecalsCount != 0)
    {
        float sum5 = (metallicGlossMapX < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
        float product3 = excludeMaskAndAOMapSample.x
            * (saturate(sum5 * g_projectionDecal1Tint.w) * projectionDecalMap1Sample.w);
        float factor2 = saturate((product3 * product1 - 0.4) * 4.9999995);

        blended = lerp(float2(metallicGlossMapX, metallicGlossMapY),
            tex2D(g_projectionDecalGMMap1Sampler, factor.xy).xy, factor2 * factor2 * (3.0 - factor2 * 2.0));

        if (!UseDetailMetallic)
        {
            diffuseMapXyz = diffuseMapSample.xyz;
        }

        blended2 = lerp(diffuseMapXyz, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, product1 * product3);

        if (EnabledProjectionDecalsCount >= 2)
        {
            float product5 = excludeMaskAndAOMapSample.x
                * (saturate(sum5 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);
            float factor4 = saturate((product5 * product4 - 0.4) * 4.9999995);

            blended1 = lerp(blended, tex2D(g_projectionDecalGMMap2Sampler, factor3.xy).xy, factor4 * factor4
                * (3.0 - factor4 * 2.0));
            blended3 = lerp(blended2, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, product4 * product5);

            if (EnabledProjectionDecalsCount == 3)
            {
                product7 = excludeMaskAndAOMapSample.x
                    * (saturate(sum5 * g_projectionDecal3Tint.w) * projectionDecalMap3Sample.w);

                float factor6 = saturate((product7 * product6 - 0.4) * 4.9999995);

                output.sv_target0.xy = lerp(blended1.yx, tex2D(g_projectionDecalGMMap3Sampler, factor5.xy).yx, factor6
                    * factor6 * (3.0 - factor6 * 2.0));
            }
        }
    }
    else if (UseDetailMetallic)
    {
        output.sv_target0.xy = float2(metallicGlossMapY, metallicGlossMapX);
    }

    if (EnabledProjectionDecalsCount == 1)
    {
        output.sv_target0.xy = blended.yx;
    }
    else if (EnabledProjectionDecalsCount == 2)
    {
        output.sv_target0.xy = blended1.yx;
    }
    else if (EnabledProjectionDecalsCount == 0)
    {
        if (!UseDetailMetallic)
        {
            output.sv_target0.xy = metallicGlossMapSample.yx;
            output.sv_target2.xyz = diffuseMapSample.xyz;
        }
        else
        {
            output.sv_target2.xyz = diffuseMapXyz;
        }
    }

    if (EnabledProjectionDecalsCount == 1)
    {
        output.sv_target2.xyz = blended2;
    }
    else if (EnabledProjectionDecalsCount == 2)
    {
        output.sv_target2.xyz = blended3;
    }
    else if (EnabledProjectionDecalsCount == 3)
    {
        output.sv_target2.xyz = lerp(blended3, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, product7
            * product6);
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x;
    int value1 = value + g_instancingParams.y;
    int3 value2 = value1 + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value1);
    float4 instancingStreamSample1 = g_instancingStream.Load(value2.z);
    float4 instancingStreamSample2 = g_instancingStream.Load(value2.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.y);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample2.x, instancingStreamSample3.x,
        instancingStreamSample1.x));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample2.y, instancingStreamSample3.y,
        instancingStreamSample1.y));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample2.z, instancingStreamSample3.z,
        instancingStreamSample1.z));
    float3 direction = normalize(float3(g_cameraPos.x - dotProduct, g_cameraPos.y - dotProduct1, g_cameraPos.z
        - dotProduct2));
    float sum = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum7 = sum6 * sum2 - sum1 * sum4;
    float sum8 = sum4 * sum - sum2 * sum5;
    float sum9 = sum5 * sum1 - sum * sum6;
    float3 direction1 = normalize(sum3 * sum9 * instancingStreamSample3.xyz
        + (sum3 * sum7 * instancingStreamSample.xyz + instancingStreamSample2.xyz * (sum3 * sum8)));
    float3 direction2 = normalize(sum2 * instancingStreamSample3.xyz
        + (sum * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum1));
    float3 product = (direction2 * (dot(direction2, direction) * g_clampThresholdGlowDepthSettings.z)
        + dot(direction1, direction) * g_clampThresholdGlowDepthSettings.w * direction1) * input.color0.w;
    float sum10 = product.x + dotProduct;
    float sum11 = product.y + dotProduct1;
    float sum12 = product.z + dotProduct2;
    float3 sum13 = g_clampXYLocalCoords.x * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.z + g_world[3].xyz;
    float3 sum14 = g_clampXYLocalCoords.y * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.w + g_world[3].xyz;
    float3 value3 = min(sum13, sum14);
    float3 value4 = max(sum13, sum14);
    bool condition = input.color0.w >= g_clampThresholdGlowDepthSettings.x;
    float value5 = condition ? min(value4.x, max(sum10, value3.x)) : sum10;
    float value6 = condition ? min(value4.y, max(sum11, value3.y)) : sum11;
    float value7 = condition ? min(value4.z, max(sum12, value3.z)) : sum12;
    int value8 = value + ((g_instancingParams.z << 2) + g_instancingParams.y);
    float4 instancingStreamSample4 = g_instancingStream.Load(value8);
    int3 value9 = value8 + int3(1, 2, 3);
    float4 instancingStreamSample5 = g_instancingStream.Load(value9.x);
    float4 instancingStreamSample6 = g_instancingStream.Load(value9.y);
    float4 instancingStreamSample7 = g_instancingStream.Load(value9.z);

    output.sv_position0 = mul(float4(float3(value5, value6, value7), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(sum4 * instancingStreamSample3.xyz
        + (sum5 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum6));
    output.texcoord2 = direction2;
    output.texcoord3 = direction1;
    output.texcoord4 = g_writeGBufferVelocityBranch
        ? mul(float4(float3(dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.x, instancingStreamSample5.x, instancingStreamSample6.x,
        instancingStreamSample7.x)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.y, instancingStreamSample5.y, instancingStreamSample6.y,
        instancingStreamSample7.y)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.z, instancingStreamSample5.z, instancingStreamSample6.z,
        instancingStreamSample7.z))), 1.0), g_reprojectionMat).xyw : 0.0;
    output.texcoord6 = input.color0;
    output.texcoord7 = float3(value5, value6, value7);
    output.texcoord9 = 0.0;
    output.texcoord10 = 0.0;
    output.texcoord11 = 0.0;

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_enabledProjectionDecalsCount);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enabledProjectionDecalsCount, g_useDetailMetallic);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enabledProjectionDecalsCount, g_useDetailMetallic);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_edgeDrawerModelDrawMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_edgeDrawerModelDrawMode == 2) ? 0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_edgeDrawerModelDrawMode == 0 || g_edgeDrawerModelDrawMode == 3) ? GREATER : LESS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 7;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

