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
shared selection bool g_gpuDecalsEnable : GpuDecalsEnable = false : [true, false];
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
selection bool g_useOverheatMechanic < bool exposed = true; string name = "Use overheat Mechanic"; string groupName = "Overheating Mechanic"; > = false : [true, false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];
selection bool g_usePreciseEdge < bool exposed = true; string name = "Use Precise Edge"; string desc = "Use alpha test and double side for edge detect"; string groupName = "Edge Detect"; > = true : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];
selection bool g_isChassis < bool exposed = true; string name = "Is Chassis"; string groupName = "Dirt Settings"; > = false : [false, true];

struct GpuDecalsAtlasParams
{
    float4 albedoTC;
    float4 normalTC;
    float4 glossMetallicTC;
    float4 emissiveTC;
    float4 temperatureTC;
};

struct GpuDecalsGeneralParams
{
    uint mask;
    uint sortOrder;
    float cutoff;
    uint tintColor;
    float lifetime;
};

struct GpuDecalsParallaxParams
{
    float amplitude;
    float offset;
};

struct GpuDecalsEmissionParams
{
    float power;
    float attenuationFactor;
    uint gradientIdx;
};

struct GpuDecalsAnimationParams
{
    uint2 grid;
    float duration;
    uint count;
};

struct GpuDecalsTransformParams
{
    float4 position;
    float4 rotation;
    float4 scale;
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
StructuredBuffer<GpuDecalsAtlasParams> g_gpuDecalsAtlasBuffer < bool exposedRuntime = true; >;
StructuredBuffer<GpuDecalsGeneralParams> g_gpuDecalsGeneralBuffer < bool exposedRuntime = true; >;
StructuredBuffer<GpuDecalsParallaxParams> g_gpuDecalsParallaxBuffer < bool exposedRuntime = true; >;
StructuredBuffer<GpuDecalsEmissionParams> g_gpuDecalsEmissionBuffer < bool exposedRuntime = true; >;
StructuredBuffer<GpuDecalsAnimationParams> g_gpuDecalsAnimationBuffer < bool exposedRuntime = true; >;
StructuredBuffer<GpuDecalsTransformParams> g_gpuDecalsTransformBuffer < bool exposedRuntime = true; >;
StructuredBuffer g_gpuReceiversTransformBuffer < bool exposedRuntime = true; >;
StructuredBuffer<uint> g_gpuDecalsClusters < bool exposedRuntime = true; >;
StructuredBuffer<uint> g_gpuDecalsClustersCounters < bool exposedRuntime = true; >;
Texture2D g_heatMap < bool exposed = true; string name = "Part Overheat Map"; string desc = "Per part heat map that shows which areas can get heated, along with how much heating affects it"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HM"; string fileFilter = "*_HM.png;*_HM.tga;*_HM.dds;"; >;
Texture2D g_heatColorGradient < bool exposed = true; string name = "Heat Color Gradient"; string desc = "Color gradient used for coloring parts to represent overheating"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HCG"; string fileFilter = "*_HCG.png;*_HCG.tga;*_HCG.dds;"; >;
Texture2D g_emissiveMap < bool exposed = true; string name = "Emissive map"; string groupName = "Emissive"; >;
Texture2D metallicDetailMap < bool exposed = true; string name = "Metallic Detail Map"; string desc = "The detail map for metallic"; string groupName = "Detail Settings"; >;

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
SamplerState SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
SamplerState SS_PROJECTION_DECALS_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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

sampler g_gpuDecalsAlbedoAtlasSampler = sampler_state
{
    Texture = g_gpuDecalsAlbedoAtlas;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 16;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_heatColorGradientSampler = sampler_state
{
    Texture = g_heatColorGradient;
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

sampler metallicDetailMapSampler = sampler_state
{
    Texture = metallicDetailMap;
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

sampler normalMapSampler = sampler_state
{
    Texture = normalMap;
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
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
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
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool EnableDirt)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum1 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float4 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    uint2 value = input.tangent0 >> uint2(8u, 16u) & 255u;
    uint2 value1 = input.binormal0 >> uint2(8u, 16u) & 255u;
    float3 value2;

    if (g_writeGBufferVelocityBranch)
    {
        value2 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value2 = 0.0;
    }

    bool3 condition = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float value5, value3, value6, value4;

    if (condition.x)
    {
        float3 product = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float2 product1 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float product2 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float sum2 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product1.y;
        float sum3 = sum2 * 2.0;
        float2 product3 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum4 = product3.yyx + product;
        float sum5 = 1.0 - (product.y + product.x) * 2.0;
        float product4 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum6 = product4 + product2;
        float sum7 = sum6 * 2.0;
        float sum8 = sum4.z * 2.0;
        float sum9 = product3.x - product.z;
        float sum10 = sum9 * 2.0;
        float2 sum11 = 1.0 - sum4.xy * 2.0;
        float sum12 = product4 - product2;
        float sum13 = sum12 * 2.0;
        float sum14 = product1.y + product1.x;
        float sum15 = sum14 * 2.0;
        float2 ratio = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float ratio1 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;
        float dotProduct = dot(-normalize(float3(sum7, sum11.x, sum10)), normalize(float3(sum, sum1)));

        value5 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio1 * sum7, sum11.x * ratio1, ratio1 * sum10,
            dot(float2(-dot(float3(sum7, sum11.x, sum10), g_projectionDecal1PosDoubleSided.xyz), 1.0),
            float2(ratio1, 0.5))));
        value3 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio.x * sum11.y, ratio.x * sum13, ratio.x * sum15,
            -dot(float3(sum11.y, sum13, sum15), g_projectionDecal1PosDoubleSided.xyz) * ratio.x)) * 0.5 + 0.5;
        value6 = (0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct) : dotProduct) >= 1.0
            - g_projectionDecal1ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value4 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(ratio.y * -sum3, ratio.y * -sum8, ratio.y * -sum5,
            -dot(float3(-sum3, -sum8, -sum5), g_projectionDecal1PosDoubleSided.xyz) * ratio.y)) * 0.5;
    }
    else
    {
        value5 = 0.0;
        value3 = 0.0;
        value6 = 0.0;
        value4 = 0.0;
    }

    float value9, value7, value10, value8;

    if (condition.y)
    {
        float3 product5 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
        float2 product6 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
        float product7 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
        float sum16 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product6.y;
        float sum17 = sum16 * 2.0;
        float2 product8 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
        float3 sum18 = product8.yyx + product5;
        float sum19 = 1.0 - (product5.y + product5.x) * 2.0;
        float product9 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
        float sum20 = product9 + product7;
        float sum21 = sum20 * 2.0;
        float sum22 = sum18.z * 2.0;
        float sum23 = product8.x - product5.z;
        float sum24 = sum23 * 2.0;
        float2 sum25 = 1.0 - sum18.xy * 2.0;
        float sum26 = product9 - product7;
        float sum27 = sum26 * 2.0;
        float sum28 = product6.y + product6.x;
        float sum29 = sum28 * 2.0;
        float2 ratio2 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
        float ratio3 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;
        float dotProduct1 = dot(-normalize(float3(sum21, sum25.x, sum24)), normalize(float3(sum, sum1)));

        value9 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio3 * sum21, ratio3 * sum25.x, ratio3 * sum24,
            dot(float2(-dot(float3(sum21, sum25.x, sum24), g_projectionDecal2PosDoubleSided.xyz), 1.0),
            float2(ratio3, 0.5))));
        value7 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio2.x * sum25.y, ratio2.x * sum27, ratio2.x * sum29,
            -dot(float3(sum25.y, sum27, sum29), g_projectionDecal2PosDoubleSided.xyz) * ratio2.x)) * 0.5 + 0.5;
        value10 = (0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct1) : dotProduct1) >= 1.0
            - g_projectionDecal2ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value8 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(ratio2.y * -sum17, ratio2.y * -sum22, ratio2.y * -sum19,
            -dot(float3(-sum17, -sum22, -sum19), g_projectionDecal2PosDoubleSided.xyz) * ratio2.y)) * 0.5;
    }
    else
    {
        value9 = 0.0;
        value7 = 0.0;
        value10 = 0.0;
        value8 = 0.0;
    }

    float value13, value11, value14, value12;

    if (condition.z)
    {
        float3 product10 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
        float2 product11 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
        float product12 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
        float sum30 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z - product11.y;
        float sum31 = sum30 * 2.0;
        float2 product13 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
        float3 sum32 = product13.yyx + product10;
        float sum33 = 1.0 - (product10.y + product10.x) * 2.0;
        float product14 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
        float sum34 = product14 + product12;
        float sum35 = sum34 * 2.0;
        float sum36 = sum32.z * 2.0;
        float sum37 = product13.x - product10.z;
        float sum38 = sum37 * 2.0;
        float2 sum39 = 1.0 - sum32.xy * 2.0;
        float sum40 = product14 - product12;
        float sum41 = sum40 * 2.0;
        float sum42 = product11.y + product11.x;
        float sum43 = sum42 * 2.0;
        float2 ratio4 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
        float ratio5 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
        float dotProduct2 = dot(-normalize(float3(sum35, sum39.x, sum38)), normalize(float3(sum, sum1)));

        value13 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio5 * sum35, sum39.x * ratio5, ratio5 * sum38,
            dot(float2(-dot(float3(sum35, sum39.x, sum38), g_projectionDecal3PosDoubleSided.xyz), 1.0),
            float2(ratio5, 0.5))));
        value11 = dot(float4(input.position0.xyz, 1.0),
            float4(sum39.y * ratio4.x, sum41 * ratio4.x, sum43 * ratio4.x,
            -dot(float3(sum39.y, sum41, sum43), g_projectionDecal3PosDoubleSided.xyz) * ratio4.x)) * 0.5 + 0.5;
        value14 = (0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct2) : dotProduct2) >= 1.0
            - g_projectionDecal3ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value12 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum31 * ratio4.y, -sum36 * ratio4.y, -sum33 * ratio4.y,
            -dot(float3(-sum31, -sum36, -sum33), g_projectionDecal3PosDoubleSided.xyz) * ratio4.y)) * 0.5;
    }
    else
    {
        value13 = 0.0;
        value11 = 0.0;
        value14 = 0.0;
        value12 = 0.0;
    }

    output.sv_position0 = transformed1;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum, sum1), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, float2(value)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, float2(value1)
        * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord4.xyz = transformed;

    if (!EnableDirt)
    {
        output.texcoord4.w = transformed1.w;
    }
    else
    {
        output.texcoord4.w = saturate((input.position0.y + g_tankSize.z - g_tankSize.x)
            / (g_tankSize.y - g_tankSize.x));
    }

    output.texcoord5 = value2;
    output.texcoord6 = float4(value3, value4, value5, value6);
    output.texcoord7 = float4(value7, value8, value9, value10);
    output.texcoord10 = float4(value11, value12, value13, value14);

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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input10 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool EnableDirt, uniform bool GpuDecalsEnable, uniform bool IsChassis, uniform bool UseDetailMetallic,
    uniform bool UseGMCamoTexture, uniform bool UseOldCamoDetail, uniform bool UseOverheatMechanic,
    uniform bool UseRepaint)
{
    PS_OUTPUT output;
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float3 sum5 = g_cameraPos.xyz - input.texcoord4.xyz;
    float product5 = length(sum5) * g_cameraPos.w;
    bool condition = g_useDetail && g_maxDetailDistance >= product5;
    uint value7 = uint(min((normalMapSample.z + 0.0625) * 8.0, 7.0));
    float2 product6 = (g_defaultDetail ? g_detailUVTiling.xy : g_tilingRatio) * input.texcoord0;
    uint2 value8 = 65535u & g_detailParams[0].xy;
    uint2 value9 = g_detailParams[0].xy >> uint2(25u, 16u);
    float value10 = f16tof32(value8.y);
    uint value11 = g_defaultDetail ? 0u : value7;
    uint value12 = value11 << 1u;
    uint value13 = (value11 << 1) | 1u;
    bool condition1 = uint(int(value12) % 4) < 1u;
    uint2 detailParams = g_detailParams[int(value12) / 4].xz;
    uint value14 = (!condition1 ? detailParams.y : 0u) | (condition1 ? detailParams.x : 0u);
    uint2 value15 = g_detailParams[int(value13) / 4].yw & uint2(fxo_table1_0[int(value13) % 4]);
    uint value16 = value15.y | value15.x;
    float value17 = f16tof32(value16 & 65535u);
    uint value18 = g_defaultDetail ? 0u : value14 >> 25u;
    float value19 = sin(value17);
    float value20 = cos(value17);
    float2 product7 = product6 * (float(value14 & 65535u) * 0.0009765774);
    float4 defaultMicroDetailAtlasSample = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value20, -value19), product7), dot(float2(value19, value20), product7), float(int(value18))));
    float value21 = sin(value10);
    float value22 = cos(value10);
    float2 product8 = float(value8.x) * 0.0009765774 * product6;
    float4 defaultMicroDetailAtlasSample1 = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value22, -value21), product8), dot(float2(value21, value22), product8),
        float(int(value9.x))));
    float value33 = g_useDetail ? 5.0 : 1.5;
    float value35 = min(metallicGlossMapSample.z, 0.9999);
    float product11 = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;
    float product12 = product11 * product11;
    bool condition2 = g_gpuDecalsBlockIndex < 65535u;
    float4 camoEmissionMapSample = camoEmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord0);
    float3 product15 = camoEmissionMapSample.xyz * camoEmissionParams.x * camoEmissionMapSample.w;
    float value42 = input10 ? 1.0 : -1.0;
    float2 value43 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);

    output.sv_target0.zw = float2(0.0, (applyOverlay ? value43.y : value43.x) * 0.003921569);
    output.sv_target2.w = 0.0;
    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord5.xy / input.texcoord5.z : 0.0, 0.0, 0.0);

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (g_enableVisTunnel && g_visTunnelObjectsParams.enabled != 0)
    {
        float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float value1 = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio);
        float value2 = min(pow(tex2D(g_visTunnelObjectsSampler, float2(value1 * ratio.x + 0.5, ratio.y + 0.5)).w,
            g_visTunnelObjectsParams.screenSpaceFactor), 1.0);
        float value3 = max(g_visTunnelObjectsParams.minimumFade, 0.1);
        float value4;

        if (!EnableDirt && (GpuDecalsEnable || UseDetailMetallic || UseRepaint) || IsChassis)
        {
            value4 = max(value2, value3);
        }
        else
        {
            value4 = max(value3, value2);
        }

        float product = g_time.z * g_TAAParams2.y;
        uint value5 = uint(product) & 3u;
        float2 tableValue = fxo_table1_1[value5];
        float dotProduct = dot(tableValue, input.sv_position0.xy);
        float product1 = dot(float2(fxo_table1_2[value5], tableValue.x), input.sv_position0.xy) * 0.5698403;

        if (max(factor, value4) - frac(product * 0.41421357 + (dotProduct * 0.7548777 + product1)) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    float value6, sum3;
    float2 product2;
    float3 product3, sum4;
    float4 metallicDetailMapSample;

    if (EnableDirt || UseDetailMetallic)
    {
        product2 = input.texcoord0 * g_detailUVTiling.xy;

        if (UseDetailMetallic)
        {
            metallicDetailMapSample = tex2D(metallicDetailMapSampler, product2);
            product3 = g_metallicDetailInfluence * g_metallicDetailParams.xyy * float3(5.0, 0.35, 0.11);
            sum4 = metallicDetailMapSample.xyz + float3(0.5, -0.5, -0.5);

            if (UseOldCamoDetail || !UseRepaint)
            {
                value6 = sqrt(saturate(metallicGlossMapSample.y - 0.22));
                sum3 = g_metallicDetailParams.z - metallicGlossMapSample.y;
            }
        }
    }

    float product4, metallicGlossMapX, sum2, metallicGlossMapY;

    if (UseDetailMetallic && UseOldCamoDetail || !UseRepaint)
    {
        sum2 = (UseDetailMetallic ? 0.8 : 1.0) - metallicGlossMapSample.x;

        if (UseDetailMetallic)
        {
            float2 factor1 = saturate(sum2 * float2(5.0, 3.0));

            metallicGlossMapY = saturate(lerp(metallicGlossMapSample.y, metallicGlossMapSample.y * sum4.x, value6
                * factor1.x * saturate(sum3 * 5.0) * product3.x));
            product4 = saturate(1.0 - (metallicGlossMapY - g_metallicDetailParams.w) * 10.0) * factor1.y;
            metallicGlossMapX = product4 * sum4.y * product3.y + metallicGlossMapSample.x;
        }
    }

    float metallicDetailMapW;

    if (UseDetailMetallic)
    {
        metallicDetailMapW = metallicDetailMapSample.w;
    }
    else
    {
        metallicDetailMapW = 0.5;
    }

    float metallicGlossMapY1;

    if (UseDetailMetallic && UseOldCamoDetail)
    {
        metallicGlossMapY1 = metallicGlossMapY;
    }
    else
    {
        metallicGlossMapY1 = metallicGlossMapSample.y;
    }

    float metallicGlossMapX1;

    if (UseDetailMetallic && UseOldCamoDetail)
    {
        metallicGlossMapX1 = metallicGlossMapX;
    }
    else
    {
        metallicGlossMapX1 = metallicGlossMapSample.x;
    }

    float value29, value30, dotProduct2, value23, value31, dotProduct3, value32;

    if (condition)
    {
        float value24, value26, value25, value27;
        float3 defaultMicroDetailAtlasYzw;

        if ((value7 | (g_defaultDetail ? 1u : 0u)) != 0u && value18 != 127u)
        {
            defaultMicroDetailAtlasYzw = defaultMicroDetailAtlasSample.yzw;
            value24 = value19;
            value26 = f16tof32(value16 >> 16u);
            value23 = defaultMicroDetailAtlasSample.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample.z
                : defaultMicroDetailAtlasSample.x;
            value25 = value20;
            value27 = float(value14 >> 16u & 255u) * 0.003921569;
        }
        else
        {
            value19 = 0.0;
            defaultMicroDetailAtlasYzw = 0.5;
            value24 = 0.0;
            value26 = 1.0;
            value20 = 1.0;
            value23 = 0.5;
            value25 = 1.0;
            value27 = 0.0;
        }

        float value28 = metallicGlossMapX1 >= 0.78 ? 0.0 : 1.0;

        if ((value14 >> 24u & 1u) != 0u)
        {
            float factor2 = saturate((metallicGlossMapX1 - (g_dirtLevel - 0.1)) * 5.0);
            float sum6 = 1.0 - min(factor2 * factor2 * (3.0 - factor2 * 2.0), 1.0);

            value20 = lerp(value25, value22, sum6);
            defaultMicroDetailAtlasYzw = lerp(defaultMicroDetailAtlasYzw, defaultMicroDetailAtlasSample1.yzw, sum6);
            value26 = lerp(value26, f16tof32(value9.y), sum6);
            value23 = lerp(value23, defaultMicroDetailAtlasSample1.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample1.z
                : defaultMicroDetailAtlasSample1.x, sum6);
            value27 = lerp(value27, float(g_detailParams[0].x >> 16u & 255u) * 0.003921569, sum6);
            value19 = lerp(value24, value21, sum6);
        }

        float ratio1 = 1.0 / (g_glossMax - g_glossMin);
        float2 sum7 = defaultMicroDetailAtlasYzw.xz * 2.0 - 1.0;

        dotProduct2 = dot(float2(value20, -value19), sum7.yx);
        dotProduct3 = dot(float2(value19, value20), sum7.yx);

        float factor3 = saturate((1.0 - metallicGlossMapY1 - (saturate(1.0 - g_detailMetallicCutoff) - 0.2)) * 2.5);
        float product9 = factor3 * factor3 * (3.0 - factor3 * 2.0);
        float sum8 = 1.0 - metallicGlossMapX1;
        float factor4 = saturate(ratio1 * (sum8 - g_glossMin));
        float factor5 = saturate(ratio1 * (pow(sum8, value26) - g_glossMin));

        value29 = value27 * (value28 * (product9 * (factor4 * factor4 * (3.0 - factor4 * 2.0))));
        value30 = sqrt(1.0 - min(dot(float2(dotProduct2, dotProduct3), float2(dotProduct2, dotProduct3)), 1.0));
        value31 = value28 * (product9 * (factor5 * factor5 * (3.0 - factor5 * 2.0)));
        value32 = saturate((defaultMicroDetailAtlasYzw.y - 0.5) * 1.5 + 0.5);
    }
    else
    {
        value29 = 0.0;
        value30 = 0.0;
        dotProduct2 = 0.0;
        value23 = 0.0;
        value31 = 0.0;
        dotProduct3 = 0.0;
        value32 = 0.0;
    }

    float value34 = g_useDetail ? value32 : metallicDetailMapW;
    float product10 = value33 * value34;
    float value36;

    if (UseDetailMetallic)
    {
        value36 = saturate(product10);
    }
    else
    {
        value36 = min(product10, 1.0);
    }

    float sum12 = value31 * (value23 - 0.5) + 0.5;
    float sum13 = value31 * (value32 - 0.5) + 0.5;
    float sum14 = 1.0 - sum12;
    float sum15 = dotProduct2 * value + sum * dotProduct3;
    float sum16 = sum1 * dotProduct2 + value * dotProduct3;
    float sum17 = sum * dotProduct2 * -1.0 - sum1 * dotProduct3;
    float3 value39 = condition
        ? normalize(lerp(float3(sum, sum1, value),
        normalize(float3(value30 * sum + sum15, value30 * sum1 + sum16, value30 * value + sum17)), value29))
        : float3(sum, sum1, value);
    float value44 = g_useDetail ? saturate((value34 - 0.5) * value33 + 0.5) : 1.0 - value36;
    float value46;

    if (g_useNewWear)
    {
        float sum22 = g_repaintMetallic.w - 0.5;
        float factor6 = saturate(sum22 * 2.0);
        float product17 = -(factor6 * factor6 * (3.0 - factor6 * 2.0)) * product12;
        float sum23 = product17 + value35;
        float value45;

        if (!IsChassis)
        {
            value45 = saturate(excludeMaskAndAOMap.SampleBias(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0,
                2.0).w * 5.0 + value35);
        }
        else
        {
            value45 = saturate(value35 * 3.0);
        }

        float factor7 = saturate(((1.0 - g_repaintMetallic.w) * excludeMaskAndAOMapSample.y - 0.4) * 10.000001);
        float blended2 = lerp(saturate(sum23 / (product17 + 1.0)), value45, factor7 * factor7 * (3.0 - factor7 * 2.0));
        float sum24 = blended2 - 0.5;

        value46 = lerp(1.0 - value44, blended2, min(abs(sum24) * 2.0, 1.0));
    }
    else
    {
        float product18 = product12 * -g_repaintMetallic.w;
        float factor8 = saturate((product18 + value35) / (product18 + 1.0));
        float sum25 = factor8 - 0.5;

        value46 = saturate(lerp(g_repaintDetailFactor * (value44 - 0.5) + 0.5, factor8, abs(sum25) * 2.0));
    }

    bool3 condition3;
    float dotProduct1, value41, blended1, sum19;

    if (!IsChassis)
    {
        if (GpuDecalsEnable)
        {
            dotProduct1 = dot(sum5, sum5);
        }

        condition3 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;

        if (EnableDirt)
        {
            blended1 = lerp(1.0 - input.texcoord4.w, 1.0, g_dirtWetParams.y);

            if (GpuDecalsEnable)
            {
                value41 = 20.0;
            }
            else
            {
                value41 = blended1;
                blended1 = 20.0;
            }

            sum19 = 1.0 - saturate((input.texcoord4.w - g_dirtWetParams.x) / min(g_dirtWetParams.x, 1.0));
        }
    }

    float blended, value40, sum18, sum20, dotProduct4;
    float2 sum21;
    float4 staticDirtNormalMapSample;

    if (EnableDirt)
    {
        float2 product14 = product2 * 0.5;

        staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
            float2(dot(product14, float2(0.866, -0.5)), dot(product14, float2(0.5, 0.866))));
        blended = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0), input.texcoord4.w);
        sum18 = 1.0 - excludeMaskAndAOMapSample.z;
        sum20 = 1.0 - (input.texcoord4.y - g_waterLevelWS) * 5.0;
        sum21 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
        dotProduct4 = dot(sum21, sum21);

        if (IsChassis)
        {
            value40 = min(g_dirtWetParams.y, 0.3);
        }
    }

    float sum11, product13, value38, dotProduct5, ratio2;
    float3 value47;

    if (UseRepaint)
    {
        float3 sum9 = tex2D(colorIdMapSampler, input.texcoord0).x + float3(-0.2509804, -0.5019608, -0.0);
        float sum10 = value35 - 0.5;
        float value37 = min(abs(sum10) * 2.0, 1.0);

        product13 = product11 * g_repaintGloss.w;

        float3 product19 = value46 * (abs(sum9) * abs(sum9) < 0.01 ? 1.0 : 0.0);
        bool4 condition4 = product19.xyzy < product19.zzxx;
        bool2 condition5 = condition4.yw && condition4.xz;

        value47 = condition5.x ? g_repaintColor1.xyz : condition5.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        metallicGlossMapX = (condition5.x ? g_repaintGloss.x : condition5.y ? g_repaintGloss.y : g_repaintGloss.z)
            * value46 + (metallicGlossMapX1 - value46 * 0.509);
        metallicGlossMapY = (condition5.x ? g_repaintMetallic.x : condition5.y ? g_repaintMetallic.y
            : g_repaintMetallic.z) * value46 + (metallicGlossMapY1 - value46 * 0.23);
        dotProduct5 = dot(value47, float3(0.3333, 0.3333, 0.3333));
        sum2 = ((!UseDetailMetallic || UseOldCamoDetail) ? 1.0 : 0.8) - metallicGlossMapX;

        if (!UseDetailMetallic)
        {
            sum11 = value37 * sum10 + 0.5;
        }
        else
        {
            sum11 = lerp(metallicDetailMapSample.w, value35, value37);
            value38 = saturate(lerp(g_repaintDetailFactor * (metallicDetailMapSample.w - 0.5) + 0.5, value35, value37));
        }

        if (!UseDetailMetallic)
        {
            value38 = max(sum11, 0.0);
        }

        ratio2 = rcp(1.0 - value38);

        if (UseDetailMetallic && !UseOldCamoDetail)
        {
            float2 factor9 = saturate(sum2 * float2(5.0, 3.0));
            float product20 = sqrt(saturate(metallicGlossMapY - 0.22)) * factor9.x;

            metallicGlossMapY = saturate(lerp(metallicGlossMapY, metallicGlossMapY * sum4.x, product20
                * saturate((g_metallicDetailParams.z - metallicGlossMapY) * 5.0) * product3.x));
            product4 = saturate(1.0 - (metallicGlossMapY - g_metallicDetailParams.w) * 10.0) * factor9.y;
            metallicGlossMapX += product4 * sum4.y * product3.y;
        }
    }

    float product21;
    float3 diffuseMapXyz;

    if (UseDetailMetallic)
    {
        product21 = product4 * sum4.z * product3.z;

        if (UseOldCamoDetail || !UseRepaint)
        {
            diffuseMapXyz = product21 + diffuseMapSample.xyz;
        }
    }

    float product16;
    float3 heatColorGradientXyz;

    if (UseOverheatMechanic)
    {
        product16 = g_heatMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0).x * g_heatPercentage;

        if (GpuDecalsEnable && !IsChassis)
        {
            heatColorGradientXyz = g_heatColorGradient.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float2(product16, 0.5), 0.0).xyz;
        }
        else
        {
            heatColorGradientXyz = tex2Dlod(g_heatColorGradientSampler, float4(float2(product16, 0.5), 0.0, 0.0)).xyz;
        }
    }

    if (!UseDetailMetallic && !UseRepaint)
    {
        metallicGlossMapY = metallicGlossMapSample.y;
        metallicGlossMapX = metallicGlossMapSample.x;
    }

    if (!UseOldCamoDetail && UseRepaint || !UseDetailMetallic)
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }

    float value48;

    if (UseDetailMetallic || UseRepaint)
    {
        value48 = metallicGlossMapX * 2.0;
    }
    else
    {
        value48 = metallicGlossMapSample.x * 2.0;
    }

    if (UseDetailMetallic && (!UseOldCamoDetail || !UseRepaint))
    {
        sum2 = 1.0 - metallicGlossMapX;
    }

    float blended4 = condition ? (0.5 < metallicGlossMapX ? 1.0 - (1.0 - sum13) * sum2 * 2.0 : sum13 * value48)
        : metallicGlossMapX;
    float3 blended3;

    if (UseRepaint)
    {
        float2 diffuseMapZx;

        if (UseDetailMetallic && UseOldCamoDetail)
        {
            diffuseMapZx = diffuseMapXyz.xz;
        }
        else
        {
            diffuseMapZx = diffuseMapSample.zx;
        }

        float dotProduct6 = dot(diffuseMapXyz, float3(0.3, 0.6, 0.1));
        float sum26 = sum11 * ((dotProduct6 - diffuseMapXyz.y) * 0.6) + diffuseMapXyz.y;
        float2 product22 = sum11 * ((dotProduct6 - diffuseMapZx) * 0.6);
        float2 value49;

        if (UseDetailMetallic && UseOldCamoDetail)
        {
            value49 = product22 + diffuseMapXyz.xz;
        }
        else
        {
            value49 = product22.yx + diffuseMapSample.xz;
        }

        float3 sum27 = diffuseMapXyz - g_baseColor.xyz * value38;

        blended3 = lerp(g_useNewWear ? float3(value49.x, sum26, value49.y) : sum27 * ratio2,
            lerp(value47, dotProduct5 + (g_useNewWear ? 0.0 : sum27 * 1.8), product13), value46);

        if (UseDetailMetallic && !UseOldCamoDetail)
        {
            blended3 += product21;
        }
    }
    else
    {
        blended3 = diffuseMapXyz;
    }

    float3 value50;

    if (UseRepaint)
    {
        value50 = blended3 * 2.0;
    }
    else if (UseDetailMetallic)
    {
        value50 = diffuseMapXyz * 2.0;
    }
    else
    {
        value50 = diffuseMapSample.xyz * 2.0;
    }

    float3 product23 = condition ? (0.5 < blended3 ? 1.0 - (1.0 - blended3) * sum14 * 2.0 : sum12 * value50) : blended3;
    float excludeMaskAndAOMapY, value60, value63, value66;
    float2 value65;
    float3 value68, value70, value72, value79, sum64;

    if (GpuDecalsEnable && !IsChassis)
    {
        float3 value64;

        if (condition2)
        {
            float3 gradientX = ddx(input.texcoord4.xyz);
            float3 gradientY = ddy(input.texcoord4.xyz);
            float3 transformed = mul(float4(input.texcoord4.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 product24 = g_screen.xy * 0.03125;
            float sum28 = length(input.texcoord4.xyz - g_cameraPos.xyz) / g_gpuDecalsClusterizationFarPlane * 42.0
                + 1.0;
            float2 value51 = floor((transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5) * product24);
            float2 value52 = float2(uint2(ceil(product24)));
            uint value53 = uint(floor(log2(sum28) * 2.948621) * value52.x * value52.y
                + (value51.y * value52.x + value51.x));
            uint value54 = value53 << 6u;
            uint value55 = g_gpuDecalsBlockCapacity * g_gpuDecalsBlockIndex;
            uint value56 = g_gpuDecalsBlockIndex * g_gpuDecalsBlockCapacity + g_gpuDecalsBlockCapacity;
            bool condition6 = 50.0 >= product5 && g_lightingQuality < 2;
            uint gpuDecalsClustersCounters = g_gpuDecalsClustersCounters[value53];
            uint value57 = min(gpuDecalsClustersCounters & 65535u, 64u);
            int value58 = int(value57) - int(gpuDecalsClustersCounters >> 16u);
            float3 sum29 = gradientX + input.texcoord4.xyz;
            float3 sum30 = gradientY + input.texcoord4.xyz;
            float value59 = rsqrt(dotProduct1);
            float3 direction = normalize(sum5);
            float sum31 = 32.0 - saturate(exp2(rcp(value59) * g_lodCameraPos.w * 0.1249951) - 1.0) * 28.0;

            value60 = 0.0;

            float value61 = 0.0;
            float value62 = 0.0;

            value63 = 0.0;
            value64 = 0.0;
            value65 = 0.0;

            float value67 = 0.0;

            value68 = 0.0;

            float value69 = 0.0;

            value70 = 0.0;

            float value71 = 0.0;

            value72 = 0.0;

            float value73 = 0.0;
            float2 value74 = 0.0;
            float value76 = 0.0;
            float3 value77 = 0.0;
            float value78 = 0.0;

            value79 = 0.0;

            uint index = 0u;

            value66 = 0.0;

            float value75 = 0.0;

            [loop]
            for (uint index1 = 0u; index1 < value57; index1++)
            {
                bool condition7 = (index1 & 1u) != 0u;

                index = condition7 ? index : g_gpuDecalsClusters[value54 + index1 >> 1u];

                uint value80 = condition7 ? index >> 16u : index & 65535u;

                if (value80 < value55 || value80 >= value56)
                {
                    continue;
                }

                float4 rotation = g_gpuDecalsTransformBuffer[value80].rotation;
                uint tintColor = g_gpuDecalsGeneralBuffer[value80].tintColor;
                float lifetime = g_gpuDecalsGeneralBuffer[value80].lifetime;
                float4 product25 = rotation * rotation.xyyx;
                float2 product26 = rotation.zw * rotation.xy;
                float2 sum34 = product25.yw + product25.xz;
                float2 sum35 = sum34 * 2.0 * float2(-1.0, 1.0) + float2(1.0, 0.0);
                float3 position = g_gpuDecalsTransformBuffer[value80].position.xyz;
                float3 scale = g_gpuDecalsTransformBuffer[value80].scale.xyz;
                uint mask = g_gpuDecalsGeneralBuffer[value80].mask;
                float3 product28 = rotation.yzw * rotation.xzz;
                float sum36 = product28.z + product28.x;
                float2 product27 = rotation.xy * rotation.z;
                float sum32 = product27.x - product26.y;
                float sum33 = sum32 * 2.0;

                if (dot(input.texcoord1, float3(-sum33, -sum35.yx)) < g_gpuDecalsGeneralBuffer[value80].cutoff)
                {
                    continue;
                }

                float sum37 = product27.y - product25.w;
                float sum38 = rotation.x * rotation.y - product28.z;
                float sum39 = product26.y + product26.x;
                float3 ratio3 = 2.0 / scale;
                float product30 = ratio3.x * (sum38 * 2.0);
                float product31 = ratio3.x * (sum39 * 2.0);
                float product32 = ratio3.y * (sum36 * 2.0);
                float2 product29 = ratio3.xy * (1.0 - (rotation.yx * rotation.yx + product28.y) * 2.0);
                float product33 = ratio3.y * (sum37 * 2.0);
                float product34 = ratio3.z * sum33;
                float2 product35 = ratio3.z * sum35;
                float dotProduct7 = dot(float3(product29.x, product30, product31), position);
                float dotProduct8 = dot(float3(product32, product29.y, product33), position);
                float dotProduct9 = dot(float3(product34, product35.yx), position);
                bool value84;
                float value86, sum42, value88, value85, sum41, value87;

                if ((mask & 0x2000000u) != 0u)
                {
                    float dotProduct10 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product29.x, product30, product31, -dotProduct7));
                    float dotProduct11 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product32, product29.y, product33, -dotProduct8));
                    float dotProduct12 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product34, product35.yx, -dotProduct9));
                    bool condition8 = abs(dotProduct11) < abs(dotProduct10);
                    float value81 = condition8 ? dotProduct11 * rcp(abs(dotProduct10)) : abs(dotProduct10)
                        * rcp(dotProduct11);
                    float sum40 = 1.0584 - abs(value81) * 0.273;

                    sum41 = dotProduct12 * 0.5 + 0.5;
                    sum42 = 0.5 - (condition8 ? sum40 * value81 : (0.0 < dotProduct11 ? 1.5707963 : -1.5707963)
                        - value81 * sum40) * 0.15915495;

                    float dotProduct13 = dot(float4(sum29, 1.0),
                        float4(product29.x, product30, product31, -dotProduct7));
                    float dotProduct14 = dot(float4(sum29, 1.0),
                        float4(product32, product29.y, product33, -dotProduct8));
                    float dotProduct15 = dot(float4(sum30, 1.0),
                        float4(product29.x, product30, product31, -dotProduct7));
                    float dotProduct16 = dot(float4(sum30, 1.0),
                        float4(product32, product29.y, product33, -dotProduct8));
                    bool condition9 = abs(dotProduct14) < abs(dotProduct13);
                    float value82 = condition9 ? dotProduct14 * rcp(abs(dotProduct13)) : abs(dotProduct13)
                        * rcp(dotProduct14);
                    float sum43 = 1.0584 - abs(value82) * 0.273;
                    bool condition10 = abs(dotProduct16) < abs(dotProduct15);
                    float value83 = condition10 ? dotProduct16 * rcp(abs(dotProduct15)) : abs(dotProduct15)
                        * rcp(dotProduct16);
                    float sum44 = 1.0584 - abs(value83) * 0.273;

                    value84 = 1.0 < abs(dotProduct12) || 1.0 < dotProduct10 * dotProduct10 + dotProduct11
                        * dotProduct11;
                    value86 = 0.5 - (condition9 ? value82 * sum43 : (0.0 < dotProduct14 ? 1.5707963 : -1.5707963)
                        - value82 * sum43) * 0.15915495 - sum42;
                    value88 = (condition10 ? value83 * sum44 : (0.0 < dotProduct16 ? 1.5707963 : -1.5707963) - value83
                        * sum44) * -0.15915495 - sum42 + 0.5;
                    value85 = dot(float4(sum29, 1.0), float4(product34, product35.yx, -dotProduct9)) * 0.5 + 0.5
                        - sum41;
                    value87 = dot(float4(sum30, 1.0), float4(product34, product35.yx, -dotProduct9)) * 0.5 - sum41
                        + 0.5;
                }
                else
                {
                    float dotProduct17 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product29.x, product30, product31, -dotProduct7));
                    float dotProduct18 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product32, product29.y, product33, -dotProduct8));

                    value84 = 1.0 < abs(dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product34, product35.yx, -dotProduct9))) || 1.0 < abs(dotProduct18)
                        || 1.0 < abs(dotProduct17);
                    value86 = dot(gradientX, float3(product32, product29.y, product33)) * -0.5;
                    sum41 = dotProduct17 * 0.5 + 0.5;
                    sum42 = 0.5 - dotProduct18 * 0.5;
                    value88 = dot(gradientY, float3(product32, product29.y, product33)) * -0.5;
                    value85 = dot(gradientX, float3(product29.x, product30, product31)) * 0.5;
                    value87 = dot(gradientY, float3(product29.x, product30, product31)) * 0.5;
                }

                if (value84)
                {
                    continue;
                }

                bool2 condition11 = (mask & uint2(0x1f00000u, 0x20000u)) != 0u;
                float value90;
                uint value91;
                uint2 value89;

                if (condition11.x)
                {
                    value89 = g_gpuDecalsAnimationBuffer[value80].grid;
                    value90 = g_gpuDecalsAnimationBuffer[value80].duration;
                    value91 = g_gpuDecalsAnimationBuffer[value80].count;
                }
                else
                {
                    value89 = 0u;
                    value90 = 0.0;
                    value91 = 0u;
                }

                bool condition12 = condition6 && condition11.y;
                float3 direction1, value92;

                if (condition12)
                {
                    float3 ratio4 = (value88 * gradientX - gradientY * value86)
                        / (value85 * value88 - value86 * value87);

                    direction1 = normalize(ratio4.zxy - input.texcoord1.zxy * dot(input.texcoord1.zxy, ratio4.zxy));
                    value92 = direction1 * input.texcoord1 - direction1.yzx * input.texcoord1.zxy;
                }
                else
                {
                    direction1 = 0.0;
                    value92 = 0.0;
                }

                float4 albedoTC = g_gpuDecalsAtlasBuffer[value80].albedoTC;
                float4 glossMetallicTC = g_gpuDecalsAtlasBuffer[value80].glossMetallicTC;

                if (condition12)
                {
                    float3 direction2 = normalize(float3(dot(direction1.yzx, direction), dot(value92.zxy, direction),
                        dot(input.texcoord1, direction)));
                    float amplitude = g_gpuDecalsParallaxBuffer[value80].amplitude;
                    float offset = g_gpuDecalsParallaxBuffer[value80].offset;
                    float ratio5 = rcp(max(direction2.z, 0.4));
                    float product36 = scale.z * (amplitude * (ratio5 * direction2.x));
                    float product37 = scale.z * (amplitude * (ratio5 * -direction2.y));
                    float2 sum45 = offset + float2(1.0, -0.5);
                    float2 sum46 = albedoTC.zw - albedoTC.xy;
                    float2 product38 = length(float2(product36, product37)) * sum45.x * sum46 * 4096.0;
                    float product39 = value85 * sum46.x * 4096.0;
                    float product40 = value86 * sum46.y * 4096.0;
                    float product41 = value87 * sum46.x * 4096.0;
                    float product42 = value88 * sum46.y * 4096.0;
                    float dotProduct19 = dot(float2(product39, product40), float2(product39, product40));
                    float dotProduct20 = dot(float2(product41, product42), float2(product41, product42));
                    float value93 = max(log2(max(dotProduct19, dotProduct20)) * 0.5,
                        log2(max(max(product38.y, product38.x), 1.0)));
                    float sum47 = product36 * sum45.y + sum41;
                    float sum48 = product37 * sum45.y + sum42;

                    if (g_gpuDecalsAlbedoAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(lerp(albedoTC.x, albedoTC.z, saturate(sum47)),
                        lerp(albedoTC.y, albedoTC.w, saturate(sum48))), value93).w < 0.001)
                    {
                        continue;
                    }

                    float ratio6 = lifetime / value90;
                    float2 value94 = float2(value89);
                    float2 ratio7 = rcp(value94);
                    bool condition13 = value91 == 0u || uint(ratio6) < value91;
                    float product43 = value94.x * frac(ratio6);
                    uint value95 = uint(condition13 ? floor(value94.y * product43)
                        : float(value89.x * value89.y + 0xffffffffu));
                    float2 sum49 = glossMetallicTC.zw - glossMetallicTC.xy;
                    float2 product44 = ratio7 * sum49;
                    float sum50 = float(value95 % value89.x) * product44.x + glossMetallicTC.x;
                    float sum51 = float(value95 / value89.x) * product44.y + glossMetallicTC.y;
                    float2 product45 = sum49 * ratio7;
                    float4 value96 = (mask & 0x400000u) != 0u
                        ? float4(sum50, sum51, product45.x + sum50, product45.y + sum51) : glossMetallicTC;
                    float blended5 = lerp(sum31, 4.0, saturate(direction2.z));
                    float ratio8 = 1.0 / blended5;
                    float sum52 = product36 * offset + sum41;
                    float sum53 = product37 * offset + sum42;
                    float2 sum54 = value96.zw - value96.xy;
                    float product46 = value85 * sum54.x * 4096.0;
                    float product47 = value86 * sum54.y * 4096.0;
                    float product48 = value87 * sum54.x * 4096.0;
                    float product49 = value88 * sum54.y * 4096.0;
                    float product50 = log2(max(dot(float2(product46, product47), float2(product46, product47)),
                        dot(float2(product48, product49), float2(product48, product49)))) * 0.5;
                    float value97 = 1.0;
                    float gpuDecalsGlossMetallicAtlasW = g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(lerp(value96.x, value96.z, saturate(sum52)), lerp(value96.y, value96.w, saturate(sum53))), product50).w;

                    [loop]
                    for (int index2 = 0; gpuDecalsGlossMetallicAtlasW < value97 && float(index2) < blended5; index2++)
                    {
                        sum52 -= product36 * ratio8;
                        sum53 -= product37 * ratio8;
                        value97 -= ratio8;
                        gpuDecalsGlossMetallicAtlasW = g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(lerp(value96.x, value96.z, saturate(sum52)), lerp(value96.y, value96.w, saturate(sum53))), product50).w;
                    }

                    float sum55 = product37 * ratio8 + sum53;
                    float blended6 = lerp(value96.x, value96.z, product36 * ratio8 + sum52);
                    float sum56 = gpuDecalsGlossMetallicAtlasW - value97;
                    float ratio9 = sum56 / (ratio8 + value97
                        - g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(blended6, lerp(value96.y, value96.w, sum55)), product50).w + sum56);

                    sum42 = saturate(ratio9 * (product37 * ratio8) + sum53);
                    sum41 = saturate(ratio9 * (product36 * ratio8) + sum52);
                }

                float value100, value103, value104, value101, value102, value105;

                if (condition11.x)
                {
                    float ratio10 = lifetime / value90;
                    float2 value98 = float2(value89);
                    float2 ratio11 = rcp(value98);
                    bool condition14 = uint(ratio10) < value91 || value91 == 0u;
                    float product51 = value98.x * frac(ratio10);
                    uint value99 = uint(condition14 ? floor(value98.y * product51)
                        : float(value89.x * value89.y + 0xffffffffu));

                    value100 = ratio11.x * (float(value99 % value89.x) + sum41);
                    value103 = ratio11.y * value88;
                    value104 = ratio11.x * value85;
                    value101 = ratio11.y * (float(value99 / value89.x) + sum42);
                    value102 = ratio11.x * value87;
                    value105 = ratio11.y * value86;
                }
                else
                {
                    value100 = sum41;
                    value103 = value88;
                    value104 = value85;
                    value101 = sum42;
                    value102 = value87;
                    value105 = value86;
                }

                bool condition15 = (mask & 0x100000u) != 0u;
                float value106 = condition15 ? value100 : sum41;
                float value107 = condition15 ? value101 : sum42;
                float value108 = condition15 ? value104 : value85;
                float value109 = condition15 ? value105 : value86;
                float value110 = condition15 ? value102 : value87;
                float value111 = condition15 ? value103 : value88;

                if (!condition12)
                {
                    float2 sum57 = albedoTC.zw - albedoTC.xy;
                    float product52 = value108 * sum57.x * 4096.0;
                    float product53 = value109 * sum57.y * 4096.0;
                    float product54 = sum57.x * value110 * 4096.0;
                    float product55 = sum57.y * value111 * 4096.0;
                    float product56 = log2(max(dot(float2(product52, product53), float2(product52, product53)),
                        dot(float2(product54, product55), float2(product54, product55)))) * 0.5;

                    if (g_gpuDecalsAlbedoAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(lerp(albedoTC.x, albedoTC.z, saturate(value106)),
                        lerp(albedoTC.y, albedoTC.w, saturate(value107))), product56).w < 0.001)
                    {
                        continue;
                    }
                }

                float2 sum58 = albedoTC.zw - albedoTC.xy;
                float blended7 = lerp(albedoTC.x, albedoTC.z, value106);
                float4 gpuDecalsAlbedoAtlasSample = tex2Dgrad(g_gpuDecalsAlbedoAtlasSampler,
                    float2(blended7, lerp(albedoTC.y, albedoTC.w, value107)),
                    float2(value108 * sum58.x, value109 * sum58.y), float2(sum58.x * value110, sum58.y * value111));
                float product57 = gpuDecalsAlbedoAtlasSample.w * float(tintColor >> 24u);

                if (product57 < 0.255)
                {
                    continue;
                }

                float2 product58 = gpuDecalsAlbedoAtlasSample.xy * float2(tintColor >> uint2(16u, 8u) & 255u);
                float product59 = gpuDecalsAlbedoAtlasSample.z * float(tintColor & 255u);
                float product60 = product57 * 0.003921569;
                bool4 condition16 = (mask & uint4(2u, 28u, 32u, 0xc0000u)) != 0u;
                float value113, value114, value115;

                if (condition16.x)
                {
                    float4 normalTC = g_gpuDecalsAtlasBuffer[value80].normalTC;

                    if (!condition12)
                    {
                        float3 ratio12 = (value88 * gradientX - gradientY * value86)
                            / (value85 * value88 - value86 * value87);

                        direction1 = normalize(ratio12.zxy - input.texcoord1.zxy
                            * dot(input.texcoord1.zxy, ratio12.zxy));
                        value92 = direction1 * input.texcoord1 - direction1.yzx * input.texcoord1.zxy;
                    }

                    bool condition17 = (mask & 0x200000u) != 0u;
                    float2 sum59 = normalTC.zw - normalTC.xy;
                    float blended8 = lerp(normalTC.x, normalTC.z, condition17 ? value100 : sum41);
                    float blended9 = lerp(normalTC.y, normalTC.w, condition17 ? value101 : sum42);
                    float product61 = (condition17 ? value104 : value85) * sum59.x * 4096.0;
                    float product62 = (condition17 ? value105 : value86) * sum59.y * 4096.0;
                    float product63 = sum59.x * (condition17 ? value102 : value87) * 4096.0;
                    float product64 = sum59.y * (condition17 ? value103 : value88) * 4096.0;
                    float dotProduct21 = dot(float2(product61, product62), float2(product61, product62));
                    float2 sum60 = g_gpuDecalsNormalAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(blended8, blended9),
                        log2(max(dotProduct21, dot(float2(product63, product64), float2(product63, product64))))
                        * 0.5).yw * 2.0 - 1.0;
                    float value112 = sqrt(1.0 - min(dot(sum60.yx, sum60.yx), 1.0));
                    float3 direction3 = normalize(float3(dot(float3(sum60.yx, value112),
                        float3(direction1.y, value92.z, input.texcoord1.x)),
                        dot(float3(sum60.yx, value112), float3(direction1.z, value92.x, input.texcoord1.y)),
                        dot(float3(sum60.yx, value112), float3(direction1.x, value92.y, input.texcoord1.z))));

                    value113 = dot(input.texcoord2, direction3);
                    value114 = dot(input.texcoord3, direction3);
                    value115 = dot(input.texcoord1, direction3);
                }
                else
                {
                    value113 = 0.0;
                    value114 = 0.0;
                    value115 = 0.0;
                }

                float3 gpuDecalsGlossMetallicAtlasXyz;

                if (condition16.y)
                {
                    bool condition18 = (mask & 0x400000u) != 0u;
                    float2 sum61 = glossMetallicTC.zw - glossMetallicTC.xy;
                    float blended10 = lerp(glossMetallicTC.x, glossMetallicTC.z, condition18 ? value100 : sum41);
                    float blended11 = lerp(glossMetallicTC.y, glossMetallicTC.w, condition18 ? value101 : sum42);
                    float product65 = (condition18 ? value104 : value85) * sum61.x * 4096.0;
                    float product66 = (condition18 ? value105 : value86) * sum61.y * 4096.0;
                    float product67 = (condition18 ? value102 : value87) * sum61.x * 4096.0;
                    float product68 = (condition18 ? value103 : value88) * sum61.y * 4096.0;

                    gpuDecalsGlossMetallicAtlasXyz = g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(blended10, blended11), log2(max(dot(float2(product65, product66), float2(product65, product66)), dot(float2(product67, product68), float2(product67, product68)))) * 0.5).xyz;
                }
                else
                {
                    gpuDecalsGlossMetallicAtlasXyz = 0.0;
                }

                float3 value119;

                if (condition16.w && condition16.z)
                {
                    float power = g_gpuDecalsEmissionBuffer[value80].power;
                    float attenuationFactor = g_gpuDecalsEmissionBuffer[value80].attenuationFactor;
                    uint gradientIdx = g_gpuDecalsEmissionBuffer[value80].gradientIdx;
                    bool condition19 = attenuationFactor < 0.0;
                    float value116 = exp2(lifetime * attenuationFactor * 1.442695);
                    float value117 = condition19 ? 1.0 - min(value116, 1.0)
                        : min(exp2(lifetime * -attenuationFactor * 1.442695), 1.0);

                    if ((mask & 0x40000u) != 0u)
                    {
                        float4 emissiveTC = g_gpuDecalsAtlasBuffer[value80].emissiveTC;
                        bool condition20 = (mask & 0x800000u) != 0u;
                        float2 sum62 = emissiveTC.zw - emissiveTC.xy;
                        float product69 = (condition20 ? value104 : value85) * sum62.x * 4096.0;
                        float product70 = (condition20 ? value105 : value86) * sum62.y * 4096.0;
                        float product71 = sum62.x * (condition20 ? value102 : value87) * 4096.0;
                        float product72 = sum62.y * (condition20 ? value103 : value88) * 4096.0;
                        float dotProduct22 = dot(float2(product69, product70), float2(product69, product70));
                        float dotProduct23 = dot(float2(product71, product72), float2(product71, product72));
                        float value118;

                        if (!EnableDirt || UseDetailMetallic || UseRepaint)
                        {
                            value118 = log2(max(dotProduct22, dotProduct23));
                        }
                        else
                        {
                            value118 = log2(max(dotProduct23, dotProduct22));
                        }

                        float4 gpuDecalsEmissiveAtlasSample = g_gpuDecalsEmissiveAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(lerp(emissiveTC.x, emissiveTC.z, condition20 ? value100 : sum41), lerp(emissiveTC.y, emissiveTC.w, condition20 ? value101 : sum42)), value118 * 0.5);

                        value119 = value117 * (power
                            * (gpuDecalsEmissiveAtlasSample.w * gpuDecalsEmissiveAtlasSample.xyz));
                    }
                    else if ((mask & 0x80000u) != 0u)
                    {
                        float4 temperatureTC = g_gpuDecalsAtlasBuffer[value80].temperatureTC;
                        bool condition21 = (mask & 0x1000000u) != 0u;
                        float2 sum63 = temperatureTC.zw - temperatureTC.xy;
                        float blended12 = lerp(temperatureTC.x, temperatureTC.z, condition21 ? value100 : sum41);
                        float blended13 = lerp(temperatureTC.y, temperatureTC.w, condition21 ? value101 : sum42);
                        float product73 = sum63.x * (condition21 ? value104 : value85) * 4096.0;
                        float product74 = sum63.y * (condition21 ? value105 : value86) * 4096.0;
                        float product75 = (condition21 ? value102 : value87) * sum63.x * 4096.0;
                        float product76 = (condition21 ? value103 : value88) * sum63.y * 4096.0;
                        float4 gpuDecalsTemperatureAtlasSample = g_gpuDecalsTemperatureAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(blended12, blended13), log2(max(dot(float2(product73, product74), float2(product73, product74)), dot(float2(product75, product76), float2(product75, product76)))) * 0.5);
                        float4 gpuDecalsGradientsAtlasSample = g_gpuDecalsGradientsAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(saturate(gpuDecalsTemperatureAtlasSample.x - (1.0 - value117)), 0.5, float(gradientIdx)), 0.0);

                        value119 = power * (gpuDecalsGradientsAtlasSample.w * gpuDecalsGradientsAtlasSample.xyz);
                    }
                    else
                    {
                        value119 = 0.0;
                    }
                }
                else
                {
                    value119 = 0.0;
                }

                float3 value121;
                float4 value120, value122;

                if (index1 >= uint(value58))
                {
                    float4 product77 = product60 * ((mask & uint4(1u, 4u, 8u, 16u)) != 0u ? 1.0 : 0.0);
                    float2 product78 = (condition16.xz ? 1.0 : 0.0) * product60;

                    if (0.0 < product78.x)
                    {
                        value70 = normalize(float3(lerp(value70.x, value113, product78.x),
                            lerp(value70.y, value114, product78.x), lerp(value70.z, value115, product78.x)));
                    }

                    value120 = lerp(float4(value60, value64), 1.0, product77);
                    value63 = lerp(value63, 1.0, product78.x);
                    value65 = lerp(value65, product58 * 0.003921569, product77.x);
                    value68 = lerp(value68, gpuDecalsGlossMetallicAtlasXyz.yzx, product77.yzw);
                    value72 += value119 * product78.y;
                    value121 = float3(value67, value61, value62);
                    value122 = float4(value69, value73, value76, value78);
                    value66 = lerp(value66, product59 * 0.003921569, product77.x);
                }
                else
                {
                    float4 product79 = product60 * ((mask & uint4(1u, 4u, 8u, 16u)) != 0u ? 1.0 : 0.0);
                    float2 product80 = (condition16.xz ? 1.0 : 0.0) * product60;

                    if (0.0 < product80.x)
                    {
                        value77 = normalize(float3(lerp(value77.x, value113, product80.x),
                            lerp(value77.y, value114, product80.x), lerp(value77.z, value115, product80.x)));
                    }

                    value120 = float4(value60, value64);
                    value74 = lerp(value74, product58 * 0.003921569, product79.x);
                    value79 += value119 * product80.y;
                    value121 = lerp(float3(value67, value61, value62), gpuDecalsGlossMetallicAtlasXyz, product79.wyz);
                    value122 = lerp(float4(value69, value73, value76, value78), 1.0, product79);
                    value71 = lerp(value71, 1.0, product80.x);
                    value75 = lerp(value75, product59 * 0.003921569, product79.x);
                }

                value60 = value120.x;
                value61 = value121.y;
                value62 = value121.z;
                value64 = value120.yzw;
                value67 = value121.x;
                value69 = value122.x;
                value73 = value122.y;
                value76 = value122.z;
                value78 = value122.w;
            }

            float3 product81 = product23 * (1.0 - value69);

            blended4 = blended4 * (1.0 - value73) + value61;
            excludeMaskAndAOMapY = excludeMaskAndAOMapSample.y * (1.0 - value78) + value67;
            metallicGlossMapY = metallicGlossMapY * (1.0 - value76) + value62;
            value39 = normalize(lerp(value39, value77, value71));
            product23 = float3(product81.xy + value74, product81.z + value75);
        }
        else
        {
            value60 = 0.0;
            value63 = 0.0;
            value66 = 0.0;
            value68 = 0.0;
            value70 = 0.0;
            value72 = 0.0;
            value79 = 0.0;
            excludeMaskAndAOMapY = excludeMaskAndAOMapSample.y;
            value64 = 0.0;
            value65 = 0.0;
        }

        sum64 = 1.0 - value64;
    }
    else if (EnableDirt)
    {
        excludeMaskAndAOMapY = excludeMaskAndAOMapSample.y;
    }

    float product83, ratio13, product84, value124;
    float2 sum68;

    if (EnableDirt)
    {
        float factor10 = saturate(metallicGlossMapY * 20.0 - 2.0);
        float sum65 = 1.1 - excludeMaskAndAOMapY;
        float sum66 = sum65 * 2.0;
        float product82 = sum66 * sum66;
        float factor11 = saturate(product82 * product82 * 10.0 * g_envDirtColor.w * g_dirtWetParams.y
            + staticDirtNormalMapSample.w);
        float value123;

        if (!IsChassis)
        {
            value123 = -(sum65 * value41 * blended1) * g_dirtWetParams.y;
        }
        else
        {
            value123 = -(value40 * (sum65 * (value40 * 0.19999999 + 0.8))) * 20.0;
        }

        float factor12 = saturate(value123 + 1.0);
        float factor14 = saturate((0.4 - metallicGlossMapY) * 7.0);
        float2 sum67 = float2(0.8, 1.0) - blended4;
        float factor13 = saturate(sum67.x * 4.0);

        product83 = factor14 * (factor13 * saturate((factor11 - factor12) / (1.0 - factor12))) * factor10;
        product84 = product83 * sum18;

        if (!IsChassis)
        {
            ratio13 = saturate(product84 - sum19) / max(1.0 - sum19, 0.6);
        }
        else
        {
            ratio13 = product83 * sum18;
        }

        if (!IsChassis)
        {
            product84 = ratio13;
            value124 = min(ratio13, 1.0);
        }
        else
        {
            value124 = saturate(product84);
        }

        float blended15 = lerp(saturate(blended * (sum66 * (ratio13 + sum67.y) + 0.1) * 10.0), 1.0, saturate(sum20));
        float product85 = saturate(2.366 - metallicGlossMapY * 5.917) * (blended15 * blended15);

        sum68 = product85 * float2(-0.3, -0.6) + 1.0;
        metallicGlossMapY = lerp(lerp(metallicGlossMapY, 0.23137255, product84), 0.1689, product85);
        blended4 = lerp(lerp(blended4, 0.114, product84), (1.0 - product84 * 0.5) * 0.8, product85 * product85);
    }

    float excludeMaskAndAOMapY1;

    if (GpuDecalsEnable && !IsChassis)
    {
        product15 += value79;
        excludeMaskAndAOMapY1 = condition2 ? excludeMaskAndAOMapY * sum64.z + value68.z : excludeMaskAndAOMapY;
    }
    else
    {
        excludeMaskAndAOMapY1 = excludeMaskAndAOMapSample.y;
    }

    float3 blended14;

    if (EnableDirt)
    {
        value39 = lerp(value39, normalize(float3(sum21 + value39.xy, sqrt(max(1.0 - dotProduct4, 0.0)) * value39.z)),
            value124);
        blended14 = lerp(product23, g_envDirtColor.xyz, product84);
        product23 = sum68.x * blended14;
    }

    if (g_useTankEmissive)
    {
        float4 emissiveMapSample = g_emissiveMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
        float product86 = emissiveMapSample.w * g_emissionAlbedoCoefficient;
        float3 product87 = emissiveMapSample.xyz * g_emissionCoefficient * emissiveMapSample.w;
        float sum69;

        if (EnableDirt)
        {
            float value125;

            if (!IsChassis)
            {
                value125 = -ratio13;
            }
            else
            {
                value125 = -product83 * sum18;
            }

            sum69 = value125 + 1.0;
            product87 *= sum69;
        }

        product15 += product87;

        if (!EnableDirt)
        {
            product23 = lerp(product23, emissiveMapSample.xyz, product86);
        }
        else
        {
            product23 += sum69 * product86 * (emissiveMapSample.xyz - blended14 * sum68.x);
        }
    }

    float3 product88 = value46 * product15;

    if (!IsChassis)
    {
        float sum70 = (blended4 < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
        float2 value128;

        if (condition3.x)
        {
            float3 factor15 = saturate(input.texcoord6.xyw);
            float4 projectionDecalMap1Sample = g_projectionDecalMap1.Sample(SS_PROJECTION_DECALS_shared, factor15.xy);
            bool3 condition22 = 0.0 < input.texcoord6.xyz;
            bool3 condition23 = input.texcoord6.xyz < 1.0;
            float value126 = condition23.z && condition22.z && condition23.y && condition22.y && condition22.x
                && condition23.x ? 1.0 : 0.0;
            float factor16 = saturate(factor15.z
                * (sum70 * g_projectionDecal1Tint.w * (1.0 - excludeMaskAndAOMapSample.x)
                * projectionDecalMap1Sample.w) * value126);
            float factor17 = saturate((factor16 - 0.4) * 4.9999995);
            float4 value127 = g_projectionDecal1EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor16)
                : g_projectionDecal1EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord6.xy);

            product88 = lerp(product88, value127.xyz * g_projectionDecal1EmissionParams.x, value126 * value127.w);
            value128 = lerp(float2(blended4, metallicGlossMapY),
                g_projectionDecalGMMap1.Sample(SS_PROJECTION_DECALS_shared, factor15.xy).xy, factor17 * factor17
                * (3.0 - factor17 * 2.0));
            product23 = lerp(product23, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, factor16);
        }
        else
        {
            value128 = float2(blended4, metallicGlossMapY);
        }

        if (condition3.y)
        {
            float3 factor18 = saturate(input.texcoord7.xyw);
            float4 projectionDecalMap2Sample = g_projectionDecalMap2.Sample(SS_PROJECTION_DECALS_shared, factor18.xy);
            bool3 condition24 = 0.0 < input.texcoord7.xyz;
            bool3 condition25 = input.texcoord7.xyz < 1.0;
            float value129 = condition25.z && condition24.z && condition25.y && condition24.y && condition24.x
                && condition25.x ? 1.0 : 0.0;
            float factor19 = saturate(factor18.z
                * (sum70 * g_projectionDecal2Tint.w * (1.0 - excludeMaskAndAOMapSample.x)
                * projectionDecalMap2Sample.w) * value129);
            float factor20 = saturate((factor19 - 0.4) * 4.9999995);
            float4 value130 = g_projectionDecal2EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor19)
                : g_projectionDecal2EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord7.xy);

            product88 = lerp(product88, value130.xyz * g_projectionDecal2EmissionParams.x, value129 * value130.w);
            value128 = lerp(value128, g_projectionDecalGMMap2.Sample(SS_PROJECTION_DECALS_shared, factor18.xy).xy,
                factor20 * factor20 * (3.0 - factor20 * 2.0));
            product23 = lerp(product23, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, factor19);
        }

        if (condition3.z)
        {
            float3 factor21 = saturate(input.texcoord10.xyw);
            float4 projectionDecalMap3Sample = g_projectionDecalMap3.Sample(SS_PROJECTION_DECALS_shared, factor21.xy);
            bool3 condition26 = 0.0 < input.texcoord10.xyz;
            bool3 condition27 = input.texcoord10.xyz < 1.0;
            float value131 = condition27.z && condition26.z && condition27.y && condition26.y && condition26.x
                && condition27.x ? 1.0 : 0.0;
            float factor22 = saturate(value131
                * (factor21.z * ((1.0 - excludeMaskAndAOMapSample.x) * (sum70 * g_projectionDecal3Tint.w)
                * projectionDecalMap3Sample.w)));
            float factor23 = saturate((factor22 - 0.4) * 4.9999995);
            float4 value132 = g_projectionDecal3EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor22)
                : g_projectionDecal3EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord10.xy);

            product88 = lerp(product88, value132.xyz * g_projectionDecal3EmissionParams.x, value131 * value132.w);
            value128 = lerp(value128, g_projectionDecalGMMap3.Sample(SS_PROJECTION_DECALS_shared, factor21.xy).xy,
                factor23 * factor23 * (3.0 - factor23 * 2.0));
            product23 = lerp(product23, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, factor22);
        }

        blended4 = value128.x;
        metallicGlossMapY = value128.y;
    }

    float decalsBuffer2W;

    if (condition2 && g_decalsBufferEnable)
    {
        int2 value133 = int2(input.sv_position0.xy);

        if (g_decalsBufferDepth.Load(int3(value133, 0)).x >= input.sv_position0.z
            && g_decalsBuffer3.Load(int3(value133, 0)).x == g_gpuDecalsBlockIndex)
        {
            float4 decalsBuffer0Sample = g_decalsBuffer0.Load(int3(value133, 0));
            float4 decalsBuffer1Sample = g_decalsBuffer1.Load(int3(value133, 0));
            float4 decalsBuffer2Sample = g_decalsBuffer2.Load(int3(value133, 0));
            float sum71 = 1.0 - decalsBuffer2Sample.w;
            float3 sum72 = decalsBuffer1Sample.xyz * 2.0 - 1.0;

            blended4 = blended4 * sum71 + decalsBuffer0Sample.y;
            decalsBuffer2W = decalsBuffer2Sample.w;
            metallicGlossMapY = metallicGlossMapY * sum71 + decalsBuffer0Sample.x;
            value39 = normalize(float3(lerp(value39.x, dot(input.texcoord2, sum72), decalsBuffer1Sample.w),
                lerp(value39.y, dot(input.texcoord3, sum72), decalsBuffer1Sample.w),
                lerp(value39.z, dot(input.texcoord1, sum72), decalsBuffer1Sample.w)));
            product23 = product23 * sum71 + decalsBuffer2Sample.xyz;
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

    float factor24 = saturate(1.0 - decalsBuffer2W);

    if (GpuDecalsEnable && !IsChassis)
    {
        value39 = condition2 ? normalize(lerp(value39, value70, value63)) : value39;
        output.sv_target0.xy = float2(condition2 ? metallicGlossMapY * sum64.y + value68.y : metallicGlossMapY,
            condition2 ? blended4 * sum64.x + value68.x : blended4);
    }
    else
    {
        output.sv_target0.xy = float2(metallicGlossMapY, blended4);
    }

    output.sv_target1 = float4(normalize(value39.z * (value42 * input.texcoord1)
        + (value39.x * input.texcoord2 + value39.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - excludeMaskAndAOMapY1);

    float3 sum73;

    if (UseOverheatMechanic)
    {
        product23 = lerp(product23, heatColorGradientXyz, product16);
        sum73 = product16 * g_heatEmissionCoefficient * heatColorGradientXyz + product88;
    }

    float3 product91;

    if (GpuDecalsEnable && !IsChassis)
    {
        product91 = product23 * (1.0 - value60);
    }

    bool2 condition28;

    if (EnableDirt)
    {
        float2 value134;

        if (UseOverheatMechanic)
        {
            value134 = sum73.xy;
        }
        else
        {
            value134 = product88.yx;
        }

        condition28 = 0.0001 < value134;
    }

    if (!UseOverheatMechanic)
    {
        sum73 = product88;
    }

    if (GpuDecalsEnable && !IsChassis)
    {
        output.sv_target2.xyz = condition2 ? float3(product91.xy + value65, product91.z + value66) : product23;
    }
    else
    {
        output.sv_target2.xyz = product23;
    }

    float3 product89;

    if (EnableDirt)
    {
        product89 = sum68.y * lerp(sum73, g_envDirtColor.xyz
            * (0.0001 < sum73.z && condition28.y && condition28.x ? 1.0 : 0.0), product84);
    }
    else
    {
        product89 = sum73;
    }

    float3 product90 = product89 * factor24;

    if (GpuDecalsEnable)
    {
        if (!IsChassis)
        {
            if (!EnableDirt && !UseOverheatMechanic)
            {
                sum73 = product88;
            }
            else if (EnableDirt)
            {
                sum73 = product89;
            }

            product90 = condition2 ? sum73 * factor24 + value72 : product90;
        }
    }

    output.sv_target4 = float4(min(product90, 5.0) * 0.2, 0.0);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][0];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][1];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float2 sum1 = float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float4 transformed = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_jitteredViewProjMat);
    float sum2 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float2 sum3 = float2(input.tangent0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float2 sum5 = float2(input.binormal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float3 value1;

    if (g_writeGBufferVelocityBranch)
    {
        value1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value1 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1)),
        dot(instancingStream1.xyz, float3(sum, sum1)), dot(instancingStream2.xyz, float3(sum, sum1))));
    output.texcoord2 = normalize(float3(dot(instancingStream.xyz, float3(sum2, sum3)),
        dot(instancingStream1.xyz, float3(sum2, sum3)), dot(instancingStream2.xyz, float3(sum2, sum3))));
    output.texcoord3 = normalize(float3(dot(instancingStream.xyz, float3(sum4, sum5)),
        dot(instancingStream1.xyz, float3(sum4, sum5)), dot(instancingStream2.xyz, float3(sum4, sum5))));
    output.texcoord4 = float4(dotProduct, dotProduct1, dotProduct2, transformed.w);
    output.texcoord5 = value1;
    output.texcoord6 = 0.0;
    output.texcoord7 = 0.0;
    output.texcoord10 = 0.0;

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input, uniform bool UsePreciseEdge)
{
    PS_OUTPUT_1 output;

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

VS_OUTPUT_2 fxo_entry5(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed1.w + transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }

    output.sv_position0.xyw = transformed1.xyw;
    output.texcoord0 = input.texcoord0;

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(transformed, 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed1.z;

    return output;
}

PS_OUTPUT_2 fxo_entry6(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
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
        float4 normalMapSample = tex2D(normalMapSampler, input.texcoord0);

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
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

VS_OUTPUT_2 fxo_entry7(VS_INPUT_3 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    uint value = uint(input.texcoord4);
    float dotProduct = dot(g_instancingStream[value][1], float4(input.position0.xyz, 1.0));
    float dotProduct1 = dot(g_instancingStream[value][0], float4(input.position0.xyz, 1.0));
    float dotProduct2 = dot(g_instancingStream[value][2], float4(input.position0.xyz, 1.0));
    float4 transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = input.texcoord0;

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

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
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enableDirt, g_gpuDecalsEnable, g_isChassis, g_useDetailMetallic, g_useGMCamoTexture, g_useOldCamoDetail, g_useOverheatMechanic, g_useRepaint);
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
        VertexShader = compile vs_5 fxo_entry2();
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, g_enableDirt, g_gpuDecalsEnable, g_isChassis, g_useDetailMetallic, g_useGMCamoTexture, g_useOldCamoDetail, g_useOverheatMechanic, g_useRepaint);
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
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4(g_usePreciseEdge);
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
        VertexShader = compile vs_5 fxo_entry5(g_shadowAlgo);
        PixelShader = compile ps_5 fxo_entry6(alphaTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
        VertexShader = compile vs_5 fxo_entry7(g_shadowAlgo);
        PixelShader = compile ps_5 fxo_entry6(alphaTestEnable, g_shadowAlgo);
    }
}

