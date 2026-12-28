// Decompiled by fxopack.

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

ubuffer CurrentDataParams
{
    uint g_currentHashOffset;
    uint g_currentTask;
    uint g_currentTaskCount;
    uint g_currentTechnique;
    uint g_instanceCount;
    uint g_subMeshCount;
    uint2 g_padding;
    float4 g_lodThresholds;
    float4 g_lodDistancesSquared;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_useNMCamoTexture < bool exposed = true; string name = "Use Normal camouflage texture"; string groupName = "Repaint Settings.Camouflage Normal"; >;
float g_repaintDetailFactor < bool exposed = true; string name = "Detail application factor"; string groupName = "Repaint Settings.Micro Detail Integration"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
bool g_useNewWear < bool exposed = true; string Name = "Use new wear"; string GroupName = "Repaint Settings"; >;
float4 g_baseColor < bool exposed = true; string name = "Base tank nation color"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_repaintColor1 < bool exposed = true; string name = "Repaint color 1"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintColor2 < bool exposed = true; string name = "Repaint color 2"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintColor3 < bool exposed = true; string name = "Repaint color 3"; string control = "ColorPicker"; string groupName = "Repaint Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_repaintMetallic < bool exposed = true; string name = "Repaint metallic"; string desc = "x - region1, y - region2, z - region3, w - repaint strength (UI TODO)"; string groupName = "Repaint Settings"; > = float4(0.23, 0.23, 0.23, 0.0);
float4 g_repaintGloss < bool exposed = true; string name = "Repaint gloss"; string desc = "x - region1, y - region2, z - region3, w - repaint fading (UI TODO)"; string groupName = "Repaint Settings"; > = float4(0.509, 0.509, 0.509, 0.0);
float4 camoEmissionParams < bool exposed = true; string xName = "Emission Deferred Power"; string yName = "Emission Forward Power"; string groupName = "Repaint Settings.Emission Settings"; string control = "Slider"; float4 xyRange = {0, 10, 0.1, 2}; > = float4(1.0, 1.0, 0.0, 1.0);
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
int g_enabledProjectionDecalsCount < bool exposed = true; string name = "Enabled decals count"; string groupName = "Decals Settings"; >;
float4 g_projectionDecal1Tint < bool exposed = true; string name = "Tint Color"; string groupName = "Decals Settings.Decal 1"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_projectionDecal1PosDoubleSided < bool exposed = true; string name = "Position (x, y, z) / Double Sided (w - 0 or 1)"; string desc = "Decal position in object space"; string groupName = "Decals Settings.Decal 1"; >;
float4 g_projectionDecal1ScaleMaxAngleCos < bool exposed = true; string name = "Scale (x, y, z) / Max Angle Cosine (w)"; string desc = "Decal scale in decals local space / Cosine of max angle that allows projection"; string groupName = "Decals Settings.Decal 1"; > = float4(1.0, 10.0, 2.0, 1.0);
float4 g_projectionDecal1RotationQuaternion < bool exposed = true; string name = "Rotation"; string desc = "Decal rotation quaternion"; string groupName = "Decals Settings.Decal 1"; > = float4(0.0, 0.0, 0.0, 1.0);
float4 g_projectionDecal1EmissionParams < bool exposed = true; string xName = "Emission Deferred Power"; string yName = "Emission Forward Power"; string groupName = "Decals Settings.Decal 1.Emission Settings"; string control = "Slider"; float4 xyRange = {0, 10, 0.1, 2}; > = float4(1.0, 1.0, 0.0, 0.0);
float4 g_projectionDecal2Tint < bool exposed = true; string name = "Tint Color"; string groupName = "Decals Settings.Decal 2"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_projectionDecal2PosDoubleSided < bool exposed = true; string name = "Position (x, y, z) / Double Sided (w - 0 or 1)"; string desc = "Decal position in object space"; string groupName = "Decals Settings.Decal 2"; >;
float4 g_projectionDecal2ScaleMaxAngleCos < bool exposed = true; string name = "Scale (x, y, z) / Max Angle Cosine (w)"; string desc = "Decal scale in decals local space / Cosine of max angle that allows projection"; string groupName = "Decals Settings.Decal 2"; > = float4(1.0, 10.0, 2.0, 1.0);
float4 g_projectionDecal2RotationQuaternion < bool exposed = true; string name = "Rotation"; string desc = "Decal rotation quaternion"; string groupName = "Decals Settings.Decal 2"; > = float4(0.0, 0.0, 0.0, 1.0);
float4 g_projectionDecal2EmissionParams < bool exposed = true; string xName = "Emission Deferred Power"; string yName = "Emission Forward Power"; string groupName = "Decals Settings.Decal 2.Emission Settings"; string control = "Slider"; float4 xyRange = {0, 10, 0.1, 2}; > = float4(1.0, 1.0, 0.0, 0.0);
float4 g_projectionDecal3Tint < bool exposed = true; string name = "Tint Color"; string groupName = "Decals Settings.Decal 3"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_projectionDecal3PosDoubleSided < bool exposed = true; string name = "Position (x, y, z) / Double Sided (w - 0 or 1)"; string desc = "Decal position in object space"; string groupName = "Decals Settings.Decal 3"; >;
float4 g_projectionDecal3ScaleMaxAngleCos < bool exposed = true; string name = "Scale (x, y, z) / Max Angle Cosine (w)"; string desc = "Decal scale in decals local space / Cosine of max angle that allows projection"; string groupName = "Decals Settings.Decal 3"; > = float4(1.0, 10.0, 2.0, 1.0);
float4 g_projectionDecal3RotationQuaternion < bool exposed = true; string name = "Rotation"; string desc = "Decal rotation quaternion"; string groupName = "Decals Settings.Decal 3"; > = float4(0.0, 0.0, 0.0, 1.0);
float4 g_projectionDecal3EmissionParams < bool exposed = true; string xName = "Emission Deferred Power"; string yName = "Emission Forward Power"; string groupName = "Decals Settings.Decal 3.Emission Settings"; string control = "Slider"; float4 xyRange = {0, 10, 0.1, 2}; > = float4(1.0, 1.0, 0.0, 0.0);
uint g_gpuDecalsBlockIndex < bool exposedRuntime = true; > = 65535;
uint g_gpuDecalsBlockCapacity < bool exposedRuntime = true; > = 256;
float g_gpuDecalsClusterizationFarPlane < bool exposedRuntime = true; > = 700.0;
bool g_enableDissolve < bool exposed = true; string name = "Enable"; string groupName = "Dissolve"; >;
float g_dissolveFactor < bool exposed = true; string name = "Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
float g_dissolveEdgeWidth < bool exposed = true; string name = "Edge Width"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.1;
float4 g_dissolveEdgeColor < bool exposed = true; string name = "Edge Color"; string groupName = "Dissolve"; string control = "ColorPicker"; > = float4(0.156863, 0.047059, 0.0, 1.0);
bool g_edgeGradient < bool exposed = true; string name = "Edge Gradient"; string groupName = "Dissolve"; > = true;
float g_dissolveMapScale < bool exposed = true; string name = "UV Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 50, 0.01, 2}; > = 8.26;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_heatPercentage < bool exposed = true; string name = "Debug overheat percentage"; string desc = "Part temperature / Max part temperature"; string groupName = "Overheating Mechanic"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
float g_heatEmissionCoefficient < bool exposed = true; string name = "Heat emission coefficient"; string groupName = "Overheating Mechanic"; string control = "Slider"; float4 range = {0, 20, 0.5, 2}; >;
bool g_useTankEmissive < bool exposed = true; string name = "Use emissive map"; string groupName = "Emissive"; >;
float g_emissionCoefficient < bool exposed = true; string name = "Emission coefficient"; string groupName = "Emissive"; > = 1.0;
float g_emissionAlbedoCoefficient < bool exposed = true; string name = "Emission albedo affection"; string groupName = "Emissive"; > = 1.0;
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);
bool g_useDetail < bool exposed = true; string name = "Enable"; string groupName = "Micro Details Settings"; > = true;
bool g_defaultDetail < bool exposed = true; string name = "No ID Map"; string groupName = "Micro Details Settings"; > = true;
float g_metallicDetailInfluence < bool exposed = true; string name = "Detail Strength"; string desc = "The metallic detail feature strength"; string groupName = "Detail Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
float4 g_metallicDetailParams < bool exposed = true; string xName = "Metallic Influence Detail Strength"; string yName = "Albedo-Gloss Influence Detail Strength"; string zName = "Metallic Cutoff"; string wName = "Albedo-Gloss Cutoff"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; string groupName = "Detail Settings"; > = float4(1.0, 1.0, 0.77, 0.24);
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;
float g_detailMetallicCutoff < bool exposed = true; string name = "Metallic Limit"; string groupName = "Micro Details Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.4;
float2 g_tilingRatio < bool exposed = true; string name = "Detail UV Tiling"; string groupName = "Micro Details Settings"; float4 range = {0, 1, 0.01, 2}; > = float2(1.0, 1.0);
float g_glossMin < bool exposed = true; string name = "Detail Mask/Detail Mask Lower Clamp"; string groupName = "Micro Details Settings"; string control = "RangeSlider"; float4 range = {0, 1, 0.01, 2}; > = 0.3;
float g_glossMax < bool exposed = true; string name = "Detail Mask/Detail Mask Upper Clamp"; string groupName = "Micro Details Settings"; string control = "RangeSlider"; float4 range = {0, 1, 0.01, 2}; > = 0.54;
float g_dirtLevel < bool exposed = true; string name = "Dirt Level"; string groupName = "Micro Details Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.41;
uint4x4 g_detailParams < bool exposed = true; string name = "Detail Params"; string groupName = "Micro Details Settings"; > = { uint4(56692122, 1020081200, 4261412864u, 0), uint4(4261412864u, 0, 4261412864u, 0), uint4(4261412864u, 0, 4261412864u, 0), uint4(4261412864u, 0, 4261412864u, 0) };
uint g_ldsGroupCount;
uint g_ldsGlobalStartOffset;
uint g_scanBuffer[512];

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3];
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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool g_useRepaint < bool exposed = true; string name = "Enable"; string groupName = "Repaint Settings"; > = false : [true, false];
selection bool g_useOldCamoDetail < bool exposed = true; string name = "Use old camo detail"; string groupName = "Repaint Settings"; > = false : [true, false];
selection bool g_useGMCamoTexture < bool exposed = true; string name = "Use Gloss/Metallic camouflage texture"; string desc = "false - use specified glossCamo and metallicCamo values per channel, true - use texture"; string groupName = "Repaint Settings"; > = false : [true, false];
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];

