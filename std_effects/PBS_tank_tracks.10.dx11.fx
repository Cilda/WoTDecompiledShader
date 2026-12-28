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
bool g_useGMCamoTexture < bool exposed = true; string name = "Use Gloss/Metallic camouflage texture"; string desc = "false - use specified glossCamo and metallicCamo values per channel, true - use texture"; string groupName = "Repaint Settings"; >;
float4 g_baseColor < bool exposed = true; string name = "Base tank nation color"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_repaintColor1 < bool exposed = true; string name = "Repaint color 1"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintColor2 < bool exposed = true; string name = "Repaint color 2"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintColor3 < bool exposed = true; string name = "Repaint color 3"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintMetallic < bool exposed = true; string name = "Repaint metallic"; string desc = "x - region1, y - region2, z - region3, w - repaint strength (UI TODO)"; string groupName = "Repaint Settings"; > = float4(0.23, 0.23, 0.23, 0.0);
float4 g_repaintGloss < bool exposed = true; string name = "Repaint gloss"; string desc = "x - region1, y - region2, z - region3, w - repaint fading (UI TODO)"; string groupName = "Repaint Settings"; > = float4(0.509, 0.509, 0.509, 0.0);
float g_exclusionImpact < bool exposed = true; string name = "Exclusion impact"; > = 1.0;
bool g_forceCamoUV0 < bool exposed = true; string name = "Force UV0 for camo"; >;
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
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);
bool g_isChassis < bool exposed = true; string name = "Is Chassis"; string groupName = "Dirt Settings"; >;
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;
float4 g_transformParams;
float4 g_transformTextureDRRParams;
float4 g_rotationTextureDRRParams;
float g_physicalTracksPlaneOffset;
bool g_advancedPhysicalTrack;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3, 4];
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
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];
shared selection bool g_physicalTracks = false : [true, false];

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
Texture2D colorIdMap < bool exposed = true; string name = "Color Id Map"; string groupName = "Repaint Settings"; >;
Texture2D exclusionMap < bool exposed = true; string name = "Exclusion Map"; >;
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
Texture2D g_transformTexture;
Texture2D g_rotationTexture;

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

