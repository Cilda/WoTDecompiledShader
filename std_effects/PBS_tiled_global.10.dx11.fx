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

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_tileUVScale < bool exposed = true; string groupName = "Tiling Settings"; string xyName = "Tile UV Scale"; string zwName = "Global UV Scale"; > = float4(1.0, 1.0, 1.0, 1.0);
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float4 g_dirtColorParams < bool exposed = true; string xGroupName = "Dirt Settings"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 1, 0.01, 2}; string xName = "Gloss"; string yGroupName = "Texture Maps.Tile 1"; string yName = "Color Tex Luminance"; string zGroupName = "Texture Maps.Tile 2"; string zName = "Color Tex Luminance"; string wGroupName = "Texture Maps.Tile 3"; string wName = "Color Tex Luminance"; > = float4(0.1, 0.0, 0.0, 0.0);
float4 g_tintParams < bool exposed = true; string xyzwControl = "Slider"; float4 xyzwRange = {0, 1, 0.01, 2}; string yGroupName = "Texture Maps.Tile 1"; string yName = "Color Tex Chrominance"; string zGroupName = "Texture Maps.Tile 2"; string zName = "Color Tex Chrominance"; string wGroupName = "Texture Maps.Tile 3"; string wName = "Color Tex Chrominance"; >;
float4 g_tile0Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile1 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile1Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile2 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile2Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile3 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_dirtTint < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tileUniqueScale < bool exposed = true; string xyzControl = "Slider"; float4 xyzRange = {0.01, 3, 0.01, 3}; string xGroupName = "Texture Maps.Tile 1.Scale | Weight | Offset"; string yGroupName = "Texture Maps.Tile 2.Scale | Weight | Offset"; string zGroupName = "Texture Maps.Tile 3.Scale | Weight | Offset"; string xName = "Tile 1 Scale"; string yName = "Tile 2 Scale"; string zName = "Tile 3 Scale"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tileWeightScale < bool exposed = true; string xyzControl = "Slider"; float4 xyzRange = {0.01, 3, 0.01, 3}; string xGroupName = "Texture Maps.Tile 1.Scale | Weight | Offset"; string yGroupName = "Texture Maps.Tile 2.Scale | Weight | Offset"; string zGroupName = "Texture Maps.Tile 3.Scale | Weight | Offset"; string xName = "Tile 1 Weight"; string yName = "Tile 2 Weight"; string zName = "Tile 3 Weight"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_Tile1UniqueOffset < bool exposed = true; string xyControl = "Slider"; float4 xyRange = {-1, 1, 0.01, 2}; string xyGroupName = "Texture Maps.Tile 1.Scale | Weight | Offset"; string xName = "Tile 1 X Offset"; string yName = "Tile 1 Y Offset"; >;
float4 g_Tile2UniqueOffset < bool exposed = true; string xyControl = "Slider"; float4 xyRange = {-1, 1, 0.01, 2}; string xyGroupName = "Texture Maps.Tile 2.Scale | Weight | Offset"; string xName = "Tile 2 X Offset"; string yName = "Tile 2 Y Offset"; >;
float4 g_Tile3UniqueOffset < bool exposed = true; string xyControl = "Slider"; float4 xyRange = {-1, 1, 0.01, 2}; string xyGroupName = "Texture Maps.Tile 3.Scale | Weight | Offset"; string xName = "Tile 3 X Offset"; string yName = "Tile 3 Y Offset"; >;
float4 g_fakeShadowsAndDetailParams < bool exposed = true; string xyzGroupName = "Material Settings.Fake Shadows"; string zName = "Enable"; string zControl = "CheckBox"; string xName = "Fake Shadow Distance"; string yName = "Fake Shadow Softness"; string xyControl = "Slider"; float4 xyRange = {0, 1, 0.01, 2}; string wGroupName = "Texture Maps.Global Maps"; string wName = "Color Tex Detail"; float4 wRange = {0, 0.01, 0.0001, 5}; > = float4(0.5, 0.5, 1.0, 0.0);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string xName = "Dirt Colorization"; float4 xRange = {0, 1, 0.05, 2}; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.43, 0.38, 1.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;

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
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether dither test should be performed"; string groupName = "Dithering"; > = false : [true, false];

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
Texture2D globalTex < bool exposed = true; string groupName = "Texture Maps.Global Maps"; string name = "Global Texture"; string desc = "r - displacement, g - normal y, b - albedo, a - normal x"; >;
texture2D albedoHeightTile0 < bool exposed = true; string groupName = "Texture Maps.Tile 1"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D albedoHeightTile1 < bool exposed = true; string groupName = "Texture Maps.Tile 2"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D albedoHeightTile2 < bool exposed = true; string groupName = "Texture Maps.Tile 3"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
Texture2D normalGlossSpecTile0 < bool exposed = true; string groupName = "Texture Maps.Tile 1"; string name = "Normal Gloss Spec Alpha"; string desc = "R-gloss, G-normal.y, B-alpha, A-normal.x"; string autoValue = "{albedoHeightTile0}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D normalGlossSpecTile1 < bool exposed = true; string groupName = "Texture Maps.Tile 2"; string name = "Normal Gloss Spec Alpha"; string desc = "R-gloss, G-normal.y, B-alpha, A-normal.x"; string autoValue = "{albedoHeightTile1}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D normalGlossSpecTile2 < bool exposed = true; string groupName = "Texture Maps.Tile 3"; string name = "Normal Gloss Spec Alpha"; string desc = "R-gloss, G-normal.y, B-alpha, A-normal.x"; string autoValue = "{albedoHeightTile2}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
Texture2D metallicAOTile0 < bool exposed = true; string groupName = "Texture Maps.Tile 1"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile0}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D metallicAOTile1 < bool exposed = true; string groupName = "Texture Maps.Tile 2"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile1}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D metallicAOTile2 < bool exposed = true; string groupName = "Texture Maps.Tile 3"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile2}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D blendMask < bool exposed = true; string groupName = "Texture Maps.Global Maps"; string name = "Blend Mask"; string fileFilter = "*_blend.png"; >;
Texture2D colorTex < bool exposed = true; string groupName = "Texture Maps.Global Maps"; string name = "Color Texture"; string desc = "RGB-albedo, A-empty"; >;
texture2D dirtMap < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Map"; >;