struct VisibleMeshlet
{
    uint vertexOffset;
    uint colorOffset;
    uint triangleOffset;
    uint instanceId;
    uint nonInstancedMaterialId;
    uint instancedMaterialHotId;
    uint instancedMaterialColdId;
    uint padding;
};

struct DirtMaterialParams
{
    float4 tankSize;
    float4 dirtWetParams;
    float waterLevelWS;
};

struct EdgeDrawerMaterialParams
{
    uint usePreciseEdge;
};

struct VisibilityTunnelMaterialParams
{
    uint useVisibilityTunnel;
};

struct DissolveMaterialParams
{
    uint enableDissolve;
    float dissolveFactor;
};

struct PackedMaterialInstancedDataHot
{
    DirtMaterialParams dirt;
    EdgeDrawerMaterialParams edgeDrawer;
    VisibilityTunnelMaterialParams visTunnel;
    DissolveMaterialParams dissolve;
};

struct CamoRepaintMaterialParams
{
    float4 baseColor;
    float4 repaintColor1;
    float4 repaintColor2;
    float4 repaintColor3;
    float4 repaintMetallic;
    float4 repaintGloss;
    uint useNewWear;
    float repaintDetailFactor;
    float4 camoEmissionParams;
    float4 tintTiling;
    float4 glossCamo;
    float4 metallicCamo;
    float4 colorTint1;
    float4 colorTint2;
    float4 colorTint3;
    float4 colorTint4;
    float2 tintRotation;
    float camoNormalStrength;
    uint useNMCamoTex;
    uint useTintColor;
    float aging;
    uint textureAtlasIdxAndFormat[5];
    float4 textureAtlasOffsetAndRes[5];
};

struct GpuDecalsMaterialParams
{
    uint gpuDecalsBlockInfo;
};

struct PackedMaterialInstancedDataCold
{
    CamoRepaintMaterialParams camoRepaint;
    GpuDecalsMaterialParams gpuDecals;
};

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
shared Texture2D<uint4> g_decalsBuffer3 : DecalsBuffer3;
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
Texture2DArray g_textureAtlasBC1;
Texture2DArray g_textureAtlasBC3;
Texture2DArray g_textureAtlasBC7;
Texture2DArray g_textureAtlasRGBA8;
Texture2D g_detailTexture;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_GMM"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_GM.png;*_GM.tga;*_GM.dds"; >;
Texture2D excludeMaskAndAOMap < bool exposed = true; string name = "AO and Exclude Mask Map"; string desc = "The exclude mask and AO map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_AO"; string fileFilter = "*_AO.png;*_AO.tga;*_AO.dds"; >;
Texture2D colorIdMap < bool exposed = true; string name = "Color Id Map"; string groupName = "Repaint Settings"; >;
Texture2D exclusionMap < bool exposed = true; string name = "Exclusion Map"; >;
Texture2D camoEmissionMap < bool exposed = true; string name = "Emission Map"; string groupName = "Repaint Settings.Emission Settings"; >;
Texture2D g_projectionDecalMap1 < bool exposed = true; string name = "Decal Texture"; string groupName = "Decals Settings.Decal 1"; >;
Texture2D g_projectionDecalGMMap1 < bool exposed = true; string name = "Decal Gloss"; string groupName = "Decals Settings.Decal 1"; >;
Texture2D g_projectionDecal1EmissionMap < bool exposed = true; string name = "Emission Map"; string groupName = "Decals Settings.Decal 1.Emission Settings"; >;
Texture2D g_projectionDecalMap2 < bool exposed = true; string name = "Decal Texture"; string groupName = "Decals Settings.Decal 2"; >;
Texture2D g_projectionDecalGMMap2 < bool exposed = true; string name = "Decal Gloss"; string groupName = "Decals Settings.Decal 2"; >;
Texture2D g_projectionDecal2EmissionMap < bool exposed = true; string name = "Decal Emission Map"; string groupName = "Decals Settings.Decal 2.Emission Settings"; >;
Texture2D g_projectionDecalMap3 < bool exposed = true; string name = "Decal Texture"; string groupName = "Decals Settings.Decal 3"; >;
Texture2D g_projectionDecalGMMap3 < bool exposed = true; string name = "Decal Gloss"; string groupName = "Decals Settings.Decal 3"; >;
Texture2D g_projectionDecal3EmissionMap < bool exposed = true; string name = "Decal Emission Map"; string groupName = "Decals Settings.Decal 3.Emission Settings"; >;
Texture2D g_gpuDecalsAlbedoAtlas < bool exposedRuntime = true; >;
Texture2D g_gpuDecalsNormalAtlas < bool exposedRuntime = true; >;
Texture2D g_gpuDecalsGlossMetallicAtlas < bool exposedRuntime = true; >;
Texture2D g_gpuDecalsEmissiveAtlas < bool exposedRuntime = true; >;
Texture2D g_gpuDecalsTemperatureAtlas < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsReceivers < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsAtlasBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsGeneralBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsParallaxBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsEmissionBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsAnimationBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsTransformBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuReceiversTransformBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsClusters < bool exposedRuntime = true; >;
StructuredBuffer g_gpuDecalsClustersCounters < bool exposedRuntime = true; >;
Texture2D g_heatMap < bool exposed = true; string name = "Part Overheat Map"; string desc = "Per part heat map that shows which areas can get heated, along with how much heating affects it"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HM"; string fileFilter = "*_HM.png;*_HM.tga;*_HM.dds;"; >;
Texture2D g_heatColorGradient < bool exposed = true; string name = "Heat Color Gradient"; string desc = "Color gradient used for coloring parts to represent overheating"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HCG"; string fileFilter = "*_HCG.png;*_HCG.tga;*_HCG.dds;"; >;
Texture2D g_emissiveMap < bool exposed = true; string name = "Emissive map"; string groupName = "Emissive"; >;
Texture2D metallicDetailMap < bool exposed = true; string name = "Metallic Detail Map"; string desc = "The detail map for metallic"; string groupName = "Detail Settings"; >;
StructuredBuffer g_debugDrawCommandsStatic;
StructuredBuffer g_drawHashesHashMap;
ByteAddressBuffer g_globalVertexBuffer;
ByteAddressBuffer g_globalColorBuffer;
ByteAddressBuffer g_meshletTriangles;
StructuredBuffer g_cullingParams;
struct fxo_structured_element_152 { uint words[38]; };
StructuredBuffer<fxo_structured_element_152> g_instanceParams;
StructuredBuffer g_meshParams;
StructuredBuffer g_subMeshes;
StructuredBuffer g_meshlets;
struct fxo_structured_element_216 { uint words[54]; };
StructuredBuffer<fxo_structured_element_216> g_packedMaterialsBase;
StructuredBuffer<PackedMaterialInstancedDataCold> g_packedMaterialsCold;
StructuredBuffer<PackedMaterialInstancedDataHot> g_packedMaterialsHot;
StructuredBuffer g_visibleSubMeshesSRV;
StructuredBuffer<VisibleMeshlet> g_visibleMeshlets;
StructuredBuffer<uint> g_hashCountsAndOffsetsSRV;
StructuredBuffer g_countersSRV;
StructuredBuffer g_materialManifest;
Texture2D g_dirtTexture;
RWBuffer g_gpuDebugIndirectArgs;
RWStructuredBuffer g_debugDrawCommands;
RWStructuredBuffer g_visibleSubMeshesUAV;
RWStructuredBuffer g_visibleMeshletsUAV;
RWBuffer g_indirectDrawArgs;
RWBuffer g_indirectArgsMeshlets;
RWBuffer g_indirectArgsSubMeshes;
RWStructuredBuffer g_hashCountsAndOffsetsUAV;
RWStructuredBuffer g_countersUAV;

