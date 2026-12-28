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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float4 g_tileUVScale < bool exposed = true; string groupName = "Tiling Settings"; string xyName = "Tile UV Scale"; string zwName = "Global UV Scale"; > = float4(1.0, 1.0, 1.0, 1.0);
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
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
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string xName = "Dirt Colorization"; float4 xRange = {0, 1, 0.05, 2}; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.43, 0.38, 1.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_GBMTSml0Sampler = sampler_state
{
    Texture = normalGlossSpecTile0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    float4 world = g_world[value.y];
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float4 world1 = g_world[value1.z];
    float4 world2 = g_world[value1.w];
    float4 world3 = g_world[value.x];
    float4 world4 = g_world[value1.x];
    float4 world5 = g_world[value1.y];
    float4 world6 = g_world[value.z];
    int2 value2 = value.z + int2(1, 2);
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world3, input.position0) * input.blendweight0.x + dot(world, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world4, input.position0) * input.blendweight0.x + dot(world1, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world5, input.position0) * input.blendweight0.x + dot(world2, input.position0) * input.blendweight0.y);
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum7 = dot(world3.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum8 = dot(world4.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world1.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum9 = dot(world5.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world2.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum10 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum14 = dot(world3.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum15 = dot(world4.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world1.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum16 = dot(world5.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world2.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float product = sum13 * (sum6 * sum12 - sum4 * sum11);
    float product1 = sum13 * (sum4 * sum10 - sum5 * sum12);
    float product2 = sum13 * (sum5 * sum11 - sum6 * sum10);
    float product3 = dot(world2.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float dotProduct = dot(world6.xyz, float3(product, product1, product2));
    float dotProduct1 = dot(world5.xyz, float3(product, product1, product2));
    float sum17 = dot(world3.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float sum18 = dot(world4.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world1.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum19 = sum1 - g_fogParams.m_centerPosition.x;
    float sum20 = sum2 - g_fogParams.m_centerPosition.y;
    float sum21 = sum3 - g_fogParams.m_centerPosition.z;
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float dotProduct2 = dot(float3(sum19, sum20, sum21), float3(sum19, sum20, sum21));
    float product4 = (0.001 < abs(sum20) ? sum20 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
    float value5 = rsqrt(dotProduct2);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct2 * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value4);

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = normalize(float3(dot(world6.zxy, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world7.zxy, float3(sum4, sum5, sum6)) * sum + sum8, dot(world8.zxy, float3(sum4, sum5, sum6)) * sum
        + sum9));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum10, sum11, sum12)) * sum + sum14,
        dot(world7.xyz, float3(sum10, sum11, sum12)) * sum + sum15, dot(world8.xyz, float3(sum10, sum11, sum12)) * sum
        + sum16));
    output.texcoord3 = normalize(float3(dotProduct * sum + sum17, dot(world7.xyz, float3(product, product1, product2))
        * sum + sum18, dot(world8.xyz, float3(product, product1, product2)) * sum
        + (dotProduct1 * input.blendweight0.x + product3)));
    output.texcoord4 = float3(sum1, sum2, sum3);
    output.texcoord5 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable)
{
    PS_OUTPUT output;
    float4 product = input.texcoord0 * g_tileUVScale;
    float2 sum = product.xy * g_tileUniqueScale.x + g_Tile1UniqueOffset.xy;
    float2 sum1 = product.xy * g_tileUniqueScale.y + g_Tile2UniqueOffset.xy;
    float2 sum2 = product.xy * g_tileUniqueScale.z + g_Tile3UniqueOffset.xy;
    float4 product1 = tex2D(g_AHSml0Sampler, sum) * g_tile0Tint;
    float4 product2 = tex2D(g_AHSml1Sampler, sum1) * g_tile1Tint;
    float4 product3 = tex2D(g_AHSml2Sampler, sum2) * g_tile2Tint;
    float4 blendMaskSample = tex2D(g_blendMaskSmlSampler, input.texcoord0.zw);
    float product4 = blendMaskSample.x * product1.w;
    float product5 = blendMaskSample.y * product2.w;
    float product6 = saturate(1.0 - blendMaskSample.x - blendMaskSample.y) * product3.w;
    float product7 = product4 * product4;
    float product8 = product5 * product5;
    float product9 = product6 * product6;
    float product10 = product7 * product7;
    float product11 = product8 * product8;
    float product12 = product9 * product9;
    float product13 = product10 * product10;
    float product14 = product11 * product11;
    float product15 = product12 * product12;
    float dotProduct = dot(float3(product13, product14, product15), float3(1.0, 1.0, 1.0));
    float product16 = product13 / dotProduct * g_tileWeightScale.x;
    float product17 = product14 / dotProduct * g_tileWeightScale.y;
    float product18 = product15 / dotProduct * g_tileWeightScale.z;
    float4 sum3 = product3 * product18 + (product1 * product16 + product2 * product17);
    float4 dirtMapSample = tex2D(g_dirtSmlSampler, product.xy);
    float sum4 = blendMaskSample.z * 2.0 - 1.0;
    float blended = lerp(1.0 - sum3.w, sum3.w, saturate(sum4 * 10.0));
    float3 blended1 = lerp(sum3.xyz, dirtMapSample.xyz, dirtMapSample.w
        * saturate((sum4 * sum4 - blended) * (g_dirtColor.w * 6.0) + sum4 * sum4));

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum5 = blended1 - 0.5;

        blended1 = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum5 + 0.5, blended1, min(abs(sum5 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float4 colorTexSample = tex2D(g_colorTexSmlSampler, input.texcoord0.zw);
    float dotProduct1 = dot(colorTexSample.xyz, float3(0.2125, 0.7154, 0.0721));
    float sum6 = dot(float3(product16, product17, product18), g_dirtColorParams.yzw) * (dotProduct1 * 2.0 - 1.0) + 1.0;
    float3 product19 = sum6 * blended1;
    float3 factor = saturate(dot(float3(product16, product17, product18), g_tintParams.yzw)
        * (colorTexSample.xyz - dotProduct1 + dot(product19, float3(0.2125, 0.7154, 0.0721)) - blended1 * sum6)
        + product19);
    float4 globalTexSample = tex2D(g_globalTexSmlSampler, product.zw);
    float sum7 = globalTexSample.z * 2.0;
    float2 sum8 = globalTexSample.yw * 2.0 - 1.0;
    float3 product20 = sum7 * factor;
    float3 direction = normalize((1.0 - min(dot(sum8.yx, sum8.yx), 1.0)) * input.texcoord1.yzx
        + (sum8.y * input.texcoord2.yzx + sum8.x * input.texcoord3.yzx));
    float3 product21 = product20 * 0.24;
    float3 sum9 = (product21 / (max(max(max(product20.z, product20.y), product20.x), 0.05) + 0.01) - factor * sum7)
        * 0.24 + product20;
    float dotProduct2 = dot(-g_sunLight.m_dir.yzx, direction);
    float3 product22 = saturate(dotProduct2) * g_sunLight.m_color.xyz * (blendMaskSample.w * 0.5 + 0.5);
    float factor1 = saturate(dot(direction.zxy,
        normalize(normalize(g_cameraPos.xyz - input.texcoord4) - g_sunLight.m_dir)));
    float product23 = factor1 * factor1;
    float product24 = product23 * product23;
    float3 product25 = dotProduct2 * (product24 * product24) * g_sunLight.m_color.xyz * 0.05;
    float sum10 = (sum9.x * (product22.x + blendMaskSample.w * max(dot(g_sh9[0], float4(1.0, direction)), 0.0001))
        + product25.x) * input.texcoord5.w + input.texcoord5.x;
    float sum11 = (sum9.y * (product22.y + blendMaskSample.w * max(dot(g_sh9[1], float4(1.0, direction)), 0.0001))
        + product25.y) * input.texcoord5.w + input.texcoord5.y;
    float sum12 = (sum9.z * (product22.z + blendMaskSample.w * max(dot(g_sh9[2], float4(1.0, direction)), 0.0001))
        + product25.z) * input.texcoord5.w + input.texcoord5.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum12 + (sum11 + sum10)) * g_pyrometerParams.xyz
        : float3(sum10, sum11, sum12), 0.0);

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
        float4 normalGlossSpecTile0Sample = tex2D(g_GBMTSml0Sampler, sum);
        float4 normalGlossSpecTile1Sample = tex2D(g_GBMTSml1Sampler, sum1);
        float4 normalGlossSpecTile2Sample = tex2D(g_GBMTSml2Sampler, sum2);

        if (normalGlossSpecTile2Sample.z * product18
            + (normalGlossSpecTile0Sample.z * product16 + product17 * normalGlossSpecTile1Sample.z)
            - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

technique Color < int renderType = 0; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = true; >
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
    }
}

