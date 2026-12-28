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
bool g_isAlive < bool exposed = true; > = true;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);
bool g_isChassis < bool exposed = true; string name = "Is Chassis"; string groupName = "Dirt Settings"; >;
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;
float4x4 g_vtFrustum0IndirectionTexMat;
float4x4 g_vtFrustum1IndirectionTexMat;
float4 g_vtFrustum0Params;
float4 g_vtFrustum1Params;
float4 g_vtAtlas0Params;
float4 g_vtAtlas1Params;
float4 g_vtAtlas2Params;
float4 g_vtSlowCacheAtlas0Params;
float4 g_vtSlowCacheAtlas1Params;
float4 g_vtSlowCacheAtlas2Params;
float4 g_vtParams;
float4 g_vtSpaceSize;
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
float4 g_vtAtlas3Params;
float4 g_vtSlowCacheAtlas3Params;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float g_vtDisplacementDistance;
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
float4 g_wheelsGlobalParams < bool exposed = true; string xName = "Rim radius"; string yName = "Wheel radius"; string zName = "Side shift"; string wName = "Peak shift position"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; string groupName = "Wheel"; > = float4(0.35, 0.61, 0.2, 0.95);
float4x4 g_wheelsIndividualParams1 < bool exposed = true; string xName = "Contact point x"; string yName = "Contact point y"; string zName = "Contact point z"; string wName = "Additional x shift to center the wheel"; string groupName = "Wheel"; >;
float4x4 g_wheelsIndividualParams2 < bool exposed = true; string xName = "Contact point x"; string yName = "Contact point y"; string zName = "Contact point z"; string wName = "Additional x shift to center the wheel"; string groupName = "Wheel"; >;
float4x4 g_skeletalOnesidedShifts < bool exposed = true; string xName = "Shift vector x"; string yName = "Shift vector y"; string zName = "Shift vector z"; string groupName = "Wheel"; >;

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
selection bool g_useDetailMetallic = false : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];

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
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtAtlas3Texture;
Texture2D g_vtSlowCacheAtlas3Texture;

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
    float2 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord7 : TEXCOORD7;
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

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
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
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool EnableDirt)
{
    VS_OUTPUT output;
    int value = int(input.color0.x * 10.0);
    bool condition = value == 6;
    bool condition1 = value == 5;
    bool condition2 = value == 4;
    bool condition3 = value == 3;
    bool condition4 = value == 2;
    bool condition5 = value == 1;
    bool condition6 = value == 0;
    float4 value1 = condition6 ? g_wheelsIndividualParams1[0] : condition5 ? g_wheelsIndividualParams1[1] : condition4
        ? g_wheelsIndividualParams1[2] : condition3 ? g_wheelsIndividualParams1[3] : condition2
        ? g_wheelsIndividualParams2[0] : condition1 ? g_wheelsIndividualParams2[1] : condition
        ? g_wheelsIndividualParams2[2] : g_wheelsIndividualParams2[3];
    bool condition7 = input.position0.x >= 0.0;
    float value2 = condition7 ? 1.0 : -1.0;
    float3 skeletalOnesidedShifts = g_skeletalOnesidedShifts[((condition7 ? -1 : 0) + value) / 2].xyz;
    float2 sum = input.position0.yz - skeletalOnesidedShifts.yz;
    float sum1 = input.position0.x - skeletalOnesidedShifts.x * value2 - value1.w;
    float sum2 = value1.x - sum1;
    float vectorLength = length(sum);
    float sum3 = max(g_wheelsGlobalParams.x + 0.01, min(length(value1.yz), g_wheelsGlobalParams.y))
        - g_wheelsGlobalParams.x;
    float factor = saturate(sum3 / (g_wheelsGlobalParams.y - g_wheelsGlobalParams.x));
    float2 product = lerp(g_wheelsGlobalParams.x, vectorLength, factor) * normalize(sum);
    float sum4 = (length(product) - g_wheelsGlobalParams.x) / sum3 - g_wheelsGlobalParams.w;
    float value3 = max((exp2(sum4 * sum4 * -8.014972) * 1.3301448 - 0.1) * g_wheelsGlobalParams.z, 0.0);
    float value4 = vectorLength < g_wheelsGlobalParams.x ? 0.0
        : saturate((g_wheelsGlobalParams.y - length(float3(sum2, value1.yz - sum))) / g_wheelsGlobalParams.y);
    float blended = lerp(sum1, sum1, value4);
    int value5 = (0.0 < blended ? 1 : 0) + (blended < 0.0 ? -1 : 0);
    float sum5 = skeletalOnesidedShifts.x * value2
        + (value1.w + (float(value5) * (value3 * (value4 * (1.0 - factor))) + blended));
    float2 sum6 = skeletalOnesidedShifts.yz + lerp(sum, product, value4);
    float sum7 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value6 = int3(input.blendindices0 * 255.0);
    int4 value7 = value6.xxyy + int4(1, 2, 1, 2);
    int2 value8 = value6.z + int2(1, 2);
    float4 world = g_world[value6.x];
    float4 world1 = g_world[value7.x];
    float4 world2 = g_world[value7.y];
    float4 world3 = g_world[value6.y];
    float4 world4 = g_world[value7.z];
    float4 world5 = g_world[value7.w];
    float4 world6 = g_world[value6.z];
    float4 world7 = g_world[value8.x];
    float4 world8 = g_world[value8.y];
    float sum8 = dot(world6, float4(sum5, sum6, input.position0.w)) * sum7
        + (dot(world, float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(sum5, sum6, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(world7, float4(sum5, sum6, input.position0.w)) * sum7
        + (dot(world1, float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(sum5, sum6, input.position0.w)) * input.blendweight0.y);
    float sum10 = dot(world8, float4(sum5, sum6, input.position0.w)) * sum7
        + (dot(world2, float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(sum5, sum6, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum8, sum9, sum10), 1.0), g_jitteredViewProjMat);
    float sum11 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum16 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum17 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum18 = dot(world.zxy, float3(sum11, sum12, sum13)) * input.blendweight0.x
        + dot(world3.zxy, float3(sum11, sum12, sum13)) * input.blendweight0.y;
    float sum19 = dot(world1.zxy, float3(sum11, sum12, sum13)) * input.blendweight0.x
        + dot(world4.zxy, float3(sum11, sum12, sum13)) * input.blendweight0.y;
    float sum20 = dot(world2.zxy, float3(sum11, sum12, sum13)) * input.blendweight0.x
        + dot(world5.zxy, float3(sum11, sum12, sum13)) * input.blendweight0.y;
    float sum21 = dot(world.xyz, float3(sum14, sum15, sum16)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum14, sum15, sum16)) * input.blendweight0.y;
    float sum22 = dot(world1.xyz, float3(sum14, sum15, sum16)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum14, sum15, sum16)) * input.blendweight0.y;
    float sum23 = dot(world2.xyz, float3(sum14, sum15, sum16)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum14, sum15, sum16)) * input.blendweight0.y;
    float product1 = sum17 * (sum13 * sum16 - sum11 * sum15);
    float product2 = sum17 * (sum11 * sum14 - sum12 * sum16);
    float product3 = sum17 * (sum12 * sum15 - sum13 * sum14);
    float sum24 = dot(world.xyz, float3(product1, product2, product3)) * input.blendweight0.x
        + dot(world3.xyz, float3(product1, product2, product3)) * input.blendweight0.y;
    float sum25 = dot(world1.xyz, float3(product1, product2, product3)) * input.blendweight0.x
        + dot(world4.xyz, float3(product1, product2, product3)) * input.blendweight0.y;
    float sum26 = dot(world2.xyz, float3(product1, product2, product3)) * input.blendweight0.x
        + dot(world5.xyz, float3(product1, product2, product3)) * input.blendweight0.y;
    float3 value12;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value9 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value10 = value9.xxyy + int4(1, 2, 1, 2);
        int2 value11 = value9.z + int2(1, 2);
        float sum27 = dot(g_world[value9.x], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value9.y], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y;
        float sum28 = dot(g_world[value10.x], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value10.z], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y;
        float sum29 = dot(g_world[value10.y], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value10.w], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y;

        value12 = -mul(float4(float3(dot(g_world[value9.z], float4(sum5, sum6, input.position0.w)) * sum7 + sum27,
            dot(g_world[value11.x], float4(sum5, sum6, input.position0.w)) * sum7 + sum28,
            dot(g_world[value11.y], float4(sum5, sum6, input.position0.w)) * sum7 + sum29), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value12 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(world6.zxy, float3(sum11, sum12, sum13)) * sum7 + sum18,
        dot(world7.zxy, float3(sum11, sum12, sum13)) * sum7 + sum19, dot(world8.zxy, float3(sum11, sum12, sum13))
        * sum7 + sum20));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum14, sum15, sum16)) * sum7 + sum21,
        dot(world7.xyz, float3(sum14, sum15, sum16)) * sum7 + sum22, dot(world8.xyz, float3(sum14, sum15, sum16))
        * sum7 + sum23));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(product1, product2, product3)) * sum7 + sum24,
        dot(world7.xyz, float3(product1, product2, product3)) * sum7 + sum25,
        dot(world8.xyz, float3(product1, product2, product3)) * sum7 + sum26));
    output.texcoord4 = float4(sum8, sum9, sum10, transformed.w);
    output.texcoord5 = float4(value12, 0.0);
    output.texcoord7.xyz = float3(sum8, sum9, sum10);

    if (!EnableDirt)
    {
        output.texcoord7.w = 0.0;
    }
    else
    {
        output.texcoord7.w = saturate((sum6.x + g_tankSize.z - g_tankSize.x) / (g_tankSize.y - g_tankSize.x));
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool EnableDirt, uniform bool UseDetailMetallic, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float sum2 = (dynamicObject ? 5.0 : 4.0) + (g_isAlive ? 24.0 : 0.0);
    float value = applyOverlay ? sum2 + 128.0 : sum2;
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float value1 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float value2 = input8 ? 1.0 : -1.0;
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);

    output.sv_target0.zw = float2(0.0, (0.0 < input.texcoord5.w ? value + 32.0 : value) * 0.003921569);
    output.sv_target2.w = 0.0;

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float factor2, sum5, product1, product4, product5;

    if (EnableDirt)
    {
        float blended = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0),
            input.texcoord7.w);
        float2 product = input.texcoord0 * g_detailUVTiling.xy * 0.5;
        float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
            float2(dot(product, float2(0.866, -0.5)), dot(product, float2(0.5, 0.866))));
        float3 sum3 = float3(0.8, 0.4, 1.0) - metallicGlossMapSample.xyx;
        float2 factor = saturate(sum3.xy * float2(4.0, 7.0));
        float factor1 = saturate(metallicGlossMapSample.y * 20.0 - 2.0);
        float sum4 = 1.0 - (input.texcoord7.y - g_waterLevelWS) * 5.0;

        factor2 = saturate(sum3.z * 4.0 - 1.8);
        sum5 = 1.0 - abs(dot(normalize(g_cameraPos.xyz - input.texcoord7.xyz), input.texcoord1));
        product1 = sum5 * sum5;

        float2 sum6 = float2(1.1, 1.0) - excludeMaskAndAOMapSample.yz;
        float sum7 = sum6.x * 2.0;
        float product2 = sum7 * sum7;
        float factor3 = saturate(product2 * product2 * 10.0 * g_envDirtColor.w * g_dirtWetParams.y
            + staticDirtNormalMapSample.w);
        float2 sum8 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
        float sum9 = sum8.x + sum;
        float dotProduct = dot(sum8, sum8);
        float sum10 = sum8.y + sum1;
        float value3 = min(g_dirtWetParams.y, 0.3);
        float factor4 = saturate(1.0 - value3 * (sum6.x * (value3 * 0.19999999 + 0.8)) * 20.0);
        float product3 = factor.y * (saturate((factor3 - factor4) / (1.0 - factor4)) * factor.x) * factor1;

        product4 = sum6.y * product3;

        float blended1 = lerp(saturate(blended * (sum7 * (product3 * sum6.y + sum3.z) + 0.1) * 10.0), 1.0,
            saturate(sum4));

        product5 = saturate(2.366 - metallicGlossMapSample.y * 5.917) * (blended1 * blended1);

        float3 blended2 = lerp(float3(sum, sum1, value1),
            normalize(float3(sum9, sum10, sqrt(max(1.0 - dotProduct, 0.0)) * value1)), saturate(product4));

        sum = blended2.x;
        sum1 = blended2.y;
        value1 = blended2.z;
        output.sv_target0.xy = float2(lerp(lerp(metallicGlossMapSample.y, 0.23137255, product4), 0.1689, product5),
            lerp(lerp(metallicGlossMapSample.x, 0.114, product4), (1.0 - product4 * 0.5) * 0.8, product5 * product5));
    }
    else
    {
        output.sv_target0.xy = metallicGlossMapSample.yx;
    }

    output.sv_target1 = float4(normalize(value1 * (value2 * input.texcoord1)
        + (sum * input.texcoord2 + sum1 * input.texcoord3)) * 0.5 + 0.5, 1.0 - excludeMaskAndAOMapSample.y);

    if (!EnableDirt)
    {
        output.sv_target2.xyz = diffuseMapSample.xyz;
    }
    else
    {
        output.sv_target2.xyz = (product5 * ((1.0 - sum5 * (product1 * product1)) * (factor2 * 0.19999999 + 0.7) - 1.0)
            + 1.0) * lerp(diffuseMapSample.xyz, g_envDirtColor.xyz, product4);
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    int value = int(input.color0.x * 10.0);
    bool condition = value == 6;
    bool condition1 = value == 5;
    bool condition2 = value == 4;
    bool condition3 = value == 3;
    bool condition4 = value == 2;
    bool condition5 = value == 1;
    bool condition6 = value == 0;
    float4 value1 = condition6 ? g_wheelsIndividualParams1[0] : condition5 ? g_wheelsIndividualParams1[1] : condition4
        ? g_wheelsIndividualParams1[2] : condition3 ? g_wheelsIndividualParams1[3] : condition2
        ? g_wheelsIndividualParams2[0] : condition1 ? g_wheelsIndividualParams2[1] : condition
        ? g_wheelsIndividualParams2[2] : g_wheelsIndividualParams2[3];
    float sum = max(g_wheelsGlobalParams.x + 0.01, min(length(value1.yz), g_wheelsGlobalParams.y))
        - g_wheelsGlobalParams.x;
    float factor = saturate(sum / (g_wheelsGlobalParams.y - g_wheelsGlobalParams.x));
    bool condition7 = input.position0.x >= 0.0;
    float value2 = condition7 ? 1.0 : -1.0;
    float3 skeletalOnesidedShifts = g_skeletalOnesidedShifts[((condition7 ? -1 : 0) + value) / 2].xyz;
    float2 sum1 = input.position0.yz - skeletalOnesidedShifts.yz;
    float vectorLength = length(sum1);
    bool condition8 = vectorLength < g_wheelsGlobalParams.x;
    float sum2 = 1.0 - factor;
    float2 product = lerp(g_wheelsGlobalParams.x, vectorLength, factor) * normalize(sum1);
    float sum3 = (length(product) - g_wheelsGlobalParams.x) / sum - g_wheelsGlobalParams.w;
    float product1 = sum3 * sum3;
    float sum4 = input.position0.x - skeletalOnesidedShifts.x * value2 - value1.w;
    float value3 = condition8 ? 0.0
        : saturate((g_wheelsGlobalParams.y - length(float3(value1.x - sum4, value1.yz - sum1)))
        / g_wheelsGlobalParams.y);
    float product2 = max((exp2(product1 * -8.014972) * 1.3301448 - 0.1) * g_wheelsGlobalParams.z, 0.0)
        * (value3 * sum2);
    float blended = lerp(sum4, sum4, value3);
    bool condition9 = 0.0 < blended;
    float sum5 = skeletalOnesidedShifts.x * value2
        + (value1.w + (float((condition9 ? 1 : 0) + (blended < 0.0 ? -1 : 0)) * product2 + blended));
    float2 sum6 = skeletalOnesidedShifts.yz + lerp(sum1, product, value3);
    int3 value4 = int3(input.blendindices0 * 255.0);
    int4 value5 = value4.xxyy + int4(1, 2, 1, 2);
    float sum7 = dot(g_world[value4.x], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value4.y], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y;
    float sum8 = dot(g_world[value5.x], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value5.z], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y;
    float sum9 = dot(g_world[value5.y], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value5.w], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y;
    int2 value6 = value4.z + int2(1, 2);
    float sum10 = 1.0 - input.blendweight0.y - input.blendweight0.x;

    output.sv_position0 = mul(float4(float3(dot(g_world[value4.z], float4(sum5, sum6, input.position0.w)) * sum10
        + sum7, dot(g_world[value6.x], float4(sum5, sum6, input.position0.w)) * sum10 + sum8,
        dot(g_world[value6.y], float4(sum5, sum6, input.position0.w)) * sum10 + sum9), 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    int value = int(input.color0.x * 10.0);
    bool condition = value == 6;
    bool condition1 = value == 5;
    bool condition2 = value == 4;
    bool condition3 = value == 3;
    bool condition4 = value == 2;
    bool condition5 = value == 1;
    bool condition6 = value == 0;
    float4 value1 = condition6 ? g_wheelsIndividualParams1[0] : condition5 ? g_wheelsIndividualParams1[1] : condition4
        ? g_wheelsIndividualParams1[2] : condition3 ? g_wheelsIndividualParams1[3] : condition2
        ? g_wheelsIndividualParams2[0] : condition1 ? g_wheelsIndividualParams2[1] : condition
        ? g_wheelsIndividualParams2[2] : g_wheelsIndividualParams2[3];
    float sum = max(g_wheelsGlobalParams.x + 0.01, min(length(value1.yz), g_wheelsGlobalParams.y))
        - g_wheelsGlobalParams.x;
    float factor = saturate(sum / (g_wheelsGlobalParams.y - g_wheelsGlobalParams.x));
    bool condition7 = input.position0.x >= 0.0;
    float value2 = condition7 ? 1.0 : -1.0;
    float3 skeletalOnesidedShifts = g_skeletalOnesidedShifts[((condition7 ? -1 : 0) + value) / 2].xyz;
    float2 sum1 = input.position0.yz - skeletalOnesidedShifts.yz;
    float vectorLength = length(sum1);
    bool condition8 = vectorLength < g_wheelsGlobalParams.x;
    float sum2 = 1.0 - factor;
    float2 product = lerp(g_wheelsGlobalParams.x, vectorLength, factor) * normalize(sum1);
    float sum3 = (length(product) - g_wheelsGlobalParams.x) / sum - g_wheelsGlobalParams.w;
    float product1 = sum3 * sum3;
    float sum4 = input.position0.x - skeletalOnesidedShifts.x * value2 - value1.w;
    float value3 = condition8 ? 0.0
        : saturate((g_wheelsGlobalParams.y - length(float3(value1.x - sum4, value1.yz - sum1)))
        / g_wheelsGlobalParams.y);
    float product2 = max((exp2(product1 * -8.014972) * 1.3301448 - 0.1) * g_wheelsGlobalParams.z, 0.0)
        * (value3 * sum2);
    float blended = lerp(sum4, sum4, value3);
    bool condition9 = 0.0 < blended;
    float sum5 = skeletalOnesidedShifts.x * value2
        + (value1.w + (float((condition9 ? 1 : 0) + (blended < 0.0 ? -1 : 0)) * product2 + blended));
    float2 sum6 = skeletalOnesidedShifts.yz + lerp(sum1, product, value3);
    int3 value4 = int3(input.blendindices0 * 255.0);
    int4 value5 = value4.xxyy + int4(1, 2, 1, 2);
    int2 value6 = value4.z + int2(1, 2);
    float sum7 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    float sum8 = dot(g_world[value4.z], float4(sum5, sum6, input.position0.w)) * sum7
        + (dot(g_world[value4.x], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value4.y], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(g_world[value6.x], float4(sum5, sum6, input.position0.w)) * sum7
        + (dot(g_world[value5.x], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value5.z], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y);
    float sum10 = dot(g_world[value6.y], float4(sum5, sum6, input.position0.w)) * sum7
        + (dot(g_world[value5.y], float4(sum5, sum6, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value5.w], float4(sum5, sum6, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum8, sum9, sum10), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = input.texcoord0;

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum8, sum9, sum10), 1.0), g_asmIndexTexMat).xyz;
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

technique Color < int renderType = 0; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry0(g_enableDirt);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableDirt, g_useDetailMetallic, g_writeGBufferVelocity);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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