SamplerState SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
SamplerState SS_FILTER_LINEAR_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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

sampler g_detailTextureSampler = sampler_state
{
    Texture = g_detailTexture;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_emissiveMapSampler = sampler_state
{
    Texture = g_emissiveMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_visTunnelObjectsSampler = sampler_state
{
    Texture = g_visTunnelObjectsTex;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_POSITION0;
    float3 normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    uint3 texcoord2 : TEXCOORD2;
    uint texcoord9 : TEXCOORD9;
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
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_POSITION0;
    uint2 texcoord1 : TEXCOORD1;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    uint texcoord2 : TEXCOORD2;
    uint texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VERTEXID0;
    uint sv_instanceid0 : SV_INSTANCEID0;
};

struct VS_INPUT_1
{
    uint sv_vertexid0 : SV_VertexID0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool EnableDirt)
{
    VS_OUTPUT output;
    uint value = g_hashCountsAndOffsetsSRV[g_currentHashOffset] + input.sv_instanceid0;
    uint instanceId = g_visibleMeshlets[value].instanceId;
    uint instancedMaterialHotId = g_visibleMeshlets[value].instancedMaterialHotId;
    uint value1 = g_visibleMeshlets[value].triangleOffset + input.sv_vertexid0;
    uint value2 = value1 & 0xfffffffcu;
    uint value3 = (g_meshletTriangles.Load(value2) >> (((value1 & 3u) << 3) | 0u) & 255u) * 24u
        + g_visibleMeshlets[value].vertexOffset;
    uint4 globalVertexBufferSample = g_globalVertexBuffer.Load4(value3);
    uint words = g_instanceParams[instanceId].words[2];
    uint words1 = g_instanceParams[instanceId].words[0];
    uint words2 = g_instanceParams[instanceId].words[1];
    uint words3 = g_instanceParams[instanceId].words[5];
    uint words4 = g_instanceParams[instanceId].words[4];
    uint words5 = g_instanceParams[instanceId].words[6];
    uint words6 = g_instanceParams[instanceId].words[8];
    uint words7 = g_instanceParams[instanceId].words[9];
    uint words8 = g_instanceParams[instanceId].words[10];
    float dotProduct = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(words2), asfloat(words3), asfloat(words7), asfloat(g_instanceParams[instanceId].words[13])));
    float dotProduct1 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(words1), asfloat(words4), asfloat(words6), asfloat(g_instanceParams[instanceId].words[12])));
    float dotProduct2 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(words), asfloat(words5), asfloat(words8), asfloat(g_instanceParams[instanceId].words[14])));
    float4 transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat);
    float sum = float(globalVertexBufferSample.w & 255u) * 0.007874016 - 1.0;
    float2 sum1 = float2(globalVertexBufferSample.w >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;

    output.sv_position0 = transformed;
    output.normal0 = normalize(float3(dot(float3(sum, sum1),
        float3(asfloat(words1), asfloat(words4), asfloat(words6))),
        dot(float3(sum, sum1), float3(asfloat(words2), asfloat(words3), asfloat(words7))),
        dot(float3(sum, sum1), float3(asfloat(words), asfloat(words5), asfloat(words8)))));
    output.texcoord0 = asfloat(g_globalVertexBuffer.Load2(value3 + 16u));
    output.texcoord1 = 0.0;
    output.texcoord2 = uint3(g_visibleMeshlets[value].nonInstancedMaterialId,
        g_visibleMeshlets[value].instancedMaterialColdId, instancedMaterialHotId);
    output.texcoord9 = 0u;
    output.texcoord4.xyz = float3(dotProduct1, dotProduct, dotProduct2);
    output.texcoord5 = mul(float4(float3(dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[16]), asfloat(g_instanceParams[instanceId].words[20]),
        asfloat(g_instanceParams[instanceId].words[24]), asfloat(g_instanceParams[instanceId].words[28]))),
        dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[17]), asfloat(g_instanceParams[instanceId].words[21]),
        asfloat(g_instanceParams[instanceId].words[25]), asfloat(g_instanceParams[instanceId].words[29]))),
        dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[18]), asfloat(g_instanceParams[instanceId].words[22]),
        asfloat(g_instanceParams[instanceId].words[26]), asfloat(g_instanceParams[instanceId].words[30])))), 1.0),
        g_reprojectionMat).xyw;
    output.texcoord6 = 0.0;
    output.texcoord7 = 0.0;
    output.texcoord10 = 0.0;

    if (EnableDirt)
    {
        float3 tankSize = g_packedMaterialsHot[instancedMaterialHotId].dirt.tankSize.xyz;

        output.texcoord4.w = saturate((asfloat(globalVertexBufferSample.y) + tankSize.z - tankSize.x)
            / (tankSize.y - tankSize.x));
    }
    else
    {
        output.texcoord4.w = transformed.w;
    }

    return output;
}

