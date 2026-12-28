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
float4 colorTint1 < bool exposed = true; string name = "Tint Color 1 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 colorTint2 < bool exposed = true; string name = "Tint Color 2 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 colorTint3 < bool exposed = true; string name = "Tint Color 3 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 colorTint4 < bool exposed = true; string name = "Tint Color 4 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 glossCamo < bool exposed = true; string name = "Gloss Tint (UI TODO)"; string desc = "ignored when sampling form gloss/metallic texture is enabled"; > = float4(0.509, 0.509, 0.509, 0.509);
float4 metallicCamo < bool exposed = true; string name = "Metallic Tint (UI TODO)"; string desc = "ignored when sampling form gloss/metallic texture is enabled"; > = float4(0.23, 0.23, 0.23, 0.23);
float4 tintTiling < bool exposed = true; string name = "Tint Mask Tiling"; > = float4(1.0, 1.0, 0.0, 0.0);
float4 tintRotation < bool exposed = true; string name = "Tint Mask Rotation"; > = float4(1.0, 0.0, 0.0, 0.0);
float g_forwardEmissionBrightness < bool exposed = true; string name = "Emission brightness on forward pipeline"; > = 1.0;
float g_deferredEmissionBrightness < bool exposed = true; string name = "Emission brightness on deferred pipeline"; > = 1.0;
float g_camoEmissionAnimationSpeed < bool exposed = true; string name = "Speed of camouflage's emission animation"; > = 1.0;
bool g_useCamoNormalMap < bool exposed = true; string name = "Using of normal map in camouflage"; >;
float g_camoNormalMapFactor < bool exposed = true; string name = "Normal map factor"; > = 1.0;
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
selection bool g_enableCarPaint < bool exposed = false; > = false : [false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];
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
Texture2D tintMap < bool exposed = true; string name = "Tint Map"; >;
Texture2D glossMetallicMap < bool exposed = true; string name = "Gloss Metalic Camouflage Map"; string desc = "R - Gloss, B - Metallic
In use when 'Use GM camouflage texture' enabled
Use default metallic value: 59 / 255 = 0.23
Use default gloss value: 130 / 255 = 0.509"; >;
Texture2D g_camoEmissionMap < bool exposed = true; string name = "Camouflage emission map"; >;
Texture2D g_camoEmissionPatternMap < bool exposed = true; string name = "Camouflage pattern for emission animation"; >;
Texture2D g_camoNormalMap < bool exposed = true; string name = "Camouflage emission map"; >;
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

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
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

