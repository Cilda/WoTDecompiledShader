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
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_layoutExtra < bool exposed = true; string xControl = "CheckBox"; string xGroupName = "Global Maps"; string xName = "Global Normal Apply"; string desc = "Enables normal blending with Global Normal texture"; >;
float4 g_dirtColorParams < bool exposed = true; string xGroupName = "Dirt Settings"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 1, 0.01, 2}; string xName = "Gloss"; string yGroupName = "Tile 1"; string yName = "Weight - ColorTex Albedo"; string zGroupName = "Tile 2"; string zName = "Weight - ColorTex Albedo"; string wGroupName = "Tile 3"; string wName = "Weight - ColorTex Albedo"; > = float4(0.9, 0.0, 0.0, 0.0);
float4 g_glossColorParams < bool exposed = true; string xyzControl = "Slider"; float4 xyzRange = {0, 1, 0.01, 2}; string xGroupName = "Tile 1"; string xName = "Weight - ColorTex Gloss"; string yGroupName = "Tile 2"; string yName = "Weight - ColorTex Gloss"; string zGroupName = "Tile 3"; string zName = "Weight - ColorTex Gloss"; >;
float4 g_rtaRecolorParams < bool exposed = true; string xyzControl = "Slider"; float4 xyzRange = {0, 1, 0.01, 2}; string xGroupName = "Tile 1"; string xName = "Weight - RTA Recolor Cancel"; string yGroupName = "Tile 2"; string yName = "Weight - RTA Recolor Cancel"; string zGroupName = "Tile 3"; string zName = "Weight - RTA Recolor Cancel"; >;
float4 g_dirtTint < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Tint Color"; string desc = "RGB - tint color, A - transparency"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
float4 g_tile0TintBase < bool exposed = true; string groupName = "Tile 1"; string name = "Tile Tint Color"; string desc = "RGB - albedo, A - gloss"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
float4 g_tile1TintBase < bool exposed = true; string groupName = "Tile 2"; string name = "Tile Tint Color"; string desc = "RGB - albedo, A - gloss"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
float4 g_tile2TintBase < bool exposed = true; string groupName = "Tile 3"; string name = "Tile Tint Color"; string desc = "RGB - albedo, A - gloss"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string xyzwControl = "Slider"; string xName = "Dirt Colorization"; float4 xRange = {0, 1, 0.05, 2}; string yName = "Metalness"; float4 yRange = {0, 1, 0.01, 2}; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.0, 0.0, 1.0);
float4 g_saturationParams < bool exposed = true; string control = "Slider"; string desc = "Saturation adjustment. Desaturation [-1..0) Saturation (0..2]"; float4 range = {-1, 2, 0.01, 2}; string xGroupName = "Tile 1"; string xName = "Tile Saturation"; string yGroupName = "Tile 2"; string yName = "Tile Saturation"; string zGroupName = "Tile 3"; string zName = "Tile Saturation"; string wGroupName = "Global Maps"; string wName = "Color Texture Saturation"; >;
float4 g_tileUVScale < bool exposed = true; string control = "DragControl"; float4 range = {0, 20, 0.01, 2}; string zwGroupName = "Global Maps"; string zwName = "Global Normal UV Scale"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_offsetTile01 < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string xyGroupName = "Tile 1"; string xyControl = "DragControl"; string xyName = "Tile UV Offset"; string zwGroupName = "Tile 2"; string zwControl = "DragControl"; string zwName = "Tile UV Offset"; >;
float4 g_offsetTile2Dirt < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string xyGroupName = "Tile 3"; string xyControl = "DragControl"; string xyName = "Tile UV Offset"; string zwGroupName = "Dirt Settings"; string zwControl = "DragControl"; string zwName = "Dirt UV Offset"; >;
float4 g_scaleDirt < bool exposed = true; string control = "DragControl"; string xyGroupName = "Dirt Settings"; float4 xyRange = {0, 20, 0.01, 2}; string xyName = "Dirt Scale"; string zwGroupName = "Tile 1"; string zwName = "Tile UV Scale"; float4 zwRange = {0, 100, 0.01, 2}; > = float4(0.73, 0.73, 1.0, 1.0);
float4 g_tilesUVScale1 < bool exposed = true; float4 range = {0, 100, 0.01, 2}; string control = "DragControl"; string xyGroupName = "Tile 2"; string xyName = "Tile UV Scale"; string zwGroupName = "Tile 3"; string zwName = "Tile UV Scale"; > = float4(1.0, 1.0, 1.0, 1.0);
int g_uvSet < bool exposed = true; string groupName = "Global Maps"; string name = "Blend Map UV Channel"; string desc = "Select UV channel for Blend Mask"; string control = "ComboBox"; string values = "('UV0', 0);('UV1', 1);"; > = 1;
float4 g_tileMacroParams < bool exposed = true; string control = "DragControl"; string groupName = "Macro"; float4 xyRange = {0, 20, 0.01, 3}; float4 zwRange = {0, 10, 0.01, 2}; string xyName = "Macro UV Scale"; string zwName = "Macro UV Offset"; > = float4(0.43, 0.43, 0.0, 0.0);
float4 g_macroFade < bool exposed = true; string control = "DragControl"; string groupName = "Macro"; string xyName = "Fade-in (Near plane)"; float4 xyRange = {-100, 100, 0.1, 2}; string zwName = "Fade-out (Far plane)"; float4 zRange = {101, 10000, 0.1, 2}; float4 wRange = {0.01, 10000, 0.1, 2}; > = float4(0.01, 1.0, 10000.0, 100.0);
float4 g_macroParams < bool exposed = true; string control = "DragControl"; string groupName = "Macro"; string yName = "Weight - Albedo"; float4 yRange = {0, 1, 0.01, 2}; string zName = "Weight - Gloss"; float4 zRange = {-1, 1, 0.01, 2}; string wControl = "Slider"; string wName = "Macro UV Rotation"; float4 wRange = {-180, 180, 2, 2}; > = float4(0.0, 1.0, 1.0, 0.0);
float4 g_macroParamsWorldScale < bool exposed = true; string xyzControl = "DragControl"; string xyzGroupName = "Macro"; string xyzName = "Macro XYZ World Scale"; float4 xyzRange = {0, 20, 0.01, 3}; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_macroTint < bool exposed = true; string groupName = "Macro"; string name = "Macro Tint Color"; string desc = "RGB - albedo, A - gloss"; string control = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 0.5);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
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
Texture2D albedoHeightTile0 < bool exposed = true; string groupName = "Tile 1"; string name = "Albedo 1"; string desc = "BC3. RGB - albedo, A - height (default: gray 128)"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
Texture2D albedoHeightTile1 < bool exposed = true; string groupName = "Tile 2"; string name = "Albedo 2"; string desc = "BC3. RGB - albedo, A - height (default: gray 128)"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
Texture2D albedoHeightTile2 < bool exposed = true; string groupName = "Tile 3"; string name = "Albedo 3"; string desc = "BC3. RGB - albedo, A - height (default: gray 128)"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
Texture2D normalGlossSpecTile0 < bool exposed = true; string groupName = "Tile 1.Normal and Metallic"; string name = "Normal Gloss Spec 1"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile0}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D normalGlossSpecTile1 < bool exposed = true; string groupName = "Tile 2.Normal and Metallic"; string name = "Normal Gloss Spec 2"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile1}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D normalGlossSpecTile2 < bool exposed = true; string groupName = "Tile 3.Normal and Metallic"; string name = "Normal Gloss Spec 3"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile2}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D metallicAOTile0 < bool exposed = true; string groupName = "Tile 1.Normal and Metallic"; string name = "Metallic AO 1"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile0}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D metallicAOTile1 < bool exposed = true; string groupName = "Tile 2.Normal and Metallic"; string name = "Metallic AO 2"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile1}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D metallicAOTile2 < bool exposed = true; string groupName = "Tile 3.Normal and Metallic"; string name = "Metallic AO 3"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile2}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D rtaTile0 < bool exposed = true; string groupName = "Tile 1.Normal and Metallic"; string name = "Repaint Transmission Alpha 1"; string desc = "R-repaint mask, G-transmission, B-empty, A-alpha"; string autoValue = "{albedoHeightTile0}_rta"; string fileFilter = "*_rta.png;*_rta.tga;*_rta.dds"; >;
Texture2D rtaTile1 < bool exposed = true; string groupName = "Tile 2.Normal and Metallic"; string name = "Repaint Transmission Alpha 2"; string desc = "R-repaint mask, G-transmission, B-empty, A-alpha"; string autoValue = "{albedoHeightTile1}_rta"; string fileFilter = "*_rta.png;*_rta.tga;*_rta.dds"; >;
Texture2D rtaTile2 < bool exposed = true; string groupName = "Tile 3.Normal and Metallic"; string name = "Repaint Transmission Alpha 3"; string desc = "R-repaint mask, G-transmission, B-empty, A-alpha"; string autoValue = "{albedoHeightTile2}_rta"; string fileFilter = "*_rta.png;*_rta.tga;*_rta.dds"; >;
Texture2D blendMask < bool exposed = true; string groupName = "Global Maps"; string name = "Blend Mask"; string desc = "BC3. RG - packed tile weight, B - dirt, A - AO"; string fileFilter = "*_blend.png;*_bm.png"; >;
Texture2D colorTex < bool exposed = true; string groupName = "Global Maps"; string name = "Color Texture"; string desc = "BC3. RGB - albedo, A - gloss"; >;
Texture2D dirtMap < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Map"; string desc = "BC3. RGB - albedo, A - alpha"; >;
Texture2D globalNormalTex < bool exposed = true; string groupName = "Global Maps"; string name = "Global Normal Texture"; string desc = "BC5. RG - xy normal, 8 bit"; >;
Texture2D macroTex < bool exposed = true; string groupName = "Macro"; string name = "Macro Texture"; string desc = "BC3. RGB - albedo, A - gloss"; >;