static const int2 fxo_table1_0[4] = {
    int2(0, 0), int2(-1, 0), int2(0, 0), int2(0, -1)
};
static const float2 fxo_table1_1[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_2[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input11 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool EnableDirt, uniform bool UseDetailMetallic, uniform bool UseGMCamoTexture,
    uniform bool UseOldCamoDetail, uniform bool UseRepaint)
{
    PS_OUTPUT output;
    uint words = g_packedMaterialsBase[input.texcoord2.x].words[0];
    uint words1 = g_packedMaterialsBase[input.texcoord2.x].words[5];
    uint words2 = g_packedMaterialsBase[input.texcoord2.x].words[6];
    uint words3 = g_packedMaterialsBase[input.texcoord2.x].words[8];
    uint words4 = g_packedMaterialsBase[input.texcoord2.x].words[13];
    uint words5 = g_packedMaterialsBase[input.texcoord2.x].words[14];
    uint words6 = g_packedMaterialsBase[input.texcoord2.x].words[15];
    uint words7 = g_packedMaterialsBase[input.texcoord2.x].words[16];
    uint words8 = g_packedMaterialsBase[input.texcoord2.x].words[21];
    uint words9 = g_packedMaterialsBase[input.texcoord2.x].words[22];
    uint words10 = g_packedMaterialsBase[input.texcoord2.x].words[23];
    uint words11 = g_packedMaterialsBase[input.texcoord2.x].words[24];
    uint words12 = g_packedMaterialsBase[input.texcoord2.x].words[25];
    uint words13 = g_packedMaterialsBase[input.texcoord2.x].words[26];
    uint words14 = g_packedMaterialsBase[input.texcoord2.x].words[41];
    uint words15 = g_packedMaterialsBase[input.texcoord2.x].words[42];
    float repaintDetailFactor = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.repaintDetailFactor;
    float4 tintTiling = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.tintTiling;
    float2 tintRotation = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.tintRotation;
    float3 textureAtlasOffsetAndRes = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.textureAtlasOffsetAndRes[0].xyz;
    uint4 value = words >> uint4(5u, 3u, 9u, 1u) & 1u;
    float2 value2 = frac(input.texcoord0);
    float value3 = float(int(words1 >> 16u));
    float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
        float3(asfloat(g_packedMaterialsBase[input.texcoord2.x].words[19]) * value2.x
        + asfloat(g_packedMaterialsBase[input.texcoord2.x].words[17]),
        asfloat(g_packedMaterialsBase[input.texcoord2.x].words[20]) * value2.y
        + asfloat(g_packedMaterialsBase[input.texcoord2.x].words[18]),
        float(int(g_packedMaterialsBase[input.texcoord2.x].words[7] >> 16u))));
    bool condition1 = (words3 & 65535u) == 17u;
    float textureAtlasBC1W;

    if (condition1)
    {
        textureAtlasBC1W = g_textureAtlasBC1.SampleBias(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words10) * value2.x + asfloat(words8), asfloat(words11) * value2.y + asfloat(words9),
            float(int(words3 >> 16u))), 2.0).w;
    }
    else
    {
        textureAtlasBC1W = g_textureAtlasBC3.SampleBias(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words10) * value2.x + asfloat(words8), asfloat(words11) * value2.y + asfloat(words9),
            float(int(words3 >> 16u))), 2.0).w;
    }

    float sum = asfloat(g_packedMaterialsBase[input.texcoord2.x].words[11]) * value2.x
        + asfloat(g_packedMaterialsBase[input.texcoord2.x].words[9]);
    float sum1 = asfloat(g_packedMaterialsBase[input.texcoord2.x].words[12]) * value2.y
        + asfloat(g_packedMaterialsBase[input.texcoord2.x].words[10]);
    float3 sum2 = (words1 & 65535u) == 47u
        ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum, sum1, value3)).xyz
        : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum, sum1, value3)).xyz;
    float textureAtlasBC1Y, textureAtlasBC1Z;

    if (condition1)
    {
        float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words10) * value2.x + asfloat(words8), asfloat(words11) * value2.y + asfloat(words9),
            float(int(words3 >> 16u))));

        textureAtlasBC1Y = textureAtlasBC1Sample1.y;

        if (EnableDirt)
        {
            textureAtlasBC1Z = textureAtlasBC1Sample1.z;
        }
    }
    else
    {
        float4 textureAtlasBC3Sample1 = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words10) * value2.x + asfloat(words8), asfloat(words11) * value2.y + asfloat(words9),
            float(int(words3 >> 16u))));

        textureAtlasBC1Y = textureAtlasBC3Sample1.y;

        if (EnableDirt)
        {
            textureAtlasBC1Z = textureAtlasBC3Sample1.z;
        }
    }

    float product9 = float(words12 & 65535u) * 0.0009765774;
    uint value12 = words13 >> 16u;
    float value13 = f16tof32(words13 & 65535u);
    float value33 = sin(value13);
    float value34 = cos(value13);
    bool4 condition = value != 0u;
    float4 textureAtlasBC3Xyzw;

    if (condition.y)
    {
        textureAtlasBC3Xyzw = float4(g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words6) * value2.x + asfloat(words4), asfloat(words7) * value2.y + asfloat(words5),
            float(int(words2 >> 16u)))).xyz, 0.0);
    }
    else
    {
        float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words6) * value2.x + asfloat(words4), asfloat(words7) * value2.y + asfloat(words5),
            float(int(words2 >> 16u))));

        if (AlphaTestEnable)
        {
            textureAtlasBC3Xyzw = textureAtlasBC3Sample;
        }
        else
        {
            textureAtlasBC3Xyzw = float4(0.0, textureAtlasBC3Sample.yzw);
        }
    }

    float sum3 = (condition.y ? textureAtlasBC3Xyzw.x : textureAtlasBC3Xyzw.w) * 2.0 - 1.0;
    float sum4 = textureAtlasBC3Xyzw.y * 2.0 - 1.0;
    float value4 = sqrt(1.0 - min(dot(float2(sum3, sum4), float2(sum3, sum4)), 1.0));
    bool condition2 = g_maxDetailDistance >= length(g_cameraPos.xyz - input.texcoord4.xyz) * g_cameraPos.w
        && condition.x;
    uint value11 = uint(min((textureAtlasBC3Xyzw.z + 0.0625) * 8.0, 7.0));
    float product7 = asfloat(condition.z ? words14 : g_packedMaterialsBase[input.texcoord2.x].words[43])
        * input.texcoord0.x;
    float product8 = asfloat(condition.z ? words15 : g_packedMaterialsBase[input.texcoord2.x].words[44])
        * input.texcoord0.y;
    uint value14 = condition.z ? 0u : value11;
    uint value15 = value14 << 1u;
    int value16 = int(value15) / 4;
    uint value17 = (value14 << 1) | 1u;
    int value18 = int(value17) / 4;
    bool3 condition3 = uint(value16) < uint3(1u, 2u, 3u);
    int value19 = condition3.y ? -value16 : 0;
    int value20 = condition3.y ? 0 : value16 - 3;
    uint value21 = (condition3.x ? words12 : 0u) | g_packedMaterialsBase[input.texcoord2.x].words[29] & uint(value19)
        | g_packedMaterialsBase[input.texcoord2.x].words[33] & uint(value20);
    uint value22 = (condition3.x ? g_packedMaterialsBase[input.texcoord2.x].words[27] : 0u)
        | g_packedMaterialsBase[input.texcoord2.x].words[31] & uint(value19)
        | g_packedMaterialsBase[input.texcoord2.x].words[35] & uint(value20);
    bool condition4 = uint(int(value15) % 4) < 1u;
    uint value23 = (!condition4 ? value22 | (!condition3.z ? g_packedMaterialsBase[input.texcoord2.x].words[39] : 0u)
        : 0u) | (condition4 ? value21 | (!condition3.z ? g_packedMaterialsBase[input.texcoord2.x].words[37] : 0u) : 0u);
    bool3 condition5 = uint(value18) < uint3(1u, 2u, 3u);
    int value24 = condition5.y ? -value18 : 0;
    int value25 = condition5.y ? 0 : value18 - 3;
    uint value26 = (condition5.x ? words13 : 0u) | g_packedMaterialsBase[input.texcoord2.x].words[30] & uint(value24)
        | g_packedMaterialsBase[input.texcoord2.x].words[34] & uint(value25);
    uint value27 = (condition5.x ? g_packedMaterialsBase[input.texcoord2.x].words[28] : 0u)
        | g_packedMaterialsBase[input.texcoord2.x].words[32] & uint(value24)
        | g_packedMaterialsBase[input.texcoord2.x].words[36] & uint(value25);
    int2 tableValue1 = fxo_table1_0[int(value17) % 4];
    uint value28 = (value27 | (!condition5.z ? g_packedMaterialsBase[input.texcoord2.x].words[40] : 0u))
        & uint(tableValue1.y) | (value26 | (!condition5.z ? g_packedMaterialsBase[input.texcoord2.x].words[38] : 0u))
        & uint(tableValue1.x);
    float product10 = float(value23 & 65535u) * 0.0009765774;
    float value29 = f16tof32(value28 & 65535u);
    uint value30 = condition.z ? 0u : value23 >> 25u;
    float value31 = sin(value29);
    float value32 = cos(value29);
    float product11 = product7 * product10;
    float product12 = product8 * product10;
    float4 defaultMicroDetailAtlasSample = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value32, -value31), float2(product11, product12)),
        dot(float2(value31, value32), float2(product11, product12)), float(int(value30))));
    float product13 = product9 * product7;
    float product14 = product9 * product8;
    float4 defaultMicroDetailAtlasSample1 = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value34, -value33), float2(product13, product14)),
        dot(float2(value33, value34), float2(product13, product14)), float(int(words12 >> 25u))));
    float value45 = condition.x ? 5.0 : 1.5;
    float2 value46 = condition.w ? float2(5.0, 133.0) : float2(4.0, 132.0);
    float value48 = min(textureAtlasBC1Sample.z, 0.9999);
    float product17 = textureAtlasBC1Y * textureAtlasBC1Y;
    float product18 = product17 * product17;
    bool condition6 = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.useNewWear != 0u;
    float2 gradientX = ddx(input.texcoord0);
    float2 gradientY = ddy(input.texcoord0);
    float3 ratio2 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
        / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
    float3 direction = normalize(ratio2 - input.normal0 * dot(input.normal0, ratio2));
    float3 sum14 = direction * input.normal0.yzx - direction.yzx * input.normal0;
    uint value53 = g_packedMaterialsCold[input.texcoord2.y].gpuDecals.gpuDecalsBlockInfo & 65535u;
    float2 sum21 = input.texcoord0 * tintTiling.xy + tintTiling.zw;
    float dotProduct3 = dot(sum21.yx, tintRotation);
    bool condition7 = 0.0 < textureAtlasOffsetAndRes.z;
    uint value54 = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.textureAtlasIdxAndFormat[0] >> 16u;
    float value55 = frac(sum21.x * tintRotation.x - tintRotation.y * sum21.y);
    float4 value56 = condition7
        ? g_textureAtlasBC3.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float3(textureAtlasOffsetAndRes.z * value55 + textureAtlasOffsetAndRes.x,
        g_packedMaterialsCold[input.texcoord2.y].camoRepaint.textureAtlasOffsetAndRes[0].w * frac(dotProduct3)
        + textureAtlasOffsetAndRes.y, float(int(value54)))) : float4(1.0, 1.0, 1.0, 0.0);
    float3 product22 = value56.w * (value56.xyz * camoEmissionParams.x);
    float value57 = input11 ? 1.0 : -1.0;

    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord5.xy / input.texcoord5.z : 0.0, 0.0, 0.0);

    float product4, value10, sum6;
    float2 product5;
    uint words17, words18;

    if (UseDetailMetallic)
    {
        uint words16 = g_packedMaterialsBase[input.texcoord2.x].words[49];

        words17 = g_packedMaterialsBase[input.texcoord2.x].words[52];
        words18 = g_packedMaterialsBase[input.texcoord2.x].words[53];
        product4 = asfloat(words16) * asfloat(g_packedMaterialsBase[input.texcoord2.x].words[50]) * 5.0;
        product5 = asfloat(words16) * asfloat(g_packedMaterialsBase[input.texcoord2.x].words[51]) * float2(0.35, 0.11);

        if (UseOldCamoDetail || !UseRepaint)
        {
            value10 = sqrt(saturate(textureAtlasBC1Sample.y - 0.22));
            sum6 = asfloat(words17) - textureAtlasBC1Sample.y;
        }
    }

    float waterLevelWS, product2, sum22, sum23, factor6, blended, sum25, product3;
    float2 dirtWetParams, sum24;
    uint value1;

    if (EnableDirt || UseDetailMetallic)
    {
        product2 = asfloat(words14) * input.texcoord0.x;
        product3 = asfloat(words15) * input.texcoord0.y;

        if (EnableDirt)
        {
            dirtWetParams = g_packedMaterialsHot[input.texcoord2.z].dirt.dirtWetParams.xy;

            float dirtWetParams1 = g_packedMaterialsHot[input.texcoord2.z].dirt.dirtWetParams.w;

            waterLevelWS = g_packedMaterialsHot[input.texcoord2.z].dirt.waterLevelWS;
            value1 = words >> 8u & 1u;

            float product20 = product2 * 0.5;
            float product21 = product3 * 0.5;
            float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
                float2(dot(float2(product20, product21), float2(0.866, -0.5)),
                dot(float2(product20, product21), float2(0.5, 0.866))));

            sum22 = 1.1 - textureAtlasBC1Y;
            sum23 = sum22 * 2.0;

            float product23 = sum23 * sum23;

            factor6 = saturate(product23 * product23 * 10.0 * g_envDirtColor.w * dirtWetParams.y
                + staticDirtNormalMapSample.w);
            blended = lerp(saturate(dirtWetParams1 * 2.0), saturate(dirtWetParams1 * 2.0 - 1.0), input.texcoord4.w);
            sum24 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
            sum25 = 1.0 - dot(sum24, sum24);
        }
    }

    float value50, sum13, product19;
    float3 repaintMetallic, repaintGloss, sum11;

    if (UseRepaint)
    {
        repaintMetallic = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.repaintMetallic.xyz;
        repaintGloss = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.repaintGloss.xyz;

        uint textureAtlasIdxAndFormat = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.textureAtlasIdxAndFormat[4];
        float4 textureAtlasOffsetAndRes1 = g_packedMaterialsCold[input.texcoord2.y].camoRepaint.textureAtlasOffsetAndRes[4];
        float textureAtlasBC1X2;

        if (0.0 < textureAtlasOffsetAndRes1.z)
        {
            textureAtlasBC1X2 = g_textureAtlasBC1.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                float3(textureAtlasOffsetAndRes1.zw * value2 + textureAtlasOffsetAndRes1.xy,
                float(int(textureAtlasIdxAndFormat >> 16u)))).x;
        }
        else
        {
            textureAtlasBC1X2 = 1.0;
        }

        sum11 = textureAtlasBC1X2 + float3(-0.2509804, -0.5019608, -0.0);

        float sum12 = value48 - 0.5;

        value50 = min(abs(sum12) * 2.0, 1.0);
        product19 = product17 * g_repaintGloss.w;

        if (!UseDetailMetallic)
        {
            sum13 = value50 * sum12 + 0.5;
        }
    }

    if (AlphaTestEnable)
    {
        if ((condition.y ? textureAtlasBC3Xyzw.z : textureAtlasBC3Xyzw.x) - float(int(words >> 16u))
            * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (g_packedMaterialsHot[input.texcoord2.z].visTunnel.useVisibilityTunnel != 0u
        && g_visTunnelObjectsParams.enabled != 0)
    {
        float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float value5 = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio);
        float value6 = min(pow(tex2D(g_visTunnelObjectsSampler, float2(value5 * ratio.x + 0.5, ratio.y + 0.5)).w,
            g_visTunnelObjectsParams.screenSpaceFactor), 1.0);
        float value7 = max(g_visTunnelObjectsParams.minimumFade, 0.1);
        float value8;

        if (!EnableDirt)
        {
            value8 = max(value7, value6);
        }
        else
        {
            value8 = max(value6, value7);
        }

        float product = g_time.z * g_TAAParams2.y;
        uint value9 = uint(product) & 3u;
        float2 tableValue = fxo_table1_1[value9];
        float dotProduct = dot(tableValue, input.sv_position0.xy);
        float product1 = dot(float2(fxo_table1_2[value9], tableValue.x), input.sv_position0.xy) * 0.5698403;

        if (max(factor, value8) - frac(product * 0.41421357 + (dotProduct * 0.7548777 + product1)) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    float detailTextureW;
    float3 sum7;
    float4 detailTextureSample;

    if (UseDetailMetallic)
    {
        detailTextureSample = tex2D(g_detailTextureSampler, float2(product2, product3));
        sum7 = detailTextureSample.xyz + float3(0.5, -0.5, -0.5);
        detailTextureW = detailTextureSample.w;
    }
    else
    {
        detailTextureW = 0.5;
    }

    float textureAtlasBC1Y2, product6, textureAtlasBC1X, sum5, textureAtlasBC1Y1;

    if (UseDetailMetallic && UseOldCamoDetail || !UseRepaint)
    {
        sum5 = (UseDetailMetallic ? 0.8 : 1.0) - textureAtlasBC1Sample.x;

        if (UseDetailMetallic)
        {
            float2 factor1 = saturate(sum5 * float2(5.0, 3.0));

            textureAtlasBC1Y1 = saturate(lerp(textureAtlasBC1Sample.y, textureAtlasBC1Sample.y * sum7.x, value10
                * factor1.x * saturate(sum6 * 5.0) * product4));
            product6 = saturate(1.0 - (textureAtlasBC1Y1 - asfloat(words18)) * 10.0) * factor1.y;
            textureAtlasBC1X = product6 * sum7.y * product5.x + textureAtlasBC1Sample.x;

            if (UseOldCamoDetail)
            {
                textureAtlasBC1Y2 = textureAtlasBC1Y1;
            }
        }
    }

    float textureAtlasBC1X1;

    if (!UseDetailMetallic || !UseOldCamoDetail)
    {
        textureAtlasBC1Y2 = textureAtlasBC1Sample.y;
    }
    else
    {
        textureAtlasBC1X1 = textureAtlasBC1X;
    }

    if (!UseDetailMetallic || !UseOldCamoDetail)
    {
        textureAtlasBC1X1 = textureAtlasBC1Sample.x;
    }

    float value41, value42, value43, dotProduct1, value37, dotProduct2, value44;

    if (condition2)
    {
        uint words19 = g_packedMaterialsBase[input.texcoord2.x].words[45];
        uint words20 = g_packedMaterialsBase[input.texcoord2.x].words[47];
        float value38, value35, value39, value36;
        float3 defaultMicroDetailAtlasYzw;

        if ((value.z | value11) != 0u && value30 != 127u)
        {
            value35 = f16tof32(value28 >> 16u);
            defaultMicroDetailAtlasYzw = defaultMicroDetailAtlasSample.yzw;
            value38 = value31;
            value36 = float(value23 >> 16u & 255u) * 0.003921569;
            value37 = defaultMicroDetailAtlasSample.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample.z
                : defaultMicroDetailAtlasSample.x;
            value39 = value32;
        }
        else
        {
            value35 = 1.0;
            value31 = 0.0;
            defaultMicroDetailAtlasYzw = 0.5;
            value38 = 0.0;
            value36 = 0.0;
            value32 = 1.0;
            value37 = 0.5;
            value39 = 1.0;
        }

        float value40 = textureAtlasBC1X1 >= 0.78 ? 0.0 : 1.0;

        if ((value23 >> 24u & 1u) != 0u)
        {
            float factor2 = saturate((textureAtlasBC1X1 - (asfloat(words19) - 0.1)) * 5.0);
            float sum8 = 1.0 - min(factor2 * factor2 * (3.0 - factor2 * 2.0), 1.0);

            value35 = lerp(value35, f16tof32(value12), sum8);
            value31 = lerp(value38, value33, sum8);
            defaultMicroDetailAtlasYzw = lerp(defaultMicroDetailAtlasYzw, defaultMicroDetailAtlasSample1.yzw, sum8);
            value36 = lerp(value36, float(words12 >> 16u & 255u) * 0.003921569, sum8);
            value32 = lerp(value39, value34, sum8);
            value37 = lerp(value37, defaultMicroDetailAtlasSample1.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample1.z
                : defaultMicroDetailAtlasSample1.x, sum8);
        }

        float ratio1 = 1.0 / (asfloat(g_packedMaterialsBase[input.texcoord2.x].words[46]) - asfloat(words20));
        float2 sum9 = defaultMicroDetailAtlasYzw.xz * 2.0 - 1.0;

        dotProduct1 = dot(float2(value32, -value31), sum9.yx);
        dotProduct2 = dot(float2(value31, value32), sum9.yx);

        float factor3 = saturate((1.0 - textureAtlasBC1Y2
            - (saturate(1.0 - asfloat(g_packedMaterialsBase[input.texcoord2.x].words[48])) - 0.2)) * 2.5);
        float product15 = factor3 * factor3 * (3.0 - factor3 * 2.0);
        float sum10 = 1.0 - textureAtlasBC1X1;
        float factor4 = saturate(ratio1 * (pow(sum10, value35) - asfloat(words20)));
        float factor5 = saturate(ratio1 * (sum10 - asfloat(words20)));

        value41 = value36 * (value40 * (product15 * (factor5 * factor5 * (3.0 - factor5 * 2.0))));
        value42 = sqrt(1.0 - min(dot(float2(dotProduct1, dotProduct2), float2(dotProduct1, dotProduct2)), 1.0));
        value43 = value40 * (product15 * (factor4 * factor4 * (3.0 - factor4 * 2.0)));
        value44 = saturate((defaultMicroDetailAtlasYzw.y - 0.5) * 1.5 + 0.5);
    }
    else
    {
        value41 = 0.0;
        value42 = 0.0;
        value43 = 0.0;
        dotProduct1 = 0.0;
        value37 = 0.0;
        dotProduct2 = 0.0;
        value44 = 0.0;
    }

    float value47 = condition.x ? value44 : detailTextureW;
    float product16 = value45 * value47;
    float value49;

    if (UseDetailMetallic)
    {
        value49 = saturate(product16);
    }
    else
    {
        value49 = min(product16, 1.0);
    }

    float sum15 = value43 * (value37 - 0.5) + 0.5;
    float sum16 = value43 * (value44 - 0.5) + 0.5;
    float sum17 = 1.0 - sum15;
    float sum18 = dotProduct1 * value4 + sum3 * dotProduct2;
    float sum19 = sum4 * dotProduct1 + value4 * dotProduct2;
    float sum20 = sum3 * dotProduct1 * -1.0 - sum4 * dotProduct2;
    float3 value52 = condition2
        ? normalize(lerp(float3(sum3, sum4, value4),
        normalize(float3(value42 * sum3 + sum18, value42 * sum4 + sum19, value42 * value4 + sum20)), value41))
        : float3(sum3, sum4, value4);
    float value58 = condition.x ? saturate((value47 - 0.5) * value45 + 0.5) : 1.0 - value49;
    float value59;

    if (condition6)
    {
        if (!EnableDirt)
        {
            value1 = words >> 8u & 1u;
        }

        float sum26 = g_repaintMetallic.w - 0.5;
        float factor7 = saturate(sum26 * 2.0);
        float product24 = -(factor7 * factor7 * (3.0 - factor7 * 2.0)) * product18;
        float factor8 = saturate((product24 + value48) / (product24 + 1.0));
        float factor9 = saturate(value48 * 3.0);
        float sum27 = textureAtlasBC1W * 5.0 + value48;
        float factor10 = saturate(((1.0 - g_repaintMetallic.w) * textureAtlasBC1Y - 0.4) * 10.000001);
        float blended1 = lerp(factor8, value1 != 0u ? factor9 : saturate(sum27), factor10 * factor10
            * (3.0 - factor10 * 2.0));
        float sum28 = blended1 - 0.5;

        value59 = lerp(1.0 - value58, blended1, min(abs(sum28) * 2.0, 1.0));
    }
    else
    {
        float product25 = product18 * -g_repaintMetallic.w;
        float factor11 = saturate((product25 + value48) / (product25 + 1.0));
        float sum29 = factor11 - 0.5;

        value59 = saturate(lerp(repaintDetailFactor * (value58 - 0.5) + 0.5, factor11, abs(sum29) * 2.0));
    }

    float value51, dotProduct4, ratio3;
    float3 value60;

    if (UseRepaint)
    {
        if (UseDetailMetallic)
        {
            sum13 = lerp(detailTextureSample.w, value48, value50);
            value51 = saturate(lerp(repaintDetailFactor * (detailTextureSample.w - 0.5) + 0.5, value48, value50));
        }
        else
        {
            value51 = max(sum13, 0.0);
        }

        float3 product26 = value59 * (abs(sum11) * abs(sum11) < 0.01 ? 1.0 : 0.0);
        bool4 condition8 = product26.xyzy < product26.zzxx;
        bool2 condition9 = condition8.yw && condition8.xz;

        value60 = condition9.x ? g_packedMaterialsCold[input.texcoord2.y].camoRepaint.repaintColor1.xyz : condition9.y
            ? g_packedMaterialsCold[input.texcoord2.y].camoRepaint.repaintColor2.xyz
            : g_packedMaterialsCold[input.texcoord2.y].camoRepaint.repaintColor3.xyz;
        textureAtlasBC1X = (condition9.x ? repaintGloss.x : condition9.y ? repaintGloss.y : repaintGloss.z) * value59
            + (textureAtlasBC1X1 - value59 * 0.509);
        textureAtlasBC1Y1 = (condition9.x ? repaintMetallic.x : condition9.y ? repaintMetallic.y : repaintMetallic.z)
            * value59 + (textureAtlasBC1Y2 - value59 * 0.23);
        dotProduct4 = dot(value60, float3(0.3333, 0.3333, 0.3333));
        sum5 = ((!UseDetailMetallic || UseOldCamoDetail) ? 1.0 : 0.8) - textureAtlasBC1X;
        ratio3 = rcp(1.0 - value51);

        if (UseDetailMetallic && !UseOldCamoDetail)
        {
            float2 factor12 = saturate(sum5 * float2(5.0, 3.0));
            float product27 = sqrt(saturate(textureAtlasBC1Y1 - 0.22)) * factor12.x;

            textureAtlasBC1Y1 = saturate(lerp(textureAtlasBC1Y1, textureAtlasBC1Y1 * sum7.x, product27
                * saturate((asfloat(words17) - textureAtlasBC1Y1) * 5.0) * product4));
            product6 = saturate(1.0 - (textureAtlasBC1Y1 - asfloat(words18)) * 10.0) * factor12.y;
            textureAtlasBC1X += product6 * sum7.y * product5.x;
        }
    }

    float product28;

    if (UseDetailMetallic)
    {
        product28 = product6 * sum7.z * product5.y;

        if (UseOldCamoDetail || !UseRepaint)
        {
            sum2 += product28;
        }
    }
    else if (!UseRepaint)
    {
        textureAtlasBC1Y1 = textureAtlasBC1Sample.y;
        textureAtlasBC1X = textureAtlasBC1Sample.x;
    }

    float value62;

    if (UseDetailMetallic || UseRepaint)
    {
        value62 = textureAtlasBC1X * 2.0;
    }
    else
    {
        value62 = textureAtlasBC1Sample.x * 2.0;
    }

    if (UseDetailMetallic && (!UseOldCamoDetail || !UseRepaint))
    {
        sum5 = 1.0 - textureAtlasBC1X;
    }

    float value65 = condition2 ? (0.5 < textureAtlasBC1X ? 1.0 - (1.0 - sum16) * sum5 * 2.0 : sum16 * value62)
        : textureAtlasBC1X;
    float3 blended2;

    if (UseRepaint)
    {
        float2 value61;

        if (UseDetailMetallic && UseOldCamoDetail)
        {
            value61 = sum2.xz;
        }
        else
        {
            value61 = sum2.zx;
        }

        float dotProduct5 = dot(sum2, float3(0.3, 0.6, 0.1));
        float sum30 = sum13 * ((dotProduct5 - sum2.y) * 0.6) + sum2.y;
        float2 product29 = sum13 * ((dotProduct5 - value61) * 0.6);
        float2 value63;

        if (UseDetailMetallic && UseOldCamoDetail)
        {
            value63 = product29 + sum2.xz;
        }
        else
        {
            value63 = product29.yx + sum2.xz;
        }

        float3 sum31 = sum2 - g_packedMaterialsCold[input.texcoord2.y].camoRepaint.baseColor.xyz * value51;

        blended2 = lerp(condition6 ? float3(value63.x, sum30, value63.y) : sum31 * ratio3,
            lerp(value60, dotProduct4 + (condition6 ? 0.0 : sum31 * 1.8), product19), value59);

        if (UseDetailMetallic && !UseOldCamoDetail)
        {
            blended2 += product28;
        }
    }
    else
    {
        blended2 = sum2;
    }

    float3 value64;

    if (UseRepaint)
    {
        value64 = blended2 * 2.0;
    }
    else
    {
        value64 = sum2 * 2.0;
    }

    float3 product30 = condition2 ? (0.5 < blended2 ? 1.0 - sum17 * (1.0 - blended2) * 2.0 : sum15 * value64)
        : blended2;
    float ratio4, value69;
    float2 sum40;
    float3 blended5;

    if (EnableDirt)
    {
        if (value1 != 0u)
        {
            float value66 = min(dirtWetParams.y, 0.3);
            float2 sum32 = float2(0.8, 1.0) - value65;
            float factor13 = saturate(sum32.x * 4.0);
            float value67;

            if (UseDetailMetallic || UseRepaint)
            {
                value67 = -textureAtlasBC1Y1;
            }
            else
            {
                value67 = -textureAtlasBC1Sample.y;
            }

            float factor14 = saturate((value67 + 0.4) * 7.0);
            float factor15 = saturate(1.0 - (value66 * 0.19999999 + 0.8) * (sum22 * 20.0) * value66);
            float sum33 = factor6 - factor15;
            float sum34 = 1.0 - factor15;
            float product31 = saturate(textureAtlasBC1Y1 * 20.0 - 2.0)
                * (factor14 * (factor13 * saturate(sum33 / sum34)));
            float sum35 = 1.0 - textureAtlasBC1Z;
            float sum36 = sum23 * (product31 * sum35 + sum32.y) + 0.1;
            float blended3 = lerp(saturate(blended * sum36 * 10.0), 1.0,
                saturate(1.0 - (input.texcoord4.y - waterLevelWS) * 5.0));

            ratio4 = sum35 * product31;
            value69 = saturate(value67 * 5.917 + 2.366) * (blended3 * blended3);
        }
        else
        {
            float2 sum37 = float2(0.8, 1.0) - value65;
            float factor16 = saturate(sum37.x * 4.0);
            float value68;

            if (UseDetailMetallic || UseRepaint)
            {
                value68 = -textureAtlasBC1Y1;
            }
            else
            {
                value68 = -textureAtlasBC1Sample.y;
            }

            float product32 = (value68 + 0.4) * 7.0;
            float factor17 = saturate(1.0 - lerp(1.0 - input.texcoord4.w, 1.0, dirtWetParams.y) * (sum22 * 20.0)
                * dirtWetParams.y);
            float product33 = saturate(product32) * (factor16 * saturate((factor6 - factor17) / (1.0 - factor17)));
            float factor18 = saturate(textureAtlasBC1Y1 * 20.0 - 2.0);
            float sum38 = 1.0 - saturate((input.texcoord4.w - dirtWetParams.x) / min(dirtWetParams.x, 1.0));

            ratio4 = saturate(product33 * factor18 * (1.0 - textureAtlasBC1Z) - sum38) / max(1.0 - sum38, 0.6);

            float sum39 = sum23 * (sum37.y + ratio4) + 0.1;
            float blended4 = lerp(saturate(blended * sum39 * 10.0), 1.0,
                saturate(1.0 - (input.texcoord4.y - waterLevelWS) * 5.0));

            value69 = saturate(value68 * 5.917 + 2.366) * (blended4 * blended4);
        }

        blended5 = lerp(product30, g_envDirtColor.xyz, ratio4);
        sum40 = value69 * float2(-0.3, -0.6) + 1.0;
        product30 = blended5 * sum40.x;
        value52 = lerp(value52, normalize(float3(value52.xy + sum24, sqrt(max(sum25, 0.0)) * value52.z)),
            saturate(ratio4));
    }

    if (g_useTankEmissive)
    {
        float4 emissiveMapSample = tex2D(g_emissiveMapSampler, input.texcoord0);
        float product34 = emissiveMapSample.w * g_emissionAlbedoCoefficient;
        float3 product35 = emissiveMapSample.xyz * g_emissionCoefficient * emissiveMapSample.w;
        float sum41;

        if (EnableDirt)
        {
            sum41 = 1.0 - ratio4;
            product35 *= sum41;
        }

        product22 += product35;

        if (!EnableDirt)
        {
            product30 = lerp(product30, emissiveMapSample.xyz, product34);
        }
        else
        {
            product30 += sum41 * product34 * (emissiveMapSample.xyz - blended5 * sum40.x);
        }
    }

    float3 product36 = value59 * product22;

    if (EnableDirt)
    {
        value65 = lerp(lerp(value65, 0.114, ratio4), (1.0 - ratio4 * 0.5) * 0.8, value69 * value69);
        textureAtlasBC1Y1 = lerp(lerp(textureAtlasBC1Y1, 0.23137255, ratio4), 0.1689, value69);
    }

    float decalsBuffer2W;

    if (value53 < 65535u && g_decalsBufferEnable)
    {
        int2 value70 = int2(input.sv_position0.xy);

        if (g_decalsBufferDepth.Load(int3(value70, 0)).x >= input.sv_position0.z
            && value53 == g_decalsBuffer3.Load(int3(value70, 0)).x)
        {
            float4 decalsBuffer0Sample = g_decalsBuffer0.Load(int3(value70, 0));
            float4 decalsBuffer1Sample = g_decalsBuffer1.Load(int3(value70, 0));
            float4 decalsBuffer2Sample = g_decalsBuffer2.Load(int3(value70, 0));
            float sum42 = 1.0 - decalsBuffer2Sample.w;
            float3 sum43 = decalsBuffer1Sample.xyz * 2.0 - 1.0;

            value52 = normalize(float3(lerp(value52.x, dot(direction, sum43), decalsBuffer1Sample.w),
                lerp(value52.y, dot(sum14.yzx, sum43), decalsBuffer1Sample.w),
                lerp(value52.z, dot(input.normal0, sum43), decalsBuffer1Sample.w)));
            decalsBuffer2W = decalsBuffer2Sample.w;
            value65 = value65 * sum42 + decalsBuffer0Sample.y;
            textureAtlasBC1Y1 = textureAtlasBC1Y1 * sum42 + decalsBuffer0Sample.x;
            product30 = product30 * sum42 + decalsBuffer2Sample.xyz;
        }
        else
        {
            decalsBuffer2W = 0.0;
        }
    }
    else
    {
        decalsBuffer2W = 0.0;
    }

    output.sv_target0 = float4(textureAtlasBC1Y1, value65, 0.0, ((words >> 2u & 1u) != 0u ? value46.y : value46.x)
        * 0.003921569);
    output.sv_target1 = float4(normalize(value52.z * (value57 * input.normal0)
        + (value52.x * direction + sum14.yzx * value52.y)) * 0.5 + 0.5, 1.0 - textureAtlasBC1Y);
    output.sv_target2 = float4(product30, 0.0);

    if (EnableDirt)
    {
        bool3 condition10 = 0.0001 < product36;

        product36 = sum40.y * lerp(product36, g_envDirtColor.xyz
            * (condition10.z && condition10.y && condition10.x ? 1.0 : 0.0), ratio4);
    }

    output.sv_target4 = float4(min(saturate(1.0 - decalsBuffer2W) * product36, 5.0) * 0.2, 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    uint value = g_hashCountsAndOffsetsSRV[g_currentHashOffset] + input.sv_instanceid0;
    uint instanceId = g_visibleMeshlets[value].instanceId;
    uint value1 = g_visibleMeshlets[value].triangleOffset + input.sv_vertexid0;
    uint value2 = value1 & 0xfffffffcu;
    uint value3 = (g_meshletTriangles.Load(value2) >> (((value1 & 3u) << 3) | 0u) & 255u) * 24u
        + g_visibleMeshlets[value].vertexOffset;
    uint3 globalVertexBufferSample = g_globalVertexBuffer.Load3(value3);

    output.sv_position0 = mul(float4(float3(dot(float4(asfloat(globalVertexBufferSample), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[0]), asfloat(g_instanceParams[instanceId].words[4]),
        asfloat(g_instanceParams[instanceId].words[8]), asfloat(g_instanceParams[instanceId].words[12]))),
        dot(float4(asfloat(globalVertexBufferSample), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[1]), asfloat(g_instanceParams[instanceId].words[5]),
        asfloat(g_instanceParams[instanceId].words[9]), asfloat(g_instanceParams[instanceId].words[13]))),
        dot(float4(asfloat(globalVertexBufferSample), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[2]), asfloat(g_instanceParams[instanceId].words[6]),
        asfloat(g_instanceParams[instanceId].words[10]), asfloat(g_instanceParams[instanceId].words[14])))), 1.0),
        g_jitteredViewProjMat);
    output.texcoord1 = uint2(g_visibleMeshlets[value].nonInstancedMaterialId,
        g_visibleMeshlets[value].instancedMaterialHotId);
    output.texcoord0 = asfloat(g_globalVertexBuffer.Load2(value3 + 16u));

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    if (g_packedMaterialsHot[input.texcoord1.y].edgeDrawer.usePreciseEdge != 0u)
    {
        uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
        uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[6];
        uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[13];
        uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[14];
        uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[15];
        uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[16];
        bool condition = (words >> 3u & 1u) != 0u;
        float textureAtlasBC3X, textureAtlasBC1Z;

        if (condition)
        {
            float2 value = frac(input.texcoord0);

            textureAtlasBC3X = 0.0;
            textureAtlasBC1Z = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(words4) * value.x + asfloat(words2), asfloat(words5) * value.y + asfloat(words3),
                float(int(words1 >> 16u)))).z;
        }
        else
        {
            float2 value1 = frac(input.texcoord0);

            textureAtlasBC3X = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(words4) * value1.x + asfloat(words2), asfloat(words5) * value1.y + asfloat(words3),
                float(int(words1 >> 16u)))).x;
            textureAtlasBC1Z = 0.0;
        }

        if ((condition ? textureAtlasBC1Z : textureAtlasBC3X) - float(int(words >> 16u)) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    uint value = g_hashCountsAndOffsetsSRV[g_currentHashOffset] + input.sv_instanceid0;
    uint instanceId = g_visibleMeshlets[value].instanceId;
    uint value1 = g_visibleMeshlets[value].triangleOffset + input.sv_vertexid0;
    uint value2 = value1 & 0xfffffffcu;
    uint value3 = (g_meshletTriangles.Load(value2) >> (((value1 & 3u) << 3) | 0u) & 255u) * 24u
        + g_visibleMeshlets[value].vertexOffset;
    uint3 globalVertexBufferSample = g_globalVertexBuffer.Load3(value3);
    float dotProduct = dot(float4(asfloat(globalVertexBufferSample), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[1]), asfloat(g_instanceParams[instanceId].words[5]),
        asfloat(g_instanceParams[instanceId].words[9]), asfloat(g_instanceParams[instanceId].words[13])));
    float dotProduct1 = dot(float4(asfloat(globalVertexBufferSample), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[2]), asfloat(g_instanceParams[instanceId].words[6]),
        asfloat(g_instanceParams[instanceId].words[10]), asfloat(g_instanceParams[instanceId].words[14])));
    float dotProduct2 = dot(float4(asfloat(globalVertexBufferSample), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[0]), asfloat(g_instanceParams[instanceId].words[4]),
        asfloat(g_instanceParams[instanceId].words[8]), asfloat(g_instanceParams[instanceId].words[12])));
    float4 transformed = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = asfloat(g_globalVertexBuffer.Load2(value3 + 16u));

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;
    output.texcoord2 = g_visibleMeshlets[value].nonInstancedMaterialId;
    output.texcoord3 = 0u;

    return output;
}