sampler g_rotationSampler = sampler_state
{
    Texture = g_rotationTexture;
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

sampler g_globalDirtNormalSmlSampler = sampler_state
{
    Texture = g_staticDirtNormalMap;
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

sampler g_transformSampler = sampler_state
{
    Texture = g_transformTexture;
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

sampler normalMapSampler = sampler_state
{
    Texture = normalMap;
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
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord10 : TEXCOORD10;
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
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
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
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool PhysicalTracks)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float sum5 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum9 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum10 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product10 = sum11 * (sum7 * sum10 - sum5 * sum9);
    float product11 = sum11 * (sum5 * sum8 - sum6 * sum10);
    float product12 = sum11 * (sum6 * sum9 - sum7 * sum8);

    if (PhysicalTracks)
    {
        output.texcoord0 = input.texcoord0;
    }
    else
    {
        output.texcoord0 = instancingStreamSample.yz + input.texcoord0;
    }

    output.texcoord4.w = 0.0;
    output.texcoord6 = 0.0;
    output.texcoord7 = 0.0;
    output.texcoord10 = 0.0;

    float dotProduct, dotProduct1, dotProduct2, dotProduct3, dotProduct4, dotProduct5, product6, product8, product13;
    float2 direction;
    float3 transformed, value3, transformed1, product7, product9, product14, value4, value2;

    if (PhysicalTracks)
    {
        int2 value1 = value + int2(1, 2);
        float4 instancingStreamSample1 = g_instancingStream.Load(value1.y);
        float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
        float3 sum4 = instancingStreamSample1.xyz * instancingStreamSample.yzx - instancingStreamSample.xyz
            * instancingStreamSample1.yzx;
        float vectorLength = length(sum4.yzx);
        float vectorLength1 = length(instancingStreamSample.xy);
        float2 ratio = instancingStreamSample.xy / vectorLength1;
        float product4 = ratio.x * -1.0;
        float product5 = (g_advancedPhysicalTrack ? vectorLength : vectorLength1) * input.position0.z;

        value2 = g_advancedPhysicalTrack ? sum4 / vectorLength : float3(0.0, 1.0, 0.0);
        value3 = g_advancedPhysicalTrack ? instancingStreamSample1.xyz : float3(0.0, product4, ratio.y);
        value4 = g_advancedPhysicalTrack ? instancingStreamSample.xyz : float3(0.0, -ratio.y, product4);

        float2 value5 = g_advancedPhysicalTrack ? instancingStreamSample2.xz
            : float2(g_physicalTracksPlaneOffset, instancingStreamSample2.x);

        dotProduct3 = dot(float4(input.position0.xy, product5, 1.0), float4(value2.y, value3.x, value4.x, value5.x));
        dotProduct4 = dot(float4(input.position0.xy, product5, 1.0),
            float4(value2.z, value3.y, value4.y, instancingStreamSample2.y));
        dotProduct5 = dot(float4(input.position0.xy, product5, 1.0), float4(value2.x, value3.z, value4.z, value5.y));
        transformed1 = mul(float4(float3(dotProduct3, dotProduct4, dotProduct5), 1.0), g_world).xyz;
    }
    else
    {
        float2 product = g_transformParams.xy * 0.5;
        float sum = product.x + instancingStreamSample.w * g_transformParams.x;
        float sum1 = product.y + g_transformParams.y * g_transformParams.z;
        float4 transformTextureSample = tex2Dlod(g_transformSampler, float4(float2(sum, sum1), 0.0, 0.0));
        float4 rotationTextureSample = tex2Dlod(g_rotationSampler, float4(float2(sum, sum1), 0.0, 0.0));
        float2 product1 = rotationTextureSample.xz * 0.0;
        float sum2 = rotationTextureSample.z - product1.x;
        float2 product2 = rotationTextureSample.xy * 0.0;
        float sum3 = product2.x - rotationTextureSample.y;
        float product3 = rsqrt(dot(float2(sum2, sum3), float2(sum2, sum3))) * (product2.y - product1.y);

        direction = normalize(float2(sum2, sum3));
        dotProduct = dot(input.position0.yzw, float3(direction.x, rotationTextureSample.y, transformTextureSample.y));
        dotProduct1 = dot(input.position0.xzw, float3(1.0, rotationTextureSample.x, transformTextureSample.x));
        dotProduct2 = dot(input.position0.yzw, float3(direction.y, rotationTextureSample.z, transformTextureSample.z));
        transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_world).xyz;
        product6 = product3 * sum7;
        product7 = sum5 * rotationTextureSample.xyz;
        product8 = product3 * sum9;
        product9 = sum10 * rotationTextureSample.xyz;
        product13 = product3 * product11;
        product14 = product12 * rotationTextureSample.xyz;
    }

    float3 value6;

    if (PhysicalTracks)
    {
        value6 = mul(float4(mul(float4(float3(dotProduct3, dotProduct4, dotProduct5), 1.0), g_prevWorld).xyz, 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value6 = mul(float4(mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_prevWorld).xyz, 1.0),
            g_reprojectionMat).xyw;
        output.sv_position0 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    }

    if (PhysicalTracks)
    {
        output.sv_position0 = mul(float4(transformed1, 1.0), g_jitteredViewProjMat);
        output.texcoord1 = normalize(mul(float3(dot(float3(sum6, sum7, sum5), float3(value2.y, value3.x, value4.x)),
            dot(float3(sum6, sum7, sum5), float3(value2.z, value3.y, value4.y)),
            dot(float3(sum6, sum7, sum5), float3(value2.x, value3.z, value4.z))), (float3x3)g_world));
    }
    else
    {
        output.texcoord1 = normalize(mul(float3(product7.x + (sum6 + product6), product7.yz
            + (sum6 * 0.0 + direction * sum7)), (float3x3)g_world));
        output.texcoord2 = normalize(mul(float3(product9.x + (sum8 + product8), product9.yz
            + (sum8 * 0.0 + direction * sum9)), (float3x3)g_world));
    }

    if (PhysicalTracks)
    {
        output.texcoord2 = normalize(mul(float3(dot(float3(sum8, sum9, sum10), float3(value2.y, value3.x, value4.x)),
            dot(float3(sum8, sum9, sum10), float3(value2.z, value3.y, value4.y)),
            dot(float3(sum8, sum9, sum10), float3(value2.x, value3.z, value4.z))), (float3x3)g_world));
        output.texcoord3 = normalize(mul(float3(dot(float3(product10, product11, product12),
            float3(value2.y, value3.x, value4.x)),
            dot(float3(product10, product11, product12), float3(value2.z, value3.y, value4.y)),
            dot(float3(product10, product11, product12), float3(value2.x, value3.z, value4.z))), (float3x3)g_world));
    }
    else
    {
        output.texcoord3 = normalize(mul(float3(product14.x + (product10 + product13), product14.yz
            + (product10 * 0.0 + direction * product11)), (float3x3)g_world));
        output.texcoord4.xyz = transformed;
    }

    if (PhysicalTracks)
    {
        output.texcoord4.xyz = transformed1;
    }

    output.texcoord5 = g_writeGBufferVelocityBranch ? value6 : 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input10 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool EnableDirt, uniform bool UseDetailMetallic)
{
    PS_OUTPUT output;
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float sum2 = (dynamicObject ? 5.0 : 4.0) + (g_isAlive ? 24.0 : 0.0);
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float value1 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float value2 = input10 ? 1.0 : -1.0;
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);

    output.sv_target0.zw = float2(0.0, (applyOverlay ? sum2 + 128.0 : sum2) * 0.003921569);
    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord5.xy / input.texcoord5.z : 0.0, 0.0, 0.0);

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float blended, sum6, sum8, product5, sum10, factor2, sum11, sum12;

    if (EnableDirt)
    {
        blended = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0), input.texcoord4.w);

        float sum5 = 1.0 - abs(dot(normalize(g_cameraPos.xyz - input.texcoord4.xyz), input.texcoord1));
        float product3 = sum5 * sum5;

        sum6 = 1.0 - sum5 * (product3 * product3);

        float sum7 = 1.1 - diffuseMapSample.w;

        sum8 = sum7 * 2.0;

        float product4 = sum8 * sum8;

        product5 = product4 * product4 * 10.0 * g_envDirtColor.w;

        float value3 = g_isChassis ? 0.2 : input.texcoord4.w;
        float2 value4 = min(g_dirtWetParams.xy, float2(1.0, 0.3));
        float value5 = g_isChassis ? value4.y : g_dirtWetParams.y;

        sum10 = 1.0 - saturate((value3 - g_dirtWetParams.x) / value4.x);
        factor2 = saturate(1.0 - value5 * (sum7 * lerp(1.0 - value3, 1.0, value5)) * 20.0);
        sum11 = 1.0 - factor2;
        sum12 = 1.0 - (input.texcoord4.y - g_waterLevelWS) * 5.0;
    }

    float metallicGlossMapY, metallicGlossMapX, value6, sum14, product7;
    float3 diffuseMapXyz;

    if (EnableDirt || UseDetailMetallic)
    {
        float sum3 = 0.8 - metallicGlossMapSample.x;
        float factor = saturate(((UseDetailMetallic ? 0.77 : 0.4) - metallicGlossMapSample.y)
            * (UseDetailMetallic ? 5.0 : 7.0));
        float factor1 = saturate(sum3 * (UseDetailMetallic ? 3.0 : 4.0));
        float2 product = input.texcoord0 * g_detailUVTiling.xy;

        if (UseDetailMetallic)
        {
            float value = sqrt(saturate(metallicGlossMapSample.y - 0.22));
            float3 sum4 = tex2D(metallicDetailMapSampler, product).xyz + float3(0.5, -0.5, -0.5);

            metallicGlossMapY = saturate(lerp(metallicGlossMapSample.y, metallicGlossMapSample.y * sum4.x, factor
                * (saturate(sum3 * 5.0) * value) * 5.0));

            float2 product2 = saturate(1.0 - (metallicGlossMapY - 0.24) * 10.0) * factor1 * sum4.yz;

            metallicGlossMapX = product2.x * 0.35 + metallicGlossMapSample.x;
            diffuseMapXyz = product2.y * 0.11 + diffuseMapSample.xyz;
        }

        if (EnableDirt)
        {
            float2 product1 = product * 0.5;
            float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
                float2(dot(product1, float2(0.866, -0.5)), dot(product1, float2(0.5, 0.866))));

            if (!UseDetailMetallic)
            {
                metallicGlossMapY = metallicGlossMapSample.y;
                metallicGlossMapX = metallicGlossMapSample.x;
            }

            float2 sum9 = staticDirtNormalMapSample.xy * 2.0 - 1.0;

            if (UseDetailMetallic)
            {
                factor1 = saturate((0.8 - metallicGlossMapX) * 4.0);
                factor = saturate((0.4 - metallicGlossMapY) * 7.0);
            }

            float product6 = factor1
                * saturate((saturate(product5 * g_dirtWetParams.y + staticDirtNormalMapSample.w) - factor2) / sum11)
                * factor;
            float factor3 = saturate(metallicGlossMapY * 20.0 - 2.0);

            value6 = g_isChassis ? product6 * factor3 : max(product6 * factor3 - sum10, 0.0) / max(1.0 - sum10, 0.6);

            float value7 = min(value6, 1.0);
            float dotProduct = dot(sum9, sum9);
            float sum13 = sum9.x + sum;
            float3 blended1 = lerp(float3(sum, sum1, value1),
                normalize(float3(sum13, sum9.y + sum1, sqrt(max(1.0 - dotProduct, 0.0)) * value1)), value7);

            if (!UseDetailMetallic)
            {
                diffuseMapXyz = diffuseMapSample.xyz;
            }

            sum14 = 1.0 - metallicGlossMapX;

            float blended2 = lerp(saturate(blended * (sum8 * (value6 + sum14) + 0.1) * 10.0), 1.0, saturate(sum12));

            product7 = blended2 * blended2 * saturate(2.366 - metallicGlossMapY * 5.917);
            sum = blended1.x;
            sum1 = blended1.y;
            value1 = blended1.z;
        }
    }

    output.sv_target1 = float4(normalize(value1 * (value2 * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3)) * 0.5 + 0.5, 1.0 - diffuseMapSample.w);

    if (!EnableDirt)
    {
        output.sv_target2.w = 0.0;
    }
    else
    {
        output.sv_target2.w = value6;
        output.sv_target0.xy = float2(lerp(lerp(metallicGlossMapY, 0.23137255, value6), 0.1689, product7),
            lerp(lerp(metallicGlossMapX, 0.114, value6), (1.0 - value6 * 0.5) * 0.8, product7 * product7));
    }

    if (!EnableDirt)
    {
        if (UseDetailMetallic)
        {
            output.sv_target0.xy = float2(metallicGlossMapY, metallicGlossMapX);
        }
        else
        {
            output.sv_target0.xy = metallicGlossMapSample.yx;
            output.sv_target2.xyz = diffuseMapSample.xyz;
        }

        if (UseDetailMetallic)
        {
            output.sv_target2.xyz = diffuseMapXyz;
        }
    }
    else
    {
        output.sv_target2.xyz = (product7 * (sum6 * (saturate(sum14 * 4.0 - 1.8) * 0.19999999 + 0.7) - 1.0) + 1.0)
            * lerp(diffuseMapXyz, g_envDirtColor.xyz, value6);
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input, uniform bool PhysicalTracks, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);

    output.texcoord0 = input.texcoord0;

    float3 transformed, transformed2;
    float4 transformed1, transformed3;

    if (PhysicalTracks)
    {
        int2 value1 = value + int2(1, 2);
        float4 instancingStreamSample1 = g_instancingStream.Load(value1.y);
        float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
        float3 sum2 = instancingStreamSample1.xyz * instancingStreamSample.yzx - instancingStreamSample.xyz
            * instancingStreamSample1.yzx;
        float vectorLength = length(sum2.yzx);
        float vectorLength1 = length(instancingStreamSample.xy);
        float2 ratio = instancingStreamSample.xy / vectorLength1;
        float product1 = ratio.x * -1.0;
        float product2 = (g_advancedPhysicalTrack ? vectorLength : vectorLength1) * input.position0.z;
        float3 value2 = g_advancedPhysicalTrack ? sum2 / vectorLength : float3(0.0, 1.0, 0.0);
        float3 value3 = g_advancedPhysicalTrack ? instancingStreamSample1.xyz : float3(0.0, product1, ratio.y);
        float3 value4 = g_advancedPhysicalTrack ? instancingStreamSample.xyz : float3(0.0, -ratio.y, product1);
        float2 value5 = g_advancedPhysicalTrack ? instancingStreamSample2.xz
            : float2(g_physicalTracksPlaneOffset, instancingStreamSample2.x);

        transformed2 = mul(float4(float3(dot(float4(input.position0.xy, product2, 1.0),
            float4(value2.y, value3.x, value4.x, value5.x)),
            dot(float4(input.position0.xy, product2, 1.0),
            float4(value2.z, value3.y, value4.y, instancingStreamSample2.y)),
            dot(float4(input.position0.xy, product2, 1.0), float4(value2.x, value3.z, value4.z, value5.y))), 1.0),
            g_world).xyz;
        transformed3 = mul(float4(transformed2, 1.0), g_viewProjMat);
    }
    else
    {
        float2 product = g_transformParams.xy * 0.5;
        float sum = product.x + instancingStreamSample.w * g_transformParams.x;
        float sum1 = product.y + g_transformParams.y * g_transformParams.z;
        float4 rotationTextureSample = tex2Dlod(g_rotationSampler, float4(float2(sum, sum1), 0.0, 0.0));
        float4 transformTextureSample = tex2Dlod(g_transformSampler, float4(float2(sum, sum1), 0.0, 0.0));
        float2 direction = normalize(float2(rotationTextureSample.z - rotationTextureSample.x * 0.0,
            rotationTextureSample.x * 0.0 - rotationTextureSample.y));

        transformed = mul(float4(float3(dot(input.position0.xzw,
            float3(1.0, rotationTextureSample.x, transformTextureSample.x)),
            dot(input.position0.yzw, float3(direction.x, rotationTextureSample.y, transformTextureSample.y)),
            dot(input.position0.yzw, float3(direction.y, rotationTextureSample.z, transformTextureSample.z))), 1.0),
            g_world).xyz;
        transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);
    }

    if (ShadowAlgo == 0)
    {
        float2 value6;

        if (PhysicalTracks)
        {
            value6 = transformed3.zw;
        }
        else
        {
            value6 = transformed1.zw;
        }

        output.sv_position0.z = g_shadowAlgoParams.x * value6.y + value6.x;
    }
    else if (PhysicalTracks)
    {
        output.sv_position0.z = transformed3.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }

    if (!PhysicalTracks)
    {
        output.sv_position0.xyw = transformed1.xyw;
    }
    else
    {
        output.sv_position0.xyw = transformed3.xyw;
    }

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else if (PhysicalTracks)
    {
        output.texcoord1.xyz = mul(float4(transformed2, 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(transformed, 1.0), g_asmIndexTexMat).xyz;
    }

    if (!PhysicalTracks)
    {
        output.texcoord1.w = transformed1.z;
    }
    else
    {
        output.texcoord1.w = transformed3.z;
    }

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_1 output;

    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else if (ShadowAlgo == 2)
    {
        output.sv_target0 = 1.0;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }

    if (AlphaTestEnable)
    {
        float4 normalMapSample = tex2D(normalMapSampler, input.texcoord0);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ShadowAlgo == 4)
    {
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
        float2 sum = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
            + asmIndexTextureSample.xy;
        float sum1 = asmIndexTextureSample.z + input.texcoord1.z;

        if (sum1 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum, 0.0, 0.0)).x + 0.004
            && 0.0 < asmIndexTextureSample.w)
        {
            discard;
        }
    }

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
        VertexShader = compile vs_4_0 fxo_entry0(g_physicalTracks);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enableDirt, g_useDetailMetallic);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 1.0 : 0.0;
            DepthFunc = LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = g_shadowColorWriteMask;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_physicalTracks, g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, g_shadowAlgo);
    }
}

