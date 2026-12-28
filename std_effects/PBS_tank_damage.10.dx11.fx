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
float g_edgeDrawerData < bool exposedRuntime = true; >;
float4 g_clampXYLocalCoords < bool exposed = true; string groupName = "Clamp"; string xName = "Min X"; string yName = "Max X"; string zName = "Min Y"; string wName = "Max Y"; string xyzwControl = "Slider"; float4 xyzwRange = {-10, 10, 0.1, 2}; > = float4(-5.0, 5.0, 2.0, 8.0);
float4 g_clampThresholdGlowDepthSettings < bool exposed = true; string xGroupName = "Clamp"; string yGroupName = "Material Settings.Shading"; string zGroupName = "Depth"; string wGroupName = "Depth"; string xName = "Threshold"; string yName = "Glow"; string zName = "X Depth Weight"; string wName = "Y Depth Weight"; string xyzwControl = "Slider"; float4 xRange = {0, 1, 0.1, 2}; float4 yRange = {0, 100, 0.5, 2}; float4 zRange = {0, 1, 0.5, 2}; float4 wRange = {0, 1, 0.5, 2}; > = float4(0.9, 50.0, 12.0, 8.0);
float g_ditherValue < bool exposed = true; string name = "Dither Value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 1, 0.001, 3}; > = 1.0;
float4 g_detailUVTiling < bool exposed = true; string name = "Metallic Detail Map UV"; string desc = "Metallic Detail Map uv tiling"; string groupName = "Detail Settings"; float4 range = {1, 100, 0.01, 3}; > = float4(7.0, 7.0, 0.0, 0.0);
float g_metallicDetailInfluence < bool exposed = true; string name = "Detail Strength"; string desc = "The metallic detail feature strength"; string groupName = "Detail Settings"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
float4 g_metallicDetailParams < bool exposed = true; string xName = "Metallic Influence Detail Strength"; string yName = "Albedo-Gloss Influence Detail Strength"; string zName = "Metallic Cutoff"; string wName = "Albedo-Gloss Cutoff"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; string groupName = "Detail Settings"; > = float4(1.0, 1.0, 0.77, 0.24);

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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool g_useDetailMetallic < bool exposed = true; string name = "Use Detail Metallic"; string desc = "Use detail metallic map for apropriate tanks"; string groupName = "Detail Settings"; > = false : [true, false];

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
Texture2D metallicDetailMap < bool exposed = true; string name = "Metallic Detail Map"; string desc = "The detail map for metallic"; string groupName = "Detail Settings"; >;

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
    float3 texcoord7 : TEXCOORD7;
    float4 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
    float4 texcoord11 : TEXCOORD11;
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
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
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

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float value = float(input.tangent0 >> 8u & 255u);
    float value1 = float(input.tangent0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value * 0.007874016
        - 1.0, value1 * 0.007874016 - 1.0), (float3x3)g_world));
    float value2 = float(input.binormal0 >> 8u & 255u);
    float value3 = float(input.binormal0 >> 16u & 255u);
    float3 direction1 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    float3 direction2 = normalize(g_cameraPos.xyz - transformed);
    float3 sum3 = (direction * (dot(direction, direction2) * g_clampThresholdGlowDepthSettings.z)
        + dot(direction1, direction2) * g_clampThresholdGlowDepthSettings.w * direction1) * input.color0.w
        + transformed;
    bool condition = input.color0.w >= g_clampThresholdGlowDepthSettings.x;
    float3 sum4 = g_clampXYLocalCoords.x * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.z + g_world[3].xyz;
    float3 sum5 = g_clampXYLocalCoords.y * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.w + g_world[3].xyz;
    float3 value4 = condition ? min(max(sum4, sum5), max(sum3, min(sum4, sum5))) : sum3;
    float3 transformed1 = mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz;
    float3 direction3 = normalize(g_lastCameraPos.xyz - transformed1);
    float3 sum6 = (direction * (dot(direction, direction3) * g_clampThresholdGlowDepthSettings.z)
        + dot(direction1, direction3) * g_clampThresholdGlowDepthSettings.w * direction1) * input.color0.w
        + transformed1;
    float3 sum7 = g_clampXYLocalCoords.x * g_prevWorld[0].xyz + g_prevWorld[1].xyz * g_clampXYLocalCoords.z
        + g_prevWorld[3].xyz;
    float3 sum8 = g_clampXYLocalCoords.y * g_prevWorld[0].xyz + g_prevWorld[1].xyz * g_clampXYLocalCoords.w
        + g_prevWorld[3].xyz;
    bool3 condition1 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float value7, value5, value8, value6;

    if (condition1.x)
    {
        float3 product = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float2 product1 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float product2 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float sum9 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product1.y;
        float sum10 = sum9 * 2.0;
        float2 product3 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum11 = product3.yyx + product;
        float sum12 = 1.0 - (product.y + product.x) * 2.0;
        float product4 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum13 = product4 + product2;
        float sum14 = sum13 * 2.0;
        float sum15 = sum11.z * 2.0;
        float sum16 = product3.x - product.z;
        float sum17 = sum16 * 2.0;
        float2 sum18 = 1.0 - sum11.xy * 2.0;
        float sum19 = product4 - product2;
        float sum20 = sum19 * 2.0;
        float sum21 = product1.y + product1.x;
        float sum22 = sum21 * 2.0;
        float2 ratio = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float ratio1 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;
        float dotProduct = dot(-normalize(float3(sum14, sum18.x, sum17)), normalize(float3(sum, sum1, sum2)));

        value7 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio1 * sum14, sum18.x * ratio1, ratio1 * sum17,
            dot(float2(-dot(float3(sum14, sum18.x, sum17), g_projectionDecal1PosDoubleSided.xyz), 1.0),
            float2(ratio1, 0.5))));
        value5 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio.x * sum18.y, ratio.x * sum20, ratio.x * sum22,
            -dot(float3(sum18.y, sum20, sum22), g_projectionDecal1PosDoubleSided.xyz) * ratio.x)) * 0.5 + 0.5;
        value8 = (0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct) : dotProduct) >= 1.0
            - g_projectionDecal1ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value6 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(ratio.y * -sum10, ratio.y * -sum15, ratio.y * -sum12,
            -dot(float3(-sum10, -sum15, -sum12), g_projectionDecal1PosDoubleSided.xyz) * ratio.y)) * 0.5;
    }
    else
    {
        value7 = 0.0;
        value5 = 0.0;
        value8 = 0.0;
        value6 = 0.0;
    }

    float value11, value9, value12, value10;

    if (condition1.y)
    {
        float3 product5 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
        float2 product6 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
        float product7 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
        float sum23 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product6.y;
        float sum24 = sum23 * 2.0;
        float2 product8 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
        float3 sum25 = product8.yyx + product5;
        float sum26 = 1.0 - (product5.y + product5.x) * 2.0;
        float product9 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
        float sum27 = product9 + product7;
        float sum28 = sum27 * 2.0;
        float sum29 = sum25.z * 2.0;
        float sum30 = product8.x - product5.z;
        float sum31 = sum30 * 2.0;
        float2 sum32 = 1.0 - sum25.xy * 2.0;
        float sum33 = product9 - product7;
        float sum34 = sum33 * 2.0;
        float sum35 = product6.y + product6.x;
        float sum36 = sum35 * 2.0;
        float2 ratio2 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
        float ratio3 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;
        float dotProduct1 = dot(-normalize(float3(sum28, sum32.x, sum31)), normalize(float3(sum, sum1, sum2)));

        value11 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio3 * sum28, ratio3 * sum32.x, ratio3 * sum31,
            dot(float2(-dot(float3(sum28, sum32.x, sum31), g_projectionDecal2PosDoubleSided.xyz), 1.0),
            float2(ratio3, 0.5))));
        value9 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio2.x * sum32.y, ratio2.x * sum34, ratio2.x * sum36,
            -dot(float3(sum32.y, sum34, sum36), g_projectionDecal2PosDoubleSided.xyz) * ratio2.x)) * 0.5 + 0.5;
        value12 = (0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct1) : dotProduct1) >= 1.0
            - g_projectionDecal2ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value10 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(ratio2.y * -sum24, ratio2.y * -sum29, ratio2.y * -sum26,
            -dot(float3(-sum24, -sum29, -sum26), g_projectionDecal2PosDoubleSided.xyz) * ratio2.y)) * 0.5;
    }
    else
    {
        value11 = 0.0;
        value9 = 0.0;
        value12 = 0.0;
        value10 = 0.0;
    }

    float value15, value13, value16, value14;

    if (condition1.z)
    {
        float3 product10 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
        float2 product11 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
        float product12 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
        float sum37 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z - product11.y;
        float sum38 = sum37 * 2.0;
        float2 product13 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
        float3 sum39 = product13.yyx + product10;
        float sum40 = 1.0 - (product10.y + product10.x) * 2.0;
        float product14 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
        float sum41 = product14 + product12;
        float sum42 = sum41 * 2.0;
        float sum43 = sum39.z * 2.0;
        float sum44 = product13.x - product10.z;
        float sum45 = sum44 * 2.0;
        float2 sum46 = 1.0 - sum39.xy * 2.0;
        float sum47 = product14 - product12;
        float sum48 = sum47 * 2.0;
        float sum49 = product11.y + product11.x;
        float sum50 = sum49 * 2.0;
        float2 ratio4 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
        float ratio5 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
        float dotProduct2 = dot(-normalize(float3(sum42, sum46.x, sum45)), normalize(float3(sum, sum1, sum2)));

        value15 = dot(float4(input.position0.xyz, 1.0),
            float4(ratio5 * sum42, sum46.x * ratio5, ratio5 * sum45,
            dot(float2(-dot(float3(sum42, sum46.x, sum45), g_projectionDecal3PosDoubleSided.xyz), 1.0),
            float2(ratio5, 0.5))));
        value13 = dot(float4(input.position0.xyz, 1.0),
            float4(sum46.y * ratio4.x, sum48 * ratio4.x, sum50 * ratio4.x,
            -dot(float3(sum46.y, sum48, sum50), g_projectionDecal3PosDoubleSided.xyz) * ratio4.x)) * 0.5 + 0.5;
        value16 = (0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct2) : dotProduct2) >= 1.0
            - g_projectionDecal3ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value14 = 0.5 - dot(float4(input.position0.xyz, 1.0),
            float4(-sum38 * ratio4.y, -sum43 * ratio4.y, -sum40 * ratio4.y,
            -dot(float3(-sum38, -sum43, -sum40), g_projectionDecal3PosDoubleSided.xyz) * ratio4.y)) * 0.5;
    }
    else
    {
        value15 = 0.0;
        value13 = 0.0;
        value16 = 0.0;
        value14 = 0.0;
    }

    output.sv_position0 = mul(float4(value4, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum, sum1, sum2), (float3x3)g_world));
    output.texcoord2 = direction;
    output.texcoord3 = direction1;
    output.texcoord4 = mul(float4(condition ? min(max(sum7, sum8), max(sum6, min(sum7, sum8))) : sum6, 1.0),
        g_reprojectionMat).xyw;
    output.texcoord5 = 0.0;
    output.texcoord6 = input.color0;
    output.texcoord7 = value4;
    output.texcoord9 = float4(value5, value6, value7, value8);
    output.texcoord10 = float4(value9, value10, value11, value12);
    output.texcoord11 = float4(value13, value14, value15, value16);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input12 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool GpuDecalsEnable, uniform bool UseDetailMetallic)
{
    PS_OUTPUT output;
    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0);
    float sum = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum1 = normalMapSample.y * 2.0 - 1.0;
    float value1 = sqrt(1.0 - min(dot(float2(sum, sum1), float2(sum, sum1)), 1.0));
    bool condition = g_gpuDecalsBlockIndex < 65535u;
    bool3 condition1 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float excludeMaskAndAOMapY;

    if (GpuDecalsEnable)
    {
        excludeMaskAndAOMapY = condition ? excludeMaskAndAOMapSample.y : excludeMaskAndAOMapSample.y;
    }
    else
    {
        excludeMaskAndAOMapY = excludeMaskAndAOMapSample.y;
    }

    float value6 = input12 ? 1.0 : -1.0;
    float2 value7 = dynamicObject ? float2(5.0, 133.0) : float2(4.0, 132.0);

    output.sv_target3 = float4(g_writeGBufferVelocityBranch ? input.sv_position0.xy * g_TAAParams.zw
        - input.texcoord4.xy / input.texcoord4.z : 0.0, 0.0, 0.0);
    output.sv_target4 = 0.0;

    if (AlphaTestEnable)
    {
        float value = g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x;
        float value2 = frac(frac(dot(input.sv_position0.xy, float2(0.06711056, 0.00583715))) * 52.982918);

        if ((1.0 - value >= value2 * g_ditherValue ? 0.0 : 1.0) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    float metallicGlossMapY;
    float2 product2;

    if (UseDetailMetallic)
    {
        float3 product = g_metallicDetailInfluence * g_metallicDetailParams.xyy * float3(5.0, 0.35, 0.11);
        float2 factor = saturate((0.8 - metallicGlossMapSample.x) * float2(5.0, 3.0));
        float product1 = sqrt(saturate(metallicGlossMapSample.y - 0.22)) * factor.x;
        float3 sum2 = tex2D(metallicDetailMapSampler, input.texcoord0 * g_detailUVTiling.xy).xyz
            + float3(0.5, -0.5, -0.5);

        metallicGlossMapY = saturate(lerp(metallicGlossMapSample.y, metallicGlossMapSample.y * sum2.x, product1
            * saturate((g_metallicDetailParams.z - metallicGlossMapSample.y) * 5.0) * product.x));
        product2 = saturate(1.0 - (metallicGlossMapY - g_metallicDetailParams.w) * 10.0) * factor.y * sum2.yz
            * product.yz;
    }
    else
    {
        metallicGlossMapY = metallicGlossMapSample.y;
    }

    float metallicGlossMapX;

    if (UseDetailMetallic)
    {
        metallicGlossMapX = product2.x + metallicGlossMapSample.x;
    }
    else
    {
        metallicGlossMapX = metallicGlossMapSample.x;
    }

    float3 diffuseMapXyz;

    if (UseDetailMetallic)
    {
        diffuseMapXyz = product2.y + diffuseMapSample.xyz;
    }
    else
    {
        diffuseMapXyz = diffuseMapSample.xyz;
    }

    float sum3 = metallicGlossMapSample.z + (metallicGlossMapX < 0.742 ? 0.33 : 0.0);
    float2 value3;

    if (condition1.x)
    {
        float3 factor1 = saturate(input.texcoord9.xyw);
        float4 projectionDecalMap1Sample = g_projectionDecalMap1.Sample(SS_PROJECTION_DECALS_shared, factor1.xy);
        float product3 = factor1.z
            * (sum3 * g_projectionDecal1Tint.w * (1.0 - excludeMaskAndAOMapSample.x) * projectionDecalMap1Sample.w);
        bool3 condition2 = 0.0 < input.texcoord9.xyz;
        bool3 condition3 = input.texcoord9.xyz < 1.0;
        bool condition4 = condition2.x && condition3.x;
        float factor2 = saturate(product3
            * (condition3.z && condition2.z && condition3.y && condition2.y && condition4 ? 1.0 : 0.0));
        float factor3 = saturate((factor2 - 0.4) * 4.9999995);

        diffuseMapXyz = lerp(diffuseMapXyz, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, factor2);
        value3 = lerp(float2(metallicGlossMapX, metallicGlossMapY),
            g_projectionDecalGMMap1.Sample(SS_PROJECTION_DECALS_shared, factor1.xy).xy, factor3 * factor3
            * (3.0 - factor3 * 2.0));
    }
    else
    {
        value3 = float2(metallicGlossMapX, metallicGlossMapY);
    }

    if (condition1.y)
    {
        float3 factor4 = saturate(input.texcoord10.xyw);
        float4 projectionDecalMap2Sample = g_projectionDecalMap2.Sample(SS_PROJECTION_DECALS_shared, factor4.xy);
        float product4 = factor4.z
            * ((1.0 - excludeMaskAndAOMapSample.x) * (sum3 * g_projectionDecal2Tint.w) * projectionDecalMap2Sample.w);
        bool3 condition5 = 0.0 < input.texcoord10.xyz;
        bool3 condition6 = input.texcoord10.xyz < 1.0;
        bool condition7 = condition5.x && condition6.x;
        float factor5 = saturate((condition6.z && condition5.z && condition6.y && condition5.y && condition7 ? 1.0
            : 0.0) * product4);
        float factor6 = saturate((factor5 - 0.4) * 4.9999995);

        diffuseMapXyz = lerp(diffuseMapXyz, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, factor5);
        value3 = lerp(value3, g_projectionDecalGMMap2.Sample(SS_PROJECTION_DECALS_shared, factor4.xy).xy, factor6
            * factor6 * (3.0 - factor6 * 2.0));
    }

    if (condition1.z)
    {
        float3 factor7 = saturate(input.texcoord11.xyw);
        float4 projectionDecalMap3Sample = g_projectionDecalMap3.Sample(SS_PROJECTION_DECALS_shared, factor7.xy);
        float product5 = factor7.z
            * (sum3 * g_projectionDecal3Tint.w * (1.0 - excludeMaskAndAOMapSample.x) * projectionDecalMap3Sample.w);
        bool3 condition8 = 0.0 < input.texcoord11.xyz;
        bool3 condition9 = input.texcoord11.xyz < 1.0;
        bool condition10 = condition8.x && condition9.x;
        float factor8 = saturate(product5
            * (condition9.z && condition8.z && condition9.y && condition8.y && condition10 ? 1.0 : 0.0));
        float factor9 = saturate((factor8 - 0.4) * 4.9999995);

        diffuseMapXyz = lerp(diffuseMapXyz, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, factor8);
        value3 = lerp(value3, g_projectionDecalGMMap3.Sample(SS_PROJECTION_DECALS_shared, factor7.xy).xy, factor9
            * factor9 * (3.0 - factor9 * 2.0));
    }

    float3 value5;

    if (condition && g_decalsBufferEnable)
    {
        int2 value4 = int2(input.sv_position0.xy);

        if (g_decalsBuffer3.Load(int3(value4, 0)).x == g_gpuDecalsBlockIndex
            && g_decalsBufferDepth.Load(int3(value4, 0)).x >= input.sv_position0.z)
        {
            float4 decalsBuffer1Sample = g_decalsBuffer1.Load(int3(value4, 0));
            float4 decalsBuffer2Sample = g_decalsBuffer2.Load(int3(value4, 0));
            float sum4 = 1.0 - decalsBuffer2Sample.w;
            float3 sum5 = decalsBuffer1Sample.xyz * 2.0 - 1.0;

            diffuseMapXyz = diffuseMapXyz * sum4 + decalsBuffer2Sample.xyz;
            value3 = value3 * sum4 + g_decalsBuffer0.Load(int3(value4, 0)).yx;
            value5 = normalize(float3(lerp(sum, dot(input.texcoord2, sum5), decalsBuffer1Sample.w),
                lerp(sum1, dot(input.texcoord3, sum5), decalsBuffer1Sample.w),
                lerp(value1, dot(input.texcoord1, sum5), decalsBuffer1Sample.w)));
        }
        else
        {
            value5 = float3(sum, sum1, value1);
        }
    }
    else
    {
        value5 = float3(sum, sum1, value1);
    }

    if (GpuDecalsEnable)
    {
        value5 = condition ? normalize(value5) : value5;
    }

    output.sv_target0 = float4(value3.yx, 0.0, (applyOverlay ? value7.y : value7.x) * 0.003921569);
    output.sv_target2 = float4(diffuseMapXyz, 0.0);
    output.sv_target1 = float4(normalize(value5.z * (value6 * input.texcoord1)
        + (value5.x * input.texcoord2 + value5.y * input.texcoord3)) * 0.5 + 0.5, 1.0 - excludeMaskAndAOMapY);

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    float sum = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    uint value = uint(input.texcoord4);
    float3 instancingStream = g_instancingStream[value][0].xyz;
    float3 instancingStream1 = g_instancingStream[value][1].xyz;
    float3 instancingStream2 = g_instancingStream[value][2].xyz;
    float3 direction = normalize(float3(dot(instancingStream, float3(sum, sum1, sum2)),
        dot(instancingStream1, float3(sum, sum1, sum2)), dot(instancingStream2, float3(sum, sum1, sum2))));
    float dotProduct = dot(float4(instancingStream, g_instancingStream[value][0].w), float4(input.position0.xyz, 1.0));
    float dotProduct1 = dot(float4(instancingStream1, g_instancingStream[value][1].w),
        float4(input.position0.xyz, 1.0));
    float dotProduct2 = dot(float4(instancingStream2, g_instancingStream[value][2].w),
        float4(input.position0.xyz, 1.0));
    float3 direction1 = normalize(float3(g_cameraPos.x - dotProduct, g_cameraPos.y - dotProduct1, g_cameraPos.z
        - dotProduct2));
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float3 direction2 = normalize(float3(dot(instancingStream, float3(sum3, sum4, sum5)),
        dot(instancingStream1, float3(sum3, sum4, sum5)), dot(instancingStream2, float3(sum3, sum4, sum5))));
    float3 product = (direction2 * (dot(direction2, direction1) * g_clampThresholdGlowDepthSettings.z) + direction
        * (dot(direction, direction1) * g_clampThresholdGlowDepthSettings.w)) * input.color0.w;
    float sum6 = product.x + dotProduct;
    float sum7 = product.y + dotProduct1;
    float sum8 = product.z + dotProduct2;
    float3 sum9 = g_clampXYLocalCoords.x * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.z + g_world[3].xyz;
    float3 sum10 = g_clampXYLocalCoords.y * g_world[0].xyz + g_world[1].xyz * g_clampXYLocalCoords.w + g_world[3].xyz;
    float3 value1 = min(sum9, sum10);
    float3 value2 = max(sum9, sum10);
    bool condition = input.color0.w >= g_clampThresholdGlowDepthSettings.x;
    float value3 = condition ? min(value2.x, max(sum6, value1.x)) : sum6;
    float value4 = condition ? min(value2.y, max(sum7, value1.y)) : sum7;
    float value5 = condition ? min(value2.z, max(sum8, value1.z)) : sum8;
    float sum11 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz;
    float3 direction3 = normalize(g_lastCameraPos.xyz - transformed);
    float3 sum14 = (direction2 * (dot(direction2, direction3) * g_clampThresholdGlowDepthSettings.z)
        + dot(direction, direction3) * g_clampThresholdGlowDepthSettings.w * direction) * input.color0.w + transformed;
    float3 sum15 = g_clampXYLocalCoords.x * g_prevWorld[0].xyz + g_prevWorld[1].xyz * g_clampXYLocalCoords.z
        + g_prevWorld[3].xyz;
    float3 sum16 = g_clampXYLocalCoords.y * g_prevWorld[0].xyz + g_prevWorld[1].xyz * g_clampXYLocalCoords.w
        + g_prevWorld[3].xyz;

    output.sv_position0 = mul(float4(float3(value3, value4, value5), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(instancingStream, float3(sum11, sum12, sum13)),
        dot(instancingStream1, float3(sum11, sum12, sum13)), dot(instancingStream2, float3(sum11, sum12, sum13))));
    output.texcoord2 = direction2;
    output.texcoord3 = direction;
    output.texcoord4 = mul(float4(condition ? min(max(sum15, sum16), max(sum14, min(sum15, sum16))) : sum14, 1.0),
        g_reprojectionMat).xyw;
    output.texcoord5 = 0.0;
    output.texcoord6 = input.color0;
    output.texcoord7 = float3(value3, value4, value5);
    output.texcoord9 = 0.0;
    output.texcoord10 = 0.0;
    output.texcoord11 = 0.0;

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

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
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_gpuDecalsEnable, g_useDetailMetallic);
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
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_gpuDecalsEnable, g_useDetailMetallic);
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
            CullMode = CCW;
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