PS_OUTPUT_2 fxo_entry5(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_2 output;

    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }

    if (AlphaTestEnable)
    {
        uint words = g_packedMaterialsBase[input.texcoord2].words[0];
        uint words1 = g_packedMaterialsBase[input.texcoord2].words[6];
        uint words2 = g_packedMaterialsBase[input.texcoord2].words[13];
        uint words3 = g_packedMaterialsBase[input.texcoord2].words[14];
        uint words4 = g_packedMaterialsBase[input.texcoord2].words[15];
        uint words5 = g_packedMaterialsBase[input.texcoord2].words[16];
        bool condition = (words >> 3u & 1u) != 0u;
        float textureAtlasBC3X, textureAtlasBC1Z;

        if (condition)
        {
            float2 value = frac(input.texcoord0);

            textureAtlasBC3X = 0.0;
            textureAtlasBC1Z = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(words4) * value.x + asfloat(words2), asfloat(words5) * value.y + asfloat(words3),
                float(int(words1 >> 16u)))).z;
        }
        else
        {
            float2 value1 = frac(input.texcoord0);

            textureAtlasBC3X = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(words4) * value1.x + asfloat(words2), asfloat(words5) * value1.y + asfloat(words3),
                float(int(words1 >> 16u)))).x;
            textureAtlasBC1Z = 0.0;
        }

        if ((condition ? textureAtlasBC1Z : textureAtlasBC3X) - float(int(words >> 16u)) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ShadowAlgo == 3)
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 136;
            StencilMask = 240;
            StencilWriteMask = 255;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_enableDirt);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enableDirt, g_useDetailMetallic, g_useGMCamoTexture, g_useOldCamoDetail, g_useRepaint);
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
            DepthAccess = (g_edgeDrawerMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_useBias) ? (g_reverseDepthEnable) ? 0.002 : -0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? GREATER : LEQUAL : (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? LESS : GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 2) ? DISABLE : EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = (g_edgeDrawerMode == 0) ? REPLACE : KEEP;
            StencilRef = (g_edgeDrawerMode == 4) ? 8 : 0;
            StencilMask = (g_stencilUsageTerrain) ? (g_edgeDrawerMode == 4) ? 15 : 176 : (g_edgeDrawerMode == 4) ? 15 : 160;
            StencilWriteMask = (g_edgeDrawerMode == 0) ? 255 : 0;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry3();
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
            SlopeScaledDepthBias = (g_useSlopeScaledDepthBias) ? 2.0 : 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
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
        VertexShader = compile vs_5 fxo_entry4(g_shadowAlgo);
        PixelShader = compile ps_5 fxo_entry5(alphaTestEnable, g_shadowAlgo);
    }
}

