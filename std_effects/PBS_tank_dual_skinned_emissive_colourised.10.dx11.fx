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
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);
bool g_isChassis < bool exposed = true; string name = "Is Chassis"; string groupName = "Dirt Settings"; >;
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection bool g_enableShadows : IsShadowsEnabled = true : [true, false];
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
selection bool g_useCamoEmission < bool exposed = true; string name = "Using of emission technique in camouflage"; > = false : [true, false];
selection int g_enabledProjectionDecalsCount < bool exposed = true; string name = "Enabled decals count"; string groupName = "Decals Settings"; > = 0 : [0, 1, 2, 3];
selection bool g_decalEmissionEnabled < bool exposed = true; string name = "Using of emission technique for decals"; > = false : [true, false];
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
selection bool g_enableCarPaint < bool exposed = true; string name = "Enable Car Paint"; string groupName = "Car paint"; > = false : [true, false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared TextureCube g_PMREM : PMREM;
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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_carPaintMap < bool exposed = true; string name = "Car Paint Map"; string desc = "Clear Coat Amount, Clear Coat Gloss, Tile Mask"; string groupName = "Car paint"; string autoValue = "{diffuseMap}_CPM"; string fileFilter = "*_CPM.png;*_CPM.tga;*_CPM.dds"; >;
Texture2D g_carPaintTile < bool exposed = true; string name = "Tile"; string desc = "R - Metallic, B - Gloss, AG - Normal XY"; string groupName = "Car paint.Tile"; >;
Texture2D g_clearCoatTile < bool exposed = true; string name = "Tile"; string desc = "R - Gloss, B - Nothing, AG - Normal XY"; string groupName = "Car paint.Clear Coat Tile"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds"; >;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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

sampler excludeMaskAndAOMapSampler = sampler_state
{
    Texture = excludeMaskAndAOMap;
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

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler g_carPaintTileSampler = sampler_state
{
    Texture = g_carPaintTile;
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

sampler g_clearCoatTileSampler = sampler_state
{
    Texture = g_clearCoatTile;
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

sampler g_ssShadowMapSmlSampler = sampler_state
{
    Texture = g_ssShadowMap;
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
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord8 : TEXCOORD8;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_OUTPUT_3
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
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float value = g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w;
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0.xy);
    float sum2 = value * 2.0 - 1.0;
    float sum3 = normalMapSample.y * 2.0 - 1.0;
    float value1 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
    float2 value2 = g_forceCamoUV0 ? input.texcoord0.xy : input.texcoord0.zw;
    float factor = saturate(excludeMaskAndAOMapSample.w / g_exclusionImpact);
    float2 sum6 = value2 * tintTiling.xy + tintTiling.zw;
    float sum7 = sum6.x * tintRotation.x - sum6.y * tintRotation.y;
    float dotProduct = dot(sum6.yx, tintRotation.xy);
    float value7 = min(factor * (UseOldCamoDetail ? 1.7 : 5.0), 1.0);
    float sum30 = (dynamicObject ? 5.0 : 4.0) + (g_isAlive ? 24.0 : 0.0);

    output.sv_target0.zw = float2(0.0, (applyOverlay ? sum30 + 128.0 : sum30) * 0.003921569);
    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord5.xy / input.texcoord5.z : 0.0, 0.0, 0.0);

    float sum1, metallicGlossMapY, metallicGlossMapX, sum;
    float3 blended, value16;

    if (EnableCarPaint && !EnableDirt || !UseOldCamoDetail)
    {
        sum = value * 2.0;
        sum1 = normalMapSample.y * 2.0;

        if (!UseOldCamoDetail)
        {
            float value3 = min(metallicGlossMapSample.z, 0.9999);
            float product1 = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;
            float product2 = -g_repaintMetallic.w * (product1 * product1);
            float factor1 = saturate((product2 + saturate(value3 / g_exclusionImpact)) / (product2 + 1.0));
            float4 tintMapSample = tintMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, float2(sum7, dotProduct));
            float product8 = value7 * (tintMapSample.x * colorTint1.w);
            float product9 = value7 * (tintMapSample.y * colorTint2.w);
            float product10 = value7 * (tintMapSample.z * colorTint3.w);
            float product11 = value7 * (tintMapSample.w * colorTint4.w);
            float dotProduct1 = dot(float4(product8, product9, product10, product11), float4(1.0, 1.0, 1.0, 1.0));
            float factor2 = saturate(1.0 - dotProduct1);
            float2 glossMetallicMapXy;

            if (g_useGMCamoTexture)
            {
                glossMetallicMapXy = glossMetallicMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
                    float2(sum7, dotProduct)).xy;
            }
            else
            {
                bool condition2 = dotProduct1 < 0.0001;
                float value8 = condition2 ? product8 : product8 / dotProduct1;
                float value9 = condition2 ? product9 : product9 / dotProduct1;
                float value10 = condition2 ? product10 : product10 / dotProduct1;
                float value11 = condition2 ? product11 : product11 / dotProduct1;
                float product12 = value8 * glossCamo.x;
                float product13 = value9 * glossCamo.y;
                float product14 = value10 * glossCamo.z;

                glossMetallicMapXy = float2(dot(float4(product12, product13, product14, value11 * glossCamo.w),
                    float4(1.0, 1.0, 1.0, 1.0)),
                    dot(float4(value8 * metallicCamo.x, value9 * metallicCamo.y, value10 * metallicCamo.z, value11
                    * metallicCamo.w), float4(1.0, 1.0, 1.0, 1.0)));
            }

            if (g_useCamoNormalMap)
            {
                float4 camoNormalMapSample;

                if (!EnableCarPaint)
                {
                    camoNormalMapSample = tex2D(g_camoNormalMapSampler, float2(sum7, dotProduct));
                }

                float sum12 = sum - 1.0;
                float sum13 = sum1 - 1.0;
                float sum14 = value1 - 1.0;
                float sum17 = value1 + 0.0;
                float3 camoNormalMapXyz;
                float4 camoNormalMapSample1;

                if (EnableCarPaint)
                {
                    camoNormalMapSample1 = g_camoNormalMap.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                        float2(sum7, dotProduct));
                    camoNormalMapXyz = camoNormalMapSample1.xyz;
                }
                else
                {
                    camoNormalMapXyz = camoNormalMapSample.xyz;
                }

                float2 value12;

                if (EnableCarPaint)
                {
                    value12 = camoNormalMapSample1.xy * 2.0;
                }
                else
                {
                    value12 = camoNormalMapSample.yx * 2.0;
                }

                float2 sum9 = camoNormalMapXyz.xy * 2.0 - 1.0;
                float sum10 = 1.0 - min(dot(sum9, sum9), 1.0);
                float2 sum11 = g_camoNormalMapFactor * (value12 - 1.0) + 0.0;
                float value13;

                if (EnableCarPaint)
                {
                    value13 = camoNormalMapSample1.z * sum13;
                }
                else
                {
                    value13 = camoNormalMapSample.z * sum12;
                }

                float value14;

                if (EnableCarPaint)
                {
                    value14 = camoNormalMapSample1.z * sum12;
                }
                else
                {
                    value14 = camoNormalMapSample.z * sum13;
                }

                float sum15 = sum11.x + (value14 + 0.0);
                float sum16 = sum11.y + (value13 + 0.0);
                float value15;

                if (EnableCarPaint)
                {
                    value15 = sum15;
                }
                else
                {
                    value15 = sum16;
                    sum16 = sum15;
                }

                value16 = lerp(float3(sum12, sum13, sum17),
                    normalize(float3(value15, sum16, (g_camoNormalMapFactor * (sqrt(sum10) - 1.0) + 1.0)
                    * (camoNormalMapXyz.z * sum14 + 1.0))), factor);
            }
            else if (EnableCarPaint || EnableDirt)
            {
                value16 = float3(sum - 1.0, sum1 - 1.0, value1 + 0.0);
            }
            else
            {
                value16 = float3(sum2, sum3, value1);
            }

            float3 sum18 = diffuseMapSample.xyz - g_baseColor.xyz * value3;
            float2 sum19 = metallicGlossMapSample.xy - factor1 * float2(0.509, 0.23);
            bool2 condition1;
            float3 value4;

            if (UseRepaint)
            {
                float3 sum5 = tex2D(colorIdMapSampler, value2).x + float3(-0.2509804, -0.5019608, -0.0);
                float3 product3 = factor1 * (abs(sum5) * abs(sum5) < 0.01 ? 1.0 : 0.0);
                bool4 condition = product3.xyzy < product3.zzxx;

                condition1 = condition.yw && condition.xz;
                value4 = condition1.x ? g_repaintColor1.xyz : condition1.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
            }
            else
            {
                value4 = g_baseColor.xyz;
            }

            float value5;

            if (UseRepaint)
            {
                value5 = condition1.x ? g_repaintGloss.x : condition1.y ? g_repaintGloss.y : g_repaintGloss.z;
            }
            else
            {
                value5 = 0.509;
            }

            float value6;

            if (UseRepaint)
            {
                value6 = condition1.x ? g_repaintMetallic.x : condition1.y ? g_repaintMetallic.y : g_repaintMetallic.z;
            }
            else
            {
                value6 = 0.23;
            }

            float3 sum8 = value4 * factor2
                + (colorTint4.xyz * product11
                + (colorTint3.xyz * product10 + (colorTint1.xyz * product8 + product9 * colorTint2.xyz)));

            metallicGlossMapX = lerp(glossMetallicMapXy.x, value5, factor2) * factor1 + sum19.x;
            metallicGlossMapY = lerp(glossMetallicMapXy.y, value6, factor2) * factor1 + sum19.y;
            blended = lerp(sum18 / (1.0 - value3),
                lerp(sum8, sum18 * 1.8 + dot(sum8, float3(0.3333, 0.3333, 0.3333)), product1 * g_repaintGloss.w),
                factor1);
        }
    }

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float2 product;
    float3 sum4;
    float4 metallicDetailMapSample;

    if (EnableDirt || UseDetailMetallic)
    {
        product = input.texcoord0.xy * g_detailUVTiling.xy;

        if (UseDetailMetallic)
        {
            metallicDetailMapSample = tex2D(metallicDetailMapSampler, product);
            sum4 = metallicDetailMapSample.xyz + float3(0.5, -0.5, -0.5);
        }
    }

    float product4, product5, product6, product7, value17;
    float3 sum20;

    if (UseOldCamoDetail)
    {
        metallicGlossMapX = metallicGlossMapSample.x;
        metallicGlossMapY = metallicGlossMapSample.y;

        float4 tintMapSample1 = tex2D(tintMapSampler, float2(sum7, dotProduct));

        product4 = tintMapSample1.x * colorTint1.w;
        product5 = tintMapSample1.y * colorTint2.w;
        product6 = tintMapSample1.z * colorTint3.w;
        product7 = tintMapSample1.w * colorTint4.w;

        if (UseDetailMetallic)
        {
            value17 = -(metallicDetailMapSample.w * 0.3);
        }
        else
        {
            value17 = -0.15;
        }

        sum20 = colorTint3.xyz * product6 + (colorTint1.xyz * product4 + product5 * colorTint2.xyz);
    }

    float blended1, sum22, sum23, value21, sum27, sum28, sum29, sum31, factor7, factor8;
    float2 sum25, sum26;

    if (EnableDirt || UseDetailMetallic || UseOldCamoDetail)
    {
        sum31 = ((EnableDirt || UseDetailMetallic) ? 0.8 : 0.75) - metallicGlossMapX;
        factor7 = saturate(sum31 * (UseDetailMetallic ? 3.0 : EnableDirt ? 4.0 : 6.3));
        factor8 = saturate(((UseDetailMetallic ? 0.77 : UseOldCamoDetail ? 0.28 : 0.4) - metallicGlossMapY)
            * (UseDetailMetallic ? 5.0 : UseOldCamoDetail ? 25.0 : 7.0));

        if (EnableDirt)
        {
            float2 product15 = product * 0.5;
            float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
                float2(dot(product15, float2(0.866, -0.5)), dot(product15, float2(0.5, 0.866))));

            blended1 = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0),
                input.texcoord4.w);

            float value18 = g_isChassis ? 0.2 : input.texcoord4.w;
            float2 value19 = min(g_dirtWetParams.xy, float2(1.0, 0.3));
            float value20 = g_isChassis ? value19.y : g_dirtWetParams.y;

            sum22 = 1.0 - saturate((value18 - g_dirtWetParams.x) / value19.x);
            sum23 = 1.0 - (input.texcoord4.y - g_waterLevelWS) * 5.0;
            sum25 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
            value21 = max(1.0 - dot(sum25, sum25), 0.0);
            sum26 = float2(1.1, 1.0) - excludeMaskAndAOMapSample.yz;
            sum27 = sum26.x * 2.0;

            float product21 = sum27 * sum27;
            float factor6 = saturate(1.0 - value20 * (sum26.x * lerp(1.0 - value18, 1.0, value20)) * 20.0);

            sum28 = saturate(product21 * product21 * 10.0 * g_envDirtColor.w * g_dirtWetParams.y
                + staticDirtNormalMapSample.w) - factor6;
            sum29 = 1.0 - factor6;
        }
    }

    float sum24, product19;
    float3 direction;

    if (EnableCarPaint || EnableDirt)
    {
        direction = normalize(g_cameraPos.xyz - input.texcoord4.xyz);

        if (EnableDirt)
        {
            sum24 = 1.0 - abs(dot(direction, input.texcoord1));
            product19 = sum24 * sum24;
        }
    }

    if (!UseOldCamoDetail)
    {
        sum2 = value16.x;
        sum3 = value16.y;
        value1 = value16.z;
    }

    float sum21, product16, product17, product18;
    float3 factor3, factor4, factor5;
    float4 projectionDecalMap1Sample, projectionDecalMap2Sample, projectionDecalMap3Sample;

    if (EnabledProjectionDecalsCount != 0)
    {
        sum21 = 1.0 - excludeMaskAndAOMapSample.x;
        factor3 = saturate(input.texcoord6.xyw);

        bool3 condition3 = 0.0 < input.texcoord6.xyz;
        bool3 condition4 = input.texcoord6.xyz < 1.0;

        product16 = (condition4.z && condition3.z && condition4.y && condition3.y && condition3.x && condition4.x ? 1.0
            : 0.0) * factor3.z;
        projectionDecalMap1Sample = tex2D(g_projectionDecalMap1Sampler, factor3.xy);

        if (EnabledProjectionDecalsCount >= 2)
        {
            factor4 = saturate(input.texcoord7.xyw);

            bool3 condition5 = 0.0 < input.texcoord7.xyz;
            bool3 condition6 = input.texcoord7.xyz < 1.0;

            product17 = (condition6.z && condition5.z && condition6.y && condition5.y && condition5.x && condition6.x
                ? 1.0 : 0.0) * factor4.z;
            projectionDecalMap2Sample = tex2D(g_projectionDecalMap2Sampler, factor4.xy);

            if (EnabledProjectionDecalsCount == 3)
            {
                factor5 = saturate(input.texcoord10.xyw);

                bool3 condition7 = 0.0 < input.texcoord10.xyz;
                bool3 condition8 = input.texcoord10.xyz < 1.0;

                product18 = (condition8.z && condition7.z && condition8.y && condition7.y && condition7.x
                    && condition8.x ? 1.0 : 0.0) * factor5.z;
                projectionDecalMap3Sample = tex2D(g_projectionDecalMap3Sampler, factor5.xy);
            }
        }
    }

    bool3 condition9;
    float product20, value22;

    if (EnableCarPaint)
    {
        condition9 = g_carPaintTileParams.yzw < 0.0001;
        product20 = (1.0 - g_carPaintFresnelParams.y) * 10.0;
        value22 = g_carPaintFresnelParams.x >= 0.5 ? 1.0 : 0.0;
    }

    float value23;

    if (UseDetailMetallic)
    {
        value23 = sqrt(saturate(metallicGlossMapY - 0.22)) * saturate(sum31 * 5.0);
    }
    else if (!EnableDirt && UseOldCamoDetail)
    {
        value23 = factor7;
    }

    float metallicGlossMapY1, product24, product22;

    if (UseDetailMetallic || !EnableDirt && UseOldCamoDetail)
    {
        product22 = factor8 * value23;

        if (UseDetailMetallic)
        {
            metallicGlossMapY = saturate(lerp(metallicGlossMapY, metallicGlossMapY * sum4.x, product22 * 5.0));

            float2 product23 = saturate(1.0 - (metallicGlossMapY - 0.24) * 10.0) * factor7 * sum4.yz;

            metallicGlossMapX += product23.x * 0.35;
            product24 = product23.y * 0.11;

            if (!UseOldCamoDetail)
            {
                blended += product24;
            }

            if (EnableDirt)
            {
                metallicGlossMapY1 = metallicGlossMapY;
            }
        }
    }
    else if (UseOldCamoDetail)
    {
        metallicGlossMapY1 = metallicGlossMapSample.y;
    }

    float value25, sum33, sum34, blended5, blended9;
    float2 value26;
    float3 blended4;

    if (EnableDirt)
    {
        if (UseDetailMetallic)
        {
            factor7 = saturate((0.8 - metallicGlossMapX) * 4.0);
        }

        float sum32 = 1.0 - metallicGlossMapX;
        float value24;

        if (UseDetailMetallic || UseOldCamoDetail)
        {
            value24 = saturate((0.4 - metallicGlossMapY1) * 7.0);
        }
        else
        {
            value24 = factor8;
        }

        float product25 = saturate(metallicGlossMapY * 20.0 - 2.0) * (value24 * (factor7 * saturate(sum28 / sum29)));

        value25 = g_isChassis ? sum26.y * product25 : saturate(product25 * sum26.y - sum22) / max(1.0 - sum22, 0.6);

        float blended2 = lerp(saturate(blended1 * (sum27 * (value25 + sum32) + 0.1) * 10.0), 1.0, saturate(sum23));

        blended4 = lerp(float3(sum2, sum3, value1),
            normalize(float3(sum25.x + sum2, sum25.y + sum3, value1 * sqrt(value21))), saturate(value25));

        float product26 = saturate(2.366 - metallicGlossMapY * 5.917) * (blended2 * blended2);

        sum34 = product26 * ((1.0 - sum24 * (product19 * product19)) * (saturate(sum32 * 4.0 - 1.8) * 0.19999999 + 0.7)
            - 1.0) + 1.0;
        blended5 = lerp(lerp(metallicGlossMapX, 0.114, value25), (1.0 - value25 * 0.5) * 0.8, product26 * product26);
        blended9 = lerp(lerp(metallicGlossMapY, 0.23137255, value25), 0.1689, product26);

        if (EnableCarPaint)
        {
            sum33 = 1.0 - saturate(value25 * 5.0);
        }
    }
    else if (EnableCarPaint && !UseOldCamoDetail)
    {
        value26 = value16.xy;
    }

    float metallicGlossMapZ;

    if (EnableCarPaint)
    {
        if (EnableDirt)
        {
            value26 = blended4.xy;
        }
        else
        {
            metallicGlossMapZ = metallicGlossMapSample.z;
        }

        if (EnableDirt)
        {
            metallicGlossMapZ = sum33 * metallicGlossMapSample.z;
        }
    }

    if (!EnableDirt && (EnableCarPaint || EnabledProjectionDecalsCount != 0))
    {
        blended5 = metallicGlossMapX;
        blended9 = metallicGlossMapY;
    }

    float sum35, product28, sum36;
    float2 blended6;

    if (EnabledProjectionDecalsCount != 0)
    {
        sum35 = metallicGlossMapSample.z + (blended5 < 0.742 ? 0.33 : 0.0);
        product28 = sum21 * (saturate(sum35 * g_projectionDecal1Tint.w) * projectionDecalMap1Sample.w);

        float factor9 = saturate((product28 * product16 - 0.4) * 4.9999995);

        blended6 = lerp(float2(blended5, blended9), tex2D(g_projectionDecalGMMap1Sampler, factor3.xy).xy, factor9
            * factor9 * (3.0 - factor9 * 2.0));

        if (EnableCarPaint)
        {
            sum36 = 1.0 - product28 * product16;
        }
    }

    if (UseOldCamoDetail)
    {
        float3 diffuseMapXyz;

        if (EnableDirt && !UseDetailMetallic)
        {
            metallicGlossMapX = metallicGlossMapSample.x;
        }
        else if (UseDetailMetallic)
        {
            factor8 = saturate((0.28 - metallicGlossMapY) * 25.0);
            diffuseMapXyz = product24 + diffuseMapSample.xyz;
        }

        if (!UseDetailMetallic)
        {
            diffuseMapXyz = diffuseMapSample.xyz;
        }

        if (EnableDirt || UseDetailMetallic)
        {
            product22 = factor8 * saturate((0.75 - metallicGlossMapX) * 6.3);
        }

        blended = lerp(diffuseMapXyz, colorTint4.xyz * product7 + sum20,
            dot(float4(product4, product5, product6, product7), float4(1.0, 1.0, 1.0, 1.0))
            * saturate((value7 * product22 + value17) * 1.3));
    }

    float3 blended3, product27;

    if (EnableDirt)
    {
        blended3 = lerp(blended, g_envDirtColor.xyz, value25);
        product27 = sum34 * blended3;
        sum2 = blended4.x;
        sum3 = blended4.y;
        value1 = blended4.z;
        output.sv_target2.w = value25;
    }
    else
    {
        output.sv_target2.w = 0.0;

        if (EnableCarPaint || EnabledProjectionDecalsCount != 0)
        {
            product27 = blended;
        }
    }

    float product30;
    float2 blended7, blended8;

    if (EnabledProjectionDecalsCount != 0)
    {
        product27 = lerp(product27, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, product16 * product28);

        if (EnabledProjectionDecalsCount >= 2)
        {
            float product29 = sum21 * (saturate(sum35 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);

            product27 = lerp(product27, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, product17
                * product29);

            float factor10 = saturate((product29 * product17 - 0.4) * 4.9999995);

            blended7 = lerp(blended6, tex2D(g_projectionDecalGMMap2Sampler, factor4.xy).xy, factor10 * factor10
                * (3.0 - factor10 * 2.0));

            if (EnableCarPaint)
            {
                sum36 *= 1.0 - product29 * product17;
            }

            if (EnabledProjectionDecalsCount == 3)
            {
                product30 = sum21 * (saturate(sum35 * g_projectionDecal3Tint.w) * projectionDecalMap3Sample.w);
                product27 = lerp(product27, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, product18
                    * product30);

                float factor11 = saturate((product30 * product18 - 0.4) * 4.9999995);

                blended8 = lerp(blended7, tex2D(g_projectionDecalGMMap3Sampler, factor5.xy).xy, factor11 * factor11
                    * (3.0 - factor11 * 2.0));
            }
        }
        else if (EnableCarPaint)
        {
            blended5 = blended6.x;
        }

        if (EnableCarPaint)
        {
            if (EnabledProjectionDecalsCount == 2)
            {
                blended5 = blended7.x;
            }
            else if (EnabledProjectionDecalsCount == 3)
            {
                blended5 = blended8.x;
            }
        }
    }

    float value27, product42, value29;
    float3 sum56;

    if (EnableCarPaint)
    {
        value27 = blended5;

        if (EnabledProjectionDecalsCount == 0)
        {
            sum36 = g_carPaintTileParams.w;
        }
        else if (EnabledProjectionDecalsCount == 3)
        {
            sum36 *= 1.0 - product30 * product18;
        }

        float value28;

        if (EnabledProjectionDecalsCount == 0)
        {
            value28 = value22;
        }
        else
        {
            value28 = sum36;

            if (EnabledProjectionDecalsCount == 1)
            {
                blended9 = blended6.y;
            }
            else if (EnabledProjectionDecalsCount == 2)
            {
                blended9 = blended7.y;
            }
            else
            {
                blended9 = blended8.y;
            }
        }

        value29 = blended9;

        if (!(!g_enableCarPaintTile || condition9.z && condition9.y && condition9.x))
        {
            float product31 = metallicGlossMapSample.z * tex2D(g_carPaintMapSampler, input.texcoord0.xy).z;

            if (EnableDirt)
            {
                product31 *= sum33;
            }

            float3 direction1 = normalize(direction - g_sunLight.m_dir);
            float2 product32 = input.texcoord0.xy * g_carPaintTileParams.x;
            float2 product33 = normalize(float3(dot(input.texcoord2, direction1), dot(input.texcoord3, direction1),
                dot(input.texcoord1, direction1))).xy * g_carPaintTileBaselines.z;
            float dotProduct2 = dot(float2(1.0, -0.57735026), product33);
            float product34 = product33.y * 1.1547005;
            float value30 = floor(dotProduct2);
            float value31 = floor(product34);
            float value32 = frac(dotProduct2);
            float value33 = frac(product34);
            float sum37 = 1.0 - value32 - value33;
            bool condition10 = -sum37 >= 0.0;
            float value34 = condition10 ? 1.0 : 0.0;
            float2 value35 = condition10 ? float2(1.0, 0.0) : float2(-1.0, 1.0);
            float product35 = -sum37 * value35.x;
            float sum38 = value34 - value33 * value35.x;
            float sum39 = value34 - value32 * value35.x;
            float2 gradientX = ddx(product32);
            float2 gradientY = ddy(product32);
            float2 value36 = frac((value30 + value34) * float2(0.1234, 0.5));
            float2 value37 = frac((value31 + value34) * float2(0.1234, 0.5));
            float sum40 = value37.x + 12.34;
            float sum41 = value36.x + 12.34;
            float dotProduct3 = dot(float3(value36.x, value37.x.xx), float3(sum40.xx, sum41));
            float sum42 = dotProduct3 + value37.x;
            bool condition11 = 0.25 < value36.y;
            bool condition12 = 0.25 < value37.y;
            float product36 = frac(sum42 * (sum42 + (dotProduct3 + value36.x))) * 1024.0;
            float2 product37 = g_carPaintTileParams.x * input.texcoord0.xy;
            float sum43 = product37.x + frac(product36);
            float sum44 = product37.y + floor(product36) * 0.0009765625;
            float value38 = condition11 ? -sum43 : sum43;
            float value39 = condition12 ? -sum44 : sum44;
            float2 value40 = frac((value31 + value35.y) * float2(0.1234, 0.5));
            float dotProduct4 = dot(float3(value36.x, value40.x.xx), float3((value40.x + 12.34).xx, sum41));
            float sum45 = dotProduct4 + value40.x;
            bool condition13 = 0.25 < value40.y;
            float product38 = frac(sum45 * (sum45 + (dotProduct4 + value36.x))) * 1024.0;
            float sum46 = product37.x + frac(product38);
            float sum47 = product37.y + floor(product38) * 0.0009765625;
            float value41 = condition11 ? -sum46 : sum46;
            float value42 = condition13 ? -sum47 : sum47;
            float2 value43 = frac((value30 + value35.y) * float2(0.1234, 0.5));
            float dotProduct5 = dot(float3(value43.x, value37.x.xx), float3(sum40.xx, value43.x + 12.34));
            float sum48 = dotProduct5 + value37.x;
            bool condition14 = 0.25 < value43.y;
            float product39 = frac(sum48 * (sum48 + (dotProduct5 + value43.x))) * 1024.0;
            float sum49 = product37.x + frac(product39);
            float sum50 = product37.y + floor(product39) * 0.0009765625;
            float value44 = condition14 ? -sum49 : sum49;
            float value45 = condition12 ? -sum50 : sum50;
            float4 carPaintTileXyzw;

            if (UseOldCamoDetail)
            {
                carPaintTileXyzw = tex2Dgrad(g_carPaintTileSampler, float2(value44, value45), gradientX, gradientY);
            }
            else
            {
                carPaintTileXyzw = g_carPaintTile.SampleGrad(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float2(value44, value45), gradientX, gradientY);
            }

            float product40 = product31 * sum36;

            if (EnabledProjectionDecalsCount != 0)
            {
                product31 = product40;
                product40 *= g_carPaintTileParams.w;
            }

            float ratio = product40 / g_carPaintTileParams.x;
            float sum52 = value1 + 1.0;
            float2 sum53 = 1.0 - carPaintTileXyzw.yw;
            float4 carPaintTileSample, carPaintTileSample2;

            if (!UseOldCamoDetail)
            {
                carPaintTileSample = g_carPaintTile.SampleGrad(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float2(value38, value39), gradientX, gradientY);
                carPaintTileSample2 = g_carPaintTile.SampleGrad(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                    float2(value41, value42), gradientX, gradientY);
            }

            float value46;
            float2 sum51;

            if (EnableDirt || !UseOldCamoDetail)
            {
                sum51 = value26 + 0.0;
            }
            else
            {
                value46 = sum - 1.0;
            }

            float value47;

            if (EnableDirt || !UseOldCamoDetail)
            {
                value46 = sum51.x;
            }
            else
            {
                value47 = sum1 - 1.0;
            }

            if (EnableDirt || !UseOldCamoDetail)
            {
                value47 = sum51.y;
            }

            float3 carPaintTileXyz;
            float4 carPaintTileSample1, carPaintTileSample3;

            if (UseOldCamoDetail)
            {
                carPaintTileSample1 = tex2Dgrad(g_carPaintTileSampler, float2(value38, value39), gradientX, gradientY);
                carPaintTileSample3 = tex2Dgrad(g_carPaintTileSampler, float2(value41, value42), gradientX, gradientY);
                carPaintTileXyz = carPaintTileSample1.xyz;
            }
            else
            {
                carPaintTileXyz = carPaintTileSample.xyz;
            }

            float carPaintTileW;

            if (UseOldCamoDetail)
            {
                carPaintTileW = carPaintTileSample1.w;
            }
            else
            {
                carPaintTileW = carPaintTileSample2.w;
            }

            float3 carPaintTileXyz1;

            if (UseOldCamoDetail)
            {
                carPaintTileXyz1 = carPaintTileSample3.xyz;
            }
            else
            {
                carPaintTileXyz1 = carPaintTileSample2.xyz;
            }

            float carPaintTileW1;

            if (UseOldCamoDetail)
            {
                carPaintTileW1 = carPaintTileSample3.w;
            }
            else
            {
                carPaintTileW1 = carPaintTileSample.w;
            }

            float value48 = condition11 ? 1.0 - carPaintTileW : carPaintTileW;
            float value49 = condition11 ? 1.0 - carPaintTileW1 : carPaintTileW1;
            float value50;

            if (UseOldCamoDetail)
            {
                value50 = value48;
            }
            else
            {
                value50 = value49;
                value49 = value48;
            }

            float sum54 = dot(float3(value50, value49, condition14 ? sum53.y : carPaintTileXyzw.w),
                float3(product35, sum38, sum39)) * 2.0 - 1.0;
            float sum55 = dot(float3(condition12 ? 1.0 - carPaintTileXyz.y : carPaintTileXyz.y, condition13 ? 1.0
                - carPaintTileXyz1.y : carPaintTileXyz1.y, condition12 ? sum53.x : carPaintTileXyzw.y),
                float3(product35, sum38, sum39)) * 2.0 - 1.0;
            float dotProduct6 = dot(float2(sum54, sum55), float2(sum54, sum55));
            float3 direction2 = normalize(float3(ratio * sum54, ratio * sum55, sqrt(1.0 - min(dotProduct6, 1.0))
                + 0.0001));
            float dotProduct7 = dot(float3(value46, value47, sum52), float3(direction2.xy * -1.0, direction2.z));
            float2 product41 = -direction2.xy * -1.0;

            sum3 = product41.y + dotProduct7 * value47 / sum52;
            value1 = dotProduct7 * sum52 / sum52 - direction2.z;
            value27 = saturate((dot(float3(carPaintTileXyz.z, carPaintTileXyz1.z, carPaintTileXyzw.z),
                float3(product35, sum38, sum39)) - g_carPaintTileBaselines.y) * g_carPaintTileParams.z * product31
                + blended5);
            value29 = saturate((dot(float3(carPaintTileXyz.x, carPaintTileXyz1.x, carPaintTileXyzw.x),
                float3(product35, sum38, sum39)) - g_carPaintTileBaselines.x) * g_carPaintTileParams.y * product31
                + blended9);
            sum2 = product41.x + dotProduct7 * value46 / sum52;
        }

        float3 value51;

        if (!EnableDirt && EnabledProjectionDecalsCount == 0)
        {
            value51 = -blended;
        }
        else if (EnabledProjectionDecalsCount != 0)
        {
            value51 = -product27;
        }
        else
        {
            value51 = -blended3 * sum34;
        }

        sum56 = value51 + g_paintFresnelColor.xyz;
        product42 = metallicGlossMapZ * value28;

        if (EnabledProjectionDecalsCount != 0)
        {
            product42 *= value22;
        }
    }

    float3 direction3 = normalize(value1 * ((input10 ? 1.0 : -1.0) * input.texcoord1)
        + (sum2 * input.texcoord2 + sum3 * input.texcoord3));

    if (EnableCarPaint)
    {
        output.sv_target0.xy = float2(value29, value27);
    }
    else if (!EnableDirt && EnabledProjectionDecalsCount == 0 && (UseDetailMetallic || !UseOldCamoDetail))
    {
        output.sv_target0.xy = float2(metallicGlossMapY, metallicGlossMapX);
    }
    else if (EnabledProjectionDecalsCount == 1)
    {
        output.sv_target0.xy = blended6.yx;
    }
    else if (EnabledProjectionDecalsCount == 2)
    {
        output.sv_target0.xy = blended7.yx;
    }
    else if (EnabledProjectionDecalsCount == 3)
    {
        output.sv_target0.xy = blended8.yx;
    }
    else if (!EnableDirt)
    {
        output.sv_target0.xy = metallicGlossMapSample.yx;
    }
    else
    {
        output.sv_target0.xy = float2(blended9, blended5);
    }

    output.sv_target1 = float4(direction3 * 0.5 + 0.5, 1.0 - excludeMaskAndAOMapSample.y);

    if (EnableCarPaint)
    {
        output.sv_target2.xyz = product42
            * (lerp(g_carPaintFresnelParams.z, 1.0, pow(1.0 - saturate(dot(direction, direction3)), product20))
            * sum56) + product27;
    }
    else if (!EnableDirt && EnabledProjectionDecalsCount == 0)
    {
        output.sv_target2.xyz = blended;
    }
    else
    {
        output.sv_target2.xyz = product27;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input, uniform int EnabledProjectionDecalsCount)
{
    VS_OUTPUT_1 output;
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
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat);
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

    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(float3(value9 * sum + (value6 * input.blendweight0.x + product), value10 * sum
        + (value7 * input.blendweight0.x + product1), value11 * sum + (value8 * input.blendweight0.x + product2)));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum7, sum8, sum9)) * sum + sum11,
        dot(world7.xyz, float3(sum7, sum8, sum9)) * sum + sum12, dot(world8.xyz, float3(sum7, sum8, sum9)) * sum
        + sum13));
    output.texcoord3 = normalize(float3(dotProduct * sum + sum14, dot(world7.xyz, float3(product3, product4, product5))
        * sum + sum15, dot(world8.xyz, float3(product3, product4, product5)) * sum
        + (dotProduct1 * input.blendweight0.x + product6)));
    output.texcoord8 = float4(sum1, sum2, sum3, transformed.w);

    float sum40, sum45, sum48, dotProduct4, value13, sum49, ratio3, sum57, sum62, sum65, dotProduct6, value14, sum66,
        ratio5, sum47, sum64;
    float2 sum42, sum59;

    if (EnabledProjectionDecalsCount != 0)
    {
        float2 product7 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float sum16 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product7.y;
        float sum17 = product7.y + product7.x;
        float sum18 = sum17 * 2.0;
        float sum19 = sum16 * 2.0;
        float3 product8 = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float sum20 = 1.0 - (product8.y + product8.x) * 2.0;
        float2 product9 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum21 = product9.yyx + product8;
        float sum22 = product9.x - product8.z;
        float sum23 = sum22 * 2.0;
        float sum24 = sum21.z * 2.0;
        float2 sum25 = 1.0 - sum21.xy * 2.0;
        float2 ratio = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float product10 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float product11 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum26 = product11 - product10;
        float sum27 = product11 + product10;
        float sum28 = sum27 * 2.0;
        float sum29 = sum26 * 2.0;
        float sum30 = dot(float4(input.position0.xyz, 1.0),
            float4(sum25.y * ratio.x, sum29 * ratio.x, sum18 * ratio.x, ratio.x
            * -dot(float3(sum25.y, sum29, sum18), g_projectionDecal1PosDoubleSided.xyz))) * 0.5 + 0.5;
        float sum31 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum19 * ratio.y, -sum24 * ratio.y, -sum20 * ratio.y,
            -dot(float3(-sum19, -sum24, -sum20), g_projectionDecal1PosDoubleSided.xyz) * ratio.y)) * 0.5;
        float3 direction = normalize(float3(sum5, sum6, sum4));
        float dotProduct2 = dot(float3(sum28, sum25.x, sum23), g_projectionDecal1PosDoubleSided.xyz);
        float dotProduct3 = dot(-normalize(float3(sum28, sum25.x, sum23)), direction);
        float value12 = 0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct3) : dotProduct3;
        float sum32 = 1.0 - g_projectionDecal1ScaleMaxAngleCos.w;
        float ratio1 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;

        if (EnabledProjectionDecalsCount >= 2)
        {
            float2 product12 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
            float sum33 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product12.y;
            float sum34 = product12.y + product12.x;
            float sum35 = sum34 * 2.0;
            float sum36 = sum33 * 2.0;
            float3 product13 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
            float sum37 = 1.0 - (product13.y + product13.x) * 2.0;
            float2 product14 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
            float3 sum38 = product14.yyx + product13;
            float sum39 = product14.x - product13.z;

            sum40 = sum39 * 2.0;

            float sum41 = sum38.z * 2.0;

            sum42 = 1.0 - sum38.xy * 2.0;

            float2 ratio2 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
            float product15 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
            float product16 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
            float sum43 = product16 - product15;
            float sum44 = product16 + product15;

            sum45 = sum44 * 2.0;

            float sum46 = sum43 * 2.0;

            sum47 = dot(float4(input.position0.xyz, 1.0),
                float4(sum42.y * ratio2.x, sum46 * ratio2.x, sum35 * ratio2.x, ratio2.x
                * -dot(float3(sum42.y, sum46, sum35), g_projectionDecal2PosDoubleSided.xyz))) * 0.5 + 0.5;
            sum48 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                float4(-sum36 * ratio2.y, -sum41 * ratio2.y, -sum37 * ratio2.y,
                -dot(float3(-sum36, -sum41, -sum37), g_projectionDecal2PosDoubleSided.xyz) * ratio2.y)) * 0.5;
            dotProduct4 = dot(float3(sum45, sum42.x, sum40), g_projectionDecal2PosDoubleSided.xyz);

            float dotProduct5 = dot(-normalize(float3(sum45, sum42.x, sum40)), direction);

            value13 = 0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct5) : dotProduct5;
            sum49 = 1.0 - g_projectionDecal2ScaleMaxAngleCos.w;
            ratio3 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;

            if (EnabledProjectionDecalsCount == 3)
            {
                float2 product17 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
                float sum50 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z
                    - product17.y;
                float sum51 = product17.y + product17.x;
                float sum52 = sum51 * 2.0;
                float sum53 = sum50 * 2.0;
                float3 product18 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
                float sum54 = 1.0 - (product18.y + product18.x) * 2.0;
                float2 product19 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
                float3 sum55 = product19.yyx + product18;
                float sum56 = product19.x - product18.z;

                sum57 = sum56 * 2.0;

                float sum58 = sum55.z * 2.0;

                sum59 = 1.0 - sum55.xy * 2.0;

                float2 ratio4 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
                float product20 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
                float product21 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
                float sum60 = product21 - product20;
                float sum61 = product21 + product20;

                sum62 = sum61 * 2.0;

                float sum63 = sum60 * 2.0;

                sum64 = dot(float4(input.position0.xyz, 1.0),
                    float4(sum59.y * ratio4.x, sum63 * ratio4.x, sum52 * ratio4.x, ratio4.x
                    * -dot(float3(sum59.y, sum63, sum52), g_projectionDecal3PosDoubleSided.xyz))) * 0.5 + 0.5;
                sum65 = 0.5 - dot(float4(input.position0.xyz, 1.0),
                    float4(-sum53 * ratio4.y, -sum58 * ratio4.y, -sum54 * ratio4.y,
                    -dot(float3(-sum53, -sum58, -sum54), g_projectionDecal3PosDoubleSided.xyz) * ratio4.y)) * 0.5;
                dotProduct6 = dot(float3(sum62, sum59.x, sum57), g_projectionDecal3PosDoubleSided.xyz);

                float dotProduct7 = dot(-normalize(float3(sum62, sum59.x, sum57)), direction);

                value14 = 0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct7) : dotProduct7;
                sum66 = 1.0 - g_projectionDecal3ScaleMaxAngleCos.w;
                ratio5 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
            }
        }

        output.texcoord6 = float4(sum30, sum31,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio1 * sum28, sum25.x * ratio1, ratio1 * sum23,
            dot(float2(-dotProduct2, 1.0), float2(ratio1, 0.5)))), value12 >= sum32 ? 1.0 : 0.0);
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
        output.texcoord7 = float4(sum47, sum48,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio3 * sum45, sum42.x * ratio3, ratio3 * sum40,
            dot(float2(-dotProduct4, 1.0), float2(ratio3, 0.5)))), value13 >= sum49 ? 1.0 : 0.0);
    }

    if (EnabledProjectionDecalsCount != 3)
    {
        output.texcoord10 = 0.0;
    }
    else
    {
        output.texcoord10 = float4(sum64, sum65,
            dot(float4(input.position0.xyz, 1.0),
            float4(ratio5 * sum62, sum59.x * ratio5, ratio5 * sum57,
            dot(float2(-dotProduct6, 1.0), float2(ratio5, 0.5)))), value14 >= sum66 ? 1.0 : 0.0);
    }

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input, uniform bool EnableCarPaint, uniform bool EnableShadows,
    uniform int EnabledProjectionDecalsCount, uniform bool UseCamoEmission)
{
    PS_OUTPUT_1 output;
    float sum16;
    float3 product9;
    float4 excludeMaskAndAOMapSample1;

    if (EnableCarPaint)
    {
        float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
        float value = g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w;
        float sum = value * 2.0;
        float sum1 = normalMapSample.y * 2.0;
        float sum2 = value * 2.0 - 1.0;
        float sum3 = normalMapSample.y * 2.0 - 1.0;
        float value1 = sqrt(1.0 - min(dot(float2(sum2, sum3), float2(sum2, sum3)), 1.0));
        bool2 condition = g_clearCoatTileParams.yw < 0.0001;
        float value3;

        if (!(!g_enableClearCoatTile || condition.y && condition.x))
        {
            float2 product = input.texcoord0.xy * g_clearCoatTileParams.x;
            float3 clearCoatTileXyw;

            if (EnabledProjectionDecalsCount != 0 || UseCamoEmission)
            {
                clearCoatTileXyw = g_clearCoatTile.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, product).xyw;
            }
            else
            {
                clearCoatTileXyw = tex2D(g_clearCoatTileSampler, product).xwy;
            }

            float2 sum4 = clearCoatTileXyw.yz * 2.0 - 1.0;
            float2 ratio = sum4 * g_clearCoatTileParams.w / g_clearCoatTileParams.x;
            float3 value2;

            if (EnabledProjectionDecalsCount != 0 || UseCamoEmission)
            {
                value2 = normalize(float3(ratio.yx, sqrt(1.0 - min(dot(sum4.yx, sum4.yx), 1.0)) + 0.0001));
            }
            else
            {
                value2 = normalize(float3(ratio, sqrt(1.0 - min(dot(sum4, sum4), 1.0)) + 0.0001));
            }

            float sum5 = sum - 1.0;
            float sum6 = sum1 - 1.0;
            float sum7 = value1 + 1.0;
            float dotProduct = dot(float3(sum5, sum6, sum7), float3(value2.xy * -1.0, value2.z));
            float2 product1 = -value2.xy * -1.0;

            value3 = clearCoatTileXyw.x * g_clearCoatTileParams.y;
            value1 = dotProduct * sum7 / sum7 - value2.z;
            sum3 = product1.y + dotProduct * sum6 / sum7;
            sum2 = product1.x + dotProduct * sum5 / sum7;
        }
        else
        {
            value3 = 0.0;
        }

        float3 sum8 = value1 * input.texcoord1 + (sum2 * input.texcoord2 + sum3 * input.texcoord3);
        float value4 = rsqrt(dot(sum8, sum8));
        float3 direction = normalize(sum8);
        float4 carPaintMapSample = tex2D(g_carPaintMapSampler, input.texcoord0.xy);
        float product2 = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy).z
            * carPaintMapSample.x;
        float sum9 = carPaintMapSample.y - value3;
        float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord8.xyz);
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
        float dotProduct1 = dot(-direction1, direction);
        float3 sum10 = direction * -(dotProduct1 * 2.0) - direction1;
        float dotProduct2 = dot(direction1, direction);
        float factor1 = saturate(dot(direction, -g_sunLight.m_dir));
        float factor2 = saturate(dot(direction, direction2));
        float dotProduct3 = dot(-g_sunLight.m_dir, direction2);
        float sum11 = 1.0 - sum9 * sum9;
        float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum11, abs(dotProduct2)), 0.0, 0.0));
        float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, 0.04);
        float sum12 = min(abs(dotProduct2) * 2.0, 1.0) * 0.5 + 0.5;
        float value5 = max(sum11 * sum11 * g_PMREMSettings.x + g_PMREMSettings.y, 0.0);
        float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(sum9 * 1.35) * (sum10 - sum8 * value4)
            + direction, sum12 * value5);
        bool condition1 = 0.0 >= g_PMREMSettings.z;
        float product4 = pMREMSample.w * 9.0;
        float value6 = max(sum11 * sum11 + max(0.3 - abs(sum9) * 1.3, 0.0), 0.01597927);
        float value7 = min(value6 * value6, 1.0);
        float product5 = value7 * value7;
        float sum13 = (factor2 * product5 - factor2) * factor2 + 1.0;
        float ratio1 = product5 / (sum13 * sum13 * 3.1415925);
        float product6 = value7 * 0.5;
        float sum14 = 1.0 - value7 * 0.5;
        float ratio2 = 0.25 / ((abs(dotProduct2) * sum14 + product6) * (factor1 * sum14 + product6) + 1.1755e-38);
        float sum15 = dotProduct3 * -5.55473 - 6.98316;
        float3 product7 = product3
            * (factor1 * (ratio2 * ratio1 * (exp2(dotProduct3 * sum15) * 0.9600008 + 0.039999183)));
        float factor3 = saturate(dotProduct2);

        sum16 = 1.0 - product2 * (exp2(factor3 * (factor3 * -5.55473 - 6.98316)) * 0.96 + 0.04);

        if (EnableShadows)
        {
            float3 factor = saturate(tex2Dlod(g_ssShadowMapSmlSampler,
                float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0)).xyz);

            product7 *= (1.0 - min(factor.z + factor.x, 1.0)) * (1.0 - factor.y);
        }

        product9 = product2 * ((condition1 ? exp2(product4) * (pMREMSample.xyz * pMREMSample.xyz) * 0.125
            : pMREMSample.xyz) * 0.9999796 * blended + product7);

        if (EnabledProjectionDecalsCount != 0 || UseCamoEmission)
        {
            excludeMaskAndAOMapSample1 = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
                input.texcoord0.xy);
        }
    }

    float factor7;

    if (EnableCarPaint || EnabledProjectionDecalsCount != 0 || UseCamoEmission)
    {
        factor7 = saturate(g_GBufferChannel2.Load(int3(int2(input.sv_position0.xy), 0)).w * 5.0);

        float3 camoEmissionMapXyz;
        float4 avgLumTexSample, excludeMaskAndAOMapSample;

        if (EnabledProjectionDecalsCount >= 2 || UseCamoEmission)
        {
            avgLumTexSample = g_avgLumTex.Load(int3(0, 0, 0));

            if (UseCamoEmission)
            {
                float2 sum17 = (g_forceCamoUV0 ? input.texcoord0.xy : input.texcoord0.zw) * tintTiling.xy
                    + tintTiling.zw;
                float sum18 = sum17.x * tintRotation.x - sum17.y * tintRotation.y;
                float dotProduct4 = dot(sum17.yx, tintRotation.xy);

                if (EnableCarPaint || EnabledProjectionDecalsCount != 0)
                {
                    float4 camoEmissionMapSample = g_camoEmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                        float2(sum18, dotProduct4));

                    if (camoEmissionMapSample.w != 1.0)
                    {
                        float value8 = frac(g_time.x * g_camoEmissionAnimationSpeed + camoEmissionMapSample.w);
                        float camoEmissionPatternMapX;

                        if (EnabledProjectionDecalsCount == 0)
                        {
                            camoEmissionPatternMapX = tex2Dlod(g_camoEmissionPatternMapSampler,
                                float4(float2(value8, 0.5), 0.0, 0.0)).x;
                        }
                        else
                        {
                            camoEmissionPatternMapX = g_camoEmissionPatternMap.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(value8, 0.5), 0.0).x;
                        }

                        camoEmissionMapXyz = camoEmissionPatternMapX * camoEmissionMapSample.xyz;
                    }
                    else
                    {
                        camoEmissionMapXyz = camoEmissionMapSample.xyz;
                    }
                }
                else
                {
                    float4 camoEmissionMapSample1 = tex2D(g_camoEmissionMapSampler, float2(sum18, dotProduct4));

                    if (camoEmissionMapSample1.w != 1.0)
                    {
                        camoEmissionMapXyz = tex2Dlod(g_camoEmissionPatternMapSampler,
                            float4(float2(frac(g_time.x * g_camoEmissionAnimationSpeed + camoEmissionMapSample1.w),
                            0.5), 0.0, 0.0)).x * camoEmissionMapSample1.xyz;
                    }
                    else
                    {
                        camoEmissionMapXyz = camoEmissionMapSample1.xyz;
                    }
                }
            }

            if (!EnableCarPaint)
            {
                excludeMaskAndAOMapSample = tex2D(excludeMaskAndAOMapSampler, input.texcoord0.xy);
            }
        }

        float excludeMaskAndAOMapX;

        if (EnableCarPaint && EnabledProjectionDecalsCount != 0)
        {
            excludeMaskAndAOMapX = excludeMaskAndAOMapSample1.x;
        }
        else if (EnabledProjectionDecalsCount == 1 && UseCamoEmission || EnabledProjectionDecalsCount >= 2)
        {
            excludeMaskAndAOMapX = excludeMaskAndAOMapSample.x;
        }

        float product11, sum19, product10;
        float3 factor4;

        if (EnabledProjectionDecalsCount != 0
            && (EnableCarPaint || EnabledProjectionDecalsCount != 1 || UseCamoEmission))
        {
            sum19 = 1.0 - excludeMaskAndAOMapX;

            if (EnableCarPaint || UseCamoEmission)
            {
                factor4 = saturate(input.texcoord6.xyw);

                bool3 condition2 = 0.0 < input.texcoord6.xyz;
                bool3 condition3 = input.texcoord6.xyz < 1.0;

                product10 = (condition3.z && condition2.z && condition3.y && condition2.y && condition2.x
                    && condition3.x ? 1.0 : 0.0) * factor4.z;
                product11 = product10 * (tex2D(g_projectionDecalMap1Sampler, factor4.xy).w * g_projectionDecal1Tint.w);

                if (EnableCarPaint)
                {
                    sum16 = lerp(sum16, 1.0, sum19 * product11);
                }
            }
        }

        if (UseCamoEmission)
        {
            float excludeMaskAndAOMapW;

            if (EnableCarPaint)
            {
                excludeMaskAndAOMapW = excludeMaskAndAOMapSample1.w;
            }
            else
            {
                excludeMaskAndAOMapW = excludeMaskAndAOMapSample.w;
            }

            float3 product8 = avgLumTexSample.x * (camoEmissionMapXyz * g_deferredEmissionBrightness)
                * saturate(excludeMaskAndAOMapW / g_exclusionImpact);

            if (EnableCarPaint)
            {
                product9 += product8;
            }
            else
            {
                product9 = product8;
            }
        }

        if (EnabledProjectionDecalsCount != 0 && (EnableCarPaint || UseCamoEmission))
        {
            product9 *= 1.0 - product11 * sum19;
        }

        if (EnabledProjectionDecalsCount != 0)
        {
            if (g_decalUseEmission1)
            {
                float product16;
                float3 factor8, decalEmissionMap1Xyz;

                if (!UseCamoEmission)
                {
                    if (EnabledProjectionDecalsCount == 1)
                    {
                        product16 = g_avgLumTex.Load(int3(0, 0, 0)).x * g_decalDeferredEmissionBrightness1;
                    }

                    if (!EnableCarPaint)
                    {
                        factor8 = saturate(input.texcoord6.xyw);

                        bool3 condition8 = 0.0 < input.texcoord6.xyz;
                        bool3 condition9 = input.texcoord6.xyz < 1.0;

                        product10 = (condition9.z && condition8.z && condition9.y && condition8.y && condition8.x
                            && condition9.x ? 1.0 : 0.0) * factor8.z;

                        if (EnabledProjectionDecalsCount >= 2)
                        {
                            float4 decalEmissionMap1Sample = g_decalEmissionMap1.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, factor8.xy);

                            if (decalEmissionMap1Sample.w != 1.0)
                            {
                                decalEmissionMap1Xyz = g_decalEmissionPatternMap1.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(frac(g_time.x * g_decalEmissionAnimationSpeed1 + decalEmissionMap1Sample.w), 0.5), 0.0).x * decalEmissionMap1Sample.xyz;
                            }
                            else
                            {
                                decalEmissionMap1Xyz = decalEmissionMap1Sample.xyz;
                            }
                        }
                    }
                }

                if (EnabledProjectionDecalsCount != 1 || UseCamoEmission)
                {
                    product16 = avgLumTexSample.x * g_decalDeferredEmissionBrightness1;
                }

                float product17;
                float3 decalEmissionMap1Xyz1, decalEmissionMap1Xyz2;

                if (EnableCarPaint || EnabledProjectionDecalsCount != 1 || UseCamoEmission)
                {
                    product17 = product16 * (sum19 * product10);

                    if (EnableCarPaint || UseCamoEmission)
                    {
                        float4 decalEmissionMap1Sample1 = g_decalEmissionMap1.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, factor4.xy);

                        if (decalEmissionMap1Sample1.w != 1.0)
                        {
                            float value9 = frac(g_time.x * g_decalEmissionAnimationSpeed1 + decalEmissionMap1Sample1.w);
                            float decalEmissionPatternMap1X;

                            if (EnabledProjectionDecalsCount != 1 || UseCamoEmission)
                            {
                                decalEmissionPatternMap1X = g_decalEmissionPatternMap1.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(value9, 0.5), 0.0).x;
                            }
                            else
                            {
                                decalEmissionPatternMap1X = tex2Dlod(g_decalEmissionPatternMap1Sampler,
                                    float4(float2(value9, 0.5), 0.0, 0.0)).x;
                            }

                            decalEmissionMap1Xyz1 = decalEmissionPatternMap1X * decalEmissionMap1Sample1.xyz;
                        }
                        else
                        {
                            decalEmissionMap1Xyz1 = decalEmissionMap1Sample1.xyz;
                        }
                    }
                }
                else
                {
                    float4 decalEmissionMap1Sample2 = tex2D(g_decalEmissionMap1Sampler, factor8.xy);

                    if (decalEmissionMap1Sample2.w != 1.0)
                    {
                        decalEmissionMap1Xyz2 = tex2Dlod(g_decalEmissionPatternMap1Sampler,
                            float4(float2(frac(g_time.x * g_decalEmissionAnimationSpeed1 + decalEmissionMap1Sample2.w),
                            0.5), 0.0, 0.0)).x * decalEmissionMap1Sample2.xyz;
                    }
                    else
                    {
                        decalEmissionMap1Xyz2 = decalEmissionMap1Sample2.xyz;
                    }
                }

                if (!EnableCarPaint && EnabledProjectionDecalsCount >= 2 && !UseCamoEmission)
                {
                    product9 = decalEmissionMap1Xyz * product17;
                }
                else if (EnableCarPaint || UseCamoEmission)
                {
                    product9 += product17 * decalEmissionMap1Xyz1;
                }
                else
                {
                    product9 = decalEmissionMap1Xyz2
                        * (product16 * ((1.0 - tex2D(excludeMaskAndAOMapSampler, input.texcoord0.xy).x) * product10));
                }
            }
            else if (!EnableCarPaint && !UseCamoEmission)
            {
                product9 = 0.0;
            }

            if (EnabledProjectionDecalsCount >= 2)
            {
                float3 factor5 = saturate(input.texcoord7.xyw);
                bool3 condition4 = 0.0 < input.texcoord7.xyz;
                bool3 condition5 = input.texcoord7.xyz < 1.0;
                float product12 = (condition5.z && condition4.z && condition5.y && condition4.y && condition4.x
                    && condition5.x ? 1.0 : 0.0) * factor5.z;
                float product13 = product12
                    * (tex2D(g_projectionDecalMap2Sampler, factor5.xy).w * g_projectionDecal2Tint.w);

                product9 *= 1.0 - product13 * sum19;

                if (g_decalUseEmission2)
                {
                    float4 decalEmissionMap2Sample = g_decalEmissionMap2.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                        factor5.xy);
                    float3 decalEmissionMap2Xyz;

                    if (decalEmissionMap2Sample.w != 1.0)
                    {
                        decalEmissionMap2Xyz = g_decalEmissionPatternMap2.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(frac(g_time.x * g_decalEmissionAnimationSpeed2 + decalEmissionMap2Sample.w), 0.5), 0.0).x * decalEmissionMap2Sample.xyz;
                    }
                    else
                    {
                        decalEmissionMap2Xyz = decalEmissionMap2Sample.xyz;
                    }

                    product9 += avgLumTexSample.x * g_decalDeferredEmissionBrightness2 * (sum19 * product12)
                        * decalEmissionMap2Xyz;
                }

                float product15;

                if (EnabledProjectionDecalsCount == 3)
                {
                    float3 factor6 = saturate(input.texcoord10.xyw);
                    bool3 condition6 = 0.0 < input.texcoord10.xyz;
                    bool3 condition7 = input.texcoord10.xyz < 1.0;
                    float product14 = (condition7.z && condition6.z && condition7.y && condition6.y && condition6.x
                        && condition7.x ? 1.0 : 0.0) * factor6.z;

                    product15 = product14 * (tex2D(g_projectionDecalMap3Sampler, factor6.xy).w
                        * g_projectionDecal3Tint.w);
                    product9 *= 1.0 - product15 * sum19;

                    if (g_decalUseEmission3)
                    {
                        float4 decalEmissionMap3Sample = g_decalEmissionMap3.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, factor6.xy);
                        float3 decalEmissionMap3Xyz;

                        if (decalEmissionMap3Sample.w != 1.0)
                        {
                            decalEmissionMap3Xyz = g_decalEmissionPatternMap3.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(frac(g_time.x * g_decalEmissionAnimationSpeed3 + decalEmissionMap3Sample.w), 0.5), 0.0).x * decalEmissionMap3Sample.xyz;
                        }
                        else
                        {
                            decalEmissionMap3Xyz = decalEmissionMap3Sample.xyz;
                        }

                        product9 += avgLumTexSample.x * g_decalDeferredEmissionBrightness3 * (sum19 * product14)
                            * decalEmissionMap3Xyz;
                    }
                }

                if (EnableCarPaint)
                {
                    sum16 = lerp(sum16, 1.0, sum19 * product13);

                    if (EnabledProjectionDecalsCount == 3)
                    {
                        sum16 = lerp(sum16, 1.0, sum19 * product15);
                    }
                }
            }
        }

        output.sv_target0.xyz = product9 * (1.0 - factor7);
    }
    else
    {
        output.sv_target0.xyz = 0.0;
    }

    if (!EnableCarPaint)
    {
        output.sv_target0.w = 1.0;
    }
    else
    {
        output.sv_target0.w = lerp(sum16, 1.0, factor7);
    }

    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT_2 output;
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

PS_OUTPUT_1 fxo_entry5(PS_INPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_3 fxo_entry6(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_3 output;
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

PS_OUTPUT_1 fxo_entry7(VS_OUTPUT_3 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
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

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = true; bool instanced = false; bool dualUV = true; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ZERO;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_useCamoEmission) ? RED | GREEN | BLUE : (g_enableCarPaint) ? RED | GREEN | BLUE : (g_decalEmissionEnabled) ? RED | GREEN | BLUE : NONE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_enabledProjectionDecalsCount);
        PixelShader = compile ps_5 fxo_entry3(g_enableCarPaint, g_enableShadows, g_enabledProjectionDecalsCount, g_useCamoEmission);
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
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
        VertexShader = compile vs_4_0 fxo_entry6(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry7(alphaTestEnable, g_shadowAlgo);
    }
}