sampler g_AHSml0Sampler = sampler_state
{
    Texture = albedoHeightTile0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_AHSml1Sampler = sampler_state
{
    Texture = albedoHeightTile1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_AHSml2Sampler = sampler_state
{
    Texture = albedoHeightTile2;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_blendMaskSmlSampler = sampler_state
{
    Texture = blendMask;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_colorTexSmlSampler = sampler_state
{
    Texture = colorTex;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_dirtSmlSampler = sampler_state
{
    Texture = dirtMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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

sampler g_globalTexSmlSampler = sampler_state
{
    Texture = globalTex;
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

sampler g_MAOSml0Sampler = sampler_state
{
    Texture = metallicAOTile0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_MAOSml1Sampler = sampler_state
{
    Texture = metallicAOTile1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_MAOSml2Sampler = sampler_state
{
    Texture = metallicAOTile2;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_GBMTSml0Sampler = sampler_state
{
    Texture = normalGlossSpecTile0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_GBMTSml1Sampler = sampler_state
{
    Texture = normalGlossSpecTile1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_GBMTSml2Sampler = sampler_state
{
    Texture = normalGlossSpecTile2;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_3
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat);
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product = sum1 * sum5;
    float product1 = sum2 * sum3;
    float sum7 = sum2 * sum5 - sum * sum4;

    output.sv_position0 = transformed1;
    output.texcoord0 = float4(input.texcoord0 * g_tileUVScale.xy, input.texcoord1);
    output.texcoord2 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord5 = float4(transformed, transformed1.w);
    output.texcoord6 = float4(g_writeGBufferVelocityBranch
        ? mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw : 0.0, 0.0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input7 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float3 product = (input7 ? 1.0 : -1.0) * input.texcoord2;
    float2 sum = input.texcoord0.xy * g_tileUniqueScale.x + g_Tile1UniqueOffset.xy;
    float2 sum1 = input.texcoord0.xy * g_tileUniqueScale.y + g_Tile2UniqueOffset.xy;
    float2 sum2 = input.texcoord0.xy * g_tileUniqueScale.z + g_Tile3UniqueOffset.xy;
    float4 product1 = tex2D(g_AHSml0Sampler, sum) * g_tile0Tint;
    float4 product2 = tex2D(g_AHSml1Sampler, sum1) * g_tile1Tint;
    float4 product3 = tex2D(g_AHSml2Sampler, sum2) * g_tile2Tint;
    float4 blendMaskSample = tex2Dlod(g_blendMaskSmlSampler, float4(input.texcoord0.zw, 0.0, 0.0));
    float factor = saturate(blendMaskSample.x * product1.w * g_tileWeightScale.x);
    float factor1 = saturate(blendMaskSample.y * product2.w * g_tileWeightScale.y);
    float factor2 = saturate(saturate(1.0 - blendMaskSample.x - blendMaskSample.y) * product3.w * g_tileWeightScale.z);
    float2 product4 = normalize(float3(dot(input.texcoord3, -g_sunLight.m_dir),
        dot(input.texcoord4, -g_sunLight.m_dir), dot(product, -g_sunLight.m_dir))).xy * g_fakeShadowsAndDetailParams.x;
    float2 gradientX = ddx(input.texcoord0.xy);
    float2 gradientY = ddy(input.texcoord0.xy);
    float value1, albedoHeightTile0W, normalGlossSpecTile0Z;
    float2 metallicAOTile0Xy;
    float3 normalGlossSpecTile0Xyw;

    if (factor2 < factor && factor1 < factor)
    {
        float2 product5 = gradientX * g_tileUniqueScale.x;
        float2 product6 = gradientY * g_tileUniqueScale.x;
        float4 normalGlossSpecTile0Sample = tex2Dgrad(g_GBMTSml0Sampler, sum, product5, product6);

        value1 = product1.w;
        metallicAOTile0Xy = tex2Dgrad(g_MAOSml0Sampler, sum, product5, product6).xy;
        albedoHeightTile0W = tex2Dgrad(g_AHSml0Sampler, product4 * float2(0.01, -0.01) + sum, product5, product6).w;
        normalGlossSpecTile0Xyw = normalGlossSpecTile0Sample.xyw;

        if (AlphaTestEnable)
        {
            normalGlossSpecTile0Z = normalGlossSpecTile0Sample.z;
        }
    }
    else if (factor2 < factor1 && factor < factor1)
    {
        float2 product7 = gradientX * g_tileUniqueScale.y;
        float2 product8 = gradientY * g_tileUniqueScale.y;
        float4 normalGlossSpecTile1Sample = tex2Dgrad(g_GBMTSml1Sampler, sum1, product7, product8);

        value1 = product2.w;
        metallicAOTile0Xy = tex2Dgrad(g_MAOSml1Sampler, sum1, product7, product8).xy;
        albedoHeightTile0W = tex2Dgrad(g_AHSml1Sampler, product4 * float2(0.01, -0.01) + sum1, product7, product8).w;
        normalGlossSpecTile0Xyw = normalGlossSpecTile1Sample.xyw;

        if (AlphaTestEnable)
        {
            normalGlossSpecTile0Z = normalGlossSpecTile1Sample.z;
        }
    }
    else
    {
        float2 product9 = gradientX * g_tileUniqueScale.z;
        float2 product10 = gradientY * g_tileUniqueScale.z;
        float4 normalGlossSpecTile2Sample = tex2Dgrad(g_GBMTSml2Sampler, sum2, product9, product10);

        value1 = product3.w;
        metallicAOTile0Xy = tex2Dgrad(g_MAOSml2Sampler, sum2, product9, product10).xy;
        albedoHeightTile0W = tex2Dgrad(g_AHSml2Sampler, product4 * float2(0.01, -0.01) + sum2, product9, product10).w;
        normalGlossSpecTile0Xyw = normalGlossSpecTile2Sample.xyw;

        if (AlphaTestEnable)
        {
            normalGlossSpecTile0Z = normalGlossSpecTile2Sample.z;
        }
    }

    float factor3 = saturate((albedoHeightTile0W - value1) / g_fakeShadowsAndDetailParams.y);
    float sum3 = factor + 0.0;
    float sum4 = factor1 + 0.0;
    float sum5 = factor2 + 0.01;
    float product11 = sum3 * sum3;
    float product12 = sum4 * sum4;
    float product13 = sum5 * sum5;
    float product14 = product11 * product11;
    float product15 = product12 * product12;
    float product16 = product13 * product13;
    float product17 = product14 * product14;
    float product18 = product15 * product15;
    float product19 = product16 * product16;
    float dotProduct = dot(float3(product17, product18, product19), float3(1.0, 1.0, 1.0));
    float ratio = product17 / dotProduct;
    float ratio1 = product18 / dotProduct;
    float ratio2 = product19 / dotProduct;
    float2 sum6 = normalGlossSpecTile0Xyw.yz * 2.0 - 1.0;
    float4 colorTexSample = tex2D(g_colorTexSmlSampler, sum6 * g_fakeShadowsAndDetailParams.w + input.texcoord0.zw);
    float dotProduct1 = dot(float3(ratio, ratio1, ratio2), g_dirtColorParams.yzw);
    float4 globalTexSample = tex2D(g_globalTexSmlSampler, input.texcoord0.zw * g_tileUVScale.zw);
    float2 sum7 = globalTexSample.yw * 2.0 - 1.0;
    float2 sum8 = sum7 + sum6;
    float value2 = min(dot(sum6.yx, sum6.yx), 1.0);
    float3 direction = normalize(float3(sum8.yx, sqrt((1.0 - min(dot(sum7.yx, sum7.yx), 1.0)) * (1.0 - value2))));
    float3 product20 = globalTexSample.z * 2.0
        * (product3.xyz * ratio2 + (product1.xyz * ratio + ratio1 * product2.xyz));
    float dotProduct2 = dot(colorTexSample.xyz, float3(0.2125, 0.7154, 0.0721));
    float dotProduct3 = dot(float3(ratio, ratio1, ratio2), g_tintParams.yzw);
    float sum9 = dotProduct1 * (dotProduct2 * 2.0 - 1.0) + 1.0;
    float3 product21 = sum9 * product20;
    float3 sum10 = colorTexSample.xyz - dotProduct2 + dot(product21, float3(0.2125, 0.7154, 0.0721));
    float4 product22 = tex2D(g_dirtSmlSampler, input.texcoord0.xy) * g_dirtTint;
    float sum11 = blendMaskSample.z * 2.0 - 1.0;
    float sum12 = 1.0 - value1;
    float factor4 = saturate(sum11 * 10.0);
    float product23 = product22.w
        * saturate((sum11 * sum11 - lerp(sum12, value1, factor4)) * (g_dirtColor.w * 6.0) + sum11 * sum11);
    float3 blended = lerp(saturate(dotProduct3 * (sum10 - product20 * sum9) + product21), product22.xyz
        * (dotProduct1 * g_dirtColor.x * (colorTexSample.xyz * 2.0 - 1.0) + 1.0), product23);

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum13 = blended - 0.5;

        blended = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum13 + 0.5, blended, min(abs(sum13 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float2 value3 = dynamicObject ? float2(13.0, 141.0) : float2(12.0, 140.0);
    float value4 = applyOverlay ? value3.y : value3.x;
    float value5 = g_enableTerrainBlending ? value4 + 64.0 : value4;

    output.sv_target0 = float4(metallicAOTile0Xy.x,
        lerp(normalGlossSpecTile0Xyw.x, g_dirtColorParams.x * normalGlossSpecTile0Xyw.x, product23),
        0.0 < g_fakeShadowsAndDetailParams.z ? factor3 : 0.0, (0.0 < input.texcoord6.w ? value5 + 32.0 : value5)
        * 0.003921569);
    output.sv_target1 = float4(normalize(direction.z * product
        + (direction.x * input.texcoord3 + direction.y * input.texcoord4)) * 0.5 + 0.5, 1.0 - blendMaskSample.w
        * metallicAOTile0Xy.y);
    output.sv_target2 = float4(blended, 0.0);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord6.xy / input.texcoord6.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherMultiplier * g_ditherCoeff * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        if (normalGlossSpecTile0Z - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x;
    int value1 = value + g_instancingParams.y;
    int3 value2 = value1 + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value1);
    float4 instancingStreamSample1 = g_instancingStream.Load(value2.z);
    float4 instancingStreamSample2 = g_instancingStream.Load(value2.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.y);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample2.y, instancingStreamSample3.y,
        instancingStreamSample1.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample2.x, instancingStreamSample3.x,
        instancingStreamSample1.x));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample2.z, instancingStreamSample3.z,
        instancingStreamSample1.z));
    float4 transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat);
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum7 = sum2 * sum5 - sum * sum4;
    float sum8 = sum * sum3 - sum1 * sum5;
    float sum9 = sum1 * sum4 - sum2 * sum3;
    int value3 = value + ((g_instancingParams.z << 2) + g_instancingParams.y);
    float4 instancingStreamSample4 = g_instancingStream.Load(value3);
    int3 value4 = value3 + int3(1, 2, 3);
    float4 instancingStreamSample5 = g_instancingStream.Load(value4.x);
    float4 instancingStreamSample6 = g_instancingStream.Load(value4.y);
    float4 instancingStreamSample7 = g_instancingStream.Load(value4.z);

    output.sv_position0 = transformed;
    output.texcoord0 = float4(input.texcoord0 * g_tileUVScale.xy, input.texcoord1);
    output.texcoord2 = normalize(sum * instancingStreamSample3.xyz
        + (sum1 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum2));
    output.texcoord3 = normalize(sum5 * instancingStreamSample3.xyz
        + (sum3 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum4));
    output.texcoord4 = normalize(sum6 * sum9 * instancingStreamSample3.xyz
        + (sum6 * sum7 * instancingStreamSample.xyz + instancingStreamSample2.xyz * (sum6 * sum8)));
    output.texcoord5 = float4(dotProduct1, dotProduct, dotProduct2, transformed.w);
    output.texcoord6 = float4(g_writeGBufferVelocityBranch
        ? mul(float4(float3(dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.x, instancingStreamSample5.x, instancingStreamSample6.x,
        instancingStreamSample7.x)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.y, instancingStreamSample5.y, instancingStreamSample6.y,
        instancingStreamSample7.y)),
        dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample4.z, instancingStreamSample5.z, instancingStreamSample6.z,
        instancingStreamSample7.z))), 1.0), g_reprojectionMat).xyw : 0.0, instancingStreamSample1.w == 0.5 ? 1.0 : 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed1.w + transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }

    output.sv_position0.xyw = transformed1.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

    if (ShadowAlgo != 4)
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

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
    uniform int ShadowAlgo)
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

    if (DitherTestEnable)
    {
        uint2 value = uint2(input.sv_position0.xy);

        if (g_ditherMultiplier * g_ditherCoeff * 0.01 - g_ditherMap.Load(int3(int2(value & 7u), 0)).x - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        float2 sum = input.texcoord0.xy * g_tileUniqueScale.x + g_Tile1UniqueOffset.xy;
        float2 sum1 = input.texcoord0.xy * g_tileUniqueScale.y + g_Tile2UniqueOffset.xy;
        float2 sum2 = input.texcoord0.xy * g_tileUniqueScale.z + g_Tile3UniqueOffset.xy;
        float4 albedoHeightTile2Sample = tex2D(g_AHSml2Sampler, sum2);
        float4 blendMaskSample = tex2Dlod(g_blendMaskSmlSampler, float4(input.texcoord0.zw, 0.0, 0.0));
        float factor = saturate(tex2D(g_AHSml0Sampler, sum).w * g_tile0Tint.w * blendMaskSample.x
            * g_tileWeightScale.x);
        float factor1 = saturate(tex2D(g_AHSml1Sampler, sum1).w * g_tile1Tint.w * blendMaskSample.y
            * g_tileWeightScale.y);
        float factor2 = saturate(albedoHeightTile2Sample.w * g_tile2Tint.w
            * saturate(1.0 - blendMaskSample.x - blendMaskSample.y) * g_tileWeightScale.z);
        float2 gradientX = ddx(input.texcoord0.xy);
        float2 gradientY = ddy(input.texcoord0.xy);
        float normalGlossSpecTile0Z;

        if (factor2 < factor && factor1 < factor)
        {
            normalGlossSpecTile0Z = tex2Dgrad(g_GBMTSml0Sampler, sum, gradientX * g_tileUniqueScale.x, gradientY
                * g_tileUniqueScale.x).z;
        }
        else if (factor2 < factor1 && factor < factor1)
        {
            normalGlossSpecTile0Z = tex2Dgrad(g_GBMTSml1Sampler, sum1, gradientX * g_tileUniqueScale.y, gradientY
                * g_tileUniqueScale.y).z;
        }
        else
        {
            normalGlossSpecTile0Z = tex2Dgrad(g_GBMTSml2Sampler, sum2, gradientX * g_tileUniqueScale.z, gradientY
                * g_tileUniqueScale.z).z;
        }

        if (normalGlossSpecTile0Z - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ShadowAlgo == 4)
    {
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(input.texcoord1.xy, 0.0, 2.0));
        float2 sum3 = floor(abs(asmIndexTextureSample.w)) * g_asmParams.xy * input.texcoord1.xy
            + asmIndexTextureSample.xy;
        float sum4 = asmIndexTextureSample.z + input.texcoord1.z;

        if (sum4 < tex2Dlod(g_asmDemSampler, float4(g_asmParams.xy * 0.5 + sum3, 0.0, 0.0)).x + 0.004
            && 0.0 < asmIndexTextureSample.w)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT_3 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.z);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
        instancingStreamSample3.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
        instancingStreamSample3.z));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
        instancingStreamSample3.x));
    float4 transformed = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = g_shadowAlgoParams.x * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

    if (ShadowAlgo != 4)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique ColorInstanced < int renderType = 0; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry3(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

technique ShadowInstanced < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = true; bool dualUV = true; >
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
        VertexShader = compile vs_4_0 fxo_entry5(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry4(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

