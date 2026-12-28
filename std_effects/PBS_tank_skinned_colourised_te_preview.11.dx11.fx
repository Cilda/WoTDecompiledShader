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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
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
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_heatPercentage < bool exposed = true; string name = "Debug overheat percentage"; string desc = "Part temperature / Max part temperature"; string groupName = "Overheating Mechanic"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
float g_heatEmissionCoefficient < bool exposed = true; string name = "Heat emission coefficient"; string groupName = "Overheating Mechanic"; string control = "Slider"; float4 range = {0, 20, 0.5, 2}; >;
bool g_useTankEmissive < bool exposed = true; string name = "Use emissive map"; string groupName = "Emissive"; >;
float g_emissionCoefficient < bool exposed = true; string name = "Emission coefficient"; string groupName = "Emissive"; > = 1.0;
float g_emissionAlbedoCoefficient < bool exposed = true; string name = "Emission albedo affection"; string groupName = "Emissive"; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];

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

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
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
};

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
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
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float sum22 = sum1 - g_cameraPos.x;
    float sum23 = sum2 - g_cameraPos.y;
    float sum24 = sum3 - g_cameraPos.z;
    float dotProduct = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
    float value5 = rsqrt(dotProduct);
    float product = (0.001 < abs(sum23) ? sum23 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value4);
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum25 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;
    bool3 condition1 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float value8, value6, value9, value7;

    if (condition1.x)
    {
        float3 product2 = g_projectionDecal1RotationQuaternion.xyz * g_projectionDecal1RotationQuaternion.xyz;
        float4 product3 = g_projectionDecal1RotationQuaternion.wzwz * -g_projectionDecal1RotationQuaternion.xyyx;
        float product4 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float2 sum26 = -g_projectionDecal1RotationQuaternion.xy * g_projectionDecal1RotationQuaternion.z - product3.zx;
        float2 sum27 = product3.xz + product3.yw;
        float product5 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum28 = product5 + product4;
        float sum29 = sum28 * 2.0;
        float2 sum30 = sum26 * 2.0;
        float3 sum31 = 1.0 - (product2.yzz + product2.xxy) * 2.0;
        float sum32 = product5 - product4;
        float sum33 = sum32 * 2.0;
        float2 sum34 = sum27 * 2.0;
        float product6 = g_projectionDecal1PosDoubleSided.z * -1.0;
        float ratio1 = 2.0 / g_projectionDecal1ScaleMaxAngleCos.x;
        float ratio2 = 2.0 / -g_projectionDecal1ScaleMaxAngleCos.z;
        float ratio3 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;
        float dotProduct1 = dot(-normalize(float3(sum29, sum31.y, sum30.y)), normalize(float3(sum4, sum5, sum6)));

        value8 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio3 * sum29, ratio3 * sum31.y, ratio3 * sum30.y,
            dot(float2(-dot(float3(sum29, sum31.y, sum30.y), float3(g_projectionDecal1PosDoubleSided.xy, product6)),
            1.0), float2(ratio3, 0.5))));
        value6 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio1 * sum31.z, ratio1 * sum33, ratio1 * sum34.y,
            -dot(float3(sum31.z, sum33, sum34.y), float3(g_projectionDecal1PosDoubleSided.xy, product6)) * ratio1))
            * 0.5 + 0.5;
        value9 = (0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct1) : dotProduct1) >= 1.0
            - g_projectionDecal1ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value7 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(ratio2 * -sum30.x, ratio2 * -sum34.x, ratio2 * -sum31.x,
            -dot(float3(-sum30.x, -sum34.x, -sum31.x), float3(g_projectionDecal1PosDoubleSided.xy, product6))
            * ratio2)) * 0.5;
    }
    else
    {
        value8 = 0.0;
        value6 = 0.0;
        value9 = 0.0;
        value7 = 0.0;
    }

    float value12, value10, value13, value11;

    if (condition1.y)
    {
        float3 product7 = g_projectionDecal2RotationQuaternion.xyz * g_projectionDecal2RotationQuaternion.xyz;
        float4 product8 = g_projectionDecal2RotationQuaternion.wzwz * -g_projectionDecal2RotationQuaternion.xyyx;
        float product9 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
        float2 sum35 = -g_projectionDecal2RotationQuaternion.xy * g_projectionDecal2RotationQuaternion.z - product8.zx;
        float2 sum36 = product8.xz + product8.yw;
        float product10 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
        float sum37 = product10 + product9;
        float sum38 = sum37 * 2.0;
        float2 sum39 = sum35 * 2.0;
        float3 sum40 = 1.0 - (product7.yzz + product7.xxy) * 2.0;
        float sum41 = product10 - product9;
        float sum42 = sum41 * 2.0;
        float2 sum43 = sum36 * 2.0;
        float product11 = g_projectionDecal2PosDoubleSided.z * -1.0;
        float ratio4 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.x;
        float ratio5 = 2.0 / -g_projectionDecal2ScaleMaxAngleCos.z;
        float ratio6 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;
        float dotProduct2 = dot(-normalize(float3(sum38, sum40.y, sum39.y)), normalize(float3(sum4, sum5, sum6)));

        value12 = dot(float4(input.position0.xyz, 1.0),
            float4(sum38 * ratio6, sum40.y * ratio6, sum39.y * ratio6,
            dot(float2(-dot(float3(sum38, sum40.y, sum39.y), float3(g_projectionDecal2PosDoubleSided.xy, product11)),
            1.0), float2(ratio6, 0.5))));
        value10 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio4 * sum40.z, ratio4 * sum42, ratio4 * sum43.y, ratio4
            * -dot(float3(sum40.z, sum42, sum43.y), float3(g_projectionDecal2PosDoubleSided.xy, product11)))) * 0.5
            + 0.5;
        value13 = (0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct2) : dotProduct2) >= 1.0
            - g_projectionDecal2ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value11 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(ratio5 * -sum39.x, ratio5 * -sum43.x, ratio5 * -sum40.x, ratio5
            * -dot(float3(-sum39.x, -sum43.x, -sum40.x), float3(g_projectionDecal2PosDoubleSided.xy, product11))))
            * 0.5;
    }
    else
    {
        value12 = 0.0;
        value10 = 0.0;
        value13 = 0.0;
        value11 = 0.0;
    }

    float value16, value14, value17, value15;

    if (condition1.z)
    {
        float4 product12 = g_projectionDecal3RotationQuaternion.wzwz * -g_projectionDecal3RotationQuaternion.xyyx;
        float4 product13 = g_projectionDecal3RotationQuaternion * g_projectionDecal3RotationQuaternion.xyzz;
        float2 sum44 = -g_projectionDecal3RotationQuaternion.xy * g_projectionDecal3RotationQuaternion.z - product12.zx;
        float2 sum45 = product12.xz + product12.yw;
        float product14 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
        float sum46 = product14 + product13.w;
        float sum47 = sum46 * 2.0;
        float2 sum48 = sum44 * 2.0;
        float3 sum49 = 1.0 - (product13.yzz + product13.xxy) * 2.0;
        float sum50 = product14 - product13.w;
        float sum51 = sum50 * 2.0;
        float2 sum52 = sum45 * 2.0;
        float product15 = g_projectionDecal3PosDoubleSided.z * -1.0;
        float ratio7 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.x;
        float ratio8 = 2.0 / -g_projectionDecal3ScaleMaxAngleCos.z;
        float ratio9 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
        float dotProduct3 = dot(-normalize(float3(sum47, sum49.y, sum48.y)), normalize(float3(sum4, sum5, sum6)));

        value16 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio9 * sum47, ratio9 * sum49.y, ratio9 * sum48.y,
            dot(float2(-dot(float3(sum47, sum49.y, sum48.y), float3(g_projectionDecal3PosDoubleSided.xy, product15)),
            1.0), float2(ratio9, 0.5))));
        value14 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio7 * sum49.z, ratio7 * sum51, ratio7 * sum52.y, ratio7
            * -dot(float3(sum49.z, sum51, sum52.y), float3(g_projectionDecal3PosDoubleSided.xy, product15)))) * 0.5
            + 0.5;
        value17 = (0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct3) : dotProduct3) >= 1.0
            - g_projectionDecal3ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value15 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum48.x * ratio8, -sum52.x * ratio8, -sum49.x * ratio8,
            -dot(float3(-sum48.x, -sum52.x, -sum49.x), float3(g_projectionDecal3PosDoubleSided.xy, product15))
            * ratio8)) * 0.5;
    }
    else
    {
        value16 = 0.0;
        value14 = 0.0;
        value17 = 0.0;
        value15 = 0.0;
    }

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world7.xyz, float3(sum4, sum5, sum6)) * sum + sum8, dot(world8.xyz, float3(sum4, sum5, sum6)) * sum
        + sum9));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum10, sum11, sum12)) * sum + sum13,
        dot(world7.xyz, float3(sum10, sum11, sum12)) * sum + sum14, dot(world8.xyz, float3(sum10, sum11, sum12)) * sum
        + sum15));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum16, sum17, sum18)) * sum + sum19,
        dot(world7.xyz, float3(sum16, sum17, sum18)) * sum + sum20, dot(world8.xyz, float3(sum16, sum17, sum18)) * sum
        + sum21));
    output.texcoord4 = float3(sum1, sum2, sum3);
    output.texcoord5 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum25 * g_localFogForwardParams.w : sum25);
    output.texcoord6 = float4(value6, value7, value8, value9);
    output.texcoord7 = float4(value10, value11, value12, value13);
    output.texcoord9 = float4(value14, value15, value16, value17);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool UseOldCamoDetail,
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
    float dotProduct = dot(float2(sum, sum1), float2(sum, sum1));
    float product = metallicGlossMapSample.y * metallicGlossMapSample.y;
    float3 blended = lerp(diffuseMapSample.xyz, metallicGlossMapSample.y * diffuseMapSample.xyz
        / (max(diffuseMapSample.x, 0.05) + 0.01), metallicGlossMapSample.y);
    float2 sum3 = input.texcoord0 * tintTiling.xy + tintTiling.zw;
    float sum4 = sum3.x * tintRotation.x - sum3.y * tintRotation.y;
    float dotProduct1 = dot(sum3.yx, tintRotation.xy);
    float4 tintMapSample = tex2D(tintMapSampler, float2(sum4, dotProduct1));
    float product5 = tintMapSample.x * colorTint1.w;
    float product6 = tintMapSample.y * colorTint2.w;
    float product7 = tintMapSample.z * colorTint3.w;
    float product8 = tintMapSample.w * colorTint4.w;
    float3 sum5 = product8 * colorTint4.xyz
        + (product7 * colorTint3.xyz + (product5 * colorTint1.xyz + product6 * colorTint2.xyz));
    float factor = saturate(exclusionMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0).w
        * (UseOldCamoDetail ? 1.7 : 5.0));
    float3 direction = normalize(sqrt(1.0 - min(dotProduct, 1.0)) * input.texcoord1.yzx
        + (sum * input.texcoord2.yzx + sum1 * input.texcoord3.yzx));
    float4 camoEmissionMapSample = camoEmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared,
        float2(sum4, dotProduct1));
    float sum9 = (metallicGlossMapSample.x < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
    bool3 condition2 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float dotProduct2 = dot(direction.zxy, normalize(normalize(g_cameraPos.xyz - input.texcoord4) - g_sunLight.m_dir));

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float value1, value4, factor1, factor2;
    float3 value2, product9, sum7, sum8, value6;

    if (!UseOldCamoDetail)
    {
        float value = min(metallicGlossMapSample.z, 0.9999);
        float product1 = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;
        float product2 = product1 * product1;

        if (g_useNewWear)
        {
            value1 = saturate((value * 1.7 - product2 * g_repaintMetallic.w) / (1.0 - product2 * g_repaintMetallic.w));
        }
        else
        {
            float product3 = product2 * -g_repaintMetallic.w;

            value1 = saturate((product3 + value) / (product3 + 1.0));
        }

        float value3 = g_useNewWear ? dot(abs(factor - 0.5).xx, factor.xx) : factor;

        value4 = g_useNewWear ? 1.0 : factor;
        product9 = value4 * sum5;
        factor1 = saturate(1.0 - dot(float4(value3 * product5, value3 * product6, value3 * product7, value3
            * product8), float4(1.0, 1.0, 1.0, 1.0)));

        float2 sum6 = value + float2(-0.5, -1.0);
        float value5 = min(abs(sum6.x) * 2.0, 1.0);

        sum7 = (value5 * sum6.y + 1.0) * ((dot(blended, float3(0.3, 0.6, 0.1)) - blended) * 0.6) + blended;
        factor2 = saturate(lerp(g_repaintDetailFactor * 0.5 + 0.5, value, value5));
        sum8 = blended - g_baseColor.xyz * factor2;

        if (UseRepaint)
        {
            float3 sum2 = tex2D(colorIdMapSampler, input.texcoord0).x + float3(-0.2509804, -0.5019608, -0.0);
            float3 product4 = value1 * (abs(sum2) * abs(sum2) < 0.01 ? 1.0 : 0.0);
            bool4 condition = product4.xyzy < product4.zzxx;
            bool2 condition1 = condition.yw && condition.xz;

            value2 = condition1.x ? g_repaintColor1.xyz : condition1.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        }
        else
        {
            value2 = g_baseColor.xyz;
        }

        factor = value1;
    }
    else
    {
        value6 = lerp(blended, sum5, dot(float4(product5, product6, product7, product8), float4(1.0, 1.0, 1.0, 1.0))
            * factor);
    }

    if (!UseOldCamoDetail)
    {
        value6 = lerp(g_useNewWear ? sum7 : 1.0 / (1.0 - factor2) * sum8, factor1 * (value2 - sum5 * value4)
            + product9, value1);
    }

    float3 product10 = factor * (camoEmissionMapSample.w * (camoEmissionMapSample.xyz * camoEmissionParams.y));

    if (condition2.x)
    {
        float3 factor3 = saturate(input.texcoord6.xyw);
        float4 projectionDecalMap1Sample = g_projectionDecalMap1.Sample(SS_PROJECTION_DECALS_shared, factor3.xy);
        bool3 condition3 = 0.0 < input.texcoord6.xyz;
        bool3 condition4 = input.texcoord6.xyz < 1.0;
        float value7 = condition4.z && condition3.z && condition4.y && condition3.y && condition3.x && condition4.x
            ? 1.0 : 0.0;
        float factor4 = saturate(factor3.z
            * (sum9 * g_projectionDecal1Tint.w * (1.0 - excludeMaskAndAOMapSample.x) * projectionDecalMap1Sample.w)
            * value7);
        float4 value8 = g_projectionDecal1EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor4)
            : g_projectionDecal1EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord6.xy);

        value6 = lerp(value6, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, factor4);
        product10 = lerp(product10, value8.xyz * g_projectionDecal1EmissionParams.y, value7 * value8.w);
    }

    if (condition2.y)
    {
        float3 factor5 = saturate(input.texcoord7.xyw);
        float4 projectionDecalMap2Sample = g_projectionDecalMap2.Sample(SS_PROJECTION_DECALS_shared, factor5.xy);
        bool3 condition5 = 0.0 < input.texcoord7.xyz;
        bool3 condition6 = input.texcoord7.xyz < 1.0;
        float value9 = condition6.z && condition5.z && condition6.y && condition5.y && condition5.x && condition6.x
            ? 1.0 : 0.0;
        float factor6 = saturate(factor5.z
            * (sum9 * g_projectionDecal2Tint.w * (1.0 - excludeMaskAndAOMapSample.x) * projectionDecalMap2Sample.w)
            * value9);
        float4 value10 = g_projectionDecal2EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor6)
            : g_projectionDecal2EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord7.xy);

        value6 = lerp(value6, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, factor6);
        product10 = lerp(product10, value10.xyz * g_projectionDecal2EmissionParams.y, value9 * value10.w);
    }

    if (condition2.z)
    {
        float3 factor7 = saturate(input.texcoord9.xyw);
        float4 projectionDecalMap3Sample = g_projectionDecalMap3.Sample(SS_PROJECTION_DECALS_shared, factor7.xy);
        bool3 condition7 = 0.0 < input.texcoord9.xyz;
        bool3 condition8 = input.texcoord9.xyz < 1.0;
        float value11 = condition8.z && condition7.z && condition8.y && condition7.y && condition7.x && condition8.x
            ? 1.0 : 0.0;
        float factor8 = saturate(value11
            * (factor7.z * ((1.0 - excludeMaskAndAOMapSample.x) * (sum9 * g_projectionDecal3Tint.w)
            * projectionDecalMap3Sample.w)));
        float4 value12 = g_projectionDecal3EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor8)
            : g_projectionDecal3EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord9.xy);

        value6 = lerp(value6, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, factor8);
        product10 = lerp(product10, value12.xyz * g_projectionDecal3EmissionParams.y, value11 * value12.w);
    }

    float product11 = value6.z * max(dot(g_sh9[2], float4(1.0, direction)), 0.0001);
    float3 product12 = (product * pow(saturate(dotProduct2), g_specularParams.y) * 4.0 + value6)
        * (saturate(dot(-g_sunLight.m_dir.yzx, direction)) * g_sunLight.m_color.xyz);
    float sum10 = product12.x + value6.x * max(dot(g_sh9[0], float4(1.0, direction)), 0.0001);
    float sum11 = product12.y + value6.y * max(dot(g_sh9[1], float4(1.0, direction)), 0.0001);

    output.sv_target0 = float4((sum10 * excludeMaskAndAOMapSample.y + product10.x) * input.texcoord5.w
        + input.texcoord5.x, (sum11 * excludeMaskAndAOMapSample.y + product10.y) * input.texcoord5.w
        + input.texcoord5.y, ((product12.z + product11) * excludeMaskAndAOMapSample.y + product10.z)
        * input.texcoord5.w + input.texcoord5.z, 0.0);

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

PS_OUTPUT_1 fxo_entry3(PS_INPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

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
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_useOldCamoDetail, g_useRepaint);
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
            DepthAccess = (g_edgeDrawerMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_useBias) ? (g_reverseDepthEnable) ? 0.002 : -0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? GREATER : LEQUAL : (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? LESS : GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 4) ? EQUAL : DISABLE;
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