sampler g_camoNormalMapSampler = sampler_state
{
    Texture = g_camoNormalMap;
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

sampler tintMapSampler = sampler_state
{
    Texture = tintMap;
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
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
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

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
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
    uniform bool EnableCarPaint, uniform bool EnableDirt, uniform int EnabledProjectionDecalsCount,
    uniform bool UseDetailMetallic, uniform bool UseOldCamoDetail, uniform bool UseRepaint)
{
    PS_OUTPUT output;
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float value = g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w;
    float sum = value * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float sum2 = (dynamicObject ? 5.0 : 4.0) + (g_isAlive ? 24.0 : 0.0);
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float value1 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float value2 = input10 ? 1.0 : -1.0;
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0.xy);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float factor4 = saturate(exclusionMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy).w
        / g_exclusionImpact);
    float value8 = min(factor4 * (UseOldCamoDetail ? 1.7 : 5.0), 1.0);
    float2 value10 = g_forceCamoUV0 ? input.texcoord0.xy : input.texcoord0.zw;
    float2 sum17 = value10 * tintTiling.xy + tintTiling.zw;
    float sum18 = sum17.x * tintRotation.x - sum17.y * tintRotation.y;
    float dotProduct = dot(sum17.yx, tintRotation.xy);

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

    float blended, sum4, sum9, product4, factor2, sum13, sum30, sum12;
    float2 sum8;

    if (EnableDirt)
    {
        blended = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0), input.texcoord4.w);
        sum4 = 1.0 - (input.texcoord4.y - g_waterLevelWS) * 5.0;
        sum8 = float2(1.1, 1.0) - excludeMaskAndAOMapSample.yz;
        sum9 = sum8.x * 2.0;
        product4 = sum9 * sum9;

        float value3 = g_isChassis ? 0.2 : input.texcoord4.w;
        float2 value4 = min(g_dirtWetParams.xy, float2(1.0, 0.3));
        float value5 = g_isChassis ? value4.y : g_dirtWetParams.y;

        factor2 = saturate(1.0 - value5 * (sum8.x * lerp(1.0 - value3, 1.0, value5)) * 20.0);
        sum12 = 1.0 - factor2;
        sum13 = 1.0 - saturate((value3 - g_dirtWetParams.x) / value4.x);

        float sum29 = 1.0 - abs(dot(normalize(g_cameraPos.xyz - input.texcoord4.xyz), input.texcoord1));
        float product20 = sum29 * sum29;

        sum30 = 1.0 - sum29 * (product20 * product20);
    }

    float sum11, value6;
    float2 product1, sum10;

    if (EnableDirt || UseDetailMetallic)
    {
        product1 = input.texcoord0.xy * g_detailUVTiling.xy;

        if (EnableDirt)
        {
            float2 product2 = product1 * 0.5;
            float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
                float2(dot(product2, float2(0.866, -0.5)), dot(product2, float2(0.5, 0.866))));

            sum10 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
            sum11 = saturate(product4 * product4 * 10.0 * g_envDirtColor.w * g_dirtWetParams.y
                + staticDirtNormalMapSample.w) - factor2;
            value6 = max(1.0 - dot(sum10, sum10), 0.0);
        }
    }

    float product, product3, sum7, product5;
    float3 factor, factor1, factor3;
    float4 projectionDecalMap1Sample, projectionDecalMap2Sample, projectionDecalMap3Sample;

    if (EnabledProjectionDecalsCount != 0)
    {
        bool3 condition = 0.0 < input.texcoord6.xyz;
        bool3 condition1 = input.texcoord6.xyz < 1.0;

        factor = saturate(input.texcoord6.xyw);
        product = (condition1.z && condition.z && condition1.y && condition.y && condition.x && condition1.x ? 1.0
            : 0.0) * factor.z;
        projectionDecalMap1Sample = tex2D(g_projectionDecalMap1Sampler, factor.xy);
        sum7 = 1.0 - excludeMaskAndAOMapSample.x;

        if (EnabledProjectionDecalsCount >= 2)
        {
            factor1 = saturate(input.texcoord7.xyw);
            projectionDecalMap2Sample = tex2D(g_projectionDecalMap2Sampler, factor1.xy);

            bool3 condition2 = 0.0 < input.texcoord7.xyz;
            bool3 condition3 = input.texcoord7.xyz < 1.0;

            product3 = (condition3.z && condition2.z && condition3.y && condition2.y && condition2.x && condition3.x
                ? 1.0 : 0.0) * factor1.z;

            if (EnabledProjectionDecalsCount == 3)
            {
                factor3 = saturate(input.texcoord10.xyw);
                projectionDecalMap3Sample = tex2D(g_projectionDecalMap3Sampler, factor3.xy);

                bool3 condition4 = 0.0 < input.texcoord10.xyz;
                bool3 condition5 = input.texcoord10.xyz < 1.0;

                product5 = (condition5.z && condition4.z && condition5.y && condition4.y && condition4.x
                    && condition5.x ? 1.0 : 0.0) * factor3.z;
            }
        }
    }

    float3 sum3;
    float4 metallicDetailMapSample;

    if (UseDetailMetallic)
    {
        metallicDetailMapSample = tex2D(metallicDetailMapSampler, product1);
        sum3 = metallicDetailMapSample.xyz + float3(0.5, -0.5, -0.5);
    }

    float value9, product18, product19, dotProduct2, metallicGlossMapY, metallicGlossMapX;
    float3 value14, sum28, blended1;

    if (!UseOldCamoDetail)
    {
        float sum5 = value * 2.0;
        float sum6 = normalMapSample.y * 2.0;
        float value7 = min(metallicGlossMapSample.z, 0.9999);
        float product6 = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;
        float product7 = -g_repaintMetallic.w * (product6 * product6);
        float factor5 = saturate((product7 + saturate(value7 / g_exclusionImpact)) / (product7 + 1.0));
        float3 sum14 = diffuseMapSample.xyz - g_baseColor.xyz * value7;
        float2 sum15 = metallicGlossMapSample.xy - factor5 * float2(0.509, 0.23);

        if (g_useCamoNormalMap)
        {
            float4 camoNormalMapSample = tex2D(g_camoNormalMapSampler, float2(sum18, dotProduct));
            float2 sum19 = camoNormalMapSample.xy * 2.0 - 1.0;
            float2 sum20 = g_camoNormalMapFactor * (camoNormalMapSample.xy * 2.0 - 1.0) + 0.0;
            float sum21 = g_camoNormalMapFactor * (sqrt(1.0 - min(dot(sum19, sum19), 1.0)) - 1.0) + 1.0;
            float sum22 = sum5 - 1.0;
            float sum23 = sum6 - 1.0;
            float sum24 = value1 - 1.0;
            float sum25 = camoNormalMapSample.z * sum22 + 0.0;
            float sum26 = camoNormalMapSample.z * sum23 + 0.0;

            value14 = lerp(float3(sum22, sum23, value1 + 0.0),
                normalize(float3(sum20.x + sum25, sum20.y + sum26, sum21 * (camoNormalMapSample.z * sum24 + 1.0))),
                factor4);
        }
        else if (!EnableDirt)
        {
            value14 = float3(sum, sum1, value1);
        }
        else
        {
            value14 = float3(sum5 - 1.0, sum6 - 1.0, value1 + 0.0);
        }

        float4 tintMapSample = tintMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, float2(sum18, dotProduct));
        float product9 = value8 * (tintMapSample.x * colorTint1.w);
        float product10 = value8 * (tintMapSample.y * colorTint2.w);
        float product11 = value8 * (tintMapSample.z * colorTint3.w);
        float product12 = value8 * (tintMapSample.w * colorTint4.w);
        float dotProduct1 = dot(float4(product9, product10, product11, product12), float4(1.0, 1.0, 1.0, 1.0));
        float factor6 = saturate(1.0 - dotProduct1);
        float2 glossMetallicMapXy;

        if (g_useGMCamoTexture)
        {
            glossMetallicMapXy = glossMetallicMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
                float2(sum18, dotProduct)).xy;
        }
        else
        {
            bool condition8 = dotProduct1 < 0.0001;
            float value15 = condition8 ? product9 : product9 / dotProduct1;
            float value16 = condition8 ? product10 : product10 / dotProduct1;
            float value17 = condition8 ? product11 : product11 / dotProduct1;
            float value18 = condition8 ? product12 : product12 / dotProduct1;
            float product13 = value15 * glossCamo.x;
            float product14 = value16 * glossCamo.y;
            float product15 = value17 * glossCamo.z;

            glossMetallicMapXy = float2(dot(float4(product13, product14, product15, value18 * glossCamo.w),
                float4(1.0, 1.0, 1.0, 1.0)),
                dot(float4(value15 * metallicCamo.x, value16 * metallicCamo.y, value17 * metallicCamo.z, value18
                * metallicCamo.w), float4(1.0, 1.0, 1.0, 1.0)));
        }

        bool2 condition7;
        float3 value11;

        if (UseRepaint)
        {
            float3 sum16 = tex2D(colorIdMapSampler, value10).x + float3(-0.2509804, -0.5019608, -0.0);
            float3 product8 = factor5 * (abs(sum16) * abs(sum16) < 0.01 ? 1.0 : 0.0);
            bool4 condition6 = product8.xyzy < product8.zzxx;

            condition7 = condition6.yw && condition6.xz;
            value11 = condition7.x ? g_repaintColor1.xyz : condition7.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        }
        else
        {
            value11 = g_baseColor.xyz;
        }

        float value12;

        if (UseRepaint)
        {
            value12 = condition7.x ? g_repaintGloss.x : condition7.y ? g_repaintGloss.y : g_repaintGloss.z;
        }
        else
        {
            value12 = 0.509;
        }

        float value13;

        if (UseRepaint)
        {
            value13 = condition7.x ? g_repaintMetallic.x : condition7.y ? g_repaintMetallic.y : g_repaintMetallic.z;
        }
        else
        {
            value13 = 0.23;
        }

        float3 sum27 = value11 * factor6
            + (colorTint4.xyz * product12
            + (colorTint3.xyz * product11 + (colorTint1.xyz * product9 + product10 * colorTint2.xyz)));

        metallicGlossMapX = lerp(glossMetallicMapXy.x, value12, factor6) * factor5 + sum15.x;
        metallicGlossMapY = lerp(glossMetallicMapXy.y, value13, factor6) * factor5 + sum15.y;
        blended1 = lerp(sum14 / (1.0 - value7),
            lerp(sum27, sum14 * 1.8 + dot(sum27, float3(0.3333, 0.3333, 0.3333)), product6 * g_repaintGloss.w),
            factor5);
    }
    else
    {
        if (UseDetailMetallic)
        {
            value9 = -(metallicDetailMapSample.w * 0.3);
        }
        else
        {
            value9 = -0.15;
        }

        float4 tintMapSample1 = tex2D(tintMapSampler, float2(sum18, dotProduct));
        float product16 = tintMapSample1.x * colorTint1.w;
        float product17 = tintMapSample1.y * colorTint2.w;

        product18 = tintMapSample1.z * colorTint3.w;
        product19 = tintMapSample1.w * colorTint4.w;
        dotProduct2 = dot(float4(product16, product17, product18, product19), float4(1.0, 1.0, 1.0, 1.0));
        sum28 = colorTint1.xyz * product16 + product17 * colorTint2.xyz;
        metallicGlossMapX = metallicGlossMapSample.x;
        metallicGlossMapY = metallicGlossMapSample.y;
    }

    float factor7, factor8, product23, product21;

    if (EnableDirt || UseDetailMetallic || UseOldCamoDetail)
    {
        float sum31 = ((EnableDirt || UseDetailMetallic) ? 0.8 : 0.75) - metallicGlossMapX;

        factor7 = saturate(sum31 * (UseDetailMetallic ? 3.0 : EnableDirt ? 4.0 : 6.3));
        factor8 = saturate(((UseDetailMetallic ? 0.77 : UseOldCamoDetail ? 0.28 : 0.4) - metallicGlossMapY)
            * (UseDetailMetallic ? 5.0 : UseOldCamoDetail ? 25.0 : 7.0));

        float value19;

        if (UseDetailMetallic)
        {
            value19 = saturate(sum31 * 5.0) * sqrt(saturate(metallicGlossMapY - 0.22));
        }
        else if (!EnableDirt)
        {
            value19 = factor7;
        }

        if (!EnableDirt || UseDetailMetallic)
        {
            product21 = factor8 * value19;

            if (UseDetailMetallic)
            {
                metallicGlossMapY = saturate(lerp(metallicGlossMapY, metallicGlossMapY * sum3.x, product21 * 5.0));

                float2 product22 = saturate(1.0 - (metallicGlossMapY - 0.24) * 10.0) * factor7 * sum3.yz;

                metallicGlossMapX += product22.x * 0.35;
                product23 = product22.y * 0.11;

                if (!UseOldCamoDetail)
                {
                    blended1 += product23;
                }
            }
        }
    }

    if (!UseOldCamoDetail)
    {
        sum = value14.x;
        sum1 = value14.y;
        value1 = value14.z;
    }

    float sum32, value21, product25, blended4, blended5;
    float3 blended3;

    if (EnableDirt)
    {
        float metallicGlossMapY1;

        if (UseDetailMetallic)
        {
            metallicGlossMapY1 = metallicGlossMapY;
        }
        else if (UseOldCamoDetail)
        {
            metallicGlossMapY1 = metallicGlossMapSample.y;
        }

        if (UseDetailMetallic)
        {
            factor7 = saturate((0.8 - metallicGlossMapX) * 4.0);
        }

        sum32 = 1.0 - metallicGlossMapX;

        float value20;

        if (UseDetailMetallic || UseOldCamoDetail)
        {
            value20 = saturate((0.4 - metallicGlossMapY1) * 7.0);
        }
        else
        {
            value20 = factor8;
        }

        float product24 = saturate(sum11 / sum12) * factor7 * value20 * saturate(metallicGlossMapY * 20.0 - 2.0);

        value21 = g_isChassis ? sum8.y * product24 : saturate(product24 * sum8.y - sum13) / max(1.0 - sum13, 0.6);

        float blended2 = lerp(saturate(blended * (sum9 * (value21 + sum32) + 0.1) * 10.0), 1.0, saturate(sum4));

        blended3 = lerp(float3(sum, sum1, value1),
            normalize(float3(sum10.x + sum, sum10.y + sum1, sqrt(value6) * value1)), saturate(value21));
        product25 = blended2 * blended2 * saturate(2.366 - metallicGlossMapY * 5.917);
        blended4 = lerp(lerp(metallicGlossMapX, 0.114, value21), (1.0 - value21 * 0.5) * 0.8, product25 * product25);
        blended5 = lerp(lerp(metallicGlossMapY, 0.23137255, value21), 0.1689, product25);
    }

    if (UseOldCamoDetail)
    {
        float metallicGlossMapX1;

        if (UseDetailMetallic)
        {
            metallicGlossMapX1 = metallicGlossMapX;
        }
        else if (EnableDirt)
        {
            metallicGlossMapX1 = metallicGlossMapSample.x;
        }

        float3 diffuseMapXyz;

        if (UseDetailMetallic)
        {
            factor8 = saturate((0.28 - metallicGlossMapY) * 25.0);
            diffuseMapXyz = product23 + diffuseMapSample.xyz;
        }
        else
        {
            diffuseMapXyz = diffuseMapSample.xyz;
        }

        if (EnableDirt || UseDetailMetallic)
        {
            product21 = factor8 * saturate((0.75 - metallicGlossMapX1) * 6.3);
        }

        blended1 = lerp(diffuseMapXyz, colorTint4.xyz * product19 + (colorTint3.xyz * product18 + sum28),
            saturate((value8 * product21 + value9) * 1.3) * dotProduct2);
    }

    if (!EnableDirt && EnabledProjectionDecalsCount != 0)
    {
        blended4 = metallicGlossMapX;
    }

    float product26, product27, product28, factor11;
    float2 blended6, blended7;

    if (EnabledProjectionDecalsCount != 0)
    {
        float sum33 = (blended4 < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;

        product27 = sum7 * (saturate(sum33 * g_projectionDecal1Tint.w) * projectionDecalMap1Sample.w);

        float factor10 = saturate((product27 * product - 0.4) * 4.9999995);

        if (!EnableDirt)
        {
            blended5 = metallicGlossMapY;
        }

        blended6 = lerp(float2(blended4, blended5), tex2D(g_projectionDecalGMMap1Sampler, factor.xy).xy, factor10
            * factor10 * (3.0 - factor10 * 2.0));

        if (EnabledProjectionDecalsCount >= 2)
        {
            product26 = sum7 * (saturate(sum33 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);

            float factor9 = saturate((product26 * product3 - 0.4) * 4.9999995);

            blended7 = lerp(blended6, tex2D(g_projectionDecalGMMap2Sampler, factor1.xy).xy, factor9 * factor9
                * (3.0 - factor9 * 2.0));

            if (EnabledProjectionDecalsCount == 3)
            {
                product28 = sum7 * (saturate(sum33 * g_projectionDecal3Tint.w) * projectionDecalMap3Sample.w);
                factor11 = saturate((product28 * product5 - 0.4) * 4.9999995);
            }
        }
    }

    if (EnableDirt)
    {
        sum = blended3.x;
        sum1 = blended3.y;
        value1 = blended3.z;
    }

    output.sv_target1 = float4(normalize(value1 * (value2 * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3)) * 0.5 + 0.5, 1.0 - excludeMaskAndAOMapSample.y);

    if (!EnableDirt)
    {
        output.sv_target2.w = 0.0;
    }
    else
    {
        output.sv_target2.w = value21;
    }

    float3 blended8, blended9;

    if (!EnableDirt && EnabledProjectionDecalsCount == 0 && (UseDetailMetallic || !UseOldCamoDetail))
    {
        output.sv_target0.xy = float2(metallicGlossMapY, metallicGlossMapX);
    }
    else
    {
        if (EnabledProjectionDecalsCount == 1)
        {
            output.sv_target0.xy = blended6.yx;
        }
        else if (EnabledProjectionDecalsCount == 2)
        {
            output.sv_target0.xy = blended7.yx;
        }
        else if (EnabledProjectionDecalsCount == 3)
        {
            output.sv_target0.xy = lerp(blended7.yx, tex2D(g_projectionDecalGMMap3Sampler, factor3.xy).yx, factor11
                * factor11 * (3.0 - factor11 * 2.0));
        }
        else if (!EnableDirt)
        {
            output.sv_target0.xy = metallicGlossMapSample.yx;
        }
        else
        {
            output.sv_target0.xy = float2(blended5, blended4);
        }

        if (EnableDirt)
        {
            blended1 = (product25 * (sum30 * (saturate(sum32 * 4.0 - 1.8) * 0.19999999 + 0.7) - 1.0) + 1.0)
                * lerp(blended1, g_envDirtColor.xyz, value21);
        }

        if (EnabledProjectionDecalsCount != 0)
        {
            blended8 = lerp(blended1, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, product * product27);

            if (EnabledProjectionDecalsCount >= 2)
            {
                blended9 = lerp(blended8, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, product3
                    * product26);
            }
        }
    }

    if (EnabledProjectionDecalsCount == 0)
    {
        output.sv_target2.xyz = blended1;
    }
    else if (EnabledProjectionDecalsCount == 1)
    {
        output.sv_target2.xyz = blended8;
    }
    else if (EnabledProjectionDecalsCount == 2)
    {
        output.sv_target2.xyz = blended9;
    }
    else
    {
        output.sv_target2.xyz = lerp(blended9, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, product5
            * product28);
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y;
    float sum1 = dot(g_world[value1.x], input.position0) * input.blendweight0.x
        + dot(g_world[value1.z], input.position0) * input.blendweight0.y;
    float sum2 = dot(g_world[value1.y], input.position0) * input.blendweight0.x
        + dot(g_world[value1.w], input.position0) * input.blendweight0.y;
    float sum3 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);

    output.sv_position0 = mul(float4(float3(dot(g_world[value.z], input.position0) * sum3 + sum,
        dot(g_world[value2.x], input.position0) * sum3 + sum1, dot(g_world[value2.y], input.position0) * sum3 + sum2),
        1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT_1 fxo_entry3(PS_INPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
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

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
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
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enableCarPaint, g_enableDirt, g_enabledProjectionDecalsCount, g_useDetailMetallic, g_useOldCamoDetail, g_useRepaint);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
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
        VertexShader = compile vs_4_0 fxo_entry4(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry5(alphaTestEnable, g_shadowAlgo);
    }
}

