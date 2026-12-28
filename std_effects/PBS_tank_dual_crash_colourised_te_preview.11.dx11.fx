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
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
bool g_isAlive < bool exposed = true; > = true;
float g_edgeDrawerData < bool exposedRuntime = true; >;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool g_usePreciseEdge = false : [true, false];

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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_projectionDecalMap1Sampler = sampler_state
{
    Texture = g_projectionDecalMap1;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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

sampler tintMapSampler = sampler_state
{
    Texture = tintMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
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
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord9 : TEXCOORD9;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int EnabledProjectionDecalsCount)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product = sum1 * sum5;
    float product1 = sum2 * sum3;
    float sum7 = sum2 * sum5 - sum * sum4;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum8 = transformed - g_fogParams.m_centerPosition.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float dotProduct = dot(sum8, sum8);
    float product2 = (0.001 < abs(sum8.y) ? sum8.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    float sum33, sum38, sum41, dotProduct3, value4, sum42, ratio4, sum50, sum55, sum58, dotProduct5, value5, sum59,
        ratio6, sum40, sum57;
    float2 sum35, sum52;

    if (EnabledProjectionDecalsCount != 0)
    {
        float2 product3 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float sum9 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product3.y;
        float sum10 = product3.y + product3.x;
        float sum11 = sum10 * 2.0;
        float sum12 = sum9 * 2.0;
        float3 product4 = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float sum13 = 1.0 - (product4.y + product4.x) * 2.0;
        float2 product5 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum14 = product5.yyx + product4;
        float sum15 = product5.x - product4.z;
        float sum16 = sum15 * 2.0;
        float sum17 = sum14.z * 2.0;
        float2 sum18 = 1.0 - sum14.xy * 2.0;
        float2 ratio1 = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float product6 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float product7 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum19 = product7 - product6;
        float sum20 = product7 + product6;
        float sum21 = sum20 * 2.0;
        float sum22 = sum19 * 2.0;
        float sum23 = dot(float4(input.position0.xyz, 1.0),
            float4(sum18.y * ratio1.x, sum22 * ratio1.x, sum11 * ratio1.x, ratio1.x
            * -dot(float3(sum18.y, sum22, sum11), g_projectionDecal1PosDoubleSided.xyz))) * 0.5 + 0.5;
        float sum24 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum12 * ratio1.y, -sum17 * ratio1.y, -sum13 * ratio1.y,
            -dot(float3(-sum12, -sum17, -sum13), g_projectionDecal1PosDoubleSided.xyz) * ratio1.y)) * 0.5;
        float3 direction = normalize(float3(sum1, sum2, sum));
        float dotProduct1 = dot(float3(sum21, sum18.x, sum16), g_projectionDecal1PosDoubleSided.xyz);
        float dotProduct2 = dot(-normalize(float3(sum21, sum18.x, sum16)), direction);
        float value3 = 0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct2) : dotProduct2;
        float sum25 = 1.0 - g_projectionDecal1ScaleMaxAngleCos.w;
        float ratio2 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;

        if (EnabledProjectionDecalsCount >= 2)
        {
            float2 product8 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
            float sum26 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product8.y;
            float sum27 = product8.y + product8.x;
            float sum28 = sum27 * 2.0;
            float sum29 = sum26 * 2.0;
            float3 product9 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
            float sum30 = 1.0 - (product9.y + product9.x) * 2.0;
            float2 product10 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
            float3 sum31 = product10.yyx + product9;
            float sum32 = product10.x - product9.z;

            sum33 = sum32 * 2.0;

            float sum34 = sum31.z * 2.0;

            sum35 = 1.0 - sum31.xy * 2.0;

            float2 ratio3 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
            float product11 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
            float product12 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
            float sum36 = product12 - product11;
            float sum37 = product12 + product11;

            sum38 = sum37 * 2.0;

            float sum39 = sum36 * 2.0;

            sum40 = dot(float4(input.position0.xyz, 1.0),
                float4(sum35.y * ratio3.x, sum39 * ratio3.x, sum28 * ratio3.x, ratio3.x
                * -dot(float3(sum35.y, sum39, sum28), g_projectionDecal2PosDoubleSided.xyz))) * 0.5 + 0.5;
            sum41 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                float4(-sum29 * ratio3.y, -sum34 * ratio3.y, -sum30 * ratio3.y,
                -dot(float3(-sum29, -sum34, -sum30), g_projectionDecal2PosDoubleSided.xyz) * ratio3.y)) * 0.5;
            dotProduct3 = dot(float3(sum38, sum35.x, sum33), g_projectionDecal2PosDoubleSided.xyz);

            float dotProduct4 = dot(-normalize(float3(sum38, sum35.x, sum33)), direction);

            value4 = 0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct4) : dotProduct4;
            sum42 = 1.0 - g_projectionDecal2ScaleMaxAngleCos.w;
            ratio4 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;

            if (EnabledProjectionDecalsCount == 3)
            {
                float2 product13 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
                float sum43 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z
                    - product13.y;
                float sum44 = product13.y + product13.x;
                float sum45 = sum44 * 2.0;
                float sum46 = sum43 * 2.0;
                float3 product14 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
                float sum47 = 1.0 - (product14.y + product14.x) * 2.0;
                float2 product15 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
                float3 sum48 = product15.yyx + product14;
                float sum49 = product15.x - product14.z;

                sum50 = sum49 * 2.0;

                float sum51 = sum48.z * 2.0;

                sum52 = 1.0 - sum48.xy * 2.0;

                float2 ratio5 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
                float product16 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
                float product17 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
                float sum53 = product17 - product16;
                float sum54 = product17 + product16;

                sum55 = sum54 * 2.0;

                float sum56 = sum53 * 2.0;

                sum57 = dot(float4(input.position0.xyz, 1.0),
                    float4(sum52.y * ratio5.x, sum56 * ratio5.x, sum45 * ratio5.x, ratio5.x
                    * -dot(float3(sum52.y, sum56, sum45), g_projectionDecal3PosDoubleSided.xyz))) * 0.5 + 0.5;
                sum58 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                    float4(-sum46 * ratio5.y, -sum51 * ratio5.y, -sum47 * ratio5.y,
                    -dot(float3(-sum46, -sum51, -sum47), g_projectionDecal3PosDoubleSided.xyz) * ratio5.y)) * 0.5;
                dotProduct5 = dot(float3(sum55, sum52.x, sum50), g_projectionDecal3PosDoubleSided.xyz);

                float dotProduct6 = dot(-normalize(float3(sum55, sum52.x, sum50)), direction);

                value5 = 0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct6) : dotProduct6;
                sum59 = 1.0 - g_projectionDecal3ScaleMaxAngleCos.w;
                ratio6 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
            }
        }

        output.texcoord6 = float4(sum23, sum24,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio2 * sum21, sum18.x * ratio2, ratio2 * sum16,
            dot(float2(-dotProduct1, 1.0), float2(ratio2, 0.5)))), value3 >= sum25 ? 1.0 : 0.0);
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
        output.texcoord7 = float4(sum40, sum41,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio4 * sum38, sum35.x * ratio4, ratio4 * sum33,
            dot(float2(-dotProduct3, 1.0), float2(ratio4, 0.5)))), value4 >= sum42 ? 1.0 : 0.0);
    }

    if (EnabledProjectionDecalsCount != 3)
    {
        output.texcoord9 = 0.0;
    }
    else
    {
        output.texcoord9 = float4(sum57, sum58,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio6 * sum55, sum52.x * ratio6, ratio6 * sum50,
            dot(float2(-dotProduct5, 1.0), float2(ratio6, 0.5)))), value5 >= sum59 ? 1.0 : 0.0);
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool EnableCarPaint,
    uniform int EnabledProjectionDecalsCount, uniform bool UseOldCamoDetail, uniform bool UseRepaint)
{
    PS_OUTPUT output;
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float3 product = sum1 * input.texcoord3;
    float3 direction = normalize(sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0)) * input.texcoord1.yzx
        + (sum * input.texcoord2.yzx + product.yzx));
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float3 blended = lerp(diffuseMapSample.xyz, diffuseMapSample.xyz * metallicGlossMapSample.y
        / (max(max(max(diffuseMapSample.z, diffuseMapSample.y), diffuseMapSample.x), 0.05) + 0.01),
        metallicGlossMapSample.y);
    float value1 = min(metallicGlossMapSample.y * metallicGlossMapSample.y * 4.0, 1.0);
    float2 value2 = g_forceCamoUV0 ? input.texcoord0.xy : input.texcoord0.zw;
    float2 sum2 = value2 * tintTiling.xy + tintTiling.zw;
    float4 tintMapSample = tex2D(tintMapSampler,
        float2(sum2.x * tintRotation.x - sum2.y * tintRotation.y, dot(sum2.yx, tintRotation.xy)));
    float product1 = tintMapSample.y * colorTint2.w;
    float product2 = tintMapSample.x * colorTint1.w;
    float product3 = tintMapSample.z * colorTint3.w;
    float product4 = tintMapSample.w * colorTint4.w;
    float value3 = min(saturate(exclusionMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy).w
        / g_exclusionImpact) * (UseOldCamoDetail ? 1.7 : 5.0), 1.0);
    float3 direction1 = normalize(normalize(g_cameraPos.xyz - input.texcoord4) - g_sunLight.m_dir);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0.xy);
    float value5 = max(excludeMaskAndAOMapSample.y, 0.5);

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float value, dotProduct, factor1;
    float3 sum4, value6;

    if (!UseOldCamoDetail)
    {
        value = min(metallicGlossMapSample.z, 0.9999);

        float product5 = value3 * product2;
        float product6 = value3 * product1;
        float product7 = value3 * product3;
        float product8 = value3 * product4;

        sum4 = colorTint4.xyz * product8
            + (colorTint3.xyz * product7 + (colorTint1.xyz * product5 + product6 * colorTint2.xyz));
        dotProduct = dot(float4(product5, product6, product7, product8), float4(1.0, 1.0, 1.0, 1.0));

        float product9 = value5 * value5;
        float product10 = -g_repaintMetallic.w * (product9 * product9);

        factor1 = saturate((product10 + saturate(value / g_exclusionImpact)) / (product10 + 1.0));

        if (UseRepaint)
        {
            float3 sum3 = tex2D(colorIdMapSampler, value2).x + float3(-0.2509804, -0.5019608, -0.0);
            float3 product11 = factor1 * (abs(sum3) * abs(sum3) < 0.01 ? 1.0 : 0.0);
            bool4 condition2 = product11.xyzy < product11.zzxx;
            bool2 condition3 = condition2.yw && condition2.xz;

            value6 = condition3.x ? g_repaintColor1.xyz : condition3.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        }
        else
        {
            value6 = g_baseColor.xyz;
        }
    }

    bool condition6, condition9;
    bool3 condition4, condition5, condition7, condition8;
    float value4, sum5, sum6, product13, product14;
    float3 factor, factor2, factor3;
    float4 projectionDecalMap1Sample, projectionDecalMap2Sample, projectionDecalMap3Sample;

    if (EnabledProjectionDecalsCount != 0)
    {
        factor = saturate(input.texcoord6.xyw);
        projectionDecalMap1Sample = tex2D(g_projectionDecalMap1Sampler, factor.xy);

        bool3 condition = 0.0 < input.texcoord6.xyz;
        bool3 condition1 = input.texcoord6.xyz < 1.0;

        value4 = condition1.z && condition.z && condition1.y && condition.y && condition.x && condition1.x ? 1.0 : 0.0;
        sum5 = (metallicGlossMapSample.x < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
        sum6 = 1.0 - excludeMaskAndAOMapSample.x;

        if (EnabledProjectionDecalsCount >= 2)
        {
            factor2 = saturate(input.texcoord7.xyw);
            projectionDecalMap2Sample = tex2D(g_projectionDecalMap2Sampler, factor2.xy);
            product13 = sum6 * (saturate(sum5 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);
            condition4 = 0.0 < input.texcoord7.xyz;
            condition5 = input.texcoord7.xyz < 1.0;
            condition6 = condition4.y && condition4.x && condition5.x;

            if (EnabledProjectionDecalsCount == 3)
            {
                factor3 = saturate(input.texcoord9.xyw);
                projectionDecalMap3Sample = tex2D(g_projectionDecalMap3Sampler, factor3.xy);
                product14 = sum6 * (saturate(sum5 * g_projectionDecal3Tint.w) * projectionDecalMap3Sample.w);
                condition7 = 0.0 < input.texcoord9.xyz;
                condition8 = input.texcoord9.xyz < 1.0;
                condition9 = condition7.y && condition7.x && condition8.x;
            }
        }
    }

    float3 value7;

    if (UseOldCamoDetail)
    {
        value7 = lerp(blended, colorTint4.xyz * product4
            + (colorTint3.xyz * product3 + (colorTint1.xyz * product2 + product1 * colorTint2.xyz)),
            dot(float4(product2, product1, product3, product4), float4(1.0, 1.0, 1.0, 1.0)) * value3);
    }
    else
    {
        value7 = lerp((blended - g_baseColor.xyz * value) / (1.0 - value), value6 * saturate(1.0 - dotProduct) + sum4,
            factor1);
    }

    float3 product12 = (value7 * 0.5 + dot(value7, float3(0.15, 0.295, 0.055)))
        * tex2D(g_crashTileSmlSampler, input.texcoord0.xy * g_crashUVTiling.xy).xyz;

    if (EnabledProjectionDecalsCount != 0)
    {
        product12 = lerp(product12, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, value4 * factor.z
            * (saturate(sum5 * g_projectionDecal1Tint.w) * projectionDecalMap1Sample.w * sum6));

        if (EnabledProjectionDecalsCount >= 2)
        {
            product12 = lerp(product12, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, product13
                * ((condition5.z && condition4.z && condition5.y && condition6 ? 1.0 : 0.0) * factor2.z));

            if (EnabledProjectionDecalsCount == 3)
            {
                product12 = lerp(product12, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, product14
                    * ((condition8.z && condition7.z && condition8.y && condition9 ? 1.0 : 0.0) * factor3.z));
            }
        }
    }

    float3 product15 = (value1 * pow(saturate(dot(direction.zxy, direction1)), g_specularParams.y) + product12)
        * (saturate(dot(-g_sunLight.m_dir.yzx, direction)) * g_sunLight.m_color.xyz);
    float sum7 = value5 * (product15.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * product12.x)
        * input.texcoord5.w + input.texcoord5.x;
    float sum8 = value5 * (product15.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * product12.y)
        * input.texcoord5.w + input.texcoord5.y;
    float sum9 = value5 * (product15.z + max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * product12.z)
        * input.texcoord5.w + input.texcoord5.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum9 + (sum8 + sum7))
        * (g_isAlive ? PYROMETER_TANK_COLOR : g_pyrometerParams.xyz) : float3(sum7, sum8, sum9), 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform bool UsePreciseEdge)
{
    PS_OUTPUT output;

    output.sv_target0 = g_edgeDrawerData;

    if (UsePreciseEdge)
    {
        float4 normalMapSample = tex2D(normalMapSampler, input.texcoord0);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            StencilRef = 132;
            StencilMask = 240;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_enabledProjectionDecalsCount);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableCarPaint, g_enabledProjectionDecalsCount, g_useOldCamoDetail, g_useRepaint);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
        PixelShader = compile ps_4_0 fxo_entry3(g_usePreciseEdge);
    }
}

