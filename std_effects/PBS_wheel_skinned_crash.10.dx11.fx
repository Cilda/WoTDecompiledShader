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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

ubuffer VTConstants
{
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
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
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
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;
float g_detailMetallicCutoff < bool exposed = true; string name = "Metallic Limit"; string groupName = "Micro Details Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.4;
float2 g_tilingRatio < bool exposed = true; string name = "Detail UV Tiling"; string groupName = "Micro Details Settings"; float4 range = {0, 1, 0.01, 2}; > = float2(1.0, 1.0);
float g_glossMin < bool exposed = true; string name = "Detail Mask/Detail Mask Lower Clamp"; string groupName = "Micro Details Settings"; string control = "RangeSlider"; float4 range = {0, 1, 0.01, 2}; > = 0.3;
float g_glossMax < bool exposed = true; string name = "Detail Mask/Detail Mask Upper Clamp"; string groupName = "Micro Details Settings"; string control = "RangeSlider"; float4 range = {0, 1, 0.01, 2}; > = 0.54;
float g_dirtLevel < bool exposed = true; string name = "Dirt Level"; string groupName = "Micro Details Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.41;
uint4x4 g_detailParams < bool exposed = true; string name = "Detail Params"; string groupName = "Micro Details Settings"; > = { uint4(56692122, 1020081200, 4261412864u, 0), uint4(4261412864u, 0, 4261412864u, 0), uint4(4261412864u, 0, 4261412864u, 0), uint4(4261412864u, 0, 4261412864u, 0) };
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
float4 g_wheelCrashVariants1 < bool exposed = true; string groupName = "Wheel"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_wheelCrashVariants2 < bool exposed = true; string groupName = "Wheel"; > = float4(1.0, 1.0, 1.0, 1.0);

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection bool g_canWriteToEmissive : CanWriteToEmissive = false : [true, false];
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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool g_enableDirt < bool exposed = true; string name = "Enable"; string groupName = "Dirt Settings"; > = false : [false, true];
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];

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
shared Texture2D g_decalsBuffer3 : DecalsBuffer3;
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
Texture2D crashTileMap < bool exposed = true; string name = "Crash Tile Map"; string desc = "The crash tile map"; string groupName = "Detail Settings"; >;
Texture2D g_heatMap < bool exposed = true; string name = "Part Overheat Map"; string desc = "Per part heat map that shows which areas can get heated, along with how much heating affects it"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HM"; string fileFilter = "*_HM.png;*_HM.tga;*_HM.dds;"; >;
Texture2D g_heatColorGradient < bool exposed = true; string name = "Heat Color Gradient"; string desc = "Color gradient used for coloring parts to represent overheating"; string groupName = "Overheating Mechanic"; string autoValue = "{diffuseMap}_HCG"; string fileFilter = "*_HCG.png;*_HCG.tga;*_HCG.dds;"; >;
Texture2D g_emissiveMap < bool exposed = true; string name = "Emissive map"; string groupName = "Emissive"; >;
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
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;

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
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float2 texcoord0 : TEXCOORD0;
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
    float4 sv_target4 : SV_Target4;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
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
    uint binormal0 : BINORMAL0;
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
    int value = int((input.color0.x + 0.03) * 10.0);
    float value1 = value == 6 ? g_wheelCrashVariants2.z : g_wheelCrashVariants2.w;
    bool condition = value == 5;
    float value2 = value == 2 ? g_wheelCrashVariants1.z : value == 3 ? g_wheelCrashVariants1.w : value == 4
        ? g_wheelCrashVariants2.x : condition ? g_wheelCrashVariants2.y : value1;
    bool condition1 = value == 1;
    int value3 = ((value == 0 ? g_wheelCrashVariants1.x : condition1 ? g_wheelCrashVariants1.y : value2) >= 0.5 ? -1
        : 0) + (input.color0.y >= 0.05 ? 1 : 0);
    float3 product = float(max(-value3, value3)) * input.position0.xyz;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value4 = int3(input.blendindices0 * 255.0);
    int4 value5 = value4.xxyy + int4(1, 2, 1, 2);
    int2 value6 = value4.z + int2(1, 2);
    float4 world = g_world[value4.x];
    float4 world1 = g_world[value5.x];
    float4 world2 = g_world[value5.y];
    float4 world3 = g_world[value4.y];
    float4 world4 = g_world[value5.z];
    float4 world5 = g_world[value5.w];
    float4 world6 = g_world[value4.z];
    float4 world7 = g_world[value6.x];
    float4 world8 = g_world[value6.y];
    float sum1 = dot(world6, float4(product, input.position0.w)) * sum
        + (dot(world, float4(product, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(product, input.position0.w)) * input.blendweight0.y);
    float sum2 = dot(world7, float4(product, input.position0.w)) * sum
        + (dot(world1, float4(product, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(product, input.position0.w)) * input.blendweight0.y);
    float sum3 = dot(world8, float4(product, input.position0.w)) * sum
        + (dot(world2, float4(product, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(product, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat);
    float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum7 = dot(world.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum8 = dot(world1.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum9 = dot(world2.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum10 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum13 = dot(world.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum14 = dot(world1.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum15 = dot(world2.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum16 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum17 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum18 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum19 = dot(world.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.y;
    float sum20 = dot(world1.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.y;
    float sum21 = dot(world2.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.y;
    float3 value10;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value7 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value8 = value7.xxyy + int4(1, 2, 1, 2);
        int2 value9 = value7.z + int2(1, 2);
        float sum22 = dot(g_world[value7.x], float4(product, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value7.y], float4(product, input.position0.w)) * input.blendweight0.y;
        float sum23 = dot(g_world[value8.x], float4(product, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value8.z], float4(product, input.position0.w)) * input.blendweight0.y;
        float sum24 = dot(g_world[value8.y], float4(product, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value8.w], float4(product, input.position0.w)) * input.blendweight0.y;

        value10 = -mul(float4(float3(dot(g_world[value7.z], float4(product, input.position0.w)) * sum + sum22,
            dot(g_world[value9.x], float4(product, input.position0.w)) * sum + sum23,
            dot(g_world[value9.y], float4(product, input.position0.w)) * sum + sum24), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value10 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world7.xyz, float3(sum4, sum5, sum6)) * sum + sum8, dot(world8.xyz, float3(sum4, sum5, sum6)) * sum
        + sum9));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum10, sum11, sum12)) * sum + sum13,
        dot(world7.xyz, float3(sum10, sum11, sum12)) * sum + sum14, dot(world8.xyz, float3(sum10, sum11, sum12)) * sum
        + sum15));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum16, sum17, sum18)) * sum + sum19,
        dot(world7.xyz, float3(sum16, sum17, sum18)) * sum + sum20, dot(world8.xyz, float3(sum16, sum17, sum18)) * sum
        + sum21));
    output.texcoord0 = input.texcoord0;
    output.texcoord4 = float4(sum1, sum2, sum3, transformed.w);
    output.texcoord5 = float4(value10, 0.0);
    output.texcoord7 = 0.0;

    return output;
}

static const float fxo_table1_0[4] = {
    0.5, 0.2, 0.25, 0.19
};
static const float fxo_table1_1[4] = {
    1.0, -0.1, -0.1, -0.04
};
static const float2 fxo_table1_2[4] = {
    float2(1.0, 1.0), float2(0.09, 0.2), float2(1.0, 1.0), float2(0.15, 0.9)
};
static const int2 fxo_table1_3[4] = {
    int2(0, 0), int2(-1, 0), int2(0, 0), int2(0, -1)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool EnableDirt, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    float4 crashTileMapSample = tex2D(g_crashTileSmlSampler, input.texcoord0 * g_crashUVTiling.xy);
    float sum2 = 1.3325 - crashTileMapSample.y * 1.33;
    float3 sum3 = lerp(diffuseMapSample.xyz, dot(diffuseMapSample.xyz, float3(0.3, 0.59, 0.11)),
        fxo_table1_0[g_crashPresetIdx]) * crashTileMapSample.xyz + saturate(sum2 * metallicGlossMapSample.y - 0.1)
        * fxo_table1_1[g_crashPresetIdx];
    float2 sum4 = fxo_table1_2[g_crashPresetIdx] * (sum2 * (float2(0.05, 0.1) - metallicGlossMapSample.yx))
        + metallicGlossMapSample.yx;
    float value1 = max(excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0).y, 0.5);
    bool condition = g_maxDetailDistance >= length(g_cameraPos.xyz - input.texcoord4.xyz) * g_cameraPos.w
        && g_useDetail;
    uint value2 = uint(min((normalMapSample.z + 0.0625) * 8.0, 7.0));
    float2 product = (g_defaultDetail ? g_detailUVTiling.xy : g_tilingRatio) * input.texcoord0;
    uint2 value3 = 65535u & g_detailParams[0].xy;
    uint value4 = g_detailParams[0].y >> 16u;
    uint2 value5 = g_detailParams[0].y & uint2(31744u, 1023u);
    uint2 value6 = value4 & uint2(31744u, 1023u);
    uint value7 = value5.y >> 8u;
    uint value8 = value6.y >> 8u;
    bool condition1 = value7 != 0u;
    uint value9 = condition1 ? value7 : value5.y;
    bool condition2 = value8 != 0u;
    uint value10 = condition2 ? value8 : value6.y;
    uint value11 = value9 >> 4u;
    uint value12 = value10 >> 4u;
    bool condition3 = value11 != 0u;
    uint value13 = condition3 ? value11 : value9;
    bool condition4 = value12 != 0u;
    uint value14 = condition4 ? value12 : value10;
    int2 value15 = condition1 ? int2(8, 12) : int2(0, 4);
    int2 value16 = condition2 ? int2(8, 12) : int2(0, 4);
    int value17 = condition3 ? value15.y : value15.x;
    int value18 = condition4 ? value16.y : value16.x;
    uint value19 = value13 >> 2u;
    uint value20 = value14 >> 2u;
    bool condition5 = value19 != 0u;
    bool condition6 = value20 != 0u;
    int value21 = condition5 ? value17 + 2 : value17;
    int value22 = condition6 ? value18 + 2 : value18;
    bool condition9 = value5.x == 31744u;
    bool condition10 = value6.x == 31744u;
    uint value29 = value3.y << 13u & 0x7fe000u;
    uint value30 = value4 << 13u & 0x7fe000u;
    uint value31 = value3.y << 16u & 0x80000000u;
    uint value32 = value4 << 16u & 0x80000000u;
    uint value33 = condition9 ? value29 + 0x7f800000u : (value3.y >> 10u << 23u & 0xf800000u) + 0x38000000u + value29;
    uint value34 = condition10 ? value30 + 0x7f800000u : (value4 >> 10u << 23u & 0xf800000u) + 0x38000000u + value30;
    bool2 condition7 = value5 != 0u;
    int value23 = condition7.y ? 10 - ((condition5 ? value19 : value13) >> 1u != 0u ? value21 + 1 : value21) : 11;
    int value25 = int(value5.y) << value23;
    int value27 = 947912704 - (value23 << 23);
    bool2 condition8 = value6 != 0u;
    int value24 = condition8.y ? 10 - ((condition6 ? value20 : value14) >> 1u != 0u ? value22 + 1 : value22) : 11;
    int value26 = int(value6.y) << value24;
    int value28 = 947912704 - (value24 << 23);
    uint value35 = value31 + ((condition7.x ? value33 : uint(condition7.y ? value27 + (value25 << 13 & 8380416) : 0))
        & 0x7fffe000u);
    uint value36 = value32 + ((condition8.x ? value34 : uint(condition8.y ? value28 + (value26 << 13 & 8380416) : 0))
        & 0x7fffe000u);
    uint value37 = g_defaultDetail ? 0u : value2 << 1u;
    int value38 = max(int(value37), -int(value37)) & 2;
    uint value39 = value37 + 1u;
    bool condition11 = uint((value37 & 0x80000000u) != 0u ? -value38 : value38) < 1u;
    uint2 detailParams = g_detailParams[int(value37) / 4].xz;
    uint value40 = (!condition11 ? detailParams.y : 0u) | (condition11 ? detailParams.x : 0u);
    uint2 value41 = g_detailParams[int(value39) / 4].yw & uint2(fxo_table1_3[int(value39) % 4]);
    uint value42 = value41.y | value41.x;
    uint value43 = value42 & 65535u;
    uint value44 = value42 >> 16u;
    uint2 value45 = value42 & uint2(31744u, 1023u);
    uint2 value46 = value44 & uint2(31744u, 1023u);
    uint value47 = value45.y >> 8u;
    uint value48 = value46.y >> 8u;
    bool condition12 = value47 != 0u;
    uint value49 = condition12 ? value47 : value45.y;
    bool condition13 = value48 != 0u;
    uint value50 = condition13 ? value48 : value46.y;
    uint value51 = value49 >> 4u;
    uint value52 = value50 >> 4u;
    bool condition14 = value51 != 0u;
    uint value53 = condition14 ? value51 : value49;
    bool condition15 = value52 != 0u;
    uint value54 = condition15 ? value52 : value50;
    int2 value55 = condition12 ? int2(8, 12) : int2(0, 4);
    int2 value56 = condition13 ? int2(8, 12) : int2(0, 4);
    int value57 = condition14 ? value55.y : value55.x;
    int value58 = condition15 ? value56.y : value56.x;
    uint value59 = value53 >> 2u;
    uint value60 = value54 >> 2u;
    bool condition16 = value59 != 0u;
    bool condition17 = value60 != 0u;
    int value61 = condition16 ? value57 + 2 : value57;
    int value62 = condition17 ? value58 + 2 : value58;
    bool condition20 = value45.x == 31744u;
    bool condition21 = value46.x == 31744u;
    uint value69 = value43 << 13u & 0x7fe000u;
    uint value70 = value44 << 13u & 0x7fe000u;
    uint value71 = value43 << 16u & 0x80000000u;
    uint value72 = value44 << 16u & 0x80000000u;
    uint value73 = condition20 ? value69 + 0x7f800000u : (value43 >> 10u << 23u & 0xf800000u) + 0x38000000u + value69;
    uint value74 = condition21 ? value70 + 0x7f800000u : (value44 >> 10u << 23u & 0xf800000u) + 0x38000000u + value70;
    bool2 condition18 = value45 != 0u;
    int value63 = condition18.y ? 10 - ((condition16 ? value59 : value53) >> 1u != 0u ? value61 + 1 : value61) : 11;
    int value65 = int(value45.y) << value63;
    int value67 = 947912704 - (value63 << 23);
    bool2 condition19 = value46 != 0u;
    int value64 = condition19.y ? 10 - ((condition17 ? value60 : value54) >> 1u != 0u ? value62 + 1 : value62) : 11;
    int value66 = int(value46.y) << value64;
    int value68 = 947912704 - (value64 << 23);
    uint value75 = value72 + ((condition19.x ? value74 : uint(condition19.y ? value68 + (value66 << 13 & 8380416) : 0))
        & 0x7fffe000u);
    uint value76 = value71 + ((condition18.x ? value73 : uint(condition18.y ? value67 + (value65 << 13 & 8380416) : 0))
        & 0x7fffe000u);
    uint value77 = g_defaultDetail ? 0u : value40 >> 25u;
    float value78 = sin(asfloat(value76));
    float value79 = cos(asfloat(value76));
    float2 product1 = product * (float(value40 & 65535u) * 0.0009765774);
    float4 defaultMicroDetailAtlasSample = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value79, -value78), product1), dot(float2(value78, value79), product1), float(int(value77))));
    float value80 = sin(asfloat(value35));
    float value81 = cos(asfloat(value35));
    float2 product2 = float(value3.x) * 0.0009765774 * product;
    float4 defaultMicroDetailAtlasSample1 = g_defaultMicroDetailAtlas.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float3(dot(float2(value81, -value80), product2), dot(float2(value80, value81), product2),
        float(int(g_detailParams[0].x >> 25u))));
    float value88, value90, dotProduct, value83, value89, dotProduct1, value91;

    if (condition)
    {
        float value84, value85, value82;
        float3 defaultMicroDetailAtlasYzw;

        if ((value2 | (g_defaultDetail ? 1u : 0u)) != 0u && value77 != 127u)
        {
            value82 = float(value40 >> 16u & 255u) * 0.003921569;
            defaultMicroDetailAtlasYzw = defaultMicroDetailAtlasSample.yzw;
            value84 = value78;
            value83 = defaultMicroDetailAtlasSample.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample.z
                : defaultMicroDetailAtlasSample.x;
            value85 = value79;
        }
        else
        {
            value75 = 0x3f800000u;
            value82 = 0.0;
            value78 = 0.0;
            defaultMicroDetailAtlasYzw = 0.5;
            value84 = 0.0;
            value79 = 1.0;
            value83 = 0.5;
            value85 = 1.0;
        }

        float2 sum5 = 1.0 - sum4;
        float factor = saturate((sum5.x - (saturate(1.0 - g_detailMetallicCutoff) - 0.2)) * 2.5);
        float product3 = factor * factor * (3.0 - factor * 2.0);
        float value86 = sum4.y >= 0.78 ? 0.0 : 1.0;
        float value87;

        if ((value40 >> 24u & 1u) != 0u)
        {
            float factor1 = saturate((sum4.y - (g_dirtLevel - 0.1)) * 5.0);
            float sum6 = 1.0 - min(factor1 * factor1 * (3.0 - factor1 * 2.0), 1.0);

            value87 = lerp(asfloat(value75), asfloat(value36), sum6);
            value78 = lerp(value84, value80, sum6);
            defaultMicroDetailAtlasYzw = lerp(defaultMicroDetailAtlasYzw, defaultMicroDetailAtlasSample1.yzw, sum6);
            value82 = lerp(value82, float(g_detailParams[0].x >> 16u & 255u) * 0.003921569, sum6);
            value79 = lerp(value85, value81, sum6);
            value83 = lerp(value83, defaultMicroDetailAtlasSample1.x < 0.05 ? 1.0 - defaultMicroDetailAtlasSample1.z
                : defaultMicroDetailAtlasSample1.x, sum6);
        }
        else
        {
            value87 = asfloat(value75);
        }

        float ratio = 1.0 / (g_glossMax - g_glossMin);
        float factor2 = saturate(ratio * (pow(sum5.y, value87) - g_glossMin));
        float factor3 = saturate(ratio * (sum5.y - g_glossMin));
        float2 sum7 = defaultMicroDetailAtlasYzw.xz * 2.0 - 1.0;

        dotProduct = dot(float2(value79, -value78), sum7.yx);
        dotProduct1 = dot(float2(value78, value79), sum7.yx);
        value88 = value82 * (value86 * (product3 * (factor3 * factor3 * (3.0 - factor3 * 2.0))));
        value90 = value86 * (product3 * (factor2 * factor2 * (3.0 - factor2 * 2.0)));
        value89 = sqrt(1.0 - min(dot(float2(dotProduct, dotProduct1), float2(dotProduct, dotProduct1)), 1.0));
        value91 = saturate((defaultMicroDetailAtlasYzw.y - 0.5) * 1.5 + 0.5);
    }
    else
    {
        value88 = 0.0;
        value90 = 0.0;
        dotProduct = 0.0;
        value83 = 0.0;
        value89 = 0.0;
        dotProduct1 = 0.0;
        value91 = 0.0;
    }

    float sum8 = value90 * (value83 - 0.5) + 0.5;
    float sum9 = value90 * (value91 - 0.5) + 0.5;
    float3 sum10 = 1.0 - sum3;
    float sum11 = 1.0 - sum8;
    float sum12 = dotProduct * value + dotProduct1 * sum;
    float sum13 = sum1 * dotProduct + dotProduct1 * value;
    float sum14 = sum * dotProduct * -1.0 - dotProduct1 * sum1;
    float sum15 = 1.0 - (1.0 - sum9) * (1.0 - sum4.y) * 2.0;
    float product4 = sum9 * (sum4.y * 2.0);
    float3 value92 = condition
        ? normalize(lerp(float3(sum, sum1, value),
        normalize(float3(value89 * sum + sum12, value89 * sum1 + sum13, value89 * value + sum14)), value88))
        : float3(sum, sum1, value);
    float value93 = input8 ? 1.0 : -1.0;
    float2 value94 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);
    float value95 = applyOverlay ? value94.y : value94.x;

    output.sv_target0 = float4(sum4.x, condition ? (0.5 < sum4.y ? sum15 : product4) : sum4.y, 0.0,
        (0.0 < input.texcoord5.w ? value95 + 32.0 : value95) * 0.003921569);
    output.sv_target1 = float4(normalize(value92.z * (value93 * input.texcoord1)
        + (value92.x * input.texcoord2 + value92.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - value1);
    output.sv_target2 = float4(condition ? (0.5 < sum3 ? 1.0 - sum11 * sum10 * 2.0 : sum8 * (sum3 * 2.0)) : sum3, 0.0);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    int value = int((input.color0.x + 0.03) * 10.0);
    float value1 = value == 6 ? g_wheelCrashVariants2.z : g_wheelCrashVariants2.w;
    bool condition = value == 5;
    float value2 = value == 2 ? g_wheelCrashVariants1.z : value == 3 ? g_wheelCrashVariants1.w : value == 4
        ? g_wheelCrashVariants2.x : condition ? g_wheelCrashVariants2.y : value1;
    bool condition1 = value == 1;
    int value3 = ((value == 0 ? g_wheelCrashVariants1.x : condition1 ? g_wheelCrashVariants1.y : value2) >= 0.5 ? -1
        : 0) + (input.color0.y >= 0.05 ? 1 : 0);
    float3 product = float(max(-value3, value3)) * input.position0.xyz;
    int3 value4 = int3(input.blendindices0 * 255.0);
    int4 value5 = value4.xxyy + int4(1, 2, 1, 2);
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value6 = value4.z + int2(1, 2);
    float sum1 = dot(g_world[value4.z], float4(product, input.position0.w)) * sum
        + (dot(g_world[value4.x], float4(product, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value4.y], float4(product, input.position0.w)) * input.blendweight0.y);
    float sum2 = dot(g_world[value6.x], float4(product, input.position0.w)) * sum
        + (dot(g_world[value5.x], float4(product, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value5.z], float4(product, input.position0.w)) * input.blendweight0.y);
    float sum3 = dot(g_world[value6.y], float4(product, input.position0.w)) * sum
        + (dot(g_world[value5.y], float4(product, input.position0.w)) * input.blendweight0.x
        + dot(g_world[value5.w], float4(product, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);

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
            ColorWriteMask4 = (g_canWriteToEmissive) ? RED | GREEN | BLUE : NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_enableDirt);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_enableDirt, g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry2(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, g_shadowAlgo);
    }
}

