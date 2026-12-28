// Decompiled by fxopack.

struct fxo_geometry_input_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float3 field2 : TEXCOORD1; float3 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float4 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD9; float3 field10 : TEXCOORD11; float4 field11 : TEXCOORD12; };
struct fxo_geometry_output_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float3 field2 : TEXCOORD1; float3 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float4 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD9; float3 field10 : TEXCOORD11; float4 field11 : TEXCOORD12; };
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
float4 g_fadeOffsetPivot < bool exposed = true; string GroupName = "Fade"; string xyzName = "Fade Pivot Offset"; >;
float4 g_fadeDir < bool exposed = true; string GroupName = "Fade"; string xyzName = "Fade Direction"; > = float4(0.0, 1.0, 0.0, 0.0);
float g_fadeFactor < bool exposed = true; string groupName = "Fade"; string name = "Fade Factor"; string control = "Slider"; float4 range = {-5, 5, 0.05, 2}; >;
float g_fadeAreaSize < bool exposed = true; string groupName = "Fade"; string name = "Fade Area Size"; string control = "Slider"; float4 range = {0, 10, 0.05, 2}; > = 1.0;
bool g_fadeTriangulateWireframe < bool exposed = true; string groupName = "Fade"; string name = "Triangulate Wireframe"; >;
bool g_fadeUseVertexDisplace < bool exposed = true; string groupName = "Fade"; string name = "Use Vertex Displace Along Normal"; >;
float g_wireframeWidth < bool exposed = true; string groupName = "Fade"; string name = "Wireframe Width"; string control = "Slider"; float4 range = {0, 10, 0.05, 2}; > = 1.0;
float g_wireframeBrightness < bool exposed = true; string groupName = "Fade"; string name = "Wireframe Brightness"; string control = "Slider"; float4 range = {0, 10, 0.05, 2}; > = 1.0;
float g_wireframeFillBrightness < bool exposed = true; string groupName = "Fade"; string name = "Wireframe Fill brightness"; string control = "Slider"; float4 range = {0, 10, 0.05, 2}; > = 1.0;
float g_wireVertexOffset < bool exposed = true; string groupName = "Fade"; string name = "Scale Of Vertex Displace Along Normal"; string control = "Slider"; float4 range = {-2, 2, 0.05, 2}; > = 0.025;
float4 g_wireframeEdgeColor < bool exposed = true; string name = "Wireframe Edge Color"; string groupName = "Fade"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_wireframeFillColor < bool exposed = true; string name = "Wireframe Fill Color"; string groupName = "Fade"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 1.0);
float g_edgeDrawerData < bool exposedRuntime = true; >;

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
selection bool g_usePreciseEdge = false : [true, false];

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
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord9 : TEXCOORD9;
    float3 texcoord11 : TEXCOORD11;
    float4 texcoord12 : TEXCOORD12;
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
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float factor = saturate(1.0
        - (dot(input.position0.xyz - g_fadeOffsetPivot.xyz, normalize(g_fadeDir.xyz)) * g_fadeAreaSize + g_fadeFactor));
    float value = g_fadeUseVertexDisplace ? sum * g_wireVertexOffset * factor + input.position0.x : input.position0.x;
    float value1 = g_fadeUseVertexDisplace ? sum1 * g_wireVertexOffset * factor + input.position0.y : input.position0.y;
    float value2 = g_fadeUseVertexDisplace ? sum2 * g_wireVertexOffset * factor + input.position0.z : input.position0.z;
    float3 transformed = mul(float4(float3(value, value1, value2), 1.0), g_world).xyz;
    float value3 = float(input.tangent0 >> 8u & 255u);
    float value4 = float(input.tangent0 >> 16u & 255u);
    float value5 = float(input.binormal0 >> 8u & 255u);
    float value6 = float(input.binormal0 >> 16u & 255u);
    float4 factor1 = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value7 = max(factor1.yw, factor1.xz);
    float value8 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value7.y, value7.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float3 sum3 = transformed - g_cameraPos.xyz;
    float dotProduct = dot(sum3, sum3);
    float value9 = rsqrt(dotProduct);
    float product = (0.001 < abs(sum3.y) ? sum3.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value9 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value8);
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    float sum4 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;
    bool3 condition1 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float value12, value10, value13, value11;

    if (condition1.x)
    {
        float3 product2 = g_projectionDecal1RotationQuaternion.xyw * g_projectionDecal1RotationQuaternion.xyx;
        float2 product3 = g_projectionDecal1RotationQuaternion.zw * g_projectionDecal1RotationQuaternion.xy;
        float product4 = g_projectionDecal1RotationQuaternion.w * g_projectionDecal1RotationQuaternion.z;
        float sum5 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.z - product3.y;
        float sum6 = sum5 * 2.0;
        float2 product5 = g_projectionDecal1RotationQuaternion.yz * g_projectionDecal1RotationQuaternion.z;
        float3 sum7 = product5.yyx + product2;
        float sum8 = 1.0 - (product2.y + product2.x) * 2.0;
        float product6 = g_projectionDecal1RotationQuaternion.x * g_projectionDecal1RotationQuaternion.y;
        float sum9 = product6 + product4;
        float sum10 = sum9 * 2.0;
        float sum11 = sum7.z * 2.0;
        float sum12 = product5.x - product2.z;
        float sum13 = sum12 * 2.0;
        float2 sum14 = 1.0 - sum7.xy * 2.0;
        float sum15 = product6 - product4;
        float sum16 = sum15 * 2.0;
        float sum17 = product3.y + product3.x;
        float sum18 = sum17 * 2.0;
        float2 ratio1 = 2.0 / g_projectionDecal1ScaleMaxAngleCos.xz;
        float ratio2 = 1.0 / g_projectionDecal1ScaleMaxAngleCos.y;
        float dotProduct1 = dot(-normalize(float3(sum10, sum14.x, sum13)), normalize(float3(sum, sum1, sum2)));

        value12 = dot(float4(value, value1, value2, 1.0),
            float4(ratio2 * sum10, sum14.x * ratio2, ratio2 * sum13,
            dot(float2(-dot(float3(sum10, sum14.x, sum13), g_projectionDecal1PosDoubleSided.xyz), 1.0),
            float2(ratio2, 0.5))));
        value10 = dot(float4(value, value1, value2, 1.0),
            float4(ratio1.x * sum14.y, ratio1.x * sum16, ratio1.x * sum18,
            -dot(float3(sum14.y, sum16, sum18), g_projectionDecal1PosDoubleSided.xyz) * ratio1.x)) * 0.5 + 0.5;
        value13 = (0.0 < g_projectionDecal1PosDoubleSided.w ? abs(dotProduct1) : dotProduct1) >= 1.0
            - g_projectionDecal1ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value11 = 0.5 - dot(float4(value, value1, value2, 1.0),
            float4(ratio1.y * -sum6, ratio1.y * -sum11, ratio1.y * -sum8,
            -dot(float3(-sum6, -sum11, -sum8), g_projectionDecal1PosDoubleSided.xyz) * ratio1.y)) * 0.5;
    }
    else
    {
        value12 = 0.0;
        value10 = 0.0;
        value13 = 0.0;
        value11 = 0.0;
    }

    float value16, value14, value17, value15;

    if (condition1.y)
    {
        float3 product7 = g_projectionDecal2RotationQuaternion.xyw * g_projectionDecal2RotationQuaternion.xyx;
        float2 product8 = g_projectionDecal2RotationQuaternion.zw * g_projectionDecal2RotationQuaternion.xy;
        float product9 = g_projectionDecal2RotationQuaternion.w * g_projectionDecal2RotationQuaternion.z;
        float sum19 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.z - product8.y;
        float sum20 = sum19 * 2.0;
        float2 product10 = g_projectionDecal2RotationQuaternion.yz * g_projectionDecal2RotationQuaternion.z;
        float3 sum21 = product10.yyx + product7;
        float sum22 = 1.0 - (product7.y + product7.x) * 2.0;
        float product11 = g_projectionDecal2RotationQuaternion.x * g_projectionDecal2RotationQuaternion.y;
        float sum23 = product11 + product9;
        float sum24 = sum23 * 2.0;
        float sum25 = sum21.z * 2.0;
        float sum26 = product10.x - product7.z;
        float sum27 = sum26 * 2.0;
        float2 sum28 = 1.0 - sum21.xy * 2.0;
        float sum29 = product11 - product9;
        float sum30 = sum29 * 2.0;
        float sum31 = product8.y + product8.x;
        float sum32 = sum31 * 2.0;
        float2 ratio3 = 2.0 / g_projectionDecal2ScaleMaxAngleCos.xz;
        float ratio4 = 1.0 / g_projectionDecal2ScaleMaxAngleCos.y;
        float dotProduct2 = dot(-normalize(float3(sum24, sum28.x, sum27)), normalize(float3(sum, sum1, sum2)));

        value16 = dot(float4(value, value1, value2, 1.0),
            float4(ratio4 * sum24, ratio4 * sum28.x, ratio4 * sum27,
            dot(float2(-dot(float3(sum24, sum28.x, sum27), g_projectionDecal2PosDoubleSided.xyz), 1.0),
            float2(ratio4, 0.5))));
        value14 = dot(float4(value, value1, value2, 1.0),
            float4(ratio3.x * sum28.y, ratio3.x * sum30, ratio3.x * sum32,
            -dot(float3(sum28.y, sum30, sum32), g_projectionDecal2PosDoubleSided.xyz) * ratio3.x)) * 0.5 + 0.5;
        value17 = (0.0 < g_projectionDecal2PosDoubleSided.w ? abs(dotProduct2) : dotProduct2) >= 1.0
            - g_projectionDecal2ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value15 = 0.5 - dot(float4(value, value1, value2, 1.0),
            float4(ratio3.y * -sum20, ratio3.y * -sum25, ratio3.y * -sum22,
            -dot(float3(-sum20, -sum25, -sum22), g_projectionDecal2PosDoubleSided.xyz) * ratio3.y)) * 0.5;
    }
    else
    {
        value16 = 0.0;
        value14 = 0.0;
        value17 = 0.0;
        value15 = 0.0;
    }

    float value20, value18, value21, value19;

    if (condition1.z)
    {
        float3 product12 = g_projectionDecal3RotationQuaternion.xyw * g_projectionDecal3RotationQuaternion.xyx;
        float2 product13 = g_projectionDecal3RotationQuaternion.zw * g_projectionDecal3RotationQuaternion.xy;
        float product14 = g_projectionDecal3RotationQuaternion.w * g_projectionDecal3RotationQuaternion.z;
        float sum33 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.z - product13.y;
        float sum34 = sum33 * 2.0;
        float2 product15 = g_projectionDecal3RotationQuaternion.yz * g_projectionDecal3RotationQuaternion.z;
        float3 sum35 = product15.yyx + product12;
        float sum36 = 1.0 - (product12.y + product12.x) * 2.0;
        float product16 = g_projectionDecal3RotationQuaternion.x * g_projectionDecal3RotationQuaternion.y;
        float sum37 = product16 + product14;
        float sum38 = sum37 * 2.0;
        float sum39 = sum35.z * 2.0;
        float sum40 = product15.x - product12.z;
        float sum41 = sum40 * 2.0;
        float2 sum42 = 1.0 - sum35.xy * 2.0;
        float sum43 = product16 - product14;
        float sum44 = sum43 * 2.0;
        float sum45 = product13.y + product13.x;
        float sum46 = sum45 * 2.0;
        float2 ratio5 = 2.0 / g_projectionDecal3ScaleMaxAngleCos.xz;
        float ratio6 = 1.0 / g_projectionDecal3ScaleMaxAngleCos.y;
        float dotProduct3 = dot(-normalize(float3(sum38, sum42.x, sum41)), normalize(float3(sum, sum1, sum2)));

        value20 = dot(float4(value, value1, value2, 1.0),
            float4(ratio6 * sum38, sum42.x * ratio6, ratio6 * sum41,
            dot(float2(-dot(float3(sum38, sum42.x, sum41), g_projectionDecal3PosDoubleSided.xyz), 1.0),
            float2(ratio6, 0.5))));
        value18 = dot(float4(value, value1, value2, 1.0),
            float4(sum42.y * ratio5.x, sum44 * ratio5.x, sum46 * ratio5.x,
            -dot(float3(sum42.y, sum44, sum46), g_projectionDecal3PosDoubleSided.xyz) * ratio5.x)) * 0.5 + 0.5;
        value21 = (0.0 < g_projectionDecal3PosDoubleSided.w ? abs(dotProduct3) : dotProduct3) >= 1.0
            - g_projectionDecal3ScaleMaxAngleCos.w ? 1.0 : 0.0;
        value19 = 0.5 - dot(float4(value, value1, value2, 1.0),
            float4(-sum34 * ratio5.y, -sum39 * ratio5.y, -sum36 * ratio5.y,
            -dot(float3(-sum34, -sum39, -sum36), g_projectionDecal3PosDoubleSided.xyz) * ratio5.y)) * 0.5;
    }
    else
    {
        value20 = 0.0;
        value18 = 0.0;
        value21 = 0.0;
        value19 = 0.0;
    }

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(mul(float3(sum, sum1, sum2), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value3 * 0.007874016
        - 1.0, value4 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value5 * 0.007874016
        - 1.0, value6 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord4 = transformed;
    output.texcoord5 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum4 * g_localFogForwardParams.w : sum4);
    output.texcoord6 = float4(value10, value11, value12, value13);
    output.texcoord7 = float4(value14, value15, value16, value17);
    output.texcoord9 = float4(value18, value19, value20, value21);
    output.texcoord11 = 0.0;
    output.texcoord12 = float4(value, value1, value2, input.position0.w);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool UseOldCamoDetail,
    uniform bool UseRepaint)
{
    PS_OUTPUT output;
    float3 product = g_wireframeBrightness * g_wireframeEdgeColor.xyz;
    float3 factor = saturate((input.texcoord11 - (abs(ddx(input.texcoord11)) + abs(ddy(input.texcoord11)))
        * g_wireframeWidth) * 10000.0);
    float3 product1 = factor * factor * (3.0 - factor * 2.0);
    float value = min(product1.z, product1.y);
    float sum = dot(input.texcoord12.xyz - g_fadeOffsetPivot.xyz, normalize(g_fadeDir.xyz)) * g_fadeAreaSize
        + g_fadeFactor;
    float2 product2 = input.sv_position0.xy * 4.0;
    float4 value1 = product2.yyxx >= -product2.yyxx ? float4(4.0, 0.25, 4.0, 0.25) : float4(-4.0, -0.25, -4.0, -0.25);
    uint2 value2 = uint2(frac(value1.yw * input.sv_position0.yx) * value1.xz);
    uint value3 = value2.x + (value2.y << 2u);
    float value4 = value3 == 14u ? 0.8235294 : 0.3529412;
    bool condition = value3 == 13u;
    float value5 = value3 == 10u ? 0.11764706 : value3 == 11u ? 0.5882353 : value3 == 12u ? 0.9411765 : condition
        ? 0.47058824 : value4;
    bool condition1 = value3 == 9u;
    float value6 = value3 == 6u ? 0.88235295 : value3 == 7u ? 0.4117647 : value3 == 8u ? 0.23529412 : condition1
        ? 0.7058824 : value5;
    bool condition2 = value3 == 5u;
    float value7 = value3 == 2u ? 0.1764706 : value3 == 3u ? 0.64705884 : value3 == 4u ? 0.7647059 : condition2
        ? 0.29411766 : value6;

    if (sum - (value3 == 0u ? 0.05882353 : value3 == 1u ? 0.5294118 : value7) - 0.0001 < 0.0)
    {
        discard;
    }

    float4 metallicGlossMapSample = metallicGlossMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 normalMapSample = normalMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 diffuseMapSample = diffuseMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared, input.texcoord0);
    float4 excludeMaskAndAOMapSample = excludeMaskAndAOMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_AUTO_shared,
        input.texcoord0);
    float sum1 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum2 = normalMapSample.y * 2.0 - 1.0;
    float dotProduct = dot(float2(sum1, sum2), float2(sum1, sum2));
    float product3 = metallicGlossMapSample.y * metallicGlossMapSample.y;
    float3 blended = lerp(diffuseMapSample.xyz, metallicGlossMapSample.y * diffuseMapSample.xyz
        / (max(diffuseMapSample.x, 0.05) + 0.01), metallicGlossMapSample.y);
    float value8 = min(metallicGlossMapSample.z, 0.9999);
    float product4 = excludeMaskAndAOMapSample.y * excludeMaskAndAOMapSample.y;
    float product5 = product4 * product4;
    float value9;

    if (g_useNewWear)
    {
        value9 = saturate((value8 * 1.7 - product5 * g_repaintMetallic.w) / (1.0 - product5 * g_repaintMetallic.w));
    }
    else
    {
        float product6 = product5 * -g_repaintMetallic.w;

        value9 = saturate((product6 + value8) / (product6 + 1.0));
    }

    float3 direction = normalize(sqrt(1.0 - min(dotProduct, 1.0)) * input.texcoord1.yzx
        + (sum1 * input.texcoord2.yzx + sum2 * input.texcoord3.yzx));
    float4 camoEmissionMapSample = camoEmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord0);
    float3 product9 = value9 * (camoEmissionMapSample.w * (camoEmissionMapSample.xyz * camoEmissionParams.y));
    float sum6 = (metallicGlossMapSample.x < 0.742 ? 0.33 : 0.0) + metallicGlossMapSample.z;
    bool3 condition5 = int3(0, 1, 2) < g_enabledProjectionDecalsCount;
    float dotProduct1 = dot(direction.zxy, normalize(normalize(g_cameraPos.xyz - input.texcoord4) - g_sunLight.m_dir));

    if (AlphaTestEnable)
    {
        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (UseRepaint)
    {
        float3 sum3 = tex2D(colorIdMapSampler, input.texcoord0).x + float3(-0.2509804, -0.5019608, -0.0);
        float3 product7 = value9 * (abs(sum3) * abs(sum3) < 0.01 ? 1.0 : 0.0);
        bool4 condition3 = product7.xyzy < product7.zzxx;
        bool2 condition4 = condition3.yw && condition3.xz;
        float3 value10 = condition4.x ? g_repaintColor1.xyz : condition4.y ? g_repaintColor2.xyz : g_repaintColor3.xyz;
        float3 product8 = (dot(blended, float3(0.3, 0.6, 0.1)) - blended) * 0.6;
        float2 sum4 = value8 + float2(-0.5, -1.0);
        float value11 = min(abs(sum4.x) * 2.0, 1.0);
        float sum5 = value11 * sum4.y + 1.0;
        float factor1 = saturate(lerp(g_repaintDetailFactor * 0.5 + 0.5, value8, value11));

        blended = lerp(g_useNewWear ? sum5 * product8 + blended : 1.0 / (1.0 - factor1)
            * (blended - g_baseColor.xyz * factor1), value10, value9);
    }

    if (condition5.x)
    {
        float3 factor2 = saturate(input.texcoord6.xyw);
        float4 projectionDecalMap1Sample = g_projectionDecalMap1.Sample(SS_PROJECTION_DECALS_shared, factor2.xy);
        bool3 condition6 = 0.0 < input.texcoord6.xyz;
        bool3 condition7 = input.texcoord6.xyz < 1.0;
        float value12 = condition7.z && condition6.z && condition7.y && condition6.y && condition6.x && condition7.x
            ? 1.0 : 0.0;
        float factor3 = saturate(factor2.z
            * (sum6 * g_projectionDecal1Tint.w * (1.0 - excludeMaskAndAOMapSample.x) * projectionDecalMap1Sample.w)
            * value12);
        float4 value13 = g_projectionDecal1EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor3)
            : g_projectionDecal1EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord6.xy);

        blended = lerp(blended, projectionDecalMap1Sample.xyz * g_projectionDecal1Tint.xyz, factor3);
        product9 = lerp(product9, value13.xyz * g_projectionDecal1EmissionParams.y, value12 * value13.w);
    }

    if (condition5.y)
    {
        float3 factor4 = saturate(input.texcoord7.xyw);
        float4 projectionDecalMap2Sample = g_projectionDecalMap2.Sample(SS_PROJECTION_DECALS_shared, factor4.xy);
        bool3 condition8 = 0.0 < input.texcoord7.xyz;
        bool3 condition9 = input.texcoord7.xyz < 1.0;
        float value14 = condition9.z && condition8.z && condition9.y && condition8.y && condition8.x && condition9.x
            ? 1.0 : 0.0;
        float factor5 = saturate(factor4.z
            * (sum6 * g_projectionDecal2Tint.w * (1.0 - excludeMaskAndAOMapSample.x) * projectionDecalMap2Sample.w)
            * value14);
        float4 value15 = g_projectionDecal2EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor5)
            : g_projectionDecal2EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord7.xy);

        blended = lerp(blended, projectionDecalMap2Sample.xyz * g_projectionDecal2Tint.xyz, factor5);
        product9 = lerp(product9, value15.xyz * g_projectionDecal2EmissionParams.y, value14 * value15.w);
    }

    if (condition5.z)
    {
        float3 factor6 = saturate(input.texcoord9.xyw);
        float4 projectionDecalMap3Sample = g_projectionDecalMap3.Sample(SS_PROJECTION_DECALS_shared, factor6.xy);
        bool3 condition10 = 0.0 < input.texcoord9.xyz;
        bool3 condition11 = input.texcoord9.xyz < 1.0;
        float value16 = condition11.z && condition10.z && condition11.y && condition10.y && condition10.x
            && condition11.x ? 1.0 : 0.0;
        float factor7 = saturate(value16
            * (factor6.z * ((1.0 - excludeMaskAndAOMapSample.x) * (sum6 * g_projectionDecal3Tint.w)
            * projectionDecalMap3Sample.w)));
        float4 value17 = g_projectionDecal3EmissionParams.z < 0.0001 ? float4(0.0, 0.0, 0.0, factor7)
            : g_projectionDecal3EmissionMap.Sample(SS_FILTER_LINEAR_ADDRESS_AUTO_shared, input.texcoord9.xy);

        blended = lerp(blended, projectionDecalMap3Sample.xyz * g_projectionDecal3Tint.xyz, factor7);
        product9 = lerp(product9, value17.xyz * g_projectionDecal3EmissionParams.y, value16 * value17.w);
    }

    float3 sum7 = product9 * saturate(sum)
        + saturate((1.0 - sum) * lerp(product, g_wireframeFillColor.xyz * g_wireframeFillBrightness,
        min(value, product1.x)));
    float product10 = max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * blended.z;
    float3 product11 = (product3 * pow(saturate(dotProduct1), g_specularParams.y) * 4.0 + blended)
        * (saturate(dot(-g_sunLight.m_dir.yzx, direction)) * g_sunLight.m_color.xyz);
    float sum8 = product11.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * blended.x;
    float sum9 = product11.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * blended.y;

    output.sv_target0 = float4((sum8 * excludeMaskAndAOMapSample.y + sum7.x) * input.texcoord5.w + input.texcoord5.x,
        (sum9 * excludeMaskAndAOMapSample.y + sum7.y) * input.texcoord5.w + input.texcoord5.y,
        ((product11.z + product10) * excludeMaskAndAOMapSample.y + sum7.z) * input.texcoord5.w + input.texcoord5.z,
        0.0);

    return output;
}


