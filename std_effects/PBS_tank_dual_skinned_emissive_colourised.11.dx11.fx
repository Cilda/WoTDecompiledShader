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
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
bool g_isAlive < bool exposed = true; > = true;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
bool g_visualizeSplits;
bool g_enableCarPaintTile < bool exposed = true; string name = "Enable"; string groupName = "Car paint.Tile"; >;
float4 g_carPaintTileParams < bool exposed = true; string xName = "Scale"; string yName = "Metallic Strength"; string zName = "Gloss Strength"; string wName = "Normal strength"; string groupName = "Car paint.Tile"; float4 xRange = {0, 20, 0.001, 3}; float4 yRange = {0, 1, 0.001, 3}; float4 zRange = {0, 1, 0.001, 3}; float4 wRange = {0, 1, 0.001, 3}; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_carPaintTileBaselines < bool exposed = true; string xName = "Metallic baseline"; string yName = "Gloss baseline"; string zName = "Angular Variation"; string groupName = "Car paint.Tile"; float4 xRange = {0, 1, 0.001, 3}; float4 yRange = {0, 1, 0.001, 3}; float4 zRange = {0, 20, 0.001, 3}; > = float4(0.5, 0.5, 1.0, 1.0);
bool g_enableClearCoatTile < bool exposed = true; string name = "Enable"; string groupName = "Car paint.Clear Coat Tile"; >;
float4 g_clearCoatTileParams < bool exposed = true; string xName = "Scale"; string yName = "Gloss strength"; string wName = "Normal Strength"; string groupName = "Car paint.Clear Coat Tile"; float4 xRange = {0, 100, 0.001, 3}; float4 yRange = {0, 1, 0.001, 3}; float4 wRange = {0, 1, 0.001, 3}; > = float4(1.0, 0.0, 0.0, 0.0);
float4 g_carPaintFresnelParams < bool exposed = true; string groupName = "Car paint.Fresnel"; string xName = "Enable Fresnel"; string xControl = "CheckBox"; string yName = "Blend"; float4 yRange = {0, 1, 0.001, 3}; string zName = "Bias"; float4 zRange = {0, 1, 0.001, 3}; > = float4(0.0, 0.0, 0.5, 0.0);
float4 g_paintFresnelColor < bool exposed = true; string name = "Color"; string groupName = "Car paint.Fresnel"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 0.0);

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
selection bool g_useCamoEmission < bool exposed = true; string name = "Using of emission technique in camouflage"; > = false : [true, false];
selection int g_enabledProjectionDecalsCount < bool exposed = true; string name = "Enabled decals count"; string groupName = "Decals Settings"; > = 0 : [0, 1, 2, 3];
selection bool g_decalEmissionEnabled < bool exposed = true; string name = "Using of emission technique for decals"; > = false : [true, false];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_enableCarPaint < bool exposed = true; string name = "Enable Car Paint"; string groupName = "Car paint"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_carPaintMap < bool exposed = true; string name = "Car Paint Map"; string desc = "Clear Coat Amount, Clear Coat Gloss, Tile Mask"; string groupName = "Car paint"; string autoValue = "{diffuseMap}_CPM"; string fileFilter = "*_CPM.png;*_CPM.tga;*_CPM.dds"; >;
Texture2D g_carPaintTile < bool exposed = true; string name = "Tile"; string desc = "R - Metallic, B - Gloss, AG - Normal XY"; string groupName = "Car paint.Tile"; >;
Texture2D g_clearCoatTile < bool exposed = true; string name = "Tile"; string desc = "R - Gloss, B - Nothing, AG - Normal XY"; string groupName = "Car paint.Clear Coat Tile"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds"; >;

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

