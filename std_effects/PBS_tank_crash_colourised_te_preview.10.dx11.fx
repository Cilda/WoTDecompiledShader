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
float4 colorTint1 < bool exposed = true; string name = "Tint Color 1 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 colorTint2 < bool exposed = true; string name = "Tint Color 2 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 colorTint3 < bool exposed = true; string name = "Tint Color 3 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 colorTint4 < bool exposed = true; string name = "Tint Color 4 and alpha (UI TODO)"; string control = "ColorPicker"; >;
float4 glossCamo < bool exposed = true; string name = "Gloss Tint (UI TODO)"; string desc = "ignored when sampling form gloss/metallic texture is enabled"; > = float4(0.509, 0.509, 0.509, 0.509);
float4 metallicCamo < bool exposed = true; string name = "Metallic Tint (UI TODO)"; string desc = "ignored when sampling form gloss/metallic texture is enabled"; > = float4(0.23, 0.23, 0.23, 0.23);
float4 tintTiling < bool exposed = true; string name = "Tint Mask Tiling"; > = float4(1.0, 1.0, 0.0, 0.0);
float4 tintRotation < bool exposed = true; string name = "Tint Mask Rotation"; > = float4(1.0, 0.0, 0.0, 0.0);
float camoNormalStrength < bool exposed = true; string name = "Camouflage Normal Map Strength"; string desc = "normal"; string GroupName = "Repaint Settings.Camouflage Normal"; >;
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
uint g_crashPresetIdx < bool exposed = true; string name = "Preset"; string desc = "Select a crash state preset based on the properties of the model"; string groupName = "Detail Settings"; string control = "ComboBox"; string values = "('Default', 0u);
('Gold', 1u);
('Dirty Gold', 2u);
('Copper Bronze Brass', 3u);"; >;
float4 g_crashUVTiling < bool exposed = true; string name = "Crash Tile Map UV"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(3.0, 3.0, 0.0, 0.0);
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
selection bool g_usePreciseEdge = false : [true, false];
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
Texture2D tintMap < bool exposed = true; string name = "Tint Map"; >;
Texture2D glossMetallicMap < bool exposed = true; string name = "Gloss Metalic Camouflage Map"; string desc = "R - Gloss, B - Metallic
In use when 'Use GM camouflage texture' enabled
Use default metallic value: 59 / 255 = 0.23
Use default gloss value: 130 / 255 = 0.509"; >;
Texture2D camoNormalMap < bool exposed = true; string name = "Camouflage Normal Map"; string GroupName = "Repaint Settings.Camouflage Normal"; >;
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
Texture2D crashTileMap < bool exposed = true; string name = "Crash Tile Map"; string desc = "The crash tile map"; string groupName = "Detail Settings"; >;
Texture2D g_heatMap < bool exposed = true; string name = "Part Overheat Map"; string desc = "Per part heat map that shows which areas can get heated, along with how much heating affects it"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HM"; string fileFilter = "*_HM.png;*_HM.tga;*_HM.dds;"; >;
Texture2D g_heatColorGradient < bool exposed = true; string name = "Heat Color Gradient"; string desc = "Color gradient used for coloring parts to represent overheating"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HCG"; string fileFilter = "*_HCG.png;*_HCG.tga;*_HCG.dds;"; >;
Texture2D g_emissiveMap < bool exposed = true; string name = "Emissive map"; string groupName = "Emissive"; >;
Texture2D metallicDetailMap < bool exposed = true; string name = "Metallic Detail Map"; string desc = "The detail map for metallic"; string groupName = "Detail Settings"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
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