[maxvertexcount(3)]
void fxo_entry2(triangle fxo_geometry_input_1 vertices[3], inout TriangleStream<fxo_geometry_output_1> geometryStream)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    float4 v7[3];
    float4 v8[3];
    float4 v9[3];
    float4 v10[3];
    float4 v11[3];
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
    float4 o10 = 0;
    float4 o11 = 0;
    fxo_geometry_output_1 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v2[0].xyz = vertices[0].field2;
    v2[1].xyz = vertices[1].field2;
    v2[2].xyz = vertices[2].field2;
    v3[0].xyz = vertices[0].field3;
    v3[1].xyz = vertices[1].field3;
    v3[2].xyz = vertices[2].field3;
    v4[0].xyz = vertices[0].field4;
    v4[1].xyz = vertices[1].field4;
    v4[2].xyz = vertices[2].field4;
    v5[0].xyz = vertices[0].field5;
    v5[1].xyz = vertices[1].field5;
    v5[2].xyz = vertices[2].field5;
    v6[0].xyzw = vertices[0].field6;
    v6[1].xyzw = vertices[1].field6;
    v6[2].xyzw = vertices[2].field6;
    v7[0].xyzw = vertices[0].field7;
    v7[1].xyzw = vertices[1].field7;
    v7[2].xyzw = vertices[2].field7;
    v8[0].xyzw = vertices[0].field8;
    v8[1].xyzw = vertices[1].field8;
    v8[2].xyzw = vertices[2].field8;
    v9[0].xyzw = vertices[0].field9;
    v9[1].xyzw = vertices[1].field9;
    v9[2].xyzw = vertices[2].field9;
    v10[0].xyz = vertices[0].field10;
    v10[1].xyz = vertices[1].field10;
    v10[2].xyz = vertices[2].field10;
    v11[0].xyzw = vertices[0].field11;
    v11[1].xyzw = vertices[1].field11;
    v11[2].xyzw = vertices[2].field11;

    o0.xyzw = (v0[0]).xyzw;
    o1.xy = (v1[0].xyxx).xy;
    o2.xyz = (v2[0].xyzx).xyz;
    o3.xyz = (v3[0].xyzx).xyz;
    o4.xyz = (v4[0].xyzx).xyz;
    o5.xyz = (v5[0].xyzx).xyz;
    o6.xyzw = (v6[0]).xyzw;
    o7.xyzw = (v7[0]).xyzw;
    o8.xyzw = (v8[0]).xyzw;
    o9.xyzw = (v9[0]).xyzw;

    precise float4 fxo_tmp_precise_s1 = ((-v11[2]) + v11[1]);
    precise float4 fxo_tmp_precise_s2 = ((-v11[1]) + v11[0]);
    float4 fxo_tmp_expr_s3 = dot(fxo_tmp_precise_s1.xyzw, fxo_tmp_precise_s1.xyzw).xxxx;
    uint4 fxo_tmp_ssa_s4 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s3).x, asuint(dot(fxo_tmp_precise_s2.xyzw, fxo_tmp_precise_s2.xyzw).xxxx).y, asuint(fxo_tmp_expr_s3).x, asuint(fxo_tmp_expr_s3).x)))));
    uint4 fxo_tmp_ssa_s5 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)) < asfloat(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)))) ? 0xffffffffu : 0u)));
    precise float4 fxo_tmp_precise_s6 = ((-v11[2]) + v11[0]);
    float4 fxo_tmp_expr_s7 = dot(fxo_tmp_precise_s6.xyzw, fxo_tmp_precise_s6.xyzw).xxxx;
    uint4 fxo_tmp_ssa_s8 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s7).w, asuint(fxo_tmp_expr_s7).w, asuint(fxo_tmp_expr_s7).w, asuint(fxo_tmp_expr_s7).w)))));
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s4.x)) < asfloat(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s8.w)))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s10 = fxo_tmp_ssa_s5.z;
    uint4 fxo_tmp_expr_s11 = uint4(fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10, fxo_tmp_expr_s10);
    uint fxo_tmp_expr_s12 = fxo_tmp_ssa_s9.x;
    uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12, fxo_tmp_expr_s12);
    uint4 fxo_tmp_expr_s14 = (fxo_tmp_expr_s11 & fxo_tmp_expr_s13);
    uint4 fxo_tmp_ssa_s15 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)) < asfloat(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s16 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y, fxo_tmp_ssa_s4.y)) < asfloat(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)))) ? 0xffffffffu : 0u)));
    uint4 fxo_tmp_ssa_s17 = asuint((asfloat(((asfloat(uint4(fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w, fxo_tmp_ssa_s8.w)) < asfloat(uint4(fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x, fxo_tmp_ssa_s4.x)))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s18 = fxo_tmp_ssa_s15.z;
    uint4 fxo_tmp_expr_s19 = uint4(fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18, fxo_tmp_expr_s18);
    uint fxo_tmp_expr_s20 = fxo_tmp_ssa_s9.w;
    uint4 fxo_tmp_expr_s21 = uint4(fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20);
    uint4 fxo_tmp_expr_s22 = (fxo_tmp_expr_s19 & fxo_tmp_expr_s21);
    uint4 fxo_tmp_expr_s23 = uint4(fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.z, fxo_tmp_expr_s14.z);
    uint4 fxo_tmp_expr_s24 = (fxo_tmp_expr_s23 & uint4(0u, 0u, 1065353216u, 0u));
    uint4 fxo_tmp_ssa_s25 = asuint((asuint(asfloat(uint4(fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.y, fxo_tmp_expr_s22.y))) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : asfloat(uint4(fxo_tmp_expr_s24.x, fxo_tmp_expr_s24.x, fxo_tmp_expr_s24.y, fxo_tmp_expr_s24.z))));
    uint fxo_tmp_expr_s26 = fxo_tmp_ssa_s16.y;
    uint4 fxo_tmp_expr_s27 = uint4(fxo_tmp_expr_s26, fxo_tmp_expr_s26, fxo_tmp_expr_s26, fxo_tmp_expr_s26);
    uint fxo_tmp_expr_s28 = fxo_tmp_ssa_s17.x;
    uint4 fxo_tmp_expr_s29 = uint4(fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28, fxo_tmp_expr_s28);
    uint4 fxo_tmp_expr_s30 = (fxo_tmp_expr_s27 & fxo_tmp_expr_s29);
    uint4 fxo_tmp_ssa_s31 = asuint((asuint(asfloat(uint4(fxo_tmp_expr_s30.x, fxo_tmp_expr_s30.x, fxo_tmp_expr_s30.x, fxo_tmp_expr_s30.x))) != 0u ? float4(1.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(fxo_tmp_ssa_s25.y, fxo_tmp_ssa_s25.z, fxo_tmp_ssa_s25.w, fxo_tmp_ssa_s25.y))));
    uint4 fxo_tmp_ssa_s32 = asuint((asuint(float4(g_fadeFactor, g_fadeAreaSize, asfloat((g_fadeTriangulateWireframe) ? 0xffffffffu : 0u), asfloat((g_fadeUseVertexDisplace) ? 0xffffffffu : 0u)).zzzz) != 0u ? float4(0.0f, 0.0f, 0.0f, 0.0f) : asfloat(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.y, fxo_tmp_ssa_s31.z, fxo_tmp_ssa_s31.x))));
    precise float4 fxo_tmp_precise_s33 = (asfloat(uint4(fxo_tmp_ssa_s32.x, fxo_tmp_ssa_s32.y, fxo_tmp_ssa_s32.z, fxo_tmp_ssa_s32.x)) + float4(1.0f, 0.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s34 = asuint((fxo_tmp_precise_s33));

    r0.xyz = fxo_tmp_ssa_s32.xyz;
    r0.w = fxo_tmp_ssa_s25.w;
    r1.xyz = asuint(fxo_tmp_ssa_s34).xyz;
    r1.w = fxo_tmp_ssa_s9.w;
    o10.xyz = (asfloat(r1.xyzx)).xyz;
    o11.xyzw = (v11[0]).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xyz;
    stageVertex.field4 = o4.xyz;
    stageVertex.field5 = o5.xyz;
    stageVertex.field6 = o6.xyzw;
    stageVertex.field7 = o7.xyzw;
    stageVertex.field8 = o8.xyzw;
    stageVertex.field9 = o9.xyzw;
    stageVertex.field10 = o10.xyz;
    stageVertex.field11 = o11.xyzw;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[1]).xyzw;
    o1.xy = (v1[1].xyxx).xy;
    o2.xyz = (v2[1].xyzx).xyz;
    o3.xyz = (v3[1].xyzx).xyz;
    o4.xyz = (v4[1].xyzx).xyz;
    o5.xyz = (v5[1].xyzx).xyz;
    o6.xyzw = (v6[1]).xyzw;
    o7.xyzw = (v7[1]).xyzw;
    o8.xyzw = (v8[1]).xyzw;
    o9.xyzw = (v9[1]).xyzw;

    precise float4 fxo_tmp_precise_s35 = (asfloat(r0.xyzx) + float4(0.0f, 1.0f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s36 = asuint((fxo_tmp_precise_s35));
    precise float4 fxo_tmp_precise_s37 = (asfloat(r0.xyzx) + float4(0.0f, 0.0f, 1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s38 = asuint((fxo_tmp_precise_s37));

    r0.xyz = asuint(fxo_tmp_ssa_s38).xyz;
    r1.xyz = asuint(fxo_tmp_ssa_s36).xyz;
    o10.xyz = (asfloat(r1.xyzx)).xyz;
    o11.xyzw = (v11[1]).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xyz;
    stageVertex.field4 = o4.xyz;
    stageVertex.field5 = o5.xyz;
    stageVertex.field6 = o6.xyzw;
    stageVertex.field7 = o7.xyzw;
    stageVertex.field8 = o8.xyzw;
    stageVertex.field9 = o9.xyzw;
    stageVertex.field10 = o10.xyz;
    stageVertex.field11 = o11.xyzw;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[2]).xyzw;
    o1.xy = (v1[2].xyxx).xy;
    o2.xyz = (v2[2].xyzx).xyz;
    o3.xyz = (v3[2].xyzx).xyz;
    o4.xyz = (v4[2].xyzx).xyz;
    o5.xyz = (v5[2].xyzx).xyz;
    o6.xyzw = (v6[2]).xyzw;
    o7.xyzw = (v7[2]).xyzw;
    o8.xyzw = (v8[2]).xyzw;
    o9.xyzw = (v9[2]).xyzw;
    o10.xyz = (asfloat(r0.xyzx)).xyz;
    o11.xyzw = (v11[2]).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xyz;
    stageVertex.field4 = o4.xyz;
    stageVertex.field5 = o5.xyz;
    stageVertex.field6 = o6.xyzw;
    stageVertex.field7 = o7.xyzw;
    stageVertex.field8 = o8.xyzw;
    stageVertex.field9 = o9.xyzw;
    stageVertex.field10 = o10.xyz;
    stageVertex.field11 = o11.xyzw;
    geometryStream.Append(stageVertex);

    return;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);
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
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_useOldCamoDetail, g_useRepaint);
        GeometryShader = compile gs_5_0 fxo_entry2();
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4(g_usePreciseEdge);
    }
}

