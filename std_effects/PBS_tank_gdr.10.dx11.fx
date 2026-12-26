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
struct fxo_structured_element_360 { uint words[90]; };
StructuredBuffer<fxo_structured_element_360> g_packedMaterialsCold;
struct fxo_structured_element_52 { uint words[13]; };
StructuredBuffer<fxo_structured_element_52> g_packedMaterialsHot;
StructuredBuffer g_visibleSubMeshesSRV;
struct fxo_structured_element_32 { uint words[8]; };
StructuredBuffer<fxo_structured_element_32> g_visibleMeshlets;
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
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    float4 o8 = 0;
    float4 o9 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    v0.x = asfloat(input.sv_vertexid0);
    v1.x = asfloat(input.sv_instanceid0);

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u]))));
    o4.y = (asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u]))).y;
    uint4 fxo_expr_0 = (fxo_tmp_ssa_s3.xxxx + asuint(v0.xxxx));
    uint4 fxo_expr_1 = (fxo_tmp_ssa_s3.xxxx + asuint(v0.xxxx));
    if (EnableDirt == false) {
        uint4 fxo_ssa_143_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_154_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z)).x)).xxxx));
        uint4 fxo_ssa_163_0 = (uint4(fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z) >> (uint4(fxo_ssa_143_0.x, fxo_ssa_143_0.x, fxo_ssa_143_0.x, fxo_ssa_143_0.x) & 31u));
        uint fxo_expr_2 = fxo_ssa_163_0.x;
        uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
        uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
        uint4 fxo_ssa_186_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzw));
        uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
        int4 fxo_expr_6 = (fxo_expr_5 * (24u).xxxx);
        uint fxo_tmp_expr_s14 = fxo_tmp_ssa_s2.y;
        uint4 fxo_tmp_expr_s15 = uint4(fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14);
        int4 fxo_expr_9 = (fxo_expr_6 + fxo_tmp_expr_s15);
        o2.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s17 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint(((1.0f).xxxx));
        uint4 fxo_ssa_285_0 = asuint((dot(asfloat(uint4(fxo_ssa_186_0.x, fxo_ssa_186_0.y, fxo_ssa_186_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s20.y, fxo_tmp_ssa_s17.y)).xyzw).xxxx));
        precise float4 fxo_precise_292 = (asfloat(uint4(fxo_ssa_285_0.y, fxo_ssa_285_0.y, fxo_ssa_285_0.y, fxo_ssa_285_0.y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint4 fxo_ssa_330_0 = asuint((dot(asfloat(uint4(fxo_ssa_186_0.x, fxo_ssa_186_0.y, fxo_ssa_186_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s17.x)).xyzw).xxxx));
        precise float4 fxo_precise_337 = mad(asfloat(uint4(fxo_ssa_330_0.x, fxo_ssa_330_0.x, fxo_ssa_330_0.x, fxo_ssa_330_0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_292);
        uint4 fxo_ssa_347_0 = asuint((dot(asfloat(uint4(fxo_ssa_186_0.x, fxo_ssa_186_0.y, fxo_ssa_186_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s17.z)).xyzw).xxxx));
        precise float4 fxo_precise_354 = mad(asfloat(uint4(fxo_ssa_347_0.z, fxo_ssa_347_0.z, fxo_ssa_347_0.z, fxo_ssa_347_0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_337);
        r0.xyz = fxo_ssa_186_0.xyz;
        r0.w = fxo_tmp_ssa_s21.w;
        r1.xyzw = fxo_tmp_ssa_s3.xyzw;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_ssa_186_0.w;
        r3.x = fxo_tmp_ssa_s18.z;
        r3.y = fxo_tmp_ssa_s19.x;
        r3.z = fxo_tmp_ssa_s20.y;
        r3.w = fxo_tmp_ssa_s17.y;
        r4.x = fxo_tmp_ssa_s18.x;
        r4.y = fxo_tmp_ssa_s19.z;
        r4.z = fxo_tmp_ssa_s20.z;
        r4.w = fxo_tmp_ssa_s17.z;
        r5.x = fxo_tmp_ssa_s18.y;
        r5.y = fxo_tmp_ssa_s19.y;
        r5.z = fxo_tmp_ssa_s20.x;
        r5.w = fxo_tmp_ssa_s17.x;
        r6.xyzw = asuint(fxo_precise_354).xyzw;
        r7.x = fxo_ssa_330_0.x;
        r7.y = fxo_ssa_285_0.y;
        r7.z = fxo_ssa_347_0.z;
        r8.xyzw = asuint(fxo_precise_292).xyzw;
    }
    else {
        uint4 fxo_ssa_147_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_158_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z)).x)).xxxx));
        uint4 fxo_ssa_167_0 = (uint4(fxo_ssa_158_0.z, fxo_ssa_158_0.z, fxo_ssa_158_0.z, fxo_ssa_158_0.z) >> (uint4(fxo_ssa_147_0.x, fxo_ssa_147_0.x, fxo_ssa_147_0.x, fxo_ssa_147_0.x) & 31u));
        uint fxo_expr_2 = fxo_ssa_167_0.x;
        uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
        uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
        uint4 fxo_ssa_190_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzw));
        uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
        int4 fxo_expr_6 = (fxo_expr_5 * (24u).xxxx);
        uint fxo_tmp_expr_s14 = fxo_tmp_ssa_s2.y;
        uint4 fxo_tmp_expr_s15 = uint4(fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14);
        int4 fxo_expr_9 = (fxo_expr_6 + fxo_tmp_expr_s15);
        o2.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s17 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint(((1.0f).xxxx));
        uint4 fxo_ssa_289_0 = asuint((dot(asfloat(uint4(fxo_ssa_190_0.x, fxo_ssa_190_0.y, fxo_ssa_190_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s20.y, fxo_tmp_ssa_s17.y)).xyzw).xxxx));
        precise float4 fxo_precise_296 = (asfloat(uint4(fxo_ssa_289_0.y, fxo_ssa_289_0.y, fxo_ssa_289_0.y, fxo_ssa_289_0.y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint4 fxo_ssa_334_0 = asuint((dot(asfloat(uint4(fxo_ssa_190_0.x, fxo_ssa_190_0.y, fxo_ssa_190_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s17.x)).xyzw).xxxx));
        precise float4 fxo_precise_341 = mad(asfloat(uint4(fxo_ssa_334_0.x, fxo_ssa_334_0.x, fxo_ssa_334_0.x, fxo_ssa_334_0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_296);
        uint4 fxo_ssa_351_0 = asuint((dot(asfloat(uint4(fxo_ssa_190_0.x, fxo_ssa_190_0.y, fxo_ssa_190_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s17.z)).xyzw).xxxx));
        precise float4 fxo_precise_358 = mad(asfloat(uint4(fxo_ssa_351_0.z, fxo_ssa_351_0.z, fxo_ssa_351_0.z, fxo_ssa_351_0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_341);
        r0.xyz = fxo_ssa_190_0.xyz;
        r0.w = fxo_tmp_ssa_s21.w;
        r1.xyzw = fxo_tmp_ssa_s3.xyzw;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_ssa_190_0.w;
        r3.x = fxo_tmp_ssa_s18.z;
        r3.y = fxo_tmp_ssa_s19.x;
        r3.z = fxo_tmp_ssa_s20.y;
        r3.w = fxo_tmp_ssa_s17.y;
        r4.x = fxo_tmp_ssa_s18.x;
        r4.y = fxo_tmp_ssa_s19.z;
        r4.z = fxo_tmp_ssa_s20.z;
        r4.w = fxo_tmp_ssa_s17.z;
        r5.x = fxo_tmp_ssa_s18.y;
        r5.y = fxo_tmp_ssa_s19.y;
        r5.z = fxo_tmp_ssa_s20.x;
        r5.w = fxo_tmp_ssa_s17.x;
        r6.xyzw = asuint(fxo_precise_358).xyzw;
        r7.x = fxo_ssa_334_0.x;
        r7.y = fxo_ssa_289_0.y;
        r7.z = fxo_ssa_351_0.z;
        r8.xyzw = asuint(fxo_precise_296).xyzw;
    }
    o5.xyz = (asfloat(r7.xyzx)).xyz;
    precise float4 fxo_tmp_precise_s28 = (asfloat(r6) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
    if (EnableDirt == false) {
        r6.xyzw = asuint(fxo_tmp_precise_s28).xyzw;
        o0.xyzw = (asfloat(r6)).xyzw;
        o5.w = (asfloat(r6.wwww)).w;
    }
    else {
        o0.xyzw = (fxo_tmp_precise_s28).xyzw;
    }
    uint4 fxo_tmp_ssa_s29 = ((uint4)((asuint(r2.wwww) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
    if (EnableDirt == false) {
        uint4 fxo_tmp_expr_s30 = uint4(r2.w, r2.w, r2.w, r2.w);
        uint4 fxo_tmp_expr_s31 = (fxo_tmp_expr_s30 & (255u).xxxx);
        uint4 fxo_tmp_ssa_s32 = asuint((float4(uint4(fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x))));
        uint4 fxo_tmp_ssa_s33 = asuint((float4(uint4(fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.y, fxo_tmp_ssa_s29.x))));
        precise float4 fxo_tmp_precise_s34 = mad(asfloat(uint4(fxo_tmp_ssa_s32.x, fxo_tmp_ssa_s33.y, fxo_tmp_ssa_s33.z, fxo_tmp_ssa_s32.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        uint4 fxo_expr_12 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.y, fxo_expr_12.z, fxo_expr_12.x);
        float4 fxo_expr_14 = asfloat(fxo_expr_13);
        float4 fxo_expr_15 = dot(fxo_expr_14.xyz, asfloat(r5.xyzx).xyz).xxxx;
        uint4 fxo_expr_16 = asuint(dot(fxo_expr_14.xyz, asfloat(r3.xyzx).xyz).xxxx);
        uint4 fxo_expr_17 = asuint(dot(fxo_expr_14.xyz, asfloat(r4.xyzx).xyz).xxxx);
        uint4 fxo_expr_18 = uint4(asuint(fxo_expr_15).x, fxo_expr_16.y, fxo_expr_17.z, asuint(fxo_expr_15).x);
        float4 fxo_expr_19 = asfloat(fxo_expr_18);
        float4 fxo_expr_20 = dot(fxo_expr_19.xyz, fxo_expr_19.xyz).xxxx;
        uint4 fxo_ssa_462_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_20).x, asuint(fxo_expr_20).x, asuint(fxo_expr_20).x, asuint(fxo_expr_20).x)))));
        uint4 fxo_expr_21 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.y, fxo_expr_21.z, fxo_expr_21.x);
        uint4 fxo_expr_23 = asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r5.xyzx).xyz).xxxx);
        precise float4 fxo_precise_467 = (asfloat(uint4(fxo_ssa_462_0.x, fxo_ssa_462_0.x, fxo_ssa_462_0.x, fxo_ssa_462_0.x)) * asfloat(uint4(fxo_expr_23.x, asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r3.xyzx).xyz).xxxx).y, asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r4.xyzx).xyz).xxxx).z, fxo_expr_23.x)));
        o1.xyz = (fxo_precise_467).xyz;
        o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        o4.w = ((0.0f).xxxx).w;
        uint4 fxo_tmp_ssa_s48 = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r5.xyzx).xyz).xxxx);
        r1.x = fxo_ssa_462_0.x;
        r2.xyz = asuint(fxo_tmp_ssa_s35).xyz;
        r5.x = fxo_tmp_ssa_s48.x;
        r5.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r3.xyzx).xyz).xxxx).y;
        r5.z = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r4.xyzx).xyz).xxxx).z;
        r6.x = fxo_tmp_ssa_s32.x;
        r6.yz = fxo_tmp_ssa_s33.yz;
    }
    else {
        uint4 fxo_tmp_ssa_s33 = asuint((float4(uint4(fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.y, fxo_tmp_ssa_s29.x))));
        uint4 fxo_tmp_expr_s30 = uint4(r2.w, r2.w, r2.w, r2.w);
        uint4 fxo_tmp_expr_s31 = (fxo_tmp_expr_s30 & (255u).xxxx);
        uint4 fxo_tmp_ssa_s32 = asuint((float4(uint4(fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x))));
        precise float4 fxo_tmp_precise_s34 = mad(asfloat(uint4(fxo_tmp_ssa_s32.x, fxo_tmp_ssa_s33.y, fxo_tmp_ssa_s33.z, fxo_tmp_ssa_s32.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        uint4 fxo_expr_12 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.y, fxo_expr_12.z, fxo_expr_12.x);
        float4 fxo_expr_14 = asfloat(fxo_expr_13);
        float4 fxo_expr_15 = dot(fxo_expr_14.xyz, asfloat(r5.xyzx).xyz).xxxx;
        uint4 fxo_expr_16 = asuint(dot(fxo_expr_14.xyz, asfloat(r3.xyzx).xyz).xxxx);
        uint4 fxo_expr_17 = asuint(dot(fxo_expr_14.xyz, asfloat(r4.xyzx).xyz).xxxx);
        uint4 fxo_expr_18 = uint4(asuint(fxo_expr_15).x, fxo_expr_16.y, fxo_expr_17.z, asuint(fxo_expr_15).x);
        float4 fxo_expr_19 = asfloat(fxo_expr_18);
        float4 fxo_expr_20 = dot(fxo_expr_19.xyz, fxo_expr_19.xyz).xxxx;
        uint4 fxo_ssa_456_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_20).x, asuint(fxo_expr_20).x, asuint(fxo_expr_20).x, asuint(fxo_expr_20).x)))));
        uint4 fxo_expr_21 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.y, fxo_expr_21.z, fxo_expr_21.x);
        uint4 fxo_expr_23 = asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r5.xyzx).xyz).xxxx);
        precise float4 fxo_precise_461 = (asfloat(uint4(fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x, fxo_ssa_456_0.x)) * asfloat(uint4(fxo_expr_23.x, asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r3.xyzx).xyz).xxxx).y, asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r4.xyzx).xyz).xxxx).z, fxo_expr_23.x)));
        o1.xyz = (fxo_precise_461).xyz;
        o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        o4.w = ((0.0f).xxxx).w;
        uint4 fxo_tmp_ssa_s48 = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r5.xyzx).xyz).xxxx);
        r1.x = fxo_ssa_456_0.x;
        r2.xyz = asuint(fxo_tmp_ssa_s35).xyz;
        r5.x = fxo_tmp_ssa_s48.x;
        r5.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r3.xyzx).xyz).xxxx).y;
        r5.z = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r4.xyzx).xyz).xxxx).z;
    }
    o4.xz = (asfloat(r1.zzwz)).xz;
    if (EnableDirt == false) {
        uint4 fxo_tmp_ssa_s49 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s50 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s51 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 2u]))));
        uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_expr_s53 = uint4(fxo_tmp_ssa_s49.z, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s52.y);
        precise float4 fxo_tmp_expr_s54 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s53).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(asuint(fxo_tmp_expr_s54).y, asuint(fxo_tmp_expr_s54).y, asuint(fxo_tmp_expr_s54).y, asuint(fxo_tmp_expr_s54).y)) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
        uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
        uint4 fxo_tmp_expr_s57 = uint4(fxo_tmp_ssa_s49.y, fxo_tmp_ssa_s50.y, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s52.x);
        precise float4 fxo_tmp_expr_s58 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s57).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s59 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s58).x, asuint(fxo_tmp_expr_s58).x, asuint(fxo_tmp_expr_s58).x, asuint(fxo_tmp_expr_s58).x)), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).y, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).x)));
        uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
        uint4 fxo_tmp_expr_s61 = uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s50.z, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s52.z);
        precise float4 fxo_tmp_expr_s62 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s61).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s63 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s62).x, asuint(fxo_tmp_expr_s62).x, asuint(fxo_tmp_expr_s62).x, asuint(fxo_tmp_expr_s62).x)), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s60).x, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).x)));
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = (asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).x)) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
        o6.xyz = (fxo_tmp_precise_s65).xyz;
        o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        o8.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        o9.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        uint4 fxo_tmp_ssa_s66 = asuint(dot(asfloat(r0).xyzw, asfloat(uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s50.z, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s52.z)).xyzw).xxxx);
        uint4 fxo_tmp_ssa_s67 = asuint(dot(asfloat(r0).xyzw, asfloat(uint4(fxo_tmp_ssa_s49.z, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s52.y)).xyzw).xxxx);
        r0.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        r1.x = fxo_tmp_ssa_s66.x;
        r1.y = fxo_tmp_ssa_s67.y;
        r1.zw = fxo_tmp_ssa_s51.zw;
        r2.x = fxo_tmp_ssa_s49.x;
        r2.y = fxo_tmp_ssa_s50.z;
        r2.z = fxo_tmp_ssa_s51.w;
        r2.w = fxo_tmp_ssa_s52.z;
        r3.xyz = asuint(fxo_tmp_ssa_s56).xyz;
        r3.w = fxo_tmp_ssa_s52.y;
        r4.x = fxo_tmp_ssa_s49.y;
        r4.y = fxo_tmp_ssa_s50.y;
        r4.z = fxo_tmp_ssa_s51.x;
        r4.w = fxo_tmp_ssa_s52.x;
        r5.xyz = fxo_tmp_ssa_s52.xyz;
    }
    else {
        uint4 fxo_tmp_ssa_s68 = asuint((asfloat(uint4(g_packedMaterialsHot[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_packedMaterialsHot[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_packedMaterialsHot[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_packedMaterialsHot[asuint(r1.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u]))));
        precise float4 fxo_tmp_precise_s69 = (asfloat(r0.yyyy) + asfloat(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)));
        uint4 fxo_tmp_ssa_s70 = asuint((fxo_tmp_precise_s69));
        precise float4 fxo_tmp_precise_s71 = ((-asfloat(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x))) + asfloat(uint4(asuint(fxo_tmp_ssa_s70).w, asuint(fxo_tmp_ssa_s70).w, asuint(fxo_tmp_ssa_s70).w, asuint(fxo_tmp_ssa_s70).w)));
        uint4 fxo_tmp_ssa_s72 = asuint((fxo_tmp_precise_s71));
        precise float4 fxo_tmp_precise_s73 = ((-asfloat(uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x))) + asfloat(uint4(fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.z, fxo_tmp_ssa_s68.z)));
        uint4 fxo_tmp_ssa_s74 = asuint((fxo_tmp_precise_s73));
        precise float4 fxo_tmp_precise_s75 = saturate((asfloat(uint4(asuint(fxo_tmp_ssa_s72).w, asuint(fxo_tmp_ssa_s72).w, asuint(fxo_tmp_ssa_s72).w, asuint(fxo_tmp_ssa_s72).w)) / asfloat(uint4(asuint(fxo_tmp_ssa_s74).x, asuint(fxo_tmp_ssa_s74).x, asuint(fxo_tmp_ssa_s74).x, asuint(fxo_tmp_ssa_s74).x))));
        o5.w = (fxo_tmp_precise_s75).w;
        uint4 fxo_tmp_ssa_s76 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((64u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((64u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((64u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((64u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s77 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((80u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((80u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((80u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((80u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s78 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((96u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((96u).xxxx).x >> 2u) + 2u]))));
        uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_expr_s79 = uint4(fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s77.x, fxo_tmp_ssa_s78.z, fxo_tmp_ssa_s52.y);
        precise float4 fxo_tmp_expr_s80 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s79).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s81 = (asfloat(uint4(asuint(fxo_tmp_expr_s80).y, asuint(fxo_tmp_expr_s80).y, asuint(fxo_tmp_expr_s80).y, asuint(fxo_tmp_expr_s80).y)) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
        uint4 fxo_tmp_ssa_s82 = asuint((fxo_tmp_precise_s81));
        uint4 fxo_tmp_expr_s83 = uint4(fxo_tmp_ssa_s76.y, fxo_tmp_ssa_s77.y, fxo_tmp_ssa_s78.x, fxo_tmp_ssa_s52.x);
        precise float4 fxo_tmp_expr_s84 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s83).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s85 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s84).x, asuint(fxo_tmp_expr_s84).x, asuint(fxo_tmp_expr_s84).x, asuint(fxo_tmp_expr_s84).x)), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s82).x, asuint(fxo_tmp_ssa_s82).y, asuint(fxo_tmp_ssa_s82).z, asuint(fxo_tmp_ssa_s82).x)));
        uint4 fxo_tmp_ssa_s86 = asuint((fxo_tmp_precise_s85));
        uint4 fxo_tmp_expr_s87 = uint4(fxo_tmp_ssa_s76.x, fxo_tmp_ssa_s77.z, fxo_tmp_ssa_s78.w, fxo_tmp_ssa_s52.z);
        precise float4 fxo_tmp_expr_s88 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s87).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s89 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s88).x, asuint(fxo_tmp_expr_s88).x, asuint(fxo_tmp_expr_s88).x, asuint(fxo_tmp_expr_s88).x)), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s86).x, asuint(fxo_tmp_ssa_s86).y, asuint(fxo_tmp_ssa_s86).z, asuint(fxo_tmp_ssa_s86).x)));
        uint4 fxo_tmp_ssa_s90 = asuint((fxo_tmp_precise_s89));
        precise float4 fxo_tmp_precise_s91 = (asfloat(uint4(asuint(fxo_tmp_ssa_s90).x, asuint(fxo_tmp_ssa_s90).y, asuint(fxo_tmp_ssa_s90).z, asuint(fxo_tmp_ssa_s90).x)) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
        o6.xyz = (fxo_tmp_precise_s91).xyz;
        o7.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        o8.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        o9.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        uint4 fxo_tmp_ssa_s92 = asuint(dot(asfloat(r0).xyzw, asfloat(uint4(fxo_tmp_ssa_s76.x, fxo_tmp_ssa_s77.z, fxo_tmp_ssa_s78.w, fxo_tmp_ssa_s52.z)).xyzw).xxxx);
        uint4 fxo_tmp_ssa_s93 = asuint(dot(asfloat(r0).xyzw, asfloat(uint4(fxo_tmp_ssa_s76.z, fxo_tmp_ssa_s77.x, fxo_tmp_ssa_s78.z, fxo_tmp_ssa_s52.y)).xyzw).xxxx);
        r0.xyz = asuint(fxo_tmp_ssa_s90).xyz;
        r1.x = fxo_tmp_ssa_s92.x;
        r1.y = fxo_tmp_ssa_s93.y;
        r1.zw = fxo_tmp_ssa_s78.zw;
        r2.x = fxo_tmp_ssa_s76.x;
        r2.y = fxo_tmp_ssa_s77.z;
        r2.z = fxo_tmp_ssa_s78.w;
        r2.w = fxo_tmp_ssa_s52.z;
        r3.xyz = asuint(fxo_tmp_ssa_s82).xyz;
        r3.w = fxo_tmp_ssa_s52.y;
        r4.x = fxo_tmp_ssa_s76.y;
        r4.y = fxo_tmp_ssa_s77.y;
        r4.z = fxo_tmp_ssa_s78.x;
        r4.w = fxo_tmp_ssa_s52.x;
        r5.xyz = fxo_tmp_ssa_s52.xyz;
    }
    output.sv_position0 = o0.xyzw;
    output.normal0 = o1.xyz;
    output.texcoord0 = o2.xy;
    output.texcoord1 = o3.xyzw;
    output.texcoord2 = asuint(o4.xyz);
    output.texcoord9 = asuint(o4.w);
    output.texcoord4 = o5.xyzw;
    output.texcoord5 = o6.xyz;
    output.texcoord6 = o7.xyzw;
    output.texcoord7 = o8.xyzw;
    output.texcoord10 = o9.xyzw;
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
    uint words23 = g_packedMaterialsCold[input.texcoord2.y].words[25];
    uint words24 = g_packedMaterialsCold[input.texcoord2.y].words[58];
    uint words25 = g_packedMaterialsCold[input.texcoord2.y].words[59];
    uint words27 = g_packedMaterialsCold[input.texcoord2.y].words[71];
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
    bool condition6 = g_packedMaterialsCold[input.texcoord2.y].words[24] != 0u;
    float2 gradientX = ddx(input.texcoord0);
    float2 gradientY = ddy(input.texcoord0);
    float3 ratio2 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
        / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
    float3 direction = normalize(ratio2 - input.normal0 * dot(input.normal0, ratio2));
    float3 sum14 = direction * input.normal0.yzx - direction.yzx * input.normal0;
    uint value53 = g_packedMaterialsCold[input.texcoord2.y].words[89] & 65535u;
    float sum22 = input.texcoord0.x * asfloat(g_packedMaterialsCold[input.texcoord2.y].words[30])
        + asfloat(g_packedMaterialsCold[input.texcoord2.y].words[32]);
    float sum23 = input.texcoord0.y * asfloat(g_packedMaterialsCold[input.texcoord2.y].words[31])
        + asfloat(g_packedMaterialsCold[input.texcoord2.y].words[33]);
    float dotProduct3 = dot(float2(sum23, sum22), float2(asfloat(words24), asfloat(words25)));
    bool condition7 = 0.0 < asfloat(words27);
    uint value54 = g_packedMaterialsCold[input.texcoord2.y].words[64] >> 16u;
    float value55 = frac(sum22 * asfloat(words24) - asfloat(words25) * sum23);
    float4 value56 = condition7
        ? g_textureAtlasBC3.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
        float3(asfloat(words27) * value55 + asfloat(g_packedMaterialsCold[input.texcoord2.y].words[69]),
        asfloat(g_packedMaterialsCold[input.texcoord2.y].words[72]) * frac(dotProduct3)
        + asfloat(g_packedMaterialsCold[input.texcoord2.y].words[70]), float(int(value54))))
        : float4(1.0, 1.0, 1.0, 0.0);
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
    float product2, sum24, sum25, factor6, blended, sum27, product3;
    float2 sum26;
    uint words19, words20, words22, value1;
    if (EnableDirt || UseDetailMetallic)
    {
        product2 = asfloat(words14) * input.texcoord0.x;
        product3 = asfloat(words15) * input.texcoord0.y;
        if (EnableDirt)
        {
            words19 = g_packedMaterialsHot[input.texcoord2.z].words[4];
            words20 = g_packedMaterialsHot[input.texcoord2.z].words[5];
            uint words21 = g_packedMaterialsHot[input.texcoord2.z].words[7];
            words22 = g_packedMaterialsHot[input.texcoord2.z].words[8];
            value1 = words >> 8u & 1u;
            float product20 = product2 * 0.5;
            float product21 = product3 * 0.5;
            float4 staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
                float2(dot(float2(product20, product21), float2(0.866, -0.5)),
                dot(float2(product20, product21), float2(0.5, 0.866))));
            sum24 = 1.1 - textureAtlasBC1Y;
            sum25 = sum24 * 2.0;
            float product23 = sum25 * sum25;
            factor6 = saturate(product23 * product23 * 10.0 * g_envDirtColor.w * asfloat(words20)
                + staticDirtNormalMapSample.w);
            blended = lerp(saturate(asfloat(words21) * 2.0), saturate(asfloat(words21) * 2.0 - 1.0), input.texcoord4.w);
            sum26 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
            sum27 = 1.0 - dot(sum26, sum26);
        }
    }
    float value50, sum13, product19;
    float3 sum11;
    if (UseRepaint)
    {
        uint words26 = g_packedMaterialsCold[input.texcoord2.y].words[68];
        uint words28 = g_packedMaterialsCold[input.texcoord2.y].words[85];
        uint words29 = g_packedMaterialsCold[input.texcoord2.y].words[86];
        uint words30 = g_packedMaterialsCold[input.texcoord2.y].words[87];
        uint words31 = g_packedMaterialsCold[input.texcoord2.y].words[88];
        float textureAtlasBC1X2;
        if (0.0 < asfloat(words30))
        {
            textureAtlasBC1X2 = g_textureAtlasBC1.Sample(SS_FILTER_POINT_ADDRESS_CLAMP_shared,
                float3(asfloat(words30) * value2.x + asfloat(words28), asfloat(words31) * value2.y + asfloat(words29),
                float(int(words26 >> 16u)))).x;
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
    if (g_packedMaterialsHot[input.texcoord2.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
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
        uint words32 = g_packedMaterialsBase[input.texcoord2.x].words[45];
        uint words33 = g_packedMaterialsBase[input.texcoord2.x].words[47];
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
            float factor2 = saturate((textureAtlasBC1X1 - (asfloat(words32) - 0.1)) * 5.0);
            float sum8 = 1.0 - min(factor2 * factor2 * (3.0 - factor2 * 2.0), 1.0);
            value35 = lerp(value35, f16tof32(value12), sum8);
            value31 = lerp(value38, value33, sum8);
            defaultMicroDetailAtlasYzw = lerp(defaultMicroDetailAtlasYzw, defaultMicroDetailAtlasSample1.yzw, sum8);
            value36 = lerp(value36, float(words12 >> 16u & 255u) * 0.003921569, sum8);
            value32 = lerp(value39, value34, sum8);
            value37 = lerp(value37, defaultMicroDetailAtlasSample1.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample1.z
                : defaultMicroDetailAtlasSample1.x, sum8);
        }
        float ratio1 = 1.0 / (asfloat(g_packedMaterialsBase[input.texcoord2.x].words[46]) - asfloat(words33));
        float2 sum9 = defaultMicroDetailAtlasYzw.xz * 2.0 - 1.0;
        dotProduct1 = dot(float2(value32, -value31), sum9.yx);
        dotProduct2 = dot(float2(value31, value32), sum9.yx);
        float factor3 = saturate((1.0 - textureAtlasBC1Y2
            - (saturate(1.0 - asfloat(g_packedMaterialsBase[input.texcoord2.x].words[48])) - 0.2)) * 2.5);
        float product15 = factor3 * factor3 * (3.0 - factor3 * 2.0);
        float sum10 = 1.0 - textureAtlasBC1X1;
        float factor4 = saturate(ratio1 * (pow(sum10, value35) - asfloat(words33)));
        float factor5 = saturate(ratio1 * (sum10 - asfloat(words33)));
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
        float sum28 = g_repaintMetallic.w - 0.5;
        float factor7 = saturate(sum28 * 2.0);
        float product24 = -(factor7 * factor7 * (3.0 - factor7 * 2.0)) * product18;
        float factor8 = saturate((product24 + value48) / (product24 + 1.0));
        float factor9 = saturate(value48 * 3.0);
        float sum29 = textureAtlasBC1W * 5.0 + value48;
        float factor10 = saturate(((1.0 - g_repaintMetallic.w) * textureAtlasBC1Y - 0.4) * 10.000001);
        float blended1 = lerp(factor8, value1 != 0u ? factor9 : saturate(sum29), factor10 * factor10
            * (3.0 - factor10 * 2.0));
        float sum30 = blended1 - 0.5;
        value59 = lerp(1.0 - value58, blended1, min(abs(sum30) * 2.0, 1.0));
    }
    else
    {
        float product25 = product18 * -g_repaintMetallic.w;
        float factor11 = saturate((product25 + value48) / (product25 + 1.0));
        float sum31 = factor11 - 0.5;
        value59 = saturate(lerp(asfloat(words23) * (value58 - 0.5) + 0.5, factor11, abs(sum31) * 2.0));
    }
    float value51, dotProduct4, ratio3;
    uint value60, value61, value62;
    if (UseRepaint)
    {
        if (UseDetailMetallic)
        {
            sum13 = lerp(detailTextureSample.w, value48, value50);
            value51 = saturate(lerp(asfloat(words23) * (detailTextureSample.w - 0.5) + 0.5, value48, value50));
        }
        else
        {
            value51 = max(sum13, 0.0);
        }
        float3 product26 = value59 * (abs(sum11) * abs(sum11) < 0.01 ? 1.0 : 0.0);
        bool4 condition8 = product26.xyzy < product26.zzxx;
        bool2 condition9 = condition8.yw && condition8.xz;
        value60 = condition9.x ? g_packedMaterialsCold[input.texcoord2.y].words[4] : condition9.y
            ? g_packedMaterialsCold[input.texcoord2.y].words[8] : g_packedMaterialsCold[input.texcoord2.y].words[12];
        value61 = condition9.x ? g_packedMaterialsCold[input.texcoord2.y].words[5] : condition9.y
            ? g_packedMaterialsCold[input.texcoord2.y].words[9] : g_packedMaterialsCold[input.texcoord2.y].words[13];
        value62 = condition9.x ? g_packedMaterialsCold[input.texcoord2.y].words[6] : condition9.y
            ? g_packedMaterialsCold[input.texcoord2.y].words[10] : g_packedMaterialsCold[input.texcoord2.y].words[14];
        textureAtlasBC1X = asfloat(condition9.x ? g_packedMaterialsCold[input.texcoord2.y].words[20] : condition9.y
            ? g_packedMaterialsCold[input.texcoord2.y].words[21] : g_packedMaterialsCold[input.texcoord2.y].words[22])
            * value59 + (textureAtlasBC1X1 - value59 * 0.509);
        textureAtlasBC1Y1 = asfloat(condition9.x ? g_packedMaterialsCold[input.texcoord2.y].words[16] : condition9.y
            ? g_packedMaterialsCold[input.texcoord2.y].words[17] : g_packedMaterialsCold[input.texcoord2.y].words[18])
            * value59 + (textureAtlasBC1Y2 - value59 * 0.23);
        dotProduct4 = dot(float3(asfloat(value60), asfloat(value61), asfloat(value62)), float3(0.3333, 0.3333, 0.3333));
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
    float3 sum21, sum32;
    if (UseDetailMetallic)
    {
        product28 = product6 * sum7.z * product5.y;
        if (UseOldCamoDetail || !UseRepaint)
        {
            sum2 += product28;
            if (!UseRepaint)
            {
                sum32 = sum2 * 2.0;
            }
        }
    }
    else if (!UseRepaint)
    {
        sum21 = sum2 * 2.0;
        textureAtlasBC1Y1 = textureAtlasBC1Sample.y;
        textureAtlasBC1X = textureAtlasBC1Sample.x;
    }
    float value64;
    if (UseDetailMetallic || UseRepaint)
    {
        value64 = textureAtlasBC1X * 2.0;
    }
    else
    {
        value64 = textureAtlasBC1Sample.x * 2.0;
    }
    if (UseDetailMetallic && (!UseOldCamoDetail || !UseRepaint))
    {
        sum5 = 1.0 - textureAtlasBC1X;
    }
    float value73 = condition2 ? (0.5 < textureAtlasBC1X ? 1.0 - (1.0 - sum16) * sum5 * 2.0 : sum16 * value64)
        : textureAtlasBC1X;
    float blended3, blended2, blended4;
    if (UseRepaint)
    {
        float2 value63;
        if (UseDetailMetallic && UseOldCamoDetail)
        {
            value63 = sum2.xz;
        }
        else
        {
            value63 = sum2.zx;
        }
        float dotProduct5 = dot(sum2, float3(0.3, 0.6, 0.1));
        float sum33 = sum13 * ((dotProduct5 - sum2.y) * 0.6) + sum2.y;
        float2 product29 = sum13 * ((dotProduct5 - value63) * 0.6);
        float2 value65;
        if (UseDetailMetallic && UseOldCamoDetail)
        {
            value65 = product29 + sum2.xz;
        }
        else
        {
            value65 = product29.yx + sum2.xz;
        }
        float sum34 = sum2.x - asfloat(g_packedMaterialsCold[input.texcoord2.y].words[0]) * value51;
        float sum35 = sum2.y - asfloat(g_packedMaterialsCold[input.texcoord2.y].words[1]) * value51;
        float sum36 = sum2.z - asfloat(g_packedMaterialsCold[input.texcoord2.y].words[2]) * value51;
        float2 value66 = condition6 ? value65 : float2(sum34 * ratio3, sum36 * ratio3);
        blended2 = lerp(value66.x, lerp(asfloat(value60), dotProduct4 + (condition6 ? 0.0 : sum34 * 1.8), product19),
            value59);
        blended3 = lerp(condition6 ? sum33 : sum35 * ratio3,
            lerp(asfloat(value61), dotProduct4 + (condition6 ? 0.0 : sum35 * 1.8), product19), value59);
        blended4 = lerp(value66.y, lerp(asfloat(value62), dotProduct4 + (condition6 ? 0.0 : sum36 * 1.8), product19),
            value59);
        if (UseDetailMetallic && !UseOldCamoDetail)
        {
            blended2 += product28;
            blended3 += product28;
            blended4 += product28;
        }
    }
    else
    {
        blended2 = sum2.x;
        blended3 = sum2.y;
        blended4 = sum2.z;
    }
    float value67;
    if (UseRepaint)
    {
        value67 = blended2 * 2.0;
    }
    else if (UseDetailMetallic)
    {
        value67 = sum32.x;
    }
    else
    {
        value67 = sum21.x;
    }
    float value68;
    if (UseRepaint)
    {
        value68 = blended3 * 2.0;
    }
    else if (UseDetailMetallic)
    {
        value68 = sum32.y;
    }
    else
    {
        value68 = sum21.y;
    }
    float value69;
    if (UseRepaint)
    {
        value69 = blended4 * 2.0;
    }
    else if (UseDetailMetallic)
    {
        value69 = sum32.z;
    }
    else
    {
        value69 = sum21.z;
    }
    float value70 = condition2 ? (0.5 < blended4 ? 1.0 - sum17 * (1.0 - blended4) * 2.0 : sum15 * value69) : blended4;
    float value71 = condition2 ? (0.5 < blended3 ? 1.0 - sum17 * (1.0 - blended3) * 2.0 : sum15 * value68) : blended3;
    float value72 = condition2 ? (0.5 < blended2 ? 1.0 - sum17 * (1.0 - blended2) * 2.0 : sum15 * value67) : blended2;
    float ratio4, value77;
    float2 sum45;
    float3 product33, blended7;
    if (EnableDirt)
    {
        float value75;
        if (value1 != 0u)
        {
            float value74 = min(asfloat(words20), 0.3);
            float2 sum37 = float2(0.8, 1.0) - value73;
            float factor13 = saturate(sum37.x * 4.0);
            if (UseDetailMetallic || UseRepaint)
            {
                value75 = -textureAtlasBC1Y1;
            }
            else
            {
                value75 = -textureAtlasBC1Sample.y;
            }
            float factor14 = saturate((value75 + 0.4) * 7.0);
            float factor15 = saturate(1.0 - (value74 * 0.19999999 + 0.8) * (sum24 * 20.0) * value74);
            float sum38 = factor6 - factor15;
            float sum39 = 1.0 - factor15;
            float product30 = saturate(textureAtlasBC1Y1 * 20.0 - 2.0)
                * (factor14 * (factor13 * saturate(sum38 / sum39)));
            float sum40 = 1.0 - textureAtlasBC1Z;
            float sum41 = sum25 * (product30 * sum40 + sum37.y) + 0.1;
            float blended5 = lerp(saturate(blended * sum41 * 10.0), 1.0,
                saturate(1.0 - (input.texcoord4.y - asfloat(words22)) * 5.0));
            ratio4 = sum40 * product30;
            value77 = saturate(value75 * 5.917 + 2.366) * (blended5 * blended5);
        }
        else
        {
            float2 sum42 = float2(0.8, 1.0) - value73;
            float factor16 = saturate(sum42.x * 4.0);
            if (UseDetailMetallic)
            {
                value75 = -textureAtlasBC1Y1;
            }
            float value76 = value75;
            float product31 = (value75 + 0.4) * 7.0;
            float factor17 = saturate(1.0 - lerp(1.0 - input.texcoord4.w, 1.0, asfloat(words20)) * (sum24 * 20.0)
                * asfloat(words20));
            float product32 = saturate(product31) * (factor16 * saturate((factor6 - factor17) / (1.0 - factor17)));
            float factor18 = saturate(textureAtlasBC1Y1 * 20.0 - 2.0);
            float sum43 = 1.0 - saturate((input.texcoord4.w - asfloat(words19)) / min(asfloat(words19), 1.0));
            ratio4 = saturate(product32 * factor18 * (1.0 - textureAtlasBC1Z) - sum43) / max(1.0 - sum43, 0.6);
            float sum44 = sum25 * (sum42.y + ratio4) + 0.1;
            float blended6 = lerp(saturate(blended * sum44 * 10.0), 1.0,
                saturate(1.0 - (input.texcoord4.y - asfloat(words22)) * 5.0));
            value77 = saturate(value76 * 5.917 + 2.366) * (blended6 * blended6);
        }
        blended7 = lerp(float3(value72, value71, value70), g_envDirtColor.xyz, ratio4);
        sum45 = value77 * float2(-0.3, -0.6) + 1.0;
        product33 = blended7 * sum45.x;
        value52 = lerp(value52, normalize(float3(value52.xy + sum26, sqrt(max(sum27, 0.0)) * value52.z)),
            saturate(ratio4));
        value72 = product33.x;
        value71 = product33.y;
        value70 = product33.z;
    }
    float3 value78;
    if (g_useTankEmissive)
    {
        float4 emissiveMapSample = tex2D(g_emissiveMapSampler, input.texcoord0);
        float product34 = emissiveMapSample.w * g_emissionAlbedoCoefficient;
        float3 product35 = emissiveMapSample.xyz * g_emissionCoefficient * emissiveMapSample.w;
        float sum46;
        if (EnableDirt)
        {
            sum46 = 1.0 - ratio4;
            product35 *= sum46;
        }
        else
        {
            value78 = lerp(float3(value72, value71, value70), emissiveMapSample.xyz, product34);
        }
        if (EnableDirt)
        {
            value78 = sum46 * product34 * (emissiveMapSample.xyz - blended7 * sum45.x) + product33;
        }
        product22 += product35;
    }
    else
    {
        value78 = float3(value72, value71, value70);
    }
    float3 product36 = value59 * product22;
    if (EnableDirt)
    {
        value73 = lerp(lerp(value73, 0.114, ratio4), (1.0 - ratio4 * 0.5) * 0.8, value77 * value77);
        textureAtlasBC1Y1 = lerp(lerp(textureAtlasBC1Y1, 0.23137255, ratio4), 0.1689, value77);
    }
    float decalsBuffer2W;
    if (value53 < 65535u && g_decalsBufferEnable)
    {
        int2 value79 = int2(input.sv_position0.xy);
        if (g_decalsBufferDepth.Load(int3(value79, 0)).x >= input.sv_position0.z
            && value53 == g_decalsBuffer3.Load(int3(value79, 0)).x)
        {
            float4 decalsBuffer0Sample = g_decalsBuffer0.Load(int3(value79, 0));
            float4 decalsBuffer1Sample = g_decalsBuffer1.Load(int3(value79, 0));
            float4 decalsBuffer2Sample = g_decalsBuffer2.Load(int3(value79, 0));
            float sum47 = 1.0 - decalsBuffer2Sample.w;
            float3 sum48 = decalsBuffer1Sample.xyz * 2.0 - 1.0;
            value52 = normalize(float3(lerp(value52.x, dot(direction, sum48), decalsBuffer1Sample.w),
                lerp(value52.y, dot(sum14.yzx, sum48), decalsBuffer1Sample.w),
                lerp(value52.z, dot(input.normal0, sum48), decalsBuffer1Sample.w)));
            decalsBuffer2W = decalsBuffer2Sample.w;
            value73 = value73 * sum47 + decalsBuffer0Sample.y;
            textureAtlasBC1Y1 = textureAtlasBC1Y1 * sum47 + decalsBuffer0Sample.x;
            value78 = value78 * sum47 + decalsBuffer2Sample.xyz;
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
    output.sv_target0 = float4(textureAtlasBC1Y1, value73, 0.0, ((words >> 2u & 1u) != 0u ? value46.y : value46.x)
        * 0.003921569);
    output.sv_target1 = float4(normalize(value52.z * (value57 * input.normal0)
        + (value52.x * direction + sum14.yzx * value52.y)) * 0.5 + 0.5, 1.0 - textureAtlasBC1Y);
    output.sv_target2 = float4(value78, 0.0);
    if (EnableDirt)
    {
        bool3 condition10 = 0.0001 < product36;
        product36 = sum45.y * lerp(product36, g_envDirtColor.xyz
            * (condition10.z && condition10.y && condition10.x ? 1.0 : 0.0), ratio4);
    }
    output.sv_target4 = float4(min(saturate(1.0 - decalsBuffer2W) * product36, 5.0) * 0.2, 0.0);
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    v0.x = asfloat(input.sv_vertexid0);
    v1.x = asfloat(input.sv_instanceid0);

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
    uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u]))));
    uint4 fxo_expr_0 = (fxo_tmp_ssa_s3.xxxx + asuint(v0.xxxx));
    uint4 fxo_expr_1 = (fxo_tmp_ssa_s3.xxxx + asuint(v0.xxxx));
    uint4 fxo_ssa_104_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
    uint4 fxo_ssa_115_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z)).x)).xxxx));
    uint4 fxo_ssa_124_0 = (uint4(fxo_ssa_115_0.z, fxo_ssa_115_0.z, fxo_ssa_115_0.z, fxo_ssa_115_0.z) >> (uint4(fxo_ssa_104_0.x, fxo_ssa_104_0.x, fxo_ssa_104_0.x, fxo_ssa_104_0.x) & 31u));
    uint fxo_expr_2 = fxo_ssa_124_0.x;
    uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
    uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
    uint4 fxo_ssa_147_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
    uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
    int4 fxo_expr_6 = (fxo_expr_5 * (24u).xxxx);
    uint fxo_tmp_expr_s14 = fxo_tmp_ssa_s2.y;
    uint4 fxo_tmp_expr_s15 = uint4(fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14);
    int4 fxo_expr_9 = (fxo_expr_6 + fxo_tmp_expr_s15);
    o2.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x)).x)).xyxx).xy;
    uint4 fxo_tmp_ssa_s17 = asuint(((1.0f).xxxx));
    uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
    uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
    r0.xyz = fxo_tmp_ssa_s18.xyz;
    r1.xyzw = fxo_tmp_ssa_s3.xyzw;
    r2.xyz = fxo_ssa_147_0.xyz;
    r2.w = fxo_tmp_ssa_s17.w;
    r3.x = fxo_tmp_ssa_s18.z;
    r3.y = fxo_tmp_ssa_s19.x;
    r3.z = fxo_tmp_ssa_s20.y;
    r4.xyz = fxo_tmp_ssa_s19.xyz;
    r5.xyz = fxo_tmp_ssa_s20.xyz;
    r6.xyz = fxo_tmp_ssa_s21.xyz;
    o1.xy = (asfloat(r1.zwzz)).xy;
    r3.w = r6.yyyy.w;
    precise float4 fxo_tmp_expr_s22 = dot(asfloat(r2).xyzw, asfloat(r3).xyzw).xxxx;
    precise float4 fxo_tmp_precise_s23 = (asfloat(uint4(asuint(fxo_tmp_expr_s22).x, asuint(fxo_tmp_expr_s22).x, asuint(fxo_tmp_expr_s22).x, asuint(fxo_tmp_expr_s22).x)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
    r1.xyzw = asuint(fxo_tmp_precise_s23).xyzw;
    r4.x = r0.yyyy.x;
    r0.y = r4.zzzz.y;
    r4.z = r5.xxxx.z;
    r0.z = r5.zzzz.z;
    r4.w = r6.xxxx.w;
    r0.w = r6.zzzz.w;
    precise float4 fxo_tmp_expr_s24 = dot(asfloat(r2).xyzw, asfloat(r4).xyzw).xxxx;
    precise float4 fxo_tmp_precise_s25 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), asfloat(r1));
    precise float4 fxo_tmp_expr_s26 = dot(asfloat(r2).xyzw, asfloat(r0).xyzw).xxxx;
    precise float4 fxo_tmp_precise_s27 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s26).x, asuint(fxo_tmp_expr_s26).x, asuint(fxo_tmp_expr_s26).x, asuint(fxo_tmp_expr_s26).x)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_tmp_precise_s25);
    precise float4 fxo_tmp_precise_s28 = (fxo_tmp_precise_s27 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
    o0.xyzw = (fxo_tmp_precise_s28).xyzw;
    r0.xyzw = asuint(fxo_tmp_precise_s27).xyzw;
    r1.xyzw = asuint(fxo_tmp_precise_s25).xyzw;
    output.sv_position0 = o0.xyzw;
    output.texcoord1 = asuint(o1.xy);
    output.texcoord0 = o2.xy;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    if (g_packedMaterialsHot[input.texcoord1.y].words[9] != 0u)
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
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    if (ShadowAlgo == 0) {
    }
    else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
    }
    else {
        uint4 r6 = 0u;

        v0.x = asfloat(input.sv_vertexid0);
        v1.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u]))));
        uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
        uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
        uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
        uint4 fxo_ssa_110_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_121_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x)).x)).xxxx));
        uint4 fxo_ssa_130_0 = (uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x) >> (uint4(fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x) & 31u));
        uint fxo_expr_6 = fxo_ssa_130_0.x;
        uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
        uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
        uint4 fxo_ssa_153_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
        uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
        int4 fxo_expr_10 = (fxo_expr_9 * (24u).xxxx);
        uint fxo_tmp_expr_s16 = fxo_tmp_ssa_s2.y;
        uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16);
        int4 fxo_expr_13 = (fxo_expr_10 + fxo_tmp_expr_s17);
        o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        r0.xyz = fxo_tmp_ssa_s23.xyz;
        r0.w = fxo_tmp_ssa_s3.w;
        r1.xyz = fxo_ssa_153_0.xyz;
        r1.w = fxo_tmp_ssa_s19.w;
        r2.xyz = fxo_tmp_ssa_s20.xyz;
        r3.x = fxo_tmp_ssa_s20.z;
        r3.y = fxo_tmp_ssa_s21.x;
        r3.z = fxo_tmp_ssa_s22.y;
        r4.xyz = fxo_tmp_ssa_s21.xyz;
        r5.xyz = fxo_tmp_ssa_s22.xyz;
        o3.x = (asfloat(r0.wwww)).x;
        r3.w = r0.yyyy.w;
        precise float4 fxo_expr_14 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
        precise float4 fxo_precise_259 = (asfloat(uint4(asuint(fxo_expr_14).y, asuint(fxo_expr_14).y, asuint(fxo_expr_14).y, asuint(fxo_expr_14).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        precise float4 fxo_expr_15 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
        precise float4 fxo_precise_267 = (asfloat(uint4(asuint(fxo_expr_15).y, asuint(fxo_expr_15).y, asuint(fxo_expr_15).y, asuint(fxo_expr_15).y)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
        uint4 fxo_ssa_267_0 = asuint((fxo_precise_267));
        uint4 fxo_tmp_ssa_s26 = asuint(dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx);
        r0.y = fxo_tmp_ssa_s26.y;
        r3.xyzw = asuint(fxo_precise_259).xyzw;
        r6.xyz = asuint(fxo_ssa_267_0).xyz;
        r4.x = r2.yyyy.x;
        r2.y = r4.zzzz.y;
        r4.z = r5.xxxx.z;
        r2.z = r5.zzzz.z;
        r4.w = r0.xxxx.w;
        r2.w = r0.zzzz.w;
        precise float4 fxo_expr_16 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
        precise float4 fxo_precise_319 = mad(asfloat(uint4(asuint(fxo_expr_16).y, asuint(fxo_expr_16).y, asuint(fxo_expr_16).y, asuint(fxo_expr_16).y)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r3));
        precise float4 fxo_expr_17 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
        precise float4 fxo_precise_329 = mad(asfloat(uint4(asuint(fxo_expr_17).y, asuint(fxo_expr_17).y, asuint(fxo_expr_17).y, asuint(fxo_expr_17).y)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xxyz, asfloat(r6.xxyz));
        uint4 fxo_ssa_329_0 = asuint((fxo_precise_329));
        precise float4 fxo_expr_18 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
        precise float4 fxo_precise_339 = mad(asfloat(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xxyz, asfloat(uint4(asuint(fxo_ssa_329_0).y, asuint(fxo_ssa_329_0).y, asuint(fxo_ssa_329_0).z, asuint(fxo_ssa_329_0).w)));
        uint4 fxo_ssa_339_0 = asuint((fxo_precise_339));
        precise float4 fxo_expr_19 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
        precise float4 fxo_precise_349 = mad(asfloat(uint4(asuint(fxo_expr_19).x, asuint(fxo_expr_19).x, asuint(fxo_expr_19).x, asuint(fxo_expr_19).x)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_precise_319);
        precise float4 fxo_precise_359 = (fxo_precise_349 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        precise float4 fxo_precise_367 = (asfloat(uint4(asuint(fxo_ssa_339_0).y, asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).w, asuint(fxo_ssa_339_0).y)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
        o2.xyz = (fxo_precise_367).xyz;
        uint4 fxo_tmp_ssa_s42 = asuint(dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx);
        r0.x = fxo_tmp_ssa_s42.x;
        r0.yzw = asuint(fxo_ssa_339_0).yzw;
        r1.xyzw = asuint(fxo_precise_359).xyzw;
    }
    if (ShadowAlgo == 0) {

        v0.x = asfloat(input.sv_vertexid0);
        v1.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u]))));
        uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
        uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
        uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
        uint4 fxo_ssa_110_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_121_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x)).x)).xxxx));
        uint4 fxo_ssa_130_0 = (uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x) >> (uint4(fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x) & 31u));
        uint fxo_expr_6 = fxo_ssa_130_0.x;
        uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
        uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
        uint4 fxo_ssa_153_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
        uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
        int4 fxo_expr_10 = (fxo_expr_9 * (24u).xxxx);
        uint fxo_tmp_expr_s16 = fxo_tmp_ssa_s2.y;
        uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16);
        int4 fxo_expr_13 = (fxo_expr_10 + fxo_tmp_expr_s17);
        o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        r0.xyz = fxo_tmp_ssa_s23.xyz;
        r0.w = fxo_tmp_ssa_s3.w;
        r1.xyz = fxo_ssa_153_0.xyz;
        r1.w = fxo_tmp_ssa_s19.w;
        r2.xyz = fxo_tmp_ssa_s20.xyz;
        r3.x = fxo_tmp_ssa_s20.z;
        r3.y = fxo_tmp_ssa_s21.x;
        r3.z = fxo_tmp_ssa_s22.y;
        r4.xyz = fxo_tmp_ssa_s21.xyz;
        r5.xyz = fxo_tmp_ssa_s22.xyz;
        o3.x = (asfloat(r0.wwww)).x;
        r3.w = r0.yyyy.w;
        precise float4 fxo_tmp_expr_s24 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s25 = (asfloat(uint4(asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        uint4 fxo_tmp_ssa_s26 = asuint(dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx);
        r0.y = fxo_tmp_ssa_s26.y;
        r3.xyzw = asuint(fxo_tmp_precise_s25).xyzw;
        r4.x = r2.yyyy.x;
        r2.y = r4.zzzz.y;
        r4.z = r5.xxxx.z;
        r2.z = r5.zzzz.z;
        r4.w = r0.xxxx.w;
        r2.w = r0.zzzz.w;
        precise float4 fxo_tmp_expr_s27 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s28 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r3));
        precise float4 fxo_tmp_expr_s29 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s28);
        precise float4 fxo_tmp_precise_s31 = (fxo_tmp_precise_s30 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        precise float4 fxo_tmp_precise_s32 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
        uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
        precise float4 fxo_tmp_precise_s34 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x)), fxo_tmp_precise_s31.wwww, fxo_tmp_precise_s31.zzzz);
        o0.z = (fxo_tmp_precise_s34).z;
        r0.xyzw = asuint(fxo_tmp_precise_s31).xyzw;
        r1.x = asuint(fxo_tmp_ssa_s33).x;
        r1.yzw = asuint(fxo_tmp_precise_s28).yzw;
        o0.xyw = (asfloat(r0.xyxw)).xyw;
        o2.w = (asfloat(r0.zzzz)).w;
        o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    }
    else if (ShadowAlgo == 1 || ShadowAlgo == 2) {

        v0.x = asfloat(input.sv_vertexid0);
        v1.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u]))));
        uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
        uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
        uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
        uint4 fxo_ssa_110_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_121_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x)).x)).xxxx));
        uint4 fxo_ssa_130_0 = (uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x) >> (uint4(fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x) & 31u));
        uint fxo_expr_6 = fxo_ssa_130_0.x;
        uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
        uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
        uint4 fxo_ssa_153_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
        uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
        int4 fxo_expr_10 = (fxo_expr_9 * (24u).xxxx);
        uint fxo_tmp_expr_s16 = fxo_tmp_ssa_s2.y;
        uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16);
        int4 fxo_expr_13 = (fxo_expr_10 + fxo_tmp_expr_s17);
        o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s22 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        r0.xyz = fxo_tmp_ssa_s23.xyz;
        r0.w = fxo_tmp_ssa_s3.w;
        r1.xyz = fxo_ssa_153_0.xyz;
        r1.w = fxo_tmp_ssa_s19.w;
        r2.xyz = fxo_tmp_ssa_s20.xyz;
        r3.x = fxo_tmp_ssa_s20.z;
        r3.y = fxo_tmp_ssa_s21.x;
        r3.z = fxo_tmp_ssa_s22.y;
        r4.xyz = fxo_tmp_ssa_s21.xyz;
        r5.xyz = fxo_tmp_ssa_s22.xyz;
        o3.x = (asfloat(r0.wwww)).x;
        r3.w = r0.yyyy.w;
        precise float4 fxo_tmp_expr_s24 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s25 = (asfloat(uint4(asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        uint4 fxo_tmp_ssa_s26 = asuint(dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx);
        r0.y = fxo_tmp_ssa_s26.y;
        r3.xyzw = asuint(fxo_tmp_precise_s25).xyzw;
        r4.x = r2.yyyy.x;
        r2.y = r4.zzzz.y;
        r4.z = r5.xxxx.z;
        r2.z = r5.zzzz.z;
        r4.w = r0.xxxx.w;
        r2.w = r0.zzzz.w;
        precise float4 fxo_tmp_expr_s27 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s28 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r3));
        precise float4 fxo_tmp_expr_s29 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s28);
        precise float4 fxo_tmp_precise_s31 = (fxo_tmp_precise_s30 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        r0.xyzw = asuint(fxo_tmp_precise_s31).xyzw;
        r1.xyzw = asuint(fxo_tmp_precise_s28).xyzw;
        o0.xyzw = (asfloat(r0)).xyzw;
        o2.w = (asfloat(r0.zzzz)).w;
        o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
    }
    else {
        o0.xyzw = (asfloat(r1)).xyzw;
        o2.w = (asfloat(r1.zzzz)).w;
    }
    o3.y = ((0.0f).xxxx).y;
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyzw;
    output.texcoord2 = asuint(o3.x);
    output.texcoord3 = asuint(o3.y);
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