sampler g_crashTileSmlSampler = sampler_state
{
    Texture = crashTileMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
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

sampler tintMapSampler = sampler_state
{
    Texture = tintMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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
static const float fxo_table1_3[4] = {
    1.0, 0.09, 1.0, 0.15
};
static const float fxo_table1_4[4] = {
    1.0, 0.2, 1.0, 0.9
};
static const float fxo_table1_5[4] = {
    0.5, 0.2, 0.25, 0.19
};
static const float fxo_table1_6[4] = {
    1.0, -0.1, -0.1, -0.04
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
    float4 excludeMaskAndAOMapSample1 = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float3 sum4 = g_cameraPos.xyz - input.texcoord4.xyz;
    float product6 = length(sum4) * g_cameraPos.w;
    bool condition = g_useDetail && g_maxDetailDistance >= product6;
    uint value8 = uint(min((normalMapSample.z + 0.0625) * 8.0, 7.0));
    float2 product7 = (g_defaultDetail ? g_detailUVTiling.xy : g_tilingRatio) * input.texcoord0;
    uint2 value9 = 65535u & g_detailParams[0].xy;
    uint2 value10 = g_detailParams[0].xy >> uint2(25u, 16u);
    float value11 = f16tof32(value9.y);
    uint value12 = g_defaultDetail ? 0u : value8;
    uint value13 = value12 << 1u;
    uint value14 = (value12 << 1) | 1u;
    bool condition1 = uint(int(value13) % 4) < 1u;
    uint2 detailParams = g_detailParams[int(value13) / 4].xz;
    uint value15 = (!condition1 ? detailParams.y : 0u) | (condition1 ? detailParams.x : 0u);
    uint2 value16 = g_detailParams[int(value14) / 4].yw & uint2(fxo_table1_0[int(value14) % 4]);
    uint value17 = value16.y | value16.x;
    float value18 = f16tof32(value17 & 65535u);
    uint value19 = g_defaultDetail ? 0u : value15 >> 25u;
    float value20 = sin(value18);
    float value21 = cos(value18);
    float2 product8 = product7 * (float(value15 & 65535u) * 0.0009765774);
    float4 defaultMicroDetailAtlasSample = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value21, -value20), product8), dot(float2(value20, value21), product8), float(int(value19))));
    float value22 = sin(value11);
    float value23 = cos(value11);
    float2 product9 = product7 * (float(value9.x) * 0.0009765774);
    float4 defaultMicroDetailAtlasSample1 = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value23, -value22), product9), dot(float2(value22, value23), product9),
        float(int(value10.x))));
    float2 sum9 = input.texcoord0 * tintTiling.xy + tintTiling.zw;
    float sum10 = sum9.x * tintRotation.x - sum9.y * tintRotation.y;
    float dotProduct4 = dot(sum9.yx, tintRotation.xy);
    float4 tintMapXyzw;

    if (UseOldCamoDetail || IsChassis && !UseGMCamoTexture)
    {
        tintMapXyzw = tex2D(tintMapSampler, float2(sum10, dotProduct4));
    }
    else
    {
        tintMapXyzw = tintMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, float2(sum10, dotProduct4));
    }

    float product15 = tintMapXyzw.x * colorTint1.w;
    float product16 = tintMapXyzw.y * colorTint2.w;
    float product17 = tintMapXyzw.z * colorTint3.w;
    float product18 = tintMapXyzw.w * colorTint4.w;
    float3 sum11 = product18 * colorTint4.xyz
        + (product17 * colorTint3.xyz + (product15 * colorTint1.xyz + product16 * colorTint2.xyz));
    float product19 = exclusionMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0).w
        * (UseOldCamoDetail ? 1.7 : 5.0);
    float factor8 = saturate(product19);
    float4 crashTileMapSample = tex2D(g_crashTileSmlSampler, input.texcoord0 * g_crashUVTiling.xy);
    float sum19 = 1.3325 - crashTileMapSample.y * 1.33;
    float value49 = max(excludeMaskAndAOMapSample1.y, 0.5);
    bool condition3 = g_gpuDecalsBlockIndex < 65535u;
    float4 camoEmissionMapSample = camoEmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float2(sum10, dotProduct4));
    float3 product28 = camoEmissionMapSample.xyz * camoEmissionParams.x * camoEmissionMapSample.w;
    float value55 = input10 ? 1.0 : -1.0;
    float2 value56 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);

    output.sv_target0.zw = float2(0.0, (applyOverlay ? value56.y : value56.x) * 0.003921569);
    output.sv_target2.w = 0.0;
    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord5.xy / input.texcoord5.z : 0.0, 0.0, 0.0);

    float value34, value36, product13, product14, factor7, sum12, value41, sum16, value46;
    float3 sum8;
    float4 excludeMaskAndAOMapSample;

    if (!UseOldCamoDetail)
    {
        excludeMaskAndAOMapSample = excludeMaskAndAOMap.SampleBias(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
            input.texcoord0, 2.0);
        value34 = g_useDetail ? 5.0 : 1.5;
        value36 = min(metallicGlossMapSample.z, 0.9999);

        float product12 = excludeMaskAndAOMapSample1.y * excludeMaskAndAOMapSample1.y;

        product13 = product12 * g_repaintGloss.w;
        product14 = product12 * product12;
        factor7 = saturate(excludeMaskAndAOMapSample.w * 2.0 + product19);
        sum12 = factor7 - 0.5;
        value41 = g_useNewWear ? 1.0 : factor8;
        sum16 = value36 - 0.5;
        value46 = min(abs(sum16) * 2.0, 1.0);

        if (UseRepaint)
        {
            sum8 = tex2D(colorIdMapSampler, input.texcoord0).x + float3(-0.2509804, -0.5019608, -0.0);
        }
    }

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

        if (!EnableDirt && !IsChassis || EnableDirt && AlphaTestEnable && IsChassis || !UseOldCamoDetail)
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

    float value6, value7, factor2;
    float2 product2, product4;
    float3 sum3;
    float4 metallicDetailMapSample;

    if (EnableDirt || UseDetailMetallic)
    {
        product2 = input.texcoord0 * g_detailUVTiling.xy;

        if (UseDetailMetallic)
        {
            metallicDetailMapSample = tex2D(metallicDetailMapSampler, product2);

            float2 product3 = g_metallicDetailInfluence * g_metallicDetailParams.xy;

            product4 = product3 * float2(5.0, 0.35);

            if (!IsChassis && (!EnableDirt
                && (UseRepaint || UseOverheatMechanic
                && (GpuDecalsEnable && !UseGMCamoTexture || !GpuDecalsEnable && (AlphaTestEnable || UseGMCamoTexture))
                || !UseOverheatMechanic && (GpuDecalsEnable && !AlphaTestEnable && UseGMCamoTexture || !GpuDecalsEnable
                && !UseGMCamoTexture) || !UseOldCamoDetail) || EnableDirt
                && (UseRepaint && (UseGMCamoTexture
                && (AlphaTestEnable && !UseOldCamoDetail || !AlphaTestEnable && UseOverheatMechanic)
                || !UseGMCamoTexture && (AlphaTestEnable || !UseOldCamoDetail)) || !UseRepaint && UseOldCamoDetail
                || !GpuDecalsEnable)) || IsChassis
                && (UseOverheatMechanic && (AlphaTestEnable || UseOldCamoDetail || UseRepaint && GpuDecalsEnable
                || !UseRepaint && UseGMCamoTexture || EnableDirt) || !UseOverheatMechanic
                && (UseRepaint || GpuDecalsEnable
                && (UseGMCamoTexture && (AlphaTestEnable && !EnableDirt || !AlphaTestEnable && EnableDirt)
                || !UseGMCamoTexture && (AlphaTestEnable || !EnableDirt) || !UseOldCamoDetail) || !GpuDecalsEnable
                && (!AlphaTestEnable || EnableDirt || !UseGMCamoTexture || UseOldCamoDetail))))
            {
                value6 = g_metallicDetailInfluence * 0.11 * g_metallicDetailParams.y;
            }
            else
            {
                value6 = product3.y * 0.11;
            }

            sum3 = metallicDetailMapSample.xyz + float3(0.5, -0.5, -0.5);

            if (UseOldCamoDetail)
            {
                value7 = sqrt(saturate(metallicGlossMapSample.y - 0.22));
                factor2 = saturate((g_metallicDetailParams.z - metallicGlossMapSample.y) * 5.0);
            }
        }
    }

    float metallicDetailMapW, value48, metallicGlossMapY, product5, metallicGlossMapX, factor1;
    float4 glossMetallicMapSample;

    if (UseOldCamoDetail)
    {
        float sum2 = (UseDetailMetallic ? 0.8 : 0.75) - metallicGlossMapSample.x;

        factor1 = saturate(sum2 * (UseDetailMetallic ? 3.0 : 6.3));

        if (UseDetailMetallic)
        {
            value48 = -(metallicDetailMapSample.w * 0.3);
        }
        else
        {
            value48 = -0.15;
        }

        if (UseDetailMetallic)
        {
            metallicGlossMapY = saturate(lerp(metallicGlossMapSample.y, metallicGlossMapSample.y * sum3.x, value7
                * saturate(sum2 * 5.0) * factor2 * product4.x));
            product5 = saturate(1.0 - (metallicGlossMapY - g_metallicDetailParams.w) * 10.0) * factor1;
            metallicGlossMapX = product5 * sum3.y * product4.y + metallicGlossMapSample.x;
        }
    }
    else
    {
        if (UseDetailMetallic)
        {
            metallicDetailMapW = metallicDetailMapSample.w;
        }
        else
        {
            metallicDetailMapW = 0.5;
        }

        if (UseGMCamoTexture)
        {
            glossMetallicMapSample = glossMetallicMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
                float2(sum10, dotProduct4));
        }
    }

    if (!UseDetailMetallic || !UseOldCamoDetail)
    {
        metallicGlossMapY = metallicGlossMapSample.y;
        metallicGlossMapX = metallicGlossMapSample.x;
    }

    float value30, value31, dotProduct2, value26, value32, dotProduct3, value33;

    if (condition)
    {
        float value27, value24, value28, value25;
        float3 defaultMicroDetailAtlasYzw;

        if ((value8 | (g_defaultDetail ? 1u : 0u)) != 0u && value19 != 127u)
        {
            value24 = f16tof32(value17 >> 16u);
            defaultMicroDetailAtlasYzw = defaultMicroDetailAtlasSample.yzw;
            value27 = value20;
            value25 = float(value15 >> 16u & 255u) * 0.003921569;
            value26 = defaultMicroDetailAtlasSample.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample.z
                : defaultMicroDetailAtlasSample.x;
            value28 = value21;
        }
        else
        {
            value24 = 1.0;
            value20 = 0.0;
            defaultMicroDetailAtlasYzw = 0.5;
            value27 = 0.0;
            value25 = 0.0;
            value21 = 1.0;
            value26 = 0.5;
            value28 = 1.0;
        }

        float value29 = metallicGlossMapX >= 0.78 ? 0.0 : 1.0;

        if ((value15 >> 24u & 1u) != 0u)
        {
            float factor3 = saturate((metallicGlossMapX - (g_dirtLevel - 0.1)) * 5.0);
            float sum5 = 1.0 - min(factor3 * factor3 * (3.0 - factor3 * 2.0), 1.0);

            value24 = lerp(value24, f16tof32(value10.y), sum5);
            value21 = lerp(value28, value23, sum5);
            defaultMicroDetailAtlasYzw = lerp(defaultMicroDetailAtlasYzw, defaultMicroDetailAtlasSample1.yzw, sum5);
            value25 = lerp(value25, float(g_detailParams[0].x >> 16u & 255u) * 0.003921569, sum5);
            value26 = lerp(value26, defaultMicroDetailAtlasSample1.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample1.z
                : defaultMicroDetailAtlasSample1.x, sum5);
            value20 = lerp(value27, value22, sum5);
        }

        float ratio1 = 1.0 / (g_glossMax - g_glossMin);
        float2 sum6 = defaultMicroDetailAtlasYzw.xz * 2.0 - 1.0;

        dotProduct2 = dot(float2(value21, -value20), sum6.yx);
        dotProduct3 = dot(float2(value20, value21), sum6.yx);

        float factor4 = saturate((1.0 - metallicGlossMapY - (saturate(1.0 - g_detailMetallicCutoff) - 0.2)) * 2.5);
        float product10 = factor4 * factor4 * (3.0 - factor4 * 2.0);
        float sum7 = 1.0 - metallicGlossMapX;
        float factor5 = saturate((pow(sum7, value24) - g_glossMin) * ratio1);
        float factor6 = saturate(ratio1 * (sum7 - g_glossMin));

        value30 = value25 * (value29 * (product10 * (factor6 * factor6 * (3.0 - factor6 * 2.0))));
        value31 = sqrt(1.0 - min(dot(float2(dotProduct2, dotProduct3), float2(dotProduct2, dotProduct3)), 1.0));
        value32 = value29 * (product10 * (factor5 * factor5 * (3.0 - factor5 * 2.0)));
        value33 = saturate((defaultMicroDetailAtlasYzw.y - 0.5) * 1.5 + 0.5);
    }
    else
    {
        value30 = 0.0;
        value31 = 0.0;
        dotProduct2 = 0.0;
        value26 = 0.0;
        value32 = 0.0;
        dotProduct3 = 0.0;
        value33 = 0.0;
    }

    float sum20 = value32 * (value26 - 0.5) + 0.5;
    float sum21 = value32 * (value33 - 0.5) + 0.5;
    float sum22 = 1.0 - sum20;
    float sum23 = 1.0 - sum21;
    bool3 condition4;
    float dotProduct1, sum27, sum29;

    if (!IsChassis)
    {
        if (GpuDecalsEnable)
        {
            dotProduct1 = dot(sum4, sum4);
        }

        condition4 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;

        if (EnableDirt)
        {
            sum27 = lerp(1.0 - input.texcoord4.w, 1.0, g_dirtWetParams.y);
            sum29 = 1.0 - saturate((input.texcoord4.w - g_dirtWetParams.x) / min(g_dirtWetParams.x, 1.0));
        }
    }

    float blended, value53, sum28, factor10, dotProduct8;
    float2 sum30;
    float4 staticDirtNormalMapSample;

    if (EnableDirt)
    {
        float2 product27 = product2 * 0.5;

        staticDirtNormalMapSample = tex2D(g_globalDirtNormalSmlSampler,
            float2(dot(product27, float2(0.866, -0.5)), dot(product27, float2(0.5, 0.866))));
        blended = lerp(saturate(g_dirtWetParams.w * 2.0), saturate(g_dirtWetParams.w * 2.0 - 1.0), input.texcoord4.w);
        sum28 = 1.0 - excludeMaskAndAOMapSample1.z;
        factor10 = saturate(1.0 - (input.texcoord4.y - g_waterLevelWS) * 5.0);
        sum30 = staticDirtNormalMapSample.xy * 2.0 - 1.0;
        dotProduct8 = dot(sum30, sum30);

        if (IsChassis)
        {
            value53 = min(g_dirtWetParams.y, 0.3);
            sum27 = value53 * 0.19999999 + 0.8;
        }
    }

    float product23, dotProduct7, factor9, factor14, product24, product25, product26;
    float2 sum35;
    float3 value40;

    if (!UseOldCamoDetail)
    {
        float value35 = g_useDetail ? value33 : metallicDetailMapW;
        float product11 = value34 * value35;
        float value37;

        if (UseDetailMetallic)
        {
            value37 = saturate(product11);
        }
        else
        {
            value37 = min(product11, 1.0);
        }

        float value38 = g_useNewWear ? lerp(1.0 - value35, factor7, abs(sum12) * 2.0) : factor8;

        product23 = value38 * product15;
        product24 = value38 * product16;
        product25 = value38 * product17;
        product26 = value38 * product18;
        dotProduct7 = dot(float4(product23, product24, product25, product26), float4(1.0, 1.0, 1.0, 1.0));
        factor9 = saturate(1.0 - dotProduct7);

        float value57 = g_useDetail ? saturate((value35 - 0.5) * value34 + 0.5) : 1.0 - value37;

        if (g_useNewWear)
        {
            float sum31 = g_repaintMetallic.w - 0.5;
            float factor11 = saturate(sum31 * 2.0);
            float product30 = -(factor11 * factor11 * (3.0 - factor11 * 2.0)) * product14;
            float sum32 = product30 + value36;
            float value58;

            if (!IsChassis)
            {
                value58 = saturate(excludeMaskAndAOMapSample.w * 5.0 + value36);
            }
            else
            {
                value58 = saturate(value36 * 3.0);
            }

            float factor12 = saturate(((1.0 - g_repaintMetallic.w) * excludeMaskAndAOMapSample1.y - 0.4) * 10.000001);
            float blended1 = lerp(saturate(sum32 / (product30 + 1.0)), value58, factor12 * factor12
                * (3.0 - factor12 * 2.0));
            float sum33 = blended1 - 0.5;

            factor14 = lerp(1.0 - value57, blended1, min(abs(sum33) * 2.0, 1.0));
        }
        else
        {
            float product31 = product14 * -g_repaintMetallic.w;
            float factor13 = saturate((product31 + value36) / (product31 + 1.0));
            float sum34 = factor13 - 0.5;

            factor14 = saturate(lerp(g_repaintDetailFactor * (value57 - 0.5) + 0.5, factor13, abs(sum34) * 2.0));
        }

        sum35 = factor14 * float2(-0.509, -0.23) + metallicGlossMapSample.xy;

        if (!IsChassis)
        {
            if (g_useNMCamoTexture)
            {
                float2 sum13 = camoNormalMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, float2(sum10, dotProduct4)).xy
                    * 2.0 - 1.0;
                float dotProduct5 = dot(float2(tintRotation.x, tintRotation.y * -1.0), sum13);
                float dotProduct6 = dot(tintRotation.yx, sum13);
                float value39 = sqrt(1.0
                    - min(dot(float2(dotProduct5, dotProduct6), float2(dotProduct5, dotProduct6)), 1.0));
                float product20 = value38 * camoNormalStrength;
                float product21 = -sum1 * dotProduct6;
                float sum14 = dotProduct5 * value + sum * dotProduct6;
                float sum15 = sum1 * dotProduct5 + value * dotProduct6;
                float product22 = sum * dotProduct5;

                value40 = normalize(lerp(float3(sum, sum1, value),
                    normalize(float3(value39 * sum + sum14, value39 * sum1 + sum15, value39 * value
                    + (product21 - product22 * 1.0))), product20));
            }
            else
            {
                value40 = float3(sum, sum1, value);
            }

            sum = value40.x;
            sum1 = value40.y;
            value = value40.z;
        }
    }

    float sum24 = dotProduct2 * value + dotProduct3 * sum;
    float sum25 = sum1 * dotProduct2 + dotProduct3 * value;
    float value50;

    if (IsChassis || UseOldCamoDetail)
    {
        value50 = dotProduct3 * -sum1;
    }
    else
    {
        value50 = dotProduct2 * -value40.x;
    }

    float value51;

    if (IsChassis || UseOldCamoDetail)
    {
        value51 = sum * dotProduct2;
    }
    else
    {
        value51 = value40.y * dotProduct3;
    }

    float sum26 = value50 - value51 * 1.0;
    float3 value52 = condition
        ? normalize(lerp(float3(sum, sum1, value),
        normalize(float3(value31 * sum + sum24, value31 * sum1 + sum25, value31 * value + sum26)), value30))
        : float3(sum, sum1, value);
    float sum37;
    float3 blended3;

    if (!UseOldCamoDetail)
    {
        float value43, glossMetallicMapX, value44, value45, value42;

        if (!UseGMCamoTexture)
        {
            bool condition2 = dotProduct7 < 0.0001;

            value42 = condition2 ? product23 : product23 / dotProduct7;
            value43 = condition2 ? product24 : product24 / dotProduct7;
            value44 = condition2 ? product25 : product25 / dotProduct7;
            value45 = condition2 ? product26 : product26 / dotProduct7;
        }
        else
        {
            glossMetallicMapX = glossMetallicMapSample.x;
        }

        float glossMetallicMapY;

        if (!UseGMCamoTexture)
        {
            glossMetallicMapX = dot(float4(value42 * glossCamo.x, value43 * glossCamo.y, value44 * glossCamo.z, value45
                * glossCamo.w), float4(1.0, 1.0, 1.0, 1.0));
        }
        else
        {
            glossMetallicMapY = glossMetallicMapSample.y;
        }

        if (!UseGMCamoTexture)
        {
            glossMetallicMapY = dot(float4(value42 * metallicCamo.x, value43 * metallicCamo.y, value44
                * metallicCamo.z, value45 * metallicCamo.w), float4(1.0, 1.0, 1.0, 1.0));
        }

        float sum17;

        if (!UseDetailMetallic)
        {
            sum17 = value46 * sum16 + 0.5;
        }
        else
        {
            sum17 = lerp(metallicDetailMapSample.w, value36, value46);
        }

        float3 sum18 = sum17 * ((dot(diffuseMapSample.xyz, float3(0.3, 0.6, 0.1)) - diffuseMapSample.xyz) * 0.6)
            + diffuseMapSample.xyz;
        float value47;

        if (UseDetailMetallic)
        {
            value47 = saturate(lerp(g_repaintDetailFactor * (metallicDetailMapSample.w - 0.5) + 0.5, value36, value46));
        }
        else
        {
            value47 = max(sum17, 0.0);
        }

        float3 sum41 = diffuseMapSample.xyz - g_baseColor.xyz * value47;
        float3 value62 = g_useNewWear ? 0.0 : sum41 * 1.8;
        float sum42 = 1.0 - value47;
        bool2 condition6;
        float3 value59;

        if (UseRepaint)
        {
            float3 product32 = factor14 * (abs(sum8) * abs(sum8) < 0.01 ? 1.0 : 0.0);
            bool4 condition5 = product32.xyzy < product32.zzxx;

            condition6 = condition5.yw && condition5.xz;
            value59 = condition6.x ? g_repaintColor1.xyz : condition6.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        }
        else
        {
            value59 = g_baseColor.xyz;
        }

        float value60;

        if (UseRepaint)
        {
            value60 = condition6.x ? g_repaintGloss.x : condition6.y ? g_repaintGloss.y : g_repaintGloss.z;
        }
        else
        {
            value60 = 0.509;
        }

        float value61;

        if (UseRepaint)
        {
            value61 = condition6.x ? g_repaintMetallic.x : condition6.y ? g_repaintMetallic.y : g_repaintMetallic.z;
        }
        else
        {
            value61 = 0.23;
        }

        float3 sum36 = factor9 * (value59 - sum11 * value41) + value41 * sum11;

        metallicGlossMapX = lerp(glossMetallicMapX, value60, factor9) * factor14 + sum35.x;
        metallicGlossMapY = lerp(glossMetallicMapY, value61, factor9) * factor14 + sum35.y;
        blended3 = lerp(g_useNewWear ? sum18 : rcp(sum42) * sum41,
            lerp(sum36, dot(sum36, float3(0.3333, 0.3333, 0.3333)) + value62, product13), factor14);

        if (UseDetailMetallic)
        {
            float2 factor15 = saturate((0.8 - metallicGlossMapX) * float2(5.0, 3.0));
            float product33 = sqrt(saturate(metallicGlossMapY - 0.22)) * factor15.x;

            metallicGlossMapY = saturate(lerp(metallicGlossMapY, metallicGlossMapY * sum3.x, product33
                * saturate((g_metallicDetailParams.z - metallicGlossMapY) * 5.0) * product4.x));
            product5 = saturate(1.0 - (metallicGlossMapY - g_metallicDetailParams.w) * 10.0) * factor15.y;
            sum37 = product5 * sum3.y * product4.y + metallicGlossMapX;
        }
    }
    else if (UseDetailMetallic)
    {
        sum37 = metallicGlossMapX;
    }

    float product34;

    if (UseDetailMetallic)
    {
        product34 = product5 * sum3.z * value6;
    }

    float value54;

    if (EnableDirt)
    {
        if (!IsChassis)
        {
            value53 = g_dirtWetParams.y;
        }

        if (!IsChassis && GpuDecalsEnable || IsChassis && UseDetailMetallic && UseRepaint
            && (GpuDecalsEnable && (UseOldCamoDetail
            && (AlphaTestEnable && UseOverheatMechanic || !AlphaTestEnable && UseGMCamoTexture && !UseOverheatMechanic)
            || !UseOldCamoDetail && !UseGMCamoTexture) || !GpuDecalsEnable
            && (AlphaTestEnable && (UseGMCamoTexture && !UseOverheatMechanic || !UseGMCamoTexture && UseOldCamoDetail)
            || !AlphaTestEnable && (UseGMCamoTexture && UseOverheatMechanic || !UseOldCamoDetail))))
        {
            value54 = 20.0;
        }
        else if (!IsChassis)
        {
            value54 = sum27;
            sum27 = 20.0;
        }
    }

    float product29;
    float3 heatColorGradientXyz;

    if (UseOverheatMechanic)
    {
        product29 = g_heatMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0).x * g_heatPercentage;

        if (GpuDecalsEnable && !IsChassis)
        {
            heatColorGradientXyz = g_heatColorGradient.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float2(product29, 0.5), 0.0).xyz;
        }
        else
        {
            heatColorGradientXyz = tex2Dlod(g_heatColorGradientSampler, float4(float2(product29, 0.5), 0.0, 0.0)).xyz;
        }
    }

    if (UseDetailMetallic && !UseOldCamoDetail)
    {
        metallicGlossMapX = sum37;
    }

    float sum38 = fxo_table1_3[g_crashPresetIdx] * ((0.05 - metallicGlossMapY) * sum19) + metallicGlossMapY;
    float sum39 = fxo_table1_4[g_crashPresetIdx] * ((0.1 - metallicGlossMapX) * sum19) + metallicGlossMapX;
    float sum40 = 1.0 - sum39;
    float blended2 = condition ? (0.5 < sum39 ? 1.0 - sum23 * sum40 * 2.0 : sum21 * (sum39 * 2.0)) : sum39;

    if (UseOldCamoDetail)
    {
        float3 diffuseMapXyz;

        if (UseDetailMetallic)
        {
            diffuseMapXyz = product34 + diffuseMapSample.xyz;
        }
        else
        {
            diffuseMapXyz = diffuseMapSample.xyz;
        }

        if (UseDetailMetallic)
        {
            factor1 = saturate((0.75 - sum37) * 6.3);
        }

        factor14 = saturate((factor8 * (saturate((0.28 - metallicGlossMapY) * 25.0) * factor1) + value48) * 1.3);
        blended3 = lerp(diffuseMapXyz, sum11, factor14
            * dot(float4(product15, product16, product17, product18), float4(1.0, 1.0, 1.0, 1.0)));
    }
    else if (UseDetailMetallic)
    {
        blended3 += product34;
    }

    float3 sum43 = lerp(blended3, dot(blended3, float3(0.3, 0.59, 0.11)), fxo_table1_5[g_crashPresetIdx])
        * crashTileMapSample.xyz + saturate(sum19 * metallicGlossMapY - 0.1) * fxo_table1_6[g_crashPresetIdx];
    float3 sum44 = 1.0 - sum43;
    float3 product35 = condition ? (0.5 < sum43 ? 1.0 - sum44 * sum22 * 2.0 : sum20 * (sum43 * 2.0)) : sum43;
    float value72, value74, value77;
    float2 value76;
    float3 value79, value81, value83, value90, sum81;

    if (GpuDecalsEnable && !IsChassis)
    {
        float3 value75;

        if (condition3)
        {
            float3 gradientX = ddx(input.texcoord4.xyz);
            float3 gradientY = ddy(input.texcoord4.xyz);
            float3 transformed = mul(float4(input.texcoord4.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 product36 = g_screen.xy * 0.03125;
            float sum45 = length(input.texcoord4.xyz - g_cameraPos.xyz) / g_gpuDecalsClusterizationFarPlane * 42.0
                + 1.0;
            float2 value63 = floor(product36 * (transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5));
            float2 value64 = float2(uint2(ceil(product36)));
            uint value65 = uint(floor(log2(sum45) * 2.948621) * value64.x * value64.y
                + (value63.y * value64.x + value63.x));
            uint value66 = value65 << 6u;
            uint value67 = g_gpuDecalsBlockCapacity * g_gpuDecalsBlockIndex;
            uint value68 = g_gpuDecalsBlockIndex * g_gpuDecalsBlockCapacity + g_gpuDecalsBlockCapacity;
            bool condition7 = 50.0 >= product6 && g_lightingQuality < 2;
            uint gpuDecalsClustersCounters = g_gpuDecalsClustersCounters[value65];
            uint value69 = min(gpuDecalsClustersCounters & 65535u, 64u);
            int value70 = int(value69) - int(gpuDecalsClustersCounters >> 16u);
            float3 sum46 = gradientX + input.texcoord4.xyz;
            float3 sum47 = gradientY + input.texcoord4.xyz;
            float value71 = rsqrt(dotProduct1);
            float3 direction = normalize(sum4);
            float sum48 = 32.0 - saturate(exp2(rcp(value71) * g_lodCameraPos.w * 0.1249951) - 1.0) * 28.0;

            value72 = 0.0;

            float value73 = 0.0;

            value74 = 0.0;
            value75 = 0.0;
            value76 = 0.0;

            float value78 = 0.0;

            value79 = 0.0;

            float value80 = 0.0;

            value81 = 0.0;

            float value82 = 0.0;

            value83 = 0.0;

            float value84 = 0.0;
            float2 value85 = 0.0;
            float value87 = 0.0;
            float3 value88 = 0.0;
            float value89 = 0.0;

            value90 = 0.0;

            float value91 = 0.0;
            uint index = 0u;

            value77 = 0.0;

            float value86 = 0.0;

            [loop]
            for (uint index1 = 0u; index1 < value69; index1++)
            {
                bool condition8 = (index1 & 1u) != 0u;

                index = condition8 ? index : g_gpuDecalsClusters[value66 + index1 >> 1u];

                uint value92 = condition8 ? index >> 16u : index & 65535u;

                if (value92 >= value68 || value92 < value67)
                {
                    continue;
                }

                float4 rotation = g_gpuDecalsTransformBuffer[value92].rotation;
                uint tintColor = g_gpuDecalsGeneralBuffer[value92].tintColor;
                float lifetime = g_gpuDecalsGeneralBuffer[value92].lifetime;
                float4 product37 = rotation * rotation.xyyx;
                float2 product38 = rotation.zw * rotation.xy;
                float2 sum51 = product37.yw + product37.xz;
                float2 sum52 = sum51 * 2.0 * float2(-1.0, 1.0) + float2(1.0, 0.0);
                float3 position = g_gpuDecalsTransformBuffer[value92].position.xyz;
                float3 scale = g_gpuDecalsTransformBuffer[value92].scale.xyz;
                uint mask = g_gpuDecalsGeneralBuffer[value92].mask;
                float3 product40 = rotation.yzw * rotation.xzz;
                float sum53 = product40.z + product40.x;
                float2 product39 = rotation.xy * rotation.z;
                float sum49 = product39.x - product38.y;
                float sum50 = sum49 * 2.0;

                if (dot(input.texcoord1, float3(-sum50, -sum52.yx)) < g_gpuDecalsGeneralBuffer[value92].cutoff)
                {
                    continue;
                }

                float sum54 = product39.y - product37.w;
                float sum55 = rotation.x * rotation.y - product40.z;
                float sum56 = product38.y + product38.x;
                float3 ratio2 = 2.0 / scale;
                float product42 = ratio2.x * (sum55 * 2.0);
                float product43 = ratio2.x * (sum56 * 2.0);
                float product44 = ratio2.y * (sum53 * 2.0);
                float2 product41 = ratio2.xy * (1.0 - (rotation.yx * rotation.yx + product40.y) * 2.0);
                float product45 = ratio2.y * (sum54 * 2.0);
                float product46 = ratio2.z * sum50;
                float2 product47 = ratio2.z * sum52;
                float dotProduct9 = dot(float3(product41.x, product42, product43), position);
                float dotProduct10 = dot(float3(product44, product41.y, product45), position);
                float dotProduct11 = dot(float3(product46, product47.yx), position);
                bool value96;
                float value98, sum59, value100, value97, sum58, value99;

                if ((mask & 0x2000000u) != 0u)
                {
                    float dotProduct12 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product41.x, product42, product43, -dotProduct9));
                    float dotProduct13 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product44, product41.y, product45, -dotProduct10));
                    float dotProduct14 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product46, product47.yx, -dotProduct11));
                    bool condition9 = abs(dotProduct13) < abs(dotProduct12);
                    float value93 = condition9 ? rcp(abs(dotProduct12)) * dotProduct13 : abs(dotProduct12)
                        * rcp(dotProduct13);
                    float sum57 = 1.0584 - abs(value93) * 0.273;

                    sum58 = dotProduct14 * 0.5 + 0.5;
                    sum59 = 0.5 - (condition9 ? value93 * sum57 : (0.0 < dotProduct13 ? 1.5707963 : -1.5707963)
                        - value93 * sum57) * 0.15915495;

                    float dotProduct15 = dot(float4(sum46, 1.0),
                        float4(product41.x, product42, product43, -dotProduct9));
                    float dotProduct16 = dot(float4(sum46, 1.0),
                        float4(product44, product41.y, product45, -dotProduct10));
                    float dotProduct17 = dot(float4(sum47, 1.0),
                        float4(product41.x, product42, product43, -dotProduct9));
                    float dotProduct18 = dot(float4(sum47, 1.0),
                        float4(product44, product41.y, product45, -dotProduct10));
                    bool condition10 = abs(dotProduct16) < abs(dotProduct15);
                    float value94 = condition10 ? dotProduct16 * rcp(abs(dotProduct15)) : abs(dotProduct15)
                        * rcp(dotProduct16);
                    float sum60 = 1.0584 - abs(value94) * 0.273;
                    bool condition11 = abs(dotProduct18) < abs(dotProduct17);
                    float value95 = condition11 ? rcp(abs(dotProduct17)) * dotProduct18 : abs(dotProduct17)
                        * rcp(dotProduct18);
                    float sum61 = 1.0584 - abs(value95) * 0.273;

                    value96 = 1.0 < dotProduct12 * dotProduct12 + dotProduct13 * dotProduct13
                        || 1.0 < abs(dotProduct14);
                    value98 = 0.5 - (condition10 ? value94 * sum60 : (0.0 < dotProduct16 ? 1.5707963 : -1.5707963)
                        - value94 * sum60) * 0.15915495 - sum59;
                    value100 = (condition11 ? value95 * sum61 : (0.0 < dotProduct18 ? 1.5707963 : -1.5707963) - value95
                        * sum61) * -0.15915495 - sum59 + 0.5;
                    value97 = dot(float4(sum46, 1.0), float4(product46, product47.yx, -dotProduct11)) * 0.5 + 0.5
                        - sum58;
                    value99 = dot(float4(sum47, 1.0), float4(product46, product47.yx, -dotProduct11)) * 0.5 - sum58
                        + 0.5;
                }
                else
                {
                    float dotProduct19 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product41.x, product42, product43, -dotProduct9));
                    float dotProduct20 = dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product44, product41.y, product45, -dotProduct10));

                    value96 = 1.0 < abs(dot(float4(input.texcoord4.xyz, 1.0),
                        float4(product46, product47.yx, -dotProduct11))) || 1.0 < abs(dotProduct20)
                        || 1.0 < abs(dotProduct19);
                    value98 = dot(gradientX, float3(product44, product41.y, product45)) * -0.5;
                    sum58 = dotProduct19 * 0.5 + 0.5;
                    sum59 = 0.5 - dotProduct20 * 0.5;
                    value100 = dot(gradientY, float3(product44, product41.y, product45)) * -0.5;
                    value97 = dot(gradientX, float3(product41.x, product42, product43)) * 0.5;
                    value99 = dot(gradientY, float3(product41.x, product42, product43)) * 0.5;
                }

                if (value96)
                {
                    continue;
                }

                bool2 condition12 = (mask & uint2(0x1f00000u, 0x20000u)) != 0u;
                float value102;
                uint value103;
                uint2 value101;

                if (condition12.x)
                {
                    value101 = g_gpuDecalsAnimationBuffer[value92].grid;
                    value102 = g_gpuDecalsAnimationBuffer[value92].duration;
                    value103 = g_gpuDecalsAnimationBuffer[value92].count;
                }
                else
                {
                    value101 = 0u;
                    value102 = 0.0;
                    value103 = 0u;
                }

                bool condition13 = condition7 && condition12.y;
                float3 direction1, value104;

                if (condition13)
                {
                    float3 ratio3 = (value100 * gradientX - gradientY * value98)
                        / (value97 * value100 - value98 * value99);

                    direction1 = normalize(ratio3.zxy - input.texcoord1.zxy * dot(input.texcoord1.zxy, ratio3.zxy));
                    value104 = direction1 * input.texcoord1 - direction1.yzx * input.texcoord1.zxy;
                }
                else
                {
                    direction1 = 0.0;
                    value104 = 0.0;
                }

                float4 albedoTC = g_gpuDecalsAtlasBuffer[value92].albedoTC;
                float4 glossMetallicTC = g_gpuDecalsAtlasBuffer[value92].glossMetallicTC;

                if (condition13)
                {
                    float3 direction2 = normalize(float3(dot(direction1.yzx, direction), dot(value104.zxy, direction),
                        dot(input.texcoord1, direction)));
                    float amplitude = g_gpuDecalsParallaxBuffer[value92].amplitude;
                    float offset = g_gpuDecalsParallaxBuffer[value92].offset;
                    float ratio4 = rcp(max(direction2.z, 0.4));
                    float product48 = scale.z * (amplitude * (ratio4 * direction2.x));
                    float product49 = scale.z * (amplitude * (ratio4 * -direction2.y));
                    float2 sum62 = offset + float2(1.0, -0.5);
                    float2 sum63 = albedoTC.zw - albedoTC.xy;
                    float2 product50 = length(float2(product48, product49)) * sum62.x * sum63 * 4096.0;
                    float product51 = value97 * sum63.x * 4096.0;
                    float product52 = value98 * sum63.y * 4096.0;
                    float product53 = value99 * sum63.x * 4096.0;
                    float product54 = value100 * sum63.y * 4096.0;
                    float dotProduct21 = dot(float2(product51, product52), float2(product51, product52));
                    float dotProduct22 = dot(float2(product53, product54), float2(product53, product54));
                    float value105 = max(log2(max(dotProduct21, dotProduct22)) * 0.5,
                        log2(max(max(product50.y, product50.x), 1.0)));
                    float sum64 = product48 * sum62.y + sum58;
                    float sum65 = product49 * sum62.y + sum59;

                    if (g_gpuDecalsAlbedoAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(lerp(albedoTC.x, albedoTC.z, saturate(sum64)),
                        lerp(albedoTC.y, albedoTC.w, saturate(sum65))), value105).w < 0.001)
                    {
                        continue;
                    }

                    float ratio5 = lifetime / value102;
                    float2 value106 = float2(value101);
                    float2 ratio6 = rcp(value106);
                    bool condition14 = value103 == 0u || uint(ratio5) < value103;
                    float product55 = value106.x * frac(ratio5);
                    uint value107 = uint(condition14 ? floor(value106.y * product55)
                        : float(value101.x * value101.y + 0xffffffffu));
                    float2 sum66 = glossMetallicTC.zw - glossMetallicTC.xy;
                    float2 product56 = ratio6 * sum66;
                    float sum67 = float(value107 % value101.x) * product56.x + glossMetallicTC.x;
                    float sum68 = float(value107 / value101.x) * product56.y + glossMetallicTC.y;
                    float2 product57 = sum66 * ratio6;
                    float4 value108 = (mask & 0x400000u) != 0u
                        ? float4(sum67, sum68, product57.x + sum67, product57.y + sum68) : glossMetallicTC;
                    float blended4 = lerp(sum48, 4.0, saturate(direction2.z));
                    float ratio7 = 1.0 / blended4;
                    float sum69 = product48 * offset + sum58;
                    float sum70 = product49 * offset + sum59;
                    float2 sum71 = value108.zw - value108.xy;
                    float product58 = value97 * sum71.x * 4096.0;
                    float product59 = value98 * sum71.y * 4096.0;
                    float product60 = value99 * sum71.x * 4096.0;
                    float product61 = value100 * sum71.y * 4096.0;
                    float product62 = log2(max(dot(float2(product58, product59), float2(product58, product59)),
                        dot(float2(product60, product61), float2(product60, product61)))) * 0.5;
                    float value109 = 1.0;
                    float gpuDecalsGlossMetallicAtlasW = g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(lerp(value108.x, value108.z, saturate(sum69)), lerp(value108.y, value108.w, saturate(sum70))), product62).w;

                    [loop]
                    for (int index2 = 0; float(index2) < blended4 && gpuDecalsGlossMetallicAtlasW < value109; index2++)
                    {
                        sum69 -= product48 * ratio7;
                        sum70 -= product49 * ratio7;
                        value109 -= ratio7;
                        gpuDecalsGlossMetallicAtlasW = g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(lerp(value108.x, value108.z, saturate(sum69)), lerp(value108.y, value108.w, saturate(sum70))), product62).w;
                    }

                    float sum72 = product49 * ratio7 + sum70;
                    float blended5 = lerp(value108.x, value108.z, product48 * ratio7 + sum69);
                    float sum73 = gpuDecalsGlossMetallicAtlasW - value109;
                    float ratio8 = sum73 / (ratio7 + value109
                        - g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(blended5, lerp(value108.y, value108.w, sum72)), product62).w + sum73);

                    sum59 = saturate(ratio8 * (ratio7 * product49) + sum70);
                    sum58 = saturate(ratio8 * (ratio7 * product48) + sum69);
                }

                float value112, value115, value116, value113, value114, value117;

                if (condition12.x)
                {
                    float ratio9 = lifetime / value102;
                    float2 value110 = float2(value101);
                    float2 ratio10 = rcp(value110);
                    bool condition15 = value103 == 0u || uint(ratio9) < value103;
                    float product63 = value110.x * frac(ratio9);
                    uint value111 = uint(condition15 ? floor(value110.y * product63)
                        : float(value101.x * value101.y + 0xffffffffu));

                    value112 = ratio10.x * (float(value111 % value101.x) + sum58);
                    value115 = ratio10.y * value100;
                    value116 = ratio10.x * value97;
                    value113 = ratio10.y * (float(value111 / value101.x) + sum59);
                    value114 = ratio10.x * value99;
                    value117 = ratio10.y * value98;
                }
                else
                {
                    value112 = sum58;
                    value115 = value100;
                    value116 = value97;
                    value113 = sum59;
                    value114 = value99;
                    value117 = value98;
                }

                bool condition16 = (mask & 0x100000u) != 0u;
                float value118 = condition16 ? value112 : sum58;
                float value119 = condition16 ? value113 : sum59;
                float value120 = condition16 ? value116 : value97;
                float value121 = condition16 ? value117 : value98;
                float value122 = condition16 ? value114 : value99;
                float value123 = condition16 ? value115 : value100;

                if (!condition13)
                {
                    float2 sum74 = albedoTC.zw - albedoTC.xy;
                    float product64 = value120 * sum74.x * 4096.0;
                    float product65 = value121 * sum74.y * 4096.0;
                    float product66 = value122 * sum74.x * 4096.0;
                    float product67 = value123 * sum74.y * 4096.0;
                    float product68 = log2(max(dot(float2(product64, product65), float2(product64, product65)),
                        dot(float2(product66, product67), float2(product66, product67)))) * 0.5;

                    if (g_gpuDecalsAlbedoAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(lerp(albedoTC.x, albedoTC.z, saturate(value118)),
                        lerp(albedoTC.y, albedoTC.w, saturate(value119))), product68).w < 0.001)
                    {
                        continue;
                    }
                }

                float2 sum75 = albedoTC.zw - albedoTC.xy;
                float blended6 = lerp(albedoTC.x, albedoTC.z, value118);
                float4 gpuDecalsAlbedoAtlasSample = tex2Dgrad(g_gpuDecalsAlbedoAtlasSampler,
                    float2(blended6, lerp(albedoTC.y, albedoTC.w, value119)),
                    float2(sum75.x * value120, sum75.y * value121), float2(sum75.x * value122, sum75.y * value123));
                float product69 = gpuDecalsAlbedoAtlasSample.w * float(tintColor >> 24u);

                if (product69 < 0.255)
                {
                    continue;
                }

                float2 product70 = gpuDecalsAlbedoAtlasSample.xy * float2(tintColor >> uint2(16u, 8u) & 255u);
                float product71 = gpuDecalsAlbedoAtlasSample.z * float(tintColor & 255u);
                float product72 = product69 * 0.003921569;
                bool4 condition17 = (mask & uint4(2u, 28u, 32u, 0xc0000u)) != 0u;
                float value125, value126, value127;

                if (condition17.x)
                {
                    float4 normalTC = g_gpuDecalsAtlasBuffer[value92].normalTC;

                    if (!condition13)
                    {
                        float3 ratio11 = (value100 * gradientX - gradientY * value98)
                            / (value97 * value100 - value98 * value99);

                        direction1 = normalize(ratio11.zxy - input.texcoord1.zxy
                            * dot(input.texcoord1.zxy, ratio11.zxy));
                        value104 = direction1 * input.texcoord1 - direction1.yzx * input.texcoord1.zxy;
                    }

                    bool condition18 = (mask & 0x200000u) != 0u;
                    float2 sum76 = normalTC.zw - normalTC.xy;
                    float blended7 = lerp(normalTC.x, normalTC.z, condition18 ? value112 : sum58);
                    float blended8 = lerp(normalTC.y, normalTC.w, condition18 ? value113 : sum59);
                    float product73 = (condition18 ? value116 : value97) * sum76.x * 4096.0;
                    float product74 = (condition18 ? value117 : value98) * sum76.y * 4096.0;
                    float product75 = (condition18 ? value114 : value99) * sum76.x * 4096.0;
                    float product76 = (condition18 ? value115 : value100) * sum76.y * 4096.0;
                    float dotProduct23 = dot(float2(product73, product74), float2(product73, product74));
                    float2 sum77 = g_gpuDecalsNormalAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                        float2(blended7, blended8),
                        log2(max(dotProduct23, dot(float2(product75, product76), float2(product75, product76))))
                        * 0.5).yw * 2.0 - 1.0;
                    float value124 = sqrt(1.0 - min(dot(sum77.yx, sum77.yx), 1.0));
                    float3 direction3 = normalize(float3(dot(float3(sum77.yx, value124),
                        float3(direction1.y, value104.z, input.texcoord1.x)),
                        dot(float3(sum77.yx, value124), float3(direction1.z, value104.x, input.texcoord1.y)),
                        dot(float3(sum77.yx, value124), float3(direction1.x, value104.y, input.texcoord1.z))));

                    value125 = dot(input.texcoord2, direction3);
                    value126 = dot(input.texcoord3, direction3);
                    value127 = dot(input.texcoord1, direction3);
                }
                else
                {
                    value125 = 0.0;
                    value126 = 0.0;
                    value127 = 0.0;
                }

                float3 gpuDecalsGlossMetallicAtlasXyz;

                if (condition17.y)
                {
                    bool condition19 = (mask & 0x400000u) != 0u;
                    float2 sum78 = glossMetallicTC.zw - glossMetallicTC.xy;
                    float blended9 = lerp(glossMetallicTC.x, glossMetallicTC.z, condition19 ? value112 : sum58);
                    float blended10 = lerp(glossMetallicTC.y, glossMetallicTC.w, condition19 ? value113 : sum59);
                    float product77 = (condition19 ? value116 : value97) * sum78.x * 4096.0;
                    float product78 = (condition19 ? value117 : value98) * sum78.y * 4096.0;
                    float product79 = (condition19 ? value114 : value99) * sum78.x * 4096.0;
                    float product80 = (condition19 ? value115 : value100) * sum78.y * 4096.0;

                    gpuDecalsGlossMetallicAtlasXyz = g_gpuDecalsGlossMetallicAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(blended9, blended10), log2(max(dot(float2(product77, product78), float2(product77, product78)), dot(float2(product79, product80), float2(product79, product80)))) * 0.5).xyz;
                }
                else
                {
                    gpuDecalsGlossMetallicAtlasXyz = 0.0;
                }

                float3 value130;

                if (condition17.w && condition17.z)
                {
                    float power = g_gpuDecalsEmissionBuffer[value92].power;
                    float attenuationFactor = g_gpuDecalsEmissionBuffer[value92].attenuationFactor;
                    uint gradientIdx = g_gpuDecalsEmissionBuffer[value92].gradientIdx;
                    bool condition20 = attenuationFactor < 0.0;
                    float value128 = exp2(lifetime * attenuationFactor * 1.442695);
                    float value129 = condition20 ? 1.0 - min(value128, 1.0)
                        : min(exp2(lifetime * -attenuationFactor * 1.442695), 1.0);

                    if ((mask & 0x40000u) != 0u)
                    {
                        float4 emissiveTC = g_gpuDecalsAtlasBuffer[value92].emissiveTC;
                        bool condition21 = (mask & 0x800000u) != 0u;
                        float2 sum79 = emissiveTC.zw - emissiveTC.xy;
                        float blended11 = lerp(emissiveTC.x, emissiveTC.z, condition21 ? value112 : sum58);
                        float blended12 = lerp(emissiveTC.y, emissiveTC.w, condition21 ? value113 : sum59);
                        float product81 = (condition21 ? value116 : value97) * sum79.x * 4096.0;
                        float product82 = (condition21 ? value117 : value98) * sum79.y * 4096.0;
                        float product83 = (condition21 ? value114 : value99) * sum79.x * 4096.0;
                        float product84 = (condition21 ? value115 : value100) * sum79.y * 4096.0;
                        float4 gpuDecalsEmissiveAtlasSample = g_gpuDecalsEmissiveAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(blended11, blended12), log2(max(dot(float2(product83, product84), float2(product83, product84)), dot(float2(product81, product82), float2(product81, product82)))) * 0.5);

                        value130 = value129 * (power
                            * (gpuDecalsEmissiveAtlasSample.w * gpuDecalsEmissiveAtlasSample.xyz));
                    }
                    else if ((mask & 0x80000u) != 0u)
                    {
                        float4 temperatureTC = g_gpuDecalsAtlasBuffer[value92].temperatureTC;
                        bool condition22 = (mask & 0x1000000u) != 0u;
                        float2 sum80 = temperatureTC.zw - temperatureTC.xy;
                        float blended13 = lerp(temperatureTC.x, temperatureTC.z, condition22 ? value112 : sum58);
                        float blended14 = lerp(temperatureTC.y, temperatureTC.w, condition22 ? value113 : sum59);
                        float product85 = (condition22 ? value116 : value97) * sum80.x * 4096.0;
                        float product86 = (condition22 ? value117 : value98) * sum80.y * 4096.0;
                        float product87 = sum80.x * (condition22 ? value114 : value99) * 4096.0;
                        float product88 = sum80.y * (condition22 ? value115 : value100) * 4096.0;
                        float4 gpuDecalsTemperatureAtlasSample = g_gpuDecalsTemperatureAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float2(blended13, blended14), log2(max(dot(float2(product85, product86), float2(product85, product86)), dot(float2(product87, product88), float2(product87, product88)))) * 0.5);
                        float4 gpuDecalsGradientsAtlasSample = g_gpuDecalsGradientsAtlas.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(saturate(gpuDecalsTemperatureAtlasSample.x - (1.0 - value129)), 0.5, float(gradientIdx)), 0.0);

                        value130 = power * (gpuDecalsGradientsAtlasSample.w * gpuDecalsGradientsAtlasSample.xyz);
                    }
                    else
                    {
                        value130 = 0.0;
                    }
                }
                else
                {
                    value130 = 0.0;
                }

                float3 value132;
                float4 value131, value133;

                if (index1 >= uint(value70))
                {
                    float4 product89 = product72 * ((mask & uint4(1u, 4u, 8u, 16u)) != 0u ? 1.0 : 0.0);
                    float2 product90 = (condition17.xz ? 1.0 : 0.0) * product72;

                    if (0.0 < product90.x)
                    {
                        value81 = normalize(float3(lerp(value81.x, value125, product90.x),
                            lerp(value81.y, value126, product90.x), lerp(value81.z, value127, product90.x)));
                    }

                    value131 = lerp(float4(value72, value75), 1.0, product89);
                    value132 = float3(value80, value73, value78);
                    value74 = lerp(value74, 1.0, product90.x);
                    value76 = lerp(value76, product70 * 0.003921569, product89.x);
                    value79 = lerp(value79, gpuDecalsGlossMetallicAtlasXyz.yzx, product89.yzw);
                    value83 += value130 * product90.y;
                    value133 = float4(value82, value87, value89, value91);
                    value77 = lerp(value77, product71 * 0.003921569, product89.x);
                }
                else
                {
                    float4 product91 = product72 * ((mask & uint4(1u, 4u, 8u, 16u)) != 0u ? 1.0 : 0.0);
                    float2 product92 = (condition17.xz ? 1.0 : 0.0) * product72;

                    if (0.0 < product92.x)
                    {
                        value88 = normalize(float3(lerp(value88.x, value125, product92.x),
                            lerp(value88.y, value126, product92.x), lerp(value88.z, value127, product92.x)));
                    }

                    value131 = float4(value72, value75);
                    value132 = lerp(float3(value80, value73, value78), gpuDecalsGlossMetallicAtlasXyz, product91.wyz);
                    value85 = lerp(value85, product70 * 0.003921569, product91.x);
                    value90 += value130 * product92.y;
                    value133 = lerp(float4(value82, value87, value89, value91), 1.0, product91);
                    value84 = lerp(value84, 1.0, product92.x);
                    value86 = lerp(value86, product71 * 0.003921569, product91.x);
                }

                value72 = value131.x;
                value73 = value132.y;
                value75 = value131.yzw;
                value78 = value132.z;
                value80 = value132.x;
                value82 = value133.x;
                value87 = value133.y;
                value89 = value133.z;
                value91 = value133.w;
            }

            float3 product93 = product35 * (1.0 - value82);

            blended2 = blended2 * (1.0 - value87) + value73;
            sum38 = sum38 * (1.0 - value89) + value78;
            value49 = value49 * (1.0 - value91) + value80;
            value52 = normalize(lerp(value52, value88, value84));
            product35 = float3(product93.xy + value85, product93.z + value86);
        }
        else
        {
            value72 = 0.0;
            value74 = 0.0;
            value77 = 0.0;
            value79 = 0.0;
            value81 = 0.0;
            value83 = 0.0;
            value90 = 0.0;
            value75 = 0.0;
            value76 = 0.0;
        }

        sum81 = 1.0 - value75;
    }

    float product95, product97, product96, value136;
    float2 sum84;

    if (EnableDirt)
    {
        float factor16 = saturate(sum38 * 20.0 - 2.0);
        float sum82 = 1.1 - value49;
        float sum83 = sum82 * 2.0;
        float product94 = sum83 * sum83;
        float factor17 = saturate(product94 * product94 * 10.0 * g_envDirtColor.w * g_dirtWetParams.y
            + staticDirtNormalMapSample.w);
        float value134;

        if (!IsChassis || UseDetailMetallic && UseRepaint
            && (GpuDecalsEnable && (UseOldCamoDetail
            && (AlphaTestEnable && UseOverheatMechanic || !AlphaTestEnable && UseGMCamoTexture && !UseOverheatMechanic)
            || !UseOldCamoDetail && !UseGMCamoTexture) || !GpuDecalsEnable
            && (AlphaTestEnable && (UseGMCamoTexture && !UseOverheatMechanic || !UseGMCamoTexture && UseOldCamoDetail)
            || !AlphaTestEnable && (UseGMCamoTexture && UseOverheatMechanic || !UseOldCamoDetail))))
        {
            value134 = -(sum27 * (sum82 * value54)) * value53;
        }
        else
        {
            value134 = -(value53 * (sum82 * sum27)) * 20.0;
        }

        float factor18 = saturate(value134 + 1.0);
        float factor19 = saturate((0.8 - blended2) * 4.0);
        float factor20 = saturate((0.4 - sum38) * 7.0);

        product95 = factor20 * (factor19 * saturate((factor17 - factor18) / (1.0 - factor18))) * factor16;
        product96 = product95 * sum28;

        if (IsChassis)
        {
            product97 = product95 * sum28;
        }

        float value135;

        if (!IsChassis || !GpuDecalsEnable && !UseRepaint || !AlphaTestEnable && (!GpuDecalsEnable || !UseRepaint)
            || !UseGMCamoTexture && (!AlphaTestEnable || !GpuDecalsEnable || !UseRepaint) || !UseDetailMetallic
            && (!AlphaTestEnable || !GpuDecalsEnable || !UseGMCamoTexture || !UseRepaint) || !UseOverheatMechanic
            && (!AlphaTestEnable || !GpuDecalsEnable || !UseDetailMetallic || !UseGMCamoTexture || !UseRepaint)
            || !UseOldCamoDetail)
        {
            value135 = 1.0;
        }
        else
        {
            value135 = product97;
        }

        if (!IsChassis)
        {
            product97 = saturate(product96 - sum29) / max(1.0 - sum29, 0.6);
        }
        else if (UseOldCamoDetail
            && (UseOverheatMechanic && (UseDetailMetallic
            && (UseGMCamoTexture && (AlphaTestEnable && (GpuDecalsEnable || UseRepaint) || GpuDecalsEnable
            && UseRepaint) || AlphaTestEnable && GpuDecalsEnable && UseRepaint) || AlphaTestEnable && GpuDecalsEnable
            && UseGMCamoTexture && UseRepaint) || AlphaTestEnable && GpuDecalsEnable && UseDetailMetallic
            && UseGMCamoTexture && UseRepaint))
        {
            product97 = 1.0;
        }

        if (!IsChassis)
        {
            product96 = product97;
            value136 = min(product97, 1.0);
        }
        else
        {
            value136 = saturate(product96);
        }

        float blended16 = lerp(saturate(blended * (sum83 * (product97 + (value135 - blended2)) + 0.1) * 10.0), 1.0,
            factor10);
        float product98 = saturate(2.366 - sum38 * 5.917) * (blended16 * blended16);

        sum84 = product98 * float2(-0.3, -0.6) + 1.0;
        sum38 = lerp(lerp(sum38, 0.23137255, product96), 0.1689, product98);
        blended2 = lerp(lerp(blended2, 0.114, product96), (1.0 - product96 * 0.5) * 0.8, product98 * product98);
    }

    if (GpuDecalsEnable && !IsChassis)
    {
        product28 += value90;
        value49 = condition3 ? value49 * sum81.z + value79.z : value49;
    }

    float3 blended15;

    if (EnableDirt)
    {
        value52 = lerp(value52, normalize(float3(sum30 + value52.xy, sqrt(max(1.0 - dotProduct8, 0.0)) * value52.z)),
            value136);
        blended15 = lerp(product35, g_envDirtColor.xyz, product96);
        product35 = sum84.x * blended15;
    }

    if (g_useTankEmissive)
    {
        float4 emissiveMapSample = g_emissiveMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
        float product99 = emissiveMapSample.w * g_emissionAlbedoCoefficient;
        float3 product100 = emissiveMapSample.xyz * g_emissionCoefficient * emissiveMapSample.w;
        float sum85;

        if (EnableDirt)
        {
            float value137;

            if (!IsChassis)
            {
                value137 = -product97;
            }
            else
            {
                value137 = -product95 * sum28;
            }

            sum85 = value137 + 1.0;
            product100 *= sum85;
        }

        product28 += product100;

        if (!EnableDirt)
        {
            product35 = lerp(product35, emissiveMapSample.xyz, product99);
        }
        else
        {
            product35 += sum85 * product99 * (emissiveMapSample.xyz - blended15 * sum84.x);
        }
    }

    float3 product101 = factor14 * product28;

    if (!IsChassis)
    {
        float sum86 = (blended2 < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
        float2 value140;

        if (condition4.x)
        {
            float3 factor21 = saturate(input.texcoord6.xyw);
            float4 projectionDecalMap1Sample = g_projectionDecalMap1.Sample(SS_PROJECTION_DECALS_shared, factor21.xy);
            bool3 condition23 = 0.0 < input.texcoord6.xyz;
            bool3 condition24 = input.texcoord6.xyz < 1.0;
            float value138 = condition24.z && condition23.z && condition24.y && condition23.y && condition23.x
                && condition24.x ? 1.0 : 0.0;
            float factor22 = saturate(factor21.z
                * (sum86 * g_projectionDecal1Tint.w * (1.0 - excludeMaskAndAOMapSample1.x)
                * projectionDecalMap1Sample.w) * value138);
            float factor23 = saturate((factor22 - 0.4) * 4.9999995);
            float4 value139 = g_projectionDecal1EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor22)
                : g_projectionDecal1EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord6.xy);

            product101 = lerp(product101, value139.xyz * g_projectionDecal1EmissionParams.x, value138 * value139.w);
            value140 = lerp(float2(blended2, sum38),
                g_projectionDecalGMMap1.Sample(SS_PROJECTION_DECALS_shared, factor21.xy).xy, factor23 * factor23
                * (3.0 - factor23 * 2.0));
            product35 = lerp(product35, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, factor22);
        }
        else
        {
            value140 = float2(blended2, sum38);
        }

        if (condition4.y)
        {
            float3 factor24 = saturate(input.texcoord7.xyw);
            float4 projectionDecalMap2Sample = g_projectionDecalMap2.Sample(SS_PROJECTION_DECALS_shared, factor24.xy);
            bool3 condition25 = 0.0 < input.texcoord7.xyz;
            bool3 condition26 = input.texcoord7.xyz < 1.0;
            float value141 = condition26.z && condition25.z && condition26.y && condition25.y && condition25.x
                && condition26.x ? 1.0 : 0.0;
            float factor25 = saturate(factor24.z
                * (sum86 * g_projectionDecal2Tint.w * (1.0 - excludeMaskAndAOMapSample1.x)
                * projectionDecalMap2Sample.w) * value141);
            float factor26 = saturate((factor25 - 0.4) * 4.9999995);
            float4 value142 = g_projectionDecal2EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor25)
                : g_projectionDecal2EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord7.xy);

            product101 = lerp(product101, value142.xyz * g_projectionDecal2EmissionParams.x, value141 * value142.w);
            value140 = lerp(value140, g_projectionDecalGMMap2.Sample(SS_PROJECTION_DECALS_shared, factor24.xy).xy,
                factor26 * factor26 * (3.0 - factor26 * 2.0));
            product35 = lerp(product35, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, factor25);
        }

        if (condition4.z)
        {
            float3 factor27 = saturate(input.texcoord10.xyw);
            float4 projectionDecalMap3Sample = g_projectionDecalMap3.Sample(SS_PROJECTION_DECALS_shared, factor27.xy);
            bool3 condition27 = 0.0 < input.texcoord10.xyz;
            bool3 condition28 = input.texcoord10.xyz < 1.0;
            float value143 = condition28.z && condition27.z && condition28.y && condition27.y && condition27.x
                && condition28.x ? 1.0 : 0.0;
            float factor28 = saturate(value143
                * (factor27.z * ((1.0 - excludeMaskAndAOMapSample1.x) * (sum86 * g_projectionDecal3Tint.w)
                * projectionDecalMap3Sample.w)));
            float factor29 = saturate((factor28 - 0.4) * 4.9999995);
            float4 value144 = g_projectionDecal3EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor28)
                : g_projectionDecal3EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord10.xy);

            product101 = lerp(product101, value144.xyz * g_projectionDecal3EmissionParams.x, value143 * value144.w);
            value140 = lerp(value140, g_projectionDecalGMMap3.Sample(SS_PROJECTION_DECALS_shared, factor27.xy).xy,
                factor29 * factor29 * (3.0 - factor29 * 2.0));
            product35 = lerp(product35, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, factor28);
        }

        blended2 = value140.x;
        sum38 = value140.y;
    }

    float decalsBuffer2W;

    if (condition3 && g_decalsBufferEnable)
    {
        int2 value145 = int2(input.sv_position0.xy);

        if (g_decalsBufferDepth.Load(int3(value145, 0)).x >= input.sv_position0.z
            && g_decalsBuffer3.Load(int3(value145, 0)).x == g_gpuDecalsBlockIndex)
        {
            float4 decalsBuffer0Sample = g_decalsBuffer0.Load(int3(value145, 0));
            float4 decalsBuffer1Sample = g_decalsBuffer1.Load(int3(value145, 0));
            float4 decalsBuffer2Sample = g_decalsBuffer2.Load(int3(value145, 0));
            float sum87 = 1.0 - decalsBuffer2Sample.w;
            float3 sum88 = decalsBuffer1Sample.xyz * 2.0 - 1.0;

            decalsBuffer2W = decalsBuffer2Sample.w;
            blended2 = blended2 * sum87 + decalsBuffer0Sample.y;
            sum38 = sum38 * sum87 + decalsBuffer0Sample.x;
            value52 = normalize(float3(lerp(value52.x, dot(input.texcoord2, sum88), decalsBuffer1Sample.w),
                lerp(value52.y, dot(input.texcoord3, sum88), decalsBuffer1Sample.w),
                lerp(value52.z, dot(input.texcoord1, sum88), decalsBuffer1Sample.w)));
            product35 = product35 * sum87 + decalsBuffer2Sample.xyz;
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

    float factor30 = saturate(1.0 - decalsBuffer2W);

    if (GpuDecalsEnable && !IsChassis)
    {
        value52 = condition3 ? normalize(lerp(value52, value81, value74)) : value52;
        output.sv_target0.xy = float2(condition3 ? sum38 * sum81.y + value79.y : sum38, condition3 ? blended2 * sum81.x
            + value79.x : blended2);
    }
    else
    {
        output.sv_target0.xy = float2(sum38, blended2);
    }

    output.sv_target1 = float4(normalize(value52.z * (value55 * input.texcoord1)
        + (value52.x * input.texcoord2 + value52.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value49);

    float3 sum89;

    if (UseOverheatMechanic)
    {
        product35 = lerp(product35, heatColorGradientXyz, product29);
        sum89 = product29 * g_heatEmissionCoefficient * heatColorGradientXyz + product101;
    }

    float3 product104;

    if (GpuDecalsEnable && !IsChassis)
    {
        product104 = product35 * (1.0 - value72);
    }

    bool2 condition29;

    if (EnableDirt)
    {
        float2 value146;

        if (UseOverheatMechanic)
        {
            value146 = sum89.xy;
        }
        else
        {
            value146 = product101.yx;
        }

        condition29 = 0.0001 < value146;
    }

    if (!UseOverheatMechanic)
    {
        sum89 = product101;
    }

    if (GpuDecalsEnable && !IsChassis)
    {
        output.sv_target2.xyz = condition3 ? float3(product104.xy + value76, product104.z + value77) : product35;
    }
    else
    {
        output.sv_target2.xyz = product35;
    }

    float3 product102;

    if (EnableDirt)
    {
        product102 = sum84.y * lerp(sum89, g_envDirtColor.xyz
            * (0.0001 < sum89.z && condition29.y && condition29.x ? 1.0 : 0.0), product96);
    }
    else
    {
        product102 = sum89;
    }

    float3 product103 = product102 * factor30;

    if (GpuDecalsEnable)
    {
        if (!IsChassis)
        {
            if (!EnableDirt && !UseOverheatMechanic)
            {
                sum89 = product101;
            }
            else if (EnableDirt)
            {
                sum89 = product102;
            }

            product103 = condition3 ? sum89 * factor30 + value83 : product103;
        }
    }

    output.sv_target4 = float4(min(product103, 5.0) * 0.2, 0.0);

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