sampler g_camoEmissionMapSampler = sampler_state
{
    Texture = g_camoEmissionMap;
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

sampler g_camoEmissionPatternMapSampler = sampler_state
{
    Texture = g_camoEmissionPatternMap;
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

sampler g_carPaintMapSampler = sampler_state
{
    Texture = g_carPaintMap;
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

sampler g_decalEmissionMap1Sampler = sampler_state
{
    Texture = g_decalEmissionMap1;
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

sampler g_decalEmissionPatternMap1Sampler = sampler_state
{
    Texture = g_decalEmissionPatternMap1;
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

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int EnabledProjectionDecalsCount)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    float4 world = g_world[value.y];
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float4 world1 = g_world[value1.z];
    float4 world2 = g_world[value1.w];
    float4 world3 = g_world[value.x];
    float4 world4 = g_world[value1.x];
    float4 world5 = g_world[value1.y];
    float4 world6 = g_world[value.z];
    int2 value2 = value.z + int2(1, 2);
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world3, input.position0) * input.blendweight0.x + dot(world, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world4, input.position0) * input.blendweight0.x + dot(world1, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world5, input.position0) * input.blendweight0.x + dot(world2, input.position0) * input.blendweight0.y);
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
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

    float product = value3 * input.blendweight0.y;
    float product1 = value4 * input.blendweight0.y;
    float product2 = value5 * input.blendweight0.y;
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

    float sum7 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum9 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum10 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum11 = dot(world3.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum12 = dot(world4.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world1.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum13 = dot(world5.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world2.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float product3 = sum10 * (sum6 * sum9 - sum4 * sum8);
    float product4 = sum10 * (sum4 * sum7 - sum5 * sum9);
    float product5 = sum10 * (sum5 * sum8 - sum6 * sum7);
    float product6 = dot(world2.xyz, float3(product3, product4, product5)) * input.blendweight0.y;
    float dotProduct = dot(world6.xyz, float3(product3, product4, product5));
    float dotProduct1 = dot(world5.xyz, float3(product3, product4, product5));
    float sum14 = dot(world3.xyz, float3(product3, product4, product5)) * input.blendweight0.x
        + dot(world.xyz, float3(product3, product4, product5)) * input.blendweight0.y;
    float sum15 = dot(world4.xyz, float3(product3, product4, product5)) * input.blendweight0.x
        + dot(world1.xyz, float3(product3, product4, product5)) * input.blendweight0.y;
    float2 value12 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum16 = sum1 - g_fogParams.m_centerPosition.x;
    float sum17 = sum2 - g_fogParams.m_centerPosition.y;
    float sum18 = sum3 - g_fogParams.m_centerPosition.z;
    float value13 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value12.y, value12.x) : 0.0;
    float dotProduct2 = dot(float3(sum16, sum17, sum18), float3(sum16, sum17, sum18));
    float product7 = (0.001 < abs(sum17) ? sum17 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product7)) * g_fogParamsView.x / product7;
    float value14 = rsqrt(dotProduct2);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct2 * value14 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value13);

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(float3(value9 * sum + (value6 * input.blendweight0.x + product), value10 * sum
        + (value7 * input.blendweight0.x + product1), value11 * sum + (value8 * input.blendweight0.x + product2)));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum7, sum8, sum9)) * sum + sum11,
        dot(world7.xyz, float3(sum7, sum8, sum9)) * sum + sum12, dot(world8.xyz, float3(sum7, sum8, sum9)) * sum
        + sum13));
    output.texcoord3 = normalize(float3(dotProduct * sum + sum14, dot(world7.xyz, float3(product3, product4, product5))
        * sum + sum15, dot(world8.xyz, float3(product3, product4, product5)) * sum
        + (dotProduct1 * input.blendweight0.x + product6)));
    output.texcoord4 = float3(sum1, sum2, sum3);
    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    float sum43, sum48, sum51, dotProduct5, value16, sum52, ratio4, sum60, sum65, sum68, dotProduct7, value17, sum69,
        ratio6, sum50, sum67;
    float2 sum45, sum62;

    if (EnabledProjectionDecalsCount != 0)
    {
        float2 product8 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float sum19 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product8.y;
        float sum20 = product8.y + product8.x;
        float sum21 = sum20 * 2.0;
        float sum22 = sum19 * 2.0;
        float3 product9 = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float sum23 = 1.0 - (product9.y + product9.x) * 2.0;
        float2 product10 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum24 = product10.yyx + product9;
        float sum25 = product10.x - product9.z;
        float sum26 = sum25 * 2.0;
        float sum27 = sum24.z * 2.0;
        float2 sum28 = 1.0 - sum24.xy * 2.0;
        float2 ratio1 = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float product11 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float product12 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum29 = product12 - product11;
        float sum30 = product12 + product11;
        float sum31 = sum30 * 2.0;
        float sum32 = sum29 * 2.0;
        float sum33 = dot(float4(input.position0.xyz, 1.0),
            float4(sum28.y * ratio1.x, sum32 * ratio1.x, sum21 * ratio1.x, ratio1.x
            * -dot(float3(sum28.y, sum32, sum21), g_projectionDecal1PosDoubleSided.xyz))) * 0.5 + 0.5;
        float sum34 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum22 * ratio1.y, -sum27 * ratio1.y, -sum23 * ratio1.y,
            -dot(float3(-sum22, -sum27, -sum23), g_projectionDecal1PosDoubleSided.xyz) * ratio1.y)) * 0.5;
        float3 direction = normalize(float3(sum5, sum6, sum4));
        float dotProduct3 = dot(float3(sum31, sum28.x, sum26), g_projectionDecal1PosDoubleSided.xyz);
        float dotProduct4 = dot(-normalize(float3(sum31, sum28.x, sum26)), direction);
        float value15 = 0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct4) : dotProduct4;
        float sum35 = 1.0 - g_projectionDecal1ScaleMaxAngleCos.w;
        float ratio2 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;

        if (EnabledProjectionDecalsCount >= 2)
        {
            float2 product13 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
            float sum36 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product13.y;
            float sum37 = product13.y + product13.x;
            float sum38 = sum37 * 2.0;
            float sum39 = sum36 * 2.0;
            float3 product14 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
            float sum40 = 1.0 - (product14.y + product14.x) * 2.0;
            float2 product15 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
            float3 sum41 = product15.yyx + product14;
            float sum42 = product15.x - product14.z;

            sum43 = sum42 * 2.0;

            float sum44 = sum41.z * 2.0;

            sum45 = 1.0 - sum41.xy * 2.0;

            float2 ratio3 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
            float product16 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
            float product17 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
            float sum46 = product17 - product16;
            float sum47 = product17 + product16;

            sum48 = sum47 * 2.0;

            float sum49 = sum46 * 2.0;

            sum50 = dot(float4(input.position0.xyz, 1.0),
                float4(sum45.y * ratio3.x, sum49 * ratio3.x, sum38 * ratio3.x, ratio3.x
                * -dot(float3(sum45.y, sum49, sum38), g_projectionDecal2PosDoubleSided.xyz))) * 0.5 + 0.5;
            sum51 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                float4(-sum39 * ratio3.y, -sum44 * ratio3.y, -sum40 * ratio3.y,
                -dot(float3(-sum39, -sum44, -sum40), g_projectionDecal2PosDoubleSided.xyz) * ratio3.y)) * 0.5;
            dotProduct5 = dot(float3(sum48, sum45.x, sum43), g_projectionDecal2PosDoubleSided.xyz);

            float dotProduct6 = dot(-normalize(float3(sum48, sum45.x, sum43)), direction);

            value16 = 0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct6) : dotProduct6;
            sum52 = 1.0 - g_projectionDecal2ScaleMaxAngleCos.w;
            ratio4 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;

            if (EnabledProjectionDecalsCount == 3)
            {
                float2 product18 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
                float sum53 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z
                    - product18.y;
                float sum54 = product18.y + product18.x;
                float sum55 = sum54 * 2.0;
                float sum56 = sum53 * 2.0;
                float3 product19 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
                float sum57 = 1.0 - (product19.y + product19.x) * 2.0;
                float2 product20 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
                float3 sum58 = product20.yyx + product19;
                float sum59 = product20.x - product19.z;

                sum60 = sum59 * 2.0;

                float sum61 = sum58.z * 2.0;

                sum62 = 1.0 - sum58.xy * 2.0;

                float2 ratio5 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
                float product21 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
                float product22 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
                float sum63 = product22 - product21;
                float sum64 = product22 + product21;

                sum65 = sum64 * 2.0;

                float sum66 = sum63 * 2.0;

                sum67 = dot(float4(input.position0.xyz, 1.0),
                    float4(sum62.y * ratio5.x, sum66 * ratio5.x, sum55 * ratio5.x, ratio5.x
                    * -dot(float3(sum62.y, sum66, sum55), g_projectionDecal3PosDoubleSided.xyz))) * 0.5 + 0.5;
                sum68 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                    float4(-sum56 * ratio5.y, -sum61 * ratio5.y, -sum57 * ratio5.y,
                    -dot(float3(-sum56, -sum61, -sum57), g_projectionDecal3PosDoubleSided.xyz) * ratio5.y)) * 0.5;
                dotProduct7 = dot(float3(sum65, sum62.x, sum60), g_projectionDecal3PosDoubleSided.xyz);

                float dotProduct8 = dot(-normalize(float3(sum65, sum62.x, sum60)), direction);

                value17 = 0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct8) : dotProduct8;
                sum69 = 1.0 - g_projectionDecal3ScaleMaxAngleCos.w;
                ratio6 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
            }
        }

        output.texcoord6 = float4(sum33, sum34,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio2 * sum31, sum28.x * ratio2, ratio2 * sum26,
            dot(float2(-dotProduct3, 1.0), float2(ratio2, 0.5)))), value15 >= sum35 ? 1.0 : 0.0);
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
        output.texcoord7 = float4(sum50, sum51,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio4 * sum48, sum45.x * ratio4, ratio4 * sum43,
            dot(float2(-dotProduct5, 1.0), float2(ratio4, 0.5)))), value16 >= sum52 ? 1.0 : 0.0);
    }

    if (EnabledProjectionDecalsCount != 3)
    {
        output.texcoord9 = 0.0;
    }
    else
    {
        output.texcoord9 = float4(sum67, sum68,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio6 * sum65, sum62.x * ratio6, ratio6 * sum60,
            dot(float2(-dotProduct7, 1.0), float2(ratio6, 0.5)))), value17 >= sum69 ? 1.0 : 0.0);
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool DecalEmissionEnabled,
    uniform bool EnableCarPaint, uniform int EnabledProjectionDecalsCount, uniform bool UseCamoEmission,
    uniform bool UseOldCamoDetail, uniform bool UseRepaint)
{
    PS_OUTPUT output;
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0.xy);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float dotProduct = dot(float2(sum, sum1), float2(sum, sum1));
    float3 blended = lerp(diffuseMapSample.xyz, metallicGlossMapSample.y * diffuseMapSample.xyz
        / (max(max(max(diffuseMapSample.z, diffuseMapSample.y), diffuseMapSample.x), 0.05) + 0.01),
        metallicGlossMapSample.y);
    float value = min(metallicGlossMapSample.y * metallicGlossMapSample.y * 4.0, 1.0);
    float2 value1 = g_forceCamoUV0 ? input.texcoord0.xy : input.texcoord0.zw;
    float factor = saturate(excludeMaskAndAOMapSample.w / g_exclusionImpact);
    float2 sum3 = value1 * tintTiling.xy + tintTiling.zw;
    float sum4 = sum3.x * tintRotation.x - sum3.y * tintRotation.y;
    float dotProduct1 = dot(sum3.yx, tintRotation.xy);
    float4 tintMapSample = tex2D(tintMapSampler, float2(sum4, dotProduct1));
    float product3 = tintMapSample.x * colorTint1.w;
    float product4 = tintMapSample.y * colorTint2.w;
    float product5 = tintMapSample.z * colorTint3.w;
    float product6 = tintMapSample.w * colorTint4.w;
    float value4 = min(factor * (UseOldCamoDetail ? 1.7 : 5.0), 1.0);
    float3 direction = normalize(sqrt(1.0 - min(dotProduct, 1.0)) * input.texcoord1.yzx
        + (sum * input.texcoord2.yzx + sum1 * input.texcoord3.yzx));
    float3 sum6 = g_cameraPos.xyz - input.texcoord4;
    float product13 = (1.0 - g_carPaintFresnelParams.y) * 10.0;
    float value5 = g_carPaintFresnelParams.x >= 0.5 ? 1.0 : 0.0;
    float factor4 = saturate(dot(-g_sunLight.m_dir.yzx, direction));

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float3 blended1;

    if (!UseOldCamoDetail)
    {
        float value2 = min(metallicGlossMapSample.z, 0.9999);
        float product = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;
        float product1 = -g_repaintMetallic.w * (product * product);
        float factor1 = saturate((product1 + saturate(value2 / g_exclusionImpact)) / (product1 + 1.0));
        float product7 = value4 * product3;
        float product8 = value4 * product4;
        float product9 = value4 * product5;
        float product10 = value4 * product6;
        float3 sum5 = colorTint4.xyz * product10
            + (colorTint3.xyz * product9 + (colorTint1.xyz * product7 + product8 * colorTint2.xyz));
        float dotProduct2 = dot(float4(product7, product8, product9, product10), float4(1.0, 1.0, 1.0, 1.0));
        float3 value3;

        if (UseRepaint)
        {
            float3 sum2 = tex2D(colorIdMapSampler, value1).x + float3(-0.2509804, -0.5019608, -0.0);
            float3 product2 = factor1 * (abs(sum2) * abs(sum2) < 0.01 ? 1.0 : 0.0);
            bool4 condition = product2.xyzy < product2.zzxx;
            bool2 condition1 = condition.yw && condition.xz;

            value3 = condition1.x ? g_repaintColor1.xyz : condition1.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        }
        else
        {
            value3 = g_baseColor.xyz;
        }

        blended1 = lerp((blended - g_baseColor.xyz * value2) / (1.0 - value2), value3 * saturate(1.0 - dotProduct2)
            + sum5, factor1);
    }
    else
    {
        blended1 = lerp(blended, colorTint4.xyz * product6
            + (colorTint3.xyz * product5 + (colorTint1.xyz * product3 + product4 * colorTint2.xyz)),
            dot(float4(product3, product4, product5, product6), float4(1.0, 1.0, 1.0, 1.0)) * value4);
    }

    float3 camoEmissionMapXyz;

    if (DecalEmissionEnabled && EnabledProjectionDecalsCount != 0 && UseCamoEmission)
    {
        float4 camoEmissionMapSample = g_camoEmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
            float2(sum4, dotProduct1));

        if (camoEmissionMapSample.w != 1.0)
        {
            camoEmissionMapXyz = camoEmissionMapSample.xyz
                * g_camoEmissionPatternMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float2(frac(g_time.x * g_camoEmissionAnimationSpeed + camoEmissionMapSample.w), 0.5), 0.0).x;
        }
        else
        {
            camoEmissionMapXyz = camoEmissionMapSample.xyz;
        }
    }

    float sum7, product11, sum9, product20, sum12, product23, sum13, product22;
    float3 factor2, factor7, factor8, blended2;

    if (EnabledProjectionDecalsCount != 0)
    {
        sum7 = 1.0 - excludeMaskAndAOMapSample.x;

        float sum8 = (metallicGlossMapSample.x < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;

        factor2 = saturate(input.texcoord6.xyw);

        bool3 condition2 = 0.0 < input.texcoord6.xyz;
        bool3 condition3 = input.texcoord6.xyz < 1.0;

        product11 = (condition3.z && condition2.z && condition3.y && condition2.y && condition2.x && condition3.x ? 1.0
            : 0.0) * factor2.z;

        float4 projectionDecalMap1Sample = tex2D(g_projectionDecalMap1Sampler, factor2.xy);
        float product12 = sum7 * (saturate(sum8 * g_projectionDecal1Tint.w) * projectionDecalMap1Sample.w);

        blended2 = lerp(blended1, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, product11 * product12);
        sum9 = 1.0 - product12 * product11;

        if (EnabledProjectionDecalsCount >= 2)
        {
            factor7 = saturate(input.texcoord7.xyw);

            bool3 condition4 = 0.0 < input.texcoord7.xyz;
            bool3 condition5 = input.texcoord7.xyz < 1.0;

            product20 = (condition5.z && condition4.z && condition5.y && condition4.y && condition4.x && condition5.x
                ? 1.0 : 0.0) * factor7.z;

            float4 projectionDecalMap2Sample = tex2D(g_projectionDecalMap2Sampler, factor7.xy);
            float product21 = sum7 * (saturate(sum8 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);

            blended2 = lerp(blended2, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, product20
                * product21);
            sum12 = 1.0 - product21 * product20;
            product22 = sum12 * sum9;

            if (EnabledProjectionDecalsCount == 3)
            {
                factor8 = saturate(input.texcoord9.xyw);

                bool3 condition6 = 0.0 < input.texcoord9.xyz;
                bool3 condition7 = input.texcoord9.xyz < 1.0;

                product23 = (condition7.z && condition6.z && condition7.y && condition6.y && condition6.x
                    && condition7.x ? 1.0 : 0.0) * factor8.z;

                float4 projectionDecalMap3Sample = tex2D(g_projectionDecalMap3Sampler, factor8.xy);
                float product24 = sum7 * (saturate(sum8 * g_projectionDecal3Tint.w) * projectionDecalMap3Sample.w);

                blended2 = lerp(blended2, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, product23
                    * product24);
                sum13 = 1.0 - product24 * product23;
            }
        }
        else
        {
            product22 = sum9;
        }

        if (EnabledProjectionDecalsCount == 3)
        {
            product22 *= sum13;
        }
    }

    float3 product18, product17;

    if (UseCamoEmission)
    {
        if (!DecalEmissionEnabled || EnabledProjectionDecalsCount == 0)
        {
            float4 camoEmissionMapSample1 = tex2D(g_camoEmissionMapSampler, float2(sum4, dotProduct1));

            if (camoEmissionMapSample1.w != 1.0)
            {
                camoEmissionMapXyz = camoEmissionMapSample1.xyz
                    * tex2Dlod(g_camoEmissionPatternMapSampler,
                    float4(float2(frac(g_time.x * g_camoEmissionAnimationSpeed + camoEmissionMapSample1.w), 0.5), 0.0,
                    0.0)).x;
            }
            else
            {
                camoEmissionMapXyz = camoEmissionMapSample1.xyz;
            }
        }

        product17 = camoEmissionMapXyz * g_forwardEmissionBrightness * factor;

        if (EnabledProjectionDecalsCount != 0)
        {
            product18 = sum9 * product17;

            if (!DecalEmissionEnabled && EnabledProjectionDecalsCount >= 2)
            {
                product17 = product18 * sum12;
            }
        }
    }

    float carPaintMapX;
    float3 direction1, blended3;

    if (EnableCarPaint)
    {
        direction1 = normalize(sum6.yzx);

        float4 carPaintMapSample = tex2D(g_carPaintMapSampler, input.texcoord0.xy);
        float dotProduct4 = dot(-direction1, direction);
        float3 sum10 = direction * -(dotProduct4 * 2.0) - direction1;
        float2 factor5 = saturate((sum10.x + float2(-0.05, -0.1)) * -10.0);
        float2 product14 = factor5 * factor5 * (3.0 - factor5 * 2.0);
        float factor6 = saturate(dot(g_sunLight.m_dir.yzx, sum10));
        float product15 = factor6 * factor6;
        float product16 = product15 * product15;
        float dotProduct5 = dot(g_sh9[0], float4(1.0, sum10));
        float dotProduct6 = dot(g_sh9[1], float4(1.0, sum10));

        blended3 = lerp(lerp(lerp(float3(max(dotProduct5, 0.0001), max(dotProduct6, 0.0001),
            max(dot(g_sh9[2], float4(1.0, sum10)), 0.0001)), g_sunLight.m_color.xyz, product16), 0.85, product14.y),
            0.1, product14.x);

        if (EnabledProjectionDecalsCount == 0)
        {
            carPaintMapX = carPaintMapSample.x;
        }
        else
        {
            carPaintMapX = product22 * carPaintMapSample.x;
        }
    }
    else
    {
        direction1 = normalize(sum6).yzx;
    }

    float dotProduct3 = dot(direction1, direction);
    float factor3 = saturate(dotProduct3);
    float3 value6;

    if (EnabledProjectionDecalsCount == 0)
    {
        blended2 = blended1;
        value6 = blended1 * blended1;
    }
    else
    {
        value6 = blended2 * blended2;
    }

    float metallicGlossMapZ;

    if (EnabledProjectionDecalsCount == 0)
    {
        metallicGlossMapZ = metallicGlossMapSample.z;
    }
    else
    {
        metallicGlossMapZ = product22 * metallicGlossMapSample.z;
    }

    float3 blended4 = lerp(blended2,
        sqrt(lerp(value6, g_paintFresnelColor.xyz * g_paintFresnelColor.xyz,
        lerp(g_carPaintFresnelParams.z, 1.0, pow(1.0 - factor3, product13)))), metallicGlossMapZ * value5);
    float3 product25 = (value
        * pow(saturate(dot(direction.zxy, normalize(direction1.zxy - g_sunLight.m_dir))), g_specularParams.y)
        + blended4) * (factor4 * g_sunLight.m_color.xyz);
    float sum14 = product25.x + blended4.x * max(dot(g_sh9[0], float4(1.0, direction)), 0.0001);
    float sum15 = product25.y + blended4.y * max(dot(g_sh9[1], float4(1.0, direction)), 0.0001);
    float sum16 = product25.z + blended4.z * max(dot(g_sh9[2], float4(1.0, direction)), 0.0001);
    float product26 = excludeMaskAndAOMapSample.y * sum14;
    float product27 = excludeMaskAndAOMapSample.y * sum15;
    float product28 = excludeMaskAndAOMapSample.y * sum16;
    float product29;

    if (EnableCarPaint)
    {
        float sum11 = 1.0 - abs(dotProduct3);

        product29 = carPaintMapX * (sum11 * (sum11 * sum11) * 0.98 + 0.02);
    }

    if (DecalEmissionEnabled && EnabledProjectionDecalsCount != 0)
    {
        if ((g_decalUseEmission1 ? 1 : 0) != 0)
        {
            float3 decalEmissionMap1Xyz;

            if (EnabledProjectionDecalsCount == 1 && !UseCamoEmission)
            {
                float4 decalEmissionMap1Sample = tex2D(g_decalEmissionMap1Sampler, factor2.xy);

                if (decalEmissionMap1Sample.w != 1.0)
                {
                    decalEmissionMap1Xyz = decalEmissionMap1Sample.xyz
                        * tex2Dlod(g_decalEmissionPatternMap1Sampler,
                        float4(float2(frac(g_time.x * g_decalEmissionAnimationSpeed1 + decalEmissionMap1Sample.w),
                        0.5), 0.0, 0.0)).x;
                }
                else
                {
                    decalEmissionMap1Xyz = decalEmissionMap1Sample.xyz;
                }
            }

            float product19 = sum7 * product11 * g_decalForwardEmissionBrightness1;

            if (EnabledProjectionDecalsCount != 1 || UseCamoEmission)
            {
                float4 decalEmissionMap1Sample1 = g_decalEmissionMap1.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    factor2.xy);
                float3 decalEmissionMap1Xyz1;

                if (decalEmissionMap1Sample1.w != 1.0)
                {
                    decalEmissionMap1Xyz1 = decalEmissionMap1Sample1.xyz
                        * g_decalEmissionPatternMap1.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(frac(g_time.x * g_decalEmissionAnimationSpeed1 + decalEmissionMap1Sample1.w), 0.5),
                        0.0).x;
                }
                else
                {
                    decalEmissionMap1Xyz1 = decalEmissionMap1Sample1.xyz;
                }

                product17 = product19 * decalEmissionMap1Xyz1;

                if (UseCamoEmission)
                {
                    product17 += product18;
                }
            }
            else
            {
                product17 = decalEmissionMap1Xyz * product19;
            }
        }
        else if (UseCamoEmission)
        {
            product17 = product18;
        }
        else
        {
            product17 = 0.0;
        }

        if (EnabledProjectionDecalsCount >= 2)
        {
            product17 *= sum12;

            if ((g_decalUseEmission2 ? 1 : 0) != 0)
            {
                float4 decalEmissionMap2Sample = g_decalEmissionMap2.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    factor7.xy);
                float3 decalEmissionMap2Xyz;

                if (decalEmissionMap2Sample.w != 1.0)
                {
                    decalEmissionMap2Xyz = decalEmissionMap2Sample.xyz
                        * g_decalEmissionPatternMap2.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(frac(g_time.x * g_decalEmissionAnimationSpeed2 + decalEmissionMap2Sample.w), 0.5),
                        0.0).x;
                }
                else
                {
                    decalEmissionMap2Xyz = decalEmissionMap2Sample.xyz;
                }

                product17 += sum7 * product20 * g_decalForwardEmissionBrightness2 * decalEmissionMap2Xyz;
            }
        }
    }

    if (EnabledProjectionDecalsCount == 3 && (DecalEmissionEnabled || UseCamoEmission))
    {
        product17 *= sum13;

        if (DecalEmissionEnabled)
        {
            if ((g_decalUseEmission3 ? 1 : 0) != 0)
            {
                float4 decalEmissionMap3Sample = g_decalEmissionMap3.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    factor8.xy);
                float3 decalEmissionMap3Xyz;

                if (decalEmissionMap3Sample.w != 1.0)
                {
                    decalEmissionMap3Xyz = decalEmissionMap3Sample.xyz
                        * g_decalEmissionPatternMap3.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(frac(g_time.x * g_decalEmissionAnimationSpeed3 + decalEmissionMap3Sample.w), 0.5),
                        0.0).x;
                }
                else
                {
                    decalEmissionMap3Xyz = decalEmissionMap3Sample.xyz;
                }

                product17 += sum7 * product23 * g_decalForwardEmissionBrightness3 * decalEmissionMap3Xyz;
            }
        }
    }
    else if (!DecalEmissionEnabled && EnabledProjectionDecalsCount == 1 && UseCamoEmission)
    {
        product17 = product18;
    }

    if (EnableCarPaint)
    {
        product26 += product29 * (blended3.x - sum14 * excludeMaskAndAOMapSample.y);
        product27 += product29 * (blended3.y - sum15 * excludeMaskAndAOMapSample.y);
        product28 += product29 * (blended3.z - sum16 * excludeMaskAndAOMapSample.y);
    }

    if (UseCamoEmission || DecalEmissionEnabled && EnabledProjectionDecalsCount != 0)
    {
        product26 += product17.x;
        product27 += product17.y;
        product28 += product17.z;
    }

    float sum17 = product26 * input.texcoord5.w + input.texcoord5.x;
    float sum18 = product27 * input.texcoord5.w + input.texcoord5.y;
    float sum19 = product28 * input.texcoord5.w + input.texcoord5.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (g_isAlive ? PYROMETER_TANK_COLOR : g_pyrometerParams.xyz)
        * (sum19 + (sum18 + sum17)) : float3(sum17, sum18, sum19), 0.0);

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
        1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry3(PS_INPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_edgeDrawerData;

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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_decalEmissionEnabled, g_enableCarPaint, g_enabledProjectionDecalsCount, g_useCamoEmission, g_useOldCamoDetail, g_useRepaint);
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

