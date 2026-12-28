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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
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
float4 g_crashUVTiling < bool exposed = true; string name = "Crash Tile Map UV"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(3.0, 3.0, 0.0, 0.0);
bool g_isAlive < bool exposed = true; > = true;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);
bool g_isChassis < bool exposed = true; string name = "Is Chassis"; string groupName = "Dirt Settings"; >;
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;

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
selection bool g_useRepaint < bool exposed = true; string name = "Enable"; string groupName = "Repaint Settings"; > = false : [true, false];
selection bool g_useOldCamoDetail < bool exposed = true; string name = "Use old camo detail"; string groupName = "Repaint Settings"; > = false : [true, false];
selection int g_enabledProjectionDecalsCount < bool exposed = true; string name = "Enabled decals count"; string groupName = "Decals Settings"; > = 0 : [0, 1, 2, 3];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_useDetailMetallic = false : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];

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
Texture2D crashTileMap < bool exposed = true; string name = "Crash Tile Map"; string desc = "The crash tile map"; string groupName = "Detail Settings"; >;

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
sampler colorIdMapSampler = sampler_state
{
    Texture = colorIdMap;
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

sampler g_crashTileSmlSampler = sampler_state
{
    Texture = crashTileMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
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
    float4 texcoord0 : TEXCOORD0;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool EnableDirt, uniform int EnabledProjectionDecalsCount)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world, input.position0) * input.blendweight0.x + dot(world3, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world1, input.position0) * input.blendweight0.x + dot(world4, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world2, input.position0) * input.blendweight0.x + dot(world5, input.position0) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat);
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum9 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum10 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float value3;

    if (EnabledProjectionDecalsCount == 0)
    {
        value3 = dot(world.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value3 = dot(world.xyz, float3(sum5, sum6, sum4));
    }

    float value4;

    if (EnabledProjectionDecalsCount == 0)
    {
        value4 = dot(world1.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value4 = dot(world1.xyz, float3(sum5, sum6, sum4));
    }

    float value5;

    if (EnabledProjectionDecalsCount == 0)
    {
        value5 = dot(world2.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value5 = dot(world2.xyz, float3(sum5, sum6, sum4));
    }

    float value6;

    if (EnabledProjectionDecalsCount == 0)
    {
        value6 = dot(world3.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value6 = dot(world3.xyz, float3(sum5, sum6, sum4));
    }

    float value7;

    if (EnabledProjectionDecalsCount == 0)
    {
        value7 = dot(world4.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value7 = dot(world4.xyz, float3(sum5, sum6, sum4));
    }

    float value8;

    if (EnabledProjectionDecalsCount == 0)
    {
        value8 = dot(world5.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value8 = dot(world5.xyz, float3(sum5, sum6, sum4));
    }

    float product = value6 * input.blendweight0.y;
    float product1 = value7 * input.blendweight0.y;
    float product2 = value8 * input.blendweight0.y;
    float value9;

    if (EnabledProjectionDecalsCount == 0)
    {
        value9 = dot(world6.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value9 = dot(world6.xyz, float3(sum5, sum6, sum4));
    }

    float value10;

    if (EnabledProjectionDecalsCount == 0)
    {
        value10 = dot(world7.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value10 = dot(world7.xyz, float3(sum5, sum6, sum4));
    }

    float value11;

    if (EnabledProjectionDecalsCount == 0)
    {
        value11 = dot(world8.zxy, float3(sum4, sum5, sum6));
    }
    else
    {
        value11 = dot(world8.xyz, float3(sum5, sum6, sum4));
    }

    float sum11 = dot(world.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum12 = dot(world1.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum13 = dot(world2.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float product3 = sum10 * (sum6 * sum9 - sum4 * sum8);
    float product4 = sum10 * (sum4 * sum7 - sum5 * sum9);
    float product5 = sum10 * (sum5 * sum8 - sum6 * sum7);
    float sum14 = dot(world.xyz, float3(product3, product4, product5)) * input.blendweight0.x
        + dot(world3.xyz, float3(product3, product4, product5)) * input.blendweight0.y;
    float sum15 = dot(world1.xyz, float3(product3, product4, product5)) * input.blendweight0.x
        + dot(world4.xyz, float3(product3, product4, product5)) * input.blendweight0.y;
    float sum16 = dot(world2.xyz, float3(product3, product4, product5)) * input.blendweight0.x
        + dot(world5.xyz, float3(product3, product4, product5)) * input.blendweight0.y;
    float3 value15;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value12 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value13 = value12.xxyy + int4(1, 2, 1, 2);
        int2 value14 = value12.z + int2(1, 2);
        float sum17 = dot(g_world[value12.x], input.position0) * input.blendweight0.x
            + dot(g_world[value12.y], input.position0) * input.blendweight0.y;
        float sum18 = dot(g_world[value13.x], input.position0) * input.blendweight0.x
            + dot(g_world[value13.z], input.position0) * input.blendweight0.y;
        float sum19 = dot(g_world[value13.y], input.position0) * input.blendweight0.x
            + dot(g_world[value13.w], input.position0) * input.blendweight0.y;

        value15 = -mul(float4(float3(dot(g_world[value12.z], input.position0) * sum + sum17,
            dot(g_world[value14.x], input.position0) * sum + sum18, dot(g_world[value14.y], input.position0) * sum
            + sum19), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value15 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(float3(value9 * sum + (value3 * input.blendweight0.x + product), value10 * sum
        + (value4 * input.blendweight0.x + product1), value11 * sum + (value5 * input.blendweight0.x + product2)));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum7, sum8, sum9)) * sum + sum11,
        dot(world7.xyz, float3(sum7, sum8, sum9)) * sum + sum12, dot(world8.xyz, float3(sum7, sum8, sum9)) * sum
        + sum13));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(product3, product4, product5)) * sum + sum14,
        dot(world7.xyz, float3(product3, product4, product5)) * sum + sum15,
        dot(world8.xyz, float3(product3, product4, product5)) * sum + sum16));
    output.texcoord4.xyz = float3(sum1, sum2, sum3);

    if (!EnableDirt)
    {
        output.texcoord4.w = transformed.w;
    }
    else
    {
        output.texcoord4.w = saturate((input.position0.y + g_tankSize.z - g_tankSize.x)
            / (g_tankSize.y - g_tankSize.x));
    }

    output.texcoord5 = value15;

    float dotProduct4, dotProduct5, dotProduct6, dotProduct7, dotProduct8, dotProduct9, dotProduct10, dotProduct11;

    if (EnabledProjectionDecalsCount != 0)
    {
        float2 product6 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float4 product7 = g_projectionDecal1RotationQuaternion.xwyw * g_projectionDecal1RotationQuaternion.xxyz;
        float sum20 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product6.y;
        float sum21 = sum20 * 2.0;
        float2 product8 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum22 = product8.yxy + product7.xyz;
        float sum23 = 1.0 - (product7.z + product7.x) * 2.0;
        float product9 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum24 = product9 + product7.w;
        float sum25 = sum24 * 2.0;
        float sum26 = sum22.y * 2.0;
        float sum27 = product8.x - product7.y;
        float sum28 = sum27 * 2.0;
        float2 sum29 = 1.0 - sum22.xz * 2.0;
        float sum30 = product9 - product7.w;
        float sum31 = sum30 * 2.0;
        float sum32 = product6.y + product6.x;
        float sum33 = sum32 * 2.0;
        float2 ratio = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float ratio1 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;
        float dotProduct = dot(float4(input.position0.xyz, 1.0),
            float4(ratio.x * sum29.y, ratio.x * sum31, ratio.x * sum33, ratio.x
            * -dot(float3(sum29.y, sum31, sum33), g_projectionDecal1PosDoubleSided.xyz)));
        float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio.y * -sum21, ratio.y * -sum26, ratio.y * -sum23, ratio.y
            * -dot(float3(-sum21, -sum26, -sum23), g_projectionDecal1PosDoubleSided.xyz)));
        float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio1 * sum25, ratio1 * sum29.x, ratio1 * sum28,
            dot(float2(-dot(float3(sum25, sum29.x, sum28), g_projectionDecal1PosDoubleSided.xyz), 1.0),
            float2(ratio1, 0.5))));
        float3 direction = normalize(float3(sum5, sum6, sum4));
        float dotProduct3 = dot(-normalize(float3(sum25, sum29.x, sum28)), direction);

        if (EnabledProjectionDecalsCount >= 2)
        {
            float2 product10 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
            float4 product11 = g_projectionDecal2RotationQuaternion.xwyw * g_projectionDecal2RotationQuaternion.xxyz;
            float sum34 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product10.y;
            float sum35 = sum34 * 2.0;
            float2 product12 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
            float3 sum36 = product12.yxy + product11.xyz;
            float sum37 = 1.0 - (product11.z + product11.x) * 2.0;
            float product13 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
            float sum38 = product13 + product11.w;
            float sum39 = sum38 * 2.0;
            float sum40 = sum36.y * 2.0;
            float sum41 = product12.x - product11.y;
            float sum42 = sum41 * 2.0;
            float2 sum43 = 1.0 - sum36.xz * 2.0;
            float sum44 = product13 - product11.w;
            float sum45 = sum44 * 2.0;
            float sum46 = product10.y + product10.x;
            float sum47 = sum46 * 2.0;
            float2 ratio2 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
            float ratio3 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;

            dotProduct4 = dot(float4(input.position0.xyz, 1.0),
                float4(ratio2.x * sum43.y, ratio2.x * sum45, ratio2.x * sum47, ratio2.x
                * -dot(float3(sum43.y, sum45, sum47), g_projectionDecal2PosDoubleSided.xyz)));
            dotProduct5 = dot(float4(input.position0.xyz, 1.0),
                float4(ratio2.y * -sum35, ratio2.y * -sum40, ratio2.y * -sum37, ratio2.y
                * -dot(float3(-sum35, -sum40, -sum37), g_projectionDecal2PosDoubleSided.xyz)));
            dotProduct6 = dot(float4(input.position0.xyz, 1.0),
                float4(ratio3 * sum39, ratio3 * sum43.x, ratio3 * sum42,
                dot(float2(-dot(float3(sum39, sum43.x, sum42), g_projectionDecal2PosDoubleSided.xyz), 1.0),
                float2(ratio3, 0.5))));
            dotProduct7 = dot(-normalize(float3(sum39, sum43.x, sum42)), direction);

            if (EnabledProjectionDecalsCount == 3)
            {
                float2 product14 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
                float4 product15 = g_projectionDecal3RotationQuaternion.xwyw
                    * g_projectionDecal3RotationQuaternion.xxyz;
                float sum48 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z
                    - product14.y;
                float sum49 = sum48 * 2.0;
                float2 product16 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
                float3 sum50 = product16.yxy + product15.xyz;
                float sum51 = 1.0 - (product15.z + product15.x) * 2.0;
                float product17 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
                float sum52 = product17 + product15.w;
                float sum53 = sum52 * 2.0;
                float sum54 = sum50.y * 2.0;
                float sum55 = product16.x - product15.y;
                float sum56 = sum55 * 2.0;
                float2 sum57 = 1.0 - sum50.xz * 2.0;
                float sum58 = product17 - product15.w;
                float sum59 = sum58 * 2.0;
                float sum60 = product14.y + product14.x;
                float sum61 = sum60 * 2.0;
                float2 ratio4 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
                float ratio5 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;

                dotProduct8 = dot(float4(input.position0.xyz, 1.0),
                    float4(ratio4.x * sum57.y, ratio4.x * sum59, ratio4.x * sum61, ratio4.x
                    * -dot(float3(sum57.y, sum59, sum61), g_projectionDecal3PosDoubleSided.xyz)));
                dotProduct9 = dot(float4(input.position0.xyz, 1.0),
                    float4(ratio4.y * -sum49, ratio4.y * -sum54, ratio4.y * -sum51, ratio4.y
                    * -dot(float3(-sum49, -sum54, -sum51), g_projectionDecal3PosDoubleSided.xyz)));
                dotProduct10 = dot(float4(input.position0.xyz, 1.0),
                    float4(ratio5 * sum53, ratio5 * sum57.x, ratio5 * sum56,
                    dot(float2(-dot(float3(sum53, sum57.x, sum56), g_projectionDecal3PosDoubleSided.xyz), 1.0),
                    float2(ratio5, 0.5))));
                dotProduct11 = dot(-normalize(float3(sum53, sum57.x, sum56)), direction);
            }
        }

        output.texcoord6 = float4(dotProduct * 0.5 + 0.5, 0.5 - dotProduct1 * 0.5, dotProduct2,
            (0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct3) : dotProduct3) >= 1.0
            - g_projectionDecal1ScaleMaxAngleCos.w ? 1.0 : 0.0);
    }
    else
    {
        output.texcoord6 = 0.0;
    }

    if (EnabledProjectionDecalsCount <= 1)
    {
        output.texcoord7 = 0.0;
    }
    else
    {
        output.texcoord7 = float4(dotProduct4 * 0.5 + 0.5, 0.5 - dotProduct5 * 0.5, dotProduct6,
            (0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct7) : dotProduct7) >= 1.0
            - g_projectionDecal2ScaleMaxAngleCos.w ? 1.0 : 0.0);
    }

    if (EnabledProjectionDecalsCount != 3)
    {
        output.texcoord10 = 0.0;
    }
    else
    {
        output.texcoord10 = float4(dotProduct8 * 0.5 + 0.5, 0.5 - dotProduct9 * 0.5, dotProduct10,
            (0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct11) : dotProduct11) >= 1.0
            - g_projectionDecal3ScaleMaxAngleCos.w ? 1.0 : 0.0);
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input10 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool EnableDirt, uniform int EnabledProjectionDecalsCount, uniform bool UseDetailMetallic,
    uniform bool UseOldCamoDetail, uniform bool UseRepaint)
{
    PS_OUTPUT output;
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float sum2 = (dynamicObject ? 5.0 : 4.0) + (g_isAlive ? 24.0 : 0.0);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0.xy);
    float value = max(excludeMaskAndAOMapSample.y, 0.5);
    float sum6 = 1.0 - value;
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 crashTileMapSample = tex2D(g_crashTileSmlSampler, input.texcoord0.xy * g_crashUVTiling.xy);
    float sum11 = 1.3325 - crashTileMapSample.y * 1.33;
    float value6 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);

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

    float blended, sum4, sum7, sum9, factor2, sum13, dotProduct, sum17, sum21, sum16;

    if (EnableDirt)
    {
        blended = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0), input.texcoord4.w);

        float2 product = input.texcoord0.xy * g_detailUVTiling.xy * 0.5;
        float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
            float2(dot(product, float2(0.866, -0.5)), dot(product, float2(0.5, 0.866))));

        sum4 = 1.0 - excludeMaskAndAOMapSample.z;

        float sum5 = 1.1 - value;

        sum7 = sum5 * 2.0;

        float product3 = sum7 * sum7;
        float product4 = product3 * product3 * 10.0;
        float2 sum8 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
        float value1 = g_isChassis ? 0.2 : input.texcoord4.w;
        float2 value2 = min(g_dirtWetParams.xy, float2(1.0, 0.3));
        float value3 = g_isChassis ? value2.y : g_dirtWetParams.y;

        sum9 = 1.0 - saturate((value1 - g_dirtWetParams.x) / value2.x);

        float factor1 = saturate(1.0 - sum5 * 20.0 * lerp(1.0 - value1, 1.0, value3) * value3);

        factor2 = saturate((saturate(product4 * g_envDirtColor.w * g_dirtWetParams.y + staticDirtNormalMapSample.w)
            - factor1) / (1.0 - factor1));
        sum13 = 1.0 - (input.texcoord4.y - g_waterLevelWS) * 5.0;
        dotProduct = dot(sum8, sum8);
        sum16 = sum8.x + sum;
        sum17 = sum8.y + sum1;

        float sum20 = 1.0 - abs(dot(normalize(g_cameraPos.xyz - input.texcoord4.xyz), input.texcoord1));
        float product16 = sum20 * sum20;

        sum21 = 1.0 - sum20 * (product16 * product16);
    }

    float product1, sum15, product13, product15;
    float3 factor, factor5, factor7;
    float4 projectionDecalMap1Sample, projectionDecalMap2Sample, projectionDecalMap3Sample;

    if (EnabledProjectionDecalsCount != 0)
    {
        bool3 condition = 0.0 < input.texcoord6.xyz;
        bool3 condition1 = input.texcoord6.xyz < 1.0;

        factor = saturate(input.texcoord6.xyw);
        product1 = (condition1.z && condition.z && condition1.y && condition.y && condition.x && condition1.x ? 1.0
            : 0.0) * factor.z;
        projectionDecalMap1Sample = tex2D(g_projectionDecalMap1Sampler, factor.xy);
        sum15 = 1.0 - excludeMaskAndAOMapSample.x;

        if (EnabledProjectionDecalsCount >= 2)
        {
            factor5 = saturate(input.texcoord7.xyw);
            projectionDecalMap2Sample = tex2D(g_projectionDecalMap2Sampler, factor5.xy);

            bool3 condition4 = 0.0 < input.texcoord7.xyz;
            bool3 condition5 = input.texcoord7.xyz < 1.0;

            product13 = (condition5.z && condition4.z && condition5.y && condition4.y && condition4.x && condition5.x
                ? 1.0 : 0.0) * factor5.z;

            if (EnabledProjectionDecalsCount == 3)
            {
                factor7 = saturate(input.texcoord10.xyw);
                projectionDecalMap3Sample = tex2D(g_projectionDecalMap3Sampler, factor7.xy);

                bool3 condition6 = 0.0 < input.texcoord10.xyz;
                bool3 condition7 = input.texcoord10.xyz < 1.0;

                product15 = (condition7.z && condition6.z && condition7.y && condition6.y && condition6.x
                    && condition7.x ? 1.0 : 0.0) * factor7.z;
            }
        }
    }

    bool2 condition3;
    float product2, value4, factor3, metallicGlossMapY;
    float2 sum10;
    float3 value7, sum18;

    if (UseRepaint)
    {
        float3 sum3 = tex2D(colorIdMapSampler, g_forceCamoUV0 ? input.texcoord0.xy : input.texcoord0.zw).x
            + float3(-0.2509804, -0.5019608, -0.0);

        product2 = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;

        float product5 = -g_repaintMetallic.w * (product2 * product2);

        value4 = min(metallicGlossMapSample.z, 0.9999);
        factor3 = saturate((product5 + saturate(value4 / g_exclusionImpact)) / (product5 + 1.0));

        float3 product6 = factor3 * (abs(sum3) * abs(sum3) < 0.01 ? 1.0 : 0.0);
        bool4 condition2 = product6.xyzy < product6.zzxx;

        condition3 = condition2.yw && condition2.xz;
        sum10 = metallicGlossMapSample.yx - factor3 * float2(0.23, 0.509);
        value7 = condition3.x ? g_repaintColor1.xyz : condition3.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        sum18 = diffuseMapSample.xyz - g_baseColor.xyz * value4;
        metallicGlossMapY = (condition3.x ? g_repaintMetallic.x : condition3.y ? g_repaintMetallic.y
            : g_repaintMetallic.z) * factor3 + sum10.x;
    }
    else
    {
        metallicGlossMapY = metallicGlossMapSample.y;
    }

    float metallicGlossMapX;

    if (UseRepaint)
    {
        metallicGlossMapX = (condition3.x ? g_repaintGloss.x : condition3.y ? g_repaintGloss.y : g_repaintGloss.z)
            * factor3 + sum10.y;
    }
    else
    {
        metallicGlossMapX = metallicGlossMapSample.x;
    }

    float blended1 = lerp(metallicGlossMapY, 0.05, sum11);
    float blended2 = lerp(metallicGlossMapX, 0.1, sum11);
    float3 diffuseMapXyz;

    if (UseRepaint)
    {
        diffuseMapXyz = lerp(sum18 / (1.0 - value4),
            lerp(value7, sum18 * 1.8 + dot(value7, float3(0.3333, 0.3333, 0.3333)), product2 * g_repaintGloss.w),
            factor3);
    }
    else
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }

    float3 sum19 = (diffuseMapXyz * 0.5 + dot(diffuseMapXyz, float3(0.15, 0.295, 0.055))) * crashTileMapSample.xyz
        + saturate(sum11 * metallicGlossMapY - 0.1);
    float value5;
    float3 blended6;

    if (EnableDirt)
    {
        float2 sum12 = float2(0.8, 1.0) - blended2;
        float product7 = sum12.x * 4.0;
        float product8 = (0.4 - blended1) * 7.0;
        float product9 = saturate(product8) * (factor2 * saturate(product7)) * saturate(blended1 * 20.0 - 2.0);

        value5 = g_isChassis ? sum4 * product9 : saturate(product9 * sum4 - sum9) / max(1.0 - sum9, 0.6);

        float blended3 = lerp(saturate(blended * (sum7 * (value5 + sum12.y) + 0.1) * 10.0), 1.0, saturate(sum13));
        float product10 = blended3 * blended3 * saturate(2.366 - blended1 * 5.917);

        blended2 = lerp(lerp(blended2, 0.114, value5), (1.0 - value5 * 0.5) * 0.8, product10 * product10);
        blended1 = lerp(lerp(blended1, 0.23137255, value5), 0.1689, product10);
        blended6 = lerp(float3(sum, sum1, value6),
            normalize(float3(sum16, sum17, sqrt(max(1.0 - dotProduct, 0.0)) * value6)), saturate(value5));
        sum19 = (product10 * (sum21 * (saturate(sum12.y * 4.0 - 1.8) * 0.19999999 + 0.7) - 1.0) + 1.0)
            * lerp(sum19, g_envDirtColor.xyz, value5);
    }

    float product14, factor8;
    float2 blended4, blended5;
    float3 blended7, blended8;

    if (EnabledProjectionDecalsCount != 0)
    {
        float sum14 = (blended2 < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
        float product11 = sum15 * (saturate(sum14 * g_projectionDecal1Tint.w) * projectionDecalMap1Sample.w);
        float factor4 = saturate((product11 * product1 - 0.4) * 4.9999995);

        blended4 = lerp(float2(blended2, blended1), tex2D(g_projectionDecalGMMap1Sampler, factor.xy).xy, factor4
            * factor4 * (3.0 - factor4 * 2.0));
        blended7 = lerp(sum19, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, product1 * product11);

        if (EnabledProjectionDecalsCount >= 2)
        {
            float product12 = sum15 * (saturate(sum14 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);
            float factor6 = saturate((product12 * product13 - 0.4) * 4.9999995);

            blended5 = lerp(blended4, tex2D(g_projectionDecalGMMap2Sampler, factor5.xy).xy, factor6 * factor6
                * (3.0 - factor6 * 2.0));
            blended8 = lerp(blended7, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, product13
                * product12);

            if (EnabledProjectionDecalsCount == 3)
            {
                product14 = sum15 * (saturate(sum14 * g_projectionDecal3Tint.w) * projectionDecalMap3Sample.w);
                factor8 = saturate((product14 * product15 - 0.4) * 4.9999995);
            }
        }
    }

    if (EnableDirt)
    {
        sum = blended6.x;
        sum1 = blended6.y;
        value6 = blended6.z;
    }

    if (EnabledProjectionDecalsCount == 0)
    {
        output.sv_target0.xy = float2(blended1, blended2);
    }
    else if (EnabledProjectionDecalsCount == 1)
    {
        output.sv_target0.xy = blended4.yx;
    }
    else if (EnabledProjectionDecalsCount == 2)
    {
        output.sv_target0.xy = blended5.yx;
    }
    else
    {
        output.sv_target0.xy = lerp(blended5.yx, tex2D(g_projectionDecalGMMap3Sampler, factor7.xy).yx, factor8
            * factor8 * (3.0 - factor8 * 2.0));
    }

    output.sv_target1 = float4(normalize(value6 * ((input10 ? 1.0 : -1.0) * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3)) * 0.5 + 0.5, sum6);

    if (EnabledProjectionDecalsCount == 0)
    {
        output.sv_target2.xyz = sum19;
    }
    else if (EnabledProjectionDecalsCount == 1)
    {
        output.sv_target2.xyz = blended7;
    }
    else if (EnabledProjectionDecalsCount == 2)
    {
        output.sv_target2.xyz = blended8;
    }
    else
    {
        output.sv_target2.xyz = lerp(blended8, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, product14
            * product15);
    }

    if (EnableDirt)
    {
        output.sv_target2.w = value5;
    }
    else
    {
        output.sv_target2.w = 0.0;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);
    float sum1 = dot(g_world[value.z], input.position0) * sum
        + (dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y);
    float sum2 = dot(g_world[value2.x], input.position0) * sum
        + (dot(g_world[value1.x], input.position0) * input.blendweight0.x + dot(g_world[value1.z], input.position0)
        * input.blendweight0.y);
    float sum3 = dot(g_world[value2.y], input.position0) * sum
        + (dot(g_world[value1.y], input.position0) * input.blendweight0.x + dot(g_world[value1.w], input.position0)
        * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum1, sum2, sum3), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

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
        float4 normalMapSample = tex2D(normalMapSampler, input.texcoord0.xy);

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

technique Color < int renderType = 0; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry0(g_enableDirt, g_enabledProjectionDecalsCount);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enableDirt, g_enabledProjectionDecalsCount, g_useDetailMetallic, g_useOldCamoDetail, g_useRepaint);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry2(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, g_shadowAlgo);
    }
}

