// Decompiled by fxopack.

struct fxo_geometry_input_3 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; float4 field11 : TEXCOORD10; float3 field12 : TEXCOORD11; };
struct fxo_geometry_output_3 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; float4 field11 : TEXCOORD10; float3 field12 : TEXCOORD11; };
struct fxo_geometry_input_4 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; float4 field11 : TEXCOORD10; float3 field12 : TEXCOORD11; };
struct fxo_geometry_output_4 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; float4 field11 : TEXCOORD10; float3 field12 : TEXCOORD11; };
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
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
float g_totalMips < bool exposed = true; string groupName = "Interior Mapping"; string name = "Total Mips"; string desc = "Total mip levels of the IEM texture, used for correct mip skip handling"; string control = "Slider"; float4 range = {1, 13, 1, 0}; > = 12.0;
float g_platesUVScale < bool exposed = true; string groupName = "Curtains"; string name = "UV Scale"; string control = "Slider"; float4 range = {1, 4, 1, 0}; > = 1.0;
float4 g_platesMaterialParams < bool exposed = true; string xyGroupName = "Curtains.Material"; string control = "Slider"; string xName = "Scattering Direction"; string xDesc = "-1: back towards light, 1: away from light"; string yName = "Density"; string yDesc = "More dense material lets smaller amount of light pass, but also it scatters light less"; float4 xRange = {-1, 1, 0.01, 2}; float4 yRange = {0, 1, 0.01, 2}; > = float4(0.0, 1.0, 0.0, 0.0);
float4 g_parallaxParams < bool exposed = true; string groupName = "Curtains.Parallax"; string xName = "Depth"; string xDesc = "Distance to curtains from window in meters"; string yName = "Curtains Scale"; string yDesc = "Scales the curtains to hide the edges of the texture"; string zName = "Limiting Angle"; string zDesc = "Limits the texture parallax by the angle to hide the edges, does not affect shadows"; string wName = "AO Strength"; string xyzwControl = "Slider"; float4 xRange = {0, 1, 0.01, 2}; float4 yRange = {1, 2, 0.01, 2}; float4 zRange = {45, 90, 0.01, 2}; float4 wRange = {0.5, 1, 0.01, 2}; > = float4(0.0, 1.0, 70.0, 0.9);
bool g_innerSide < bool exposed = true; string groupName = "Glass"; string name = "Details on the inside"; string desc = "Renders the details (normal and dirt) on the inner side of the glass"; >;
float g_surfaceSpecularMultiplier < bool exposed = true; string groupName = "Glass"; string name = "Reflectiveness Multiplier"; string desc = "Strength of the reflections"; float4 range = {0, 2, 0.01, 2}; > = 1.0;
float4 g_glassColor < bool exposed = true; string groupName = "Glass"; string xyzName = "Deferred Tint"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_glassColorFwd < bool exposed = true; string groupName = "Glass"; string xyzName = "Forward Tint"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 0.0);
float g_refractionIOR < bool exposed = true; string groupName = "Glass"; string name = "Refraction Strength"; float4 range = {0, 2, 0.025, 2}; > = 1.0;
float4 g_dirtMaterialParams < bool exposed = true; string groupName = "Glass.Dirt Material"; string control = "Slider"; string xName = "Scattering Direction"; string xDesc = "-1: back towards light, 1: away from light"; string yName = "Density"; string yDesc = "More dense material lets smaller amount of light pass, but also it scatters light less"; float4 xRange = {-1, 1, 0.01, 2}; float4 yRange = {0, 1, 0.01, 2}; > = float4(0.0, 1.0, 0.0, 0.0);
float4 g_dirtPlanksTint < bool exposed = true; string groupName = "Glass.Dirt Material"; string name = "Planks Tint"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tileParams < bool exposed = true; string groupName = "Glass.Tile"; string xName = "UV Scale"; float4 xRange = {0, 10, 0.01, 2}; string yName = "Normal Strength"; float4 yRange = {0, 10, 0.01, 2}; string zName = "U Offset"; string wName = "V Offset"; float4 zwRange = {0, 1, 0.01, 2}; > = float4(1.0, 1.0, 0.0, 0.0);
float4 g_tileTint < bool exposed = true; string groupName = "Glass.Tile"; string xyzName = "Albedo Tint"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 0.0);
float4 g_forwardTileAlbedo < bool exposed = true; string groupName = "Glass.Tile.Forward"; string xyzName = "Albedo"; string xyzControl = "ColorPicker"; string wName = "Albedo Alpha"; string wControl = "Slider"; float4 wRange = {0, 1, 0.01, 2}; >;
float4 g_emissionTint < bool exposed = true; string groupName = "Interior Emission.Deferred"; string name = "Tint"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_emissionTintFwd < bool exposed = true; string groupName = "Interior Emission.Forward"; string name = "Tint"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_emissionMultipliers < bool exposed = true; string xGroupName = "Interior Emission.Deferred"; string yGroupName = "Interior Emission.Deferred"; string zGroupName = "Interior Emission.Forward"; string wGroupName = "Interior Emission.Forward"; string xName = "Normal"; string xDesc = "Controls emission strength when weather dependent emission is off"; string yName = "Weather Dependent"; string yDesc = "Controls emission strength when weather dependent emission is on"; string zName = "Normal"; string zDesc = "Controls emission strength when weather dependent emission is off"; string wName = "Weather Dependent"; string wDesc = "Controls emission strength when weather dependent emission is on"; float4 xyRange = {0, 10, 0.01, 2}; float4 zwRange = {0, 1, 0.01, 2}; >;
float4 g_lodBlurDistance < bool exposed = true; string groupName = "Bake Lod Switch"; string xName = "Start Distance"; string yName = "End Distance"; string zName = "Desaturate Emission"; string wName = "Curtains Thickness Shift"; string xyControl = "Slider"; string zControl = "CheckBox"; string wControl = "Slider"; float4 xyRange = {0, 1000, 1, 2}; float4 wRange = {-1, 1, 0.01, 2}; > = float4(500.0, 600.0, 0.0, 0.0);
float4 g_lodBlurParams < bool exposed = true; string groupName = "Bake Lod Switch"; string xName = "Dirt Thickness Shift"; string xControl = "Slider"; float4 xRange = {-1, 1, 0.01, 2}; >;
bool g_disableSpecularOnBakeLod < bool exposed = true; string groupName = "Bake Lod Switch"; string name = "Disable specular"; string control = "CheckBox"; >;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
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
selection bool g_enableGlassAndPlates < bool exposed = true; string groupName = "Interior Mapping"; string name = "Enable Glass And Curtains"; > = true : [true, false];
selection bool g_enableGlassAlbedoTexture < bool exposed = true; string groupName = "Glass"; string name = "Enable Glass Tint Map"; > = false : [true, false];
selection bool g_enableTile < bool exposed = true; string groupName = "Glass.Tile"; string name = "Enable Tile"; > = false : [false, true];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_interiorEmissionMap < bool exposed = true; string groupName = "Interior Mapping"; string name = "Interior Emission Map"; string desc = "The light that is emitted by the interior"; string fileFilter = "*_IEM.dds"; >;
Texture2D g_interiorAlbedoMap < bool exposed = true; string groupName = "Interior Mapping"; string name = "Interior Albedo Map"; string desc = "Interior Mapping Albedo is used to calculate ambient and sun/moon lighting"; string fileFilter = "*_IAM.dds"; string autoValue = "{g_interiorEmissionMap}_IAM"; >;
Texture2D g_LumMap < bool exposed = true; string groupName = "Interior Mapping"; string name = "Lum Map"; string desc = "Controls brightness of different rooms on the IEM"; string fileFilter = "*_LM.dds"; string autoValue = "{g_interiorEmissionMap}_LM"; >;
Texture2D g_platesMap < bool exposed = true; string groupName = "Curtains"; string name = "Albedo Map"; string desc = "RGB - albedo, A - thickness of the material"; string fileFilter = "*_AM.dds"; >;
Texture2D g_glassAlbedoMap < bool exposed = true; string groupName = "Glass"; string name = "Glass Tint Map"; string fileFilter = "*_AM.dds"; >;
Texture2D g_glassMap < bool exposed = true; string groupName = "Glass"; string name = "Glass Gloss Map"; string desc = "R - planks mask, G - gloss, A - tile mask"; string fileFilter = "*_GM.dds;*_GMM.dds"; >;
Texture2D g_normalMap < bool exposed = true; string groupName = "Glass"; string name = "Normal Map"; string desc = "G - y channel of the normal map, A - x channel of the normal map"; string fileFilter = "*_ANM.dds"; string autoValue = "{g_glassMap}_ANM"; >;
Texture2D g_dirtMap < bool exposed = true; string groupName = "Glass"; string name = "Dirt Albedo Map"; string desc = "RGB - albedo, A - thickness of the material"; string fileFilter = "*_AM.dds"; string autoValue = "{g_glassMap}_AM"; >;
Texture2D g_tileNormal < bool exposed = true; string groupName = "Glass.Tile"; string name = "Normal Map"; string desc = "G - y channel of the normal map, A - x channel of the normal map"; string fileFilter = "*_ANM.dds"; >;
Texture2D g_tileMap < bool exposed = true; string groupName = "Glass.Tile.Deferred"; string name = "Dirt Albedo Map"; string desc = "RGB - albedo, A - thickness of the material"; string fileFilter = "*_AM.dds"; string autoValue = "{g_tileNormal}_AM"; >;

SamplerState SS_GLASS_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState SS_IM_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_LumMapSampler = sampler_state
{
    Texture = g_LumMap;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_tileNormalSampler = sampler_state
{
    Texture = g_tileNormal;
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

float4 fxo_size_g_interiorAlbedoMap(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_interiorAlbedoMap.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

float4 fxo_size_g_interiorEmissionMap(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_interiorEmissionMap.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    nointerpolation float2 texcoord0 : TEXCOORD0;
    nointerpolation float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    nointerpolation float4 texcoord7 : TEXCOORD7;
    nointerpolation float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
    nointerpolation float4 texcoord10 : TEXCOORD10;
    float3 texcoord11 : TEXCOORD11;
};

struct PS_OUTPUT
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
    float2 texcoord2 : TEXCOORD2;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float4 color0 : COLOR0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);

    return output;
}

VS_OUTPUT fxo_entry1(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float3 sum = input.position0.x * g_instancingStream.Load(value).xyz + g_instancingStream.Load(value1.x).xyz
        * input.position0.y;

    output.sv_position0 = mul(float4(g_instancingStream.Load(value1.z).xyz
        + (input.position0.z * g_instancingStream.Load(value1.y).xyz + sum), 1.0), g_viewProjMat);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float3 sum = input.position0.x * g_world[0].xyz + input.position0.y * g_world[1].xyz + input.position0.z
        * g_world[2].xyz + g_world[3].xyz;
    float4 sum1 = sum.x * g_viewProjMat[0] + sum.y * g_viewProjMat[1] + sum.z * g_viewProjMat[2] + g_viewProjMat[3];
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product = sum3 * sum7;
    float product1 = sum4 * sum5;
    float sum9 = sum4 * sum7 - sum2 * sum6;
    float4 factor = saturate((sum.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum10 = sum - g_fogParams.m_centerPosition.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum10, sum10);
    float product2 = (0.001 < abs(sum10.y) ? sum10.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);

    output.sv_position0 = sum1;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = input.texcoord1;
    output.texcoord2 = input.texcoord2;
    output.texcoord3 = normalize(mul(float3(sum3, sum4, sum2), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(sum5, sum6, sum7), (float3x3)g_world));
    output.texcoord5 = normalize(mul(float3(sum8 * sum9, sum8 * (sum2 * sum5 - product), sum8
        * (sum3 * sum6 - product1)), (float3x3)g_world));
    output.texcoord6 = float4(sum, sum1.w);
    output.texcoord7 = 0.0;
    output.texcoord8 = 0.0;
    output.texcoord9 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord10 = 0.0;
    output.texcoord11 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform bool EnableGlassAlbedoTexture, uniform bool EnableGlassAndPlates,
    uniform bool EnableTile, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float3 direction1 = normalize(input.texcoord3);
    float3 sum4 = input.texcoord6.xyz - g_cameraPos.xyz;
    float vectorLength = length(sum4);
    float3 direction2 = normalize(sum4);
    float product2 = sqrt(g_projMat[0].x * g_projMat[1].y) * (0.3846154 / g_lodLinearBias);
    float value = g_lodLinearBias < 0.0 ? 0.0
        : saturate((vectorLength - product2 * g_lodBlurDistance.x)
        / (product2 * g_lodBlurDistance.y - product2 * g_lodBlurDistance.x));
    float2 sum7 = input.texcoord8.yw - input.texcoord8.xz;
    float sum8 = 1.0 - input.texcoord7.w * 2.0;
    float product3 = (3.0 / sum8 - 3.0) * sum7.y;
    float2 sum9 = input.texcoord8.zw + float2(0.001, -0.001);
    float sum10 = 1.0 - input.texcoord7.w;
    float4 interiorEmissionMapSize = fxo_size_g_interiorEmissionMap(0u);
    float4 interiorAlbedoMapSize = fxo_size_g_interiorAlbedoMap(0u);
    float value13 = sqrt(value);
    float sum24 = interiorEmissionMapSize.w - g_totalMips;
    float sum25 = sum24 + (value13 < 0.2857143 ? value13 * 10.5 : value13 * 3.5 + 2.0);
    float3 product13 = saturate(dot(-g_sunLight.m_dir.yzx, direction1.yzx)) * g_sunLight.m_color.xyz;
    float sum28 = product13.x + max(dot(g_sh9[0], float4(1.0, direction1.yzx)), 0.0001);
    float sum29 = product13.y + max(dot(g_sh9[1], float4(1.0, direction1.yzx)), 0.0001);
    float sum30 = product13.z + max(dot(g_sh9[2], float4(1.0, direction1.yzx)), 0.0001);
    bool condition1 = 0.5 < g_lodBlurDistance.z;

    if (EnableGlassAndPlates)
    {
        output.sv_target0.w = 0.0;
    }
    else
    {
        output.sv_target0.w = 1.0;
    }

    bool condition;
    float ratio, sum6, product5, value14, sum27, sum35, product19, sum40, value24, sum42, sum43, value27, sum44, sum45,
        product27, sum47, sum48, sum49, sum51, sum57, sum58, value25, value26, product20, product21;
    float2 product4, sum39, sum41;
    float3 product, product1, value6, value7, product6, power, value15, sum26, product22, product23, product36;

    if (EnableGlassAndPlates)
    {
        float2 sum = g_normalMap.Sample(SS_GLASS_shared, input.texcoord2).yw * 2.0 - 1.0;
        float3 direction = normalize(float3(sum.yx, sqrt(1.0 - min(dot(sum.yx, sum.yx), 1.0))));

        product = 1.0 / length(input.texcoord5) * input.texcoord5;
        product1 = 1.0 / length(input.texcoord4) * input.texcoord4;

        float sum5 = g_refractionIOR * 0.25 + 1.0;

        ratio = 1.0 / sum5;
        sum6 = 1.0 - ratio * ratio;
        product4 = (input.texcoord1 + input.texcoord0) * 0.5;

        float4 glassMapSample = g_glassMap.Sample(SS_GLASS_shared, input.texcoord2);
        float sum22 = 1.0 - glassMapSample.y * glassMapSample.y;
        float product9 = sum22 * sum22;
        float4 platesMapSample = g_platesMap.Sample(SS_IM_shared,
            ((input.texcoord2 - input.texcoord10.xy) / g_parallaxParams.y + input.texcoord10.xy) / g_platesUVScale);
        float product12 = max(g_lodBlurDistance.w * value + g_platesMaterialParams.y, 0.0) * 20.0 * platesMapSample.w;

        power = pow(platesMapSample.xyz, g_gammaCorrection.x);
        value14 = exp2(-product12);
        value15 = exp2((g_platesMaterialParams.x * 0.4 + 0.5) * power * product12 - product12);
        sum26 = value15 - value14;
        sum27 = 1.0 - (1.0 - value14);

        float value16 = max(g_lodBlurParams.x * value + g_dirtMaterialParams.y, 0.0);
        float value17;

        if (!EnableTile)
        {
            value17 = value16;
        }
        else
        {
            value17 = g_dirtMaterialParams.y;
        }

        float product15 = value17 * 20.0;
        float4 dirtMapSample = g_dirtMap.Sample(SS_GLASS_shared, input.texcoord2);
        float product16 = product15 * dirtMapSample.w;
        float3 power1 = pow(dirtMapSample.xyz, g_gammaCorrection.x);
        float sum31 = g_dirtMaterialParams.x * 0.4 + 0.5;
        float value18 = exp2(-product16);
        float sum33 = 1.0 - value18;

        sum35 = 1.0 - glassMapSample.x;
        value27 = g_disableSpecularOnBakeLod ? 1.0 - value : 1.0;
        sum44 = 1.0 - saturate(g_platesMaterialParams.x);
        sum45 = sum44 * sum44 - 0.5;
        condition = sum44 < 0.14285715;
        product27 = sum44 * 21.0;

        float sum46 = 1.0 - saturate(g_dirtMaterialParams.x);

        sum47 = sum46 * sum46 - 0.5;
        sum48 = sum24 + (sum46 < 0.14285715 ? sum46 * 21.0 : sum46 * 7.0 + 2.0);

        float value10, sum23, value20;
        float2 value1, value2;
        float3 direction3, ratio1, value21, sum38;

        if (EnableTile)
        {
            float3 sum1 = direction + float3(0.0, 0.0, 1.0);
            float4 tileNormalSample = tex2D(g_tileNormalSampler, input.texcoord2 * g_tileParams.x + g_tileParams.zw);
            float2 sum2 = tileNormalSample.yw * 2.0 - 1.0;
            float sum3 = 1.0 - tileNormalSample.x * tileNormalSample.x;
            float dotProduct = dot(sum2.yx, sum2.yx);

            direction3 = normalize(float3(sum2.yx * glassMapSample.w * g_tileParams.y, sqrt(1.0 - min(dotProduct, 1.0))
                + 0.0001));
            value1 = g_innerSide ? -direction3.xy : direction3.xy;
            ratio1 = sum1 * dot(sum1, float3(value1 * -1.0, direction3.z)) / sum1.z;
            value10 = max(1.0 - sqrt(product9 + sum3 * sum3 * glassMapSample.w), 0.0);
            sum23 = 1.0 - value10;

            float product17 = log2(1.0 - sum35 * glassMapSample.w * 0.95) * g_forwardTileAlbedo.w;
            float product18 = (dirtMapSample.w - product17 * 0.23137821) * value16 * 20.0;

            value20 = exp2(-product18);

            float sum36 = 1.0 - exp2(-(product17 * -0.23137821 * product15));
            float sum37 = sum36 + sum33;

            power1 = sum37 < 0.0001 ? 0.0 : lerp(power1, g_forwardTileAlbedo.xyz * g_tileTint.xyz, sum36 / sum37);
            value21 = exp2(sum31 * power1 * product18 - product18);
            sum38 = value21 - value20;
            sum39 = sum38.xz - glassMapSample.x * sum38.xz;
        }
        else
        {
            value2 = direction.xy;
        }

        float value3;

        if (EnableTile)
        {
            value2 = -value1 * -1.0 + ratio1.xy;
        }
        else
        {
            value3 = direction.z;
        }

        if (EnableTile)
        {
            value3 = ratio1.z - direction3.z;
        }

        float3 direction4 = normalize(value3 * input.texcoord3.yzx
            + (value2.x * product1.yzx + value2.y * product.yzx));
        float3 value4 = g_innerSide ? direction4 : direction1.yzx;
        float3 value5 = g_innerSide ? direction1 : direction4.zxy;
        float dotProduct1 = dot(direction2.yzx, value5.yzx);
        float sum11 = 1.0 - ratio * ratio * (1.0 - dotProduct1 * dotProduct1);

        value6 = sum11 >= 0.0 ? ratio * direction2 - value5 * (ratio * dotProduct1 + sqrt(sum11)) : 0.0;

        float dotProduct2 = dot(value6, value4.zxy);
        float sum12 = 1.0 - sum5 * sum5 * (1.0 - dotProduct2 * dotProduct2);

        value7 = sum12 >= 0.0 ? sum5 * value6 - value4.zxy * (sum5 * dotProduct2 + sqrt(sum12)) : 0.0;
        product5 = dotProduct2 * dotProduct2;
        product6 = value4 * (dotProduct2 * ratio + 0.0001);

        float factor = saturate(dot(-direction2.yzx, value5.yzx));
        float value11;

        if (!EnableTile)
        {
            value11 = abs(glassMapSample.y);
        }
        else
        {
            value11 = sqrt(value10);
            product9 = sum23 * sum23;
        }

        float3 product14 = saturate(dot(-g_sunLight.m_dir.yzx, value5.yzx)) * g_sunLight.m_color.xyz;

        if (EnableTile)
        {
            sum33 = 1.0 - value20;
        }

        sum40 = 1.0 - lerp(sum33, 1.0, glassMapSample.x);
        value24 = max(dot(g_sh9[0], float4(1.0, direction4)), 0.0001);
        value25 = max(dot(g_sh9[1], float4(1.0, direction4)), 0.0001);
        value26 = max(dot(g_sh9[2], float4(1.0, direction4)), 0.0001);

        float factor1 = saturate(dot(direction4.zxy, normalize(-sum4 * rsqrt(dot(sum4, sum4)) - g_sunLight.m_dir)));

        sum42 = exp2(factor * (factor * -5.55473 - 6.98316)) * 0.96 + 0.04;
        sum43 = 1.0 - sum42;

        float value33 = min(product9 + max(0.3 - value11 * 1.3, 0.0), 1.0);

        sum49 = value33 * value33 - 0.5;

        float value35 = max(value33, 0.01597927);
        float product32 = value35 * value35;

        sum51 = sum24 + (value33 < 0.14285715 ? value33 * 21.0 : value33 * 7.0 + 2.0);

        float sum53 = factor1 * factor1 * (product32 * product32 - 1.0) + 1.0;

        product36 = product32 * product32 / (sum53 * sum53 * 3.1415925) * g_sunLight.m_color.xyz;

        float value23;
        float2 sum34;
        float3 value19;

        if (!EnableTile)
        {
            value19 = exp2(sum31 * power1 * product16 - product16);

            float3 sum32 = value19 - value18;

            sum34 = sum32.xz - glassMapSample.x * sum32.xz;
            value23 = sum32.y;
        }
        else
        {
            value23 = sum38.y;
        }

        float3 value22;

        if (!EnableTile)
        {
            value22 = value18 + power1 - value18 * power1 - value19;
        }
        else
        {
            value22 = value20 + power1 - value20 * power1 - value21;
            sum34 = sum39.yx;
        }

        if (!EnableTile)
        {
            sum39 = sum34;
        }

        float3 blended4 = lerp(value22, power1 * g_dirtPlanksTint.xyz, glassMapSample.x);

        product19 = (product14.x + max(dot(g_sh9[0], float4(1.0, value5.yzx)), 0.0001)) * blended4.x;
        product20 = (product14.y + max(dot(g_sh9[1], float4(1.0, value5.yzx)), 0.0001)) * blended4.y;
        product21 = (product14.z + max(dot(g_sh9[2], float4(1.0, value5.yzx)), 0.0001)) * blended4.z;
        sum41 = sum34 + sum40;

        if (EnableTile)
        {
            sum41 = sum41.yx;
        }

        sum57 = value23 - glassMapSample.x * value23;
        sum58 = sum57 + sum40;

        if (EnableGlassAlbedoTexture)
        {
            product22 = pow(g_glassAlbedoMap.Sample(SS_GLASS_shared, input.texcoord2).xyz, g_gammaCorrection.x)
                * g_glassColorFwd.xyz;
        }
        else
        {
            product22 = g_glassColorFwd.xyz;
        }

        float3 value28;

        if (EnableGlassAlbedoTexture)
        {
            value28 = product22 * product22;
        }
        else
        {
            value28 = g_glassColorFwd.xyz * g_glassColorFwd.xyz;
        }

        product23 = sum43 * value28;
    }
    else
    {
        product = input.texcoord5;
        product1 = input.texcoord4;
    }

    if (EnableGlassAndPlates)
    {
        direction2 = dot(value6, value6) >= 0.0001
            ? (product5 < sum6 ? normalize(value6 * ratio - product6.zxy) : value7) : direction2;
    }

    float3 direction5 = normalize(lerp(direction2,
        normalize(input.texcoord6.xyz - (vectorLength * direction1 + input.texcoord7.xyz)), value * value));
    float3 sum13 = product * lerp(input.texcoord8.w, input.texcoord8.z, dot(product, -direction5) >= 0.0 ? 1.0 : 0.0)
        + input.texcoord7.xyz - input.texcoord6.xyz;
    float3 sum14 = product1 * lerp(input.texcoord8.y, input.texcoord8.x, dot(product1, -direction5) >= 0.0 ? 1.0 : 0.0)
        + input.texcoord7.xyz - input.texcoord6.xyz;
    float ratio2 = dot(input.texcoord7.xyz - input.texcoord3 * product3 - input.texcoord6.xyz, -input.texcoord3)
        / dot(-input.texcoord3, direction5);
    float dotProduct3, dotProduct5, value8;

    if (!EnableGlassAndPlates)
    {
        dotProduct3 = dot(input.texcoord5, direction5);
        dotProduct5 = dot(sum13, input.texcoord5);
    }
    else
    {
        float dotProduct4 = dot(product, direction5);
        float dotProduct6 = dot(sum13, product);

        value8 = min(min(min(dotProduct6 / dotProduct4, 3.40282e+38), dot(sum14, product1)
            / dot(product1, direction5)), ratio2);
    }

    if (!EnableGlassAndPlates)
    {
        value8 = min(ratio2, min(dot(sum14, input.texcoord4) / dot(input.texcoord4, direction5),
            min(dotProduct5 / dotProduct3, 3.40282e+38)));
    }

    float3 sum15 = value8 * direction5 + (input.texcoord6.xyz - input.texcoord7.xyz);
    float dotProduct7 = dot(sum15, product1);
    float sum16 = dotProduct7 - input.texcoord8.x;
    float dotProduct8 = dot(sum15, input.texcoord3);
    float dotProduct9 = dot(sum15, product);
    float sum17 = 1.0 - (1.0 - sum7.y * 3.0 / (sum7.y * 3.0 - dotProduct8)) * 0.5;
    float sum18 = 1.0 - sum17;
    float blended = lerp(sum18, sum17, dotProduct7 >= 0.0 ? 1.0 : 0.0);
    float ratio3 = sum16 / sum7.x;
    float product7 = sum16 * sum8;
    float ratio4 = sum18 / input.texcoord7.w;
    float blended1 = lerp(sum17, sum18, dotProduct9 >= 0.0 ? 1.0 : 0.0);
    float sum19 = dotProduct9 - input.texcoord8.z;
    float product8 = sum19 * sum8;
    float sum20 = 1.0 - sum19 / sum7.y;
    float value9 = -(dotProduct8 / product3) >= 0.999 ? 1.0 : 0.0;
    float sum21 = (sum9.x >= dotProduct9 ? 1.0 : 0.0) + (dotProduct9 >= sum9.y ? 1.0 : 0.0);
    float blended2 = lerp(input.texcoord0.x, input.texcoord1.x,
        lerp(lerp(blended, lerp(ratio3, ratio3 * sum8 + input.texcoord7.w, ratio4), sum21), product7 / sum7.x
        + input.texcoord7.w, value9));
    float blended3 = lerp(input.texcoord0.y, input.texcoord1.y,
        lerp(lerp(lerp(sum20, sum20 * sum8 + input.texcoord7.w, ratio4), blended1, sum21), sum10 - product8 / sum7.y,
        value9));
    float value30 = g_enableEnvironmentDependentEmission
        ? tex2Dlod(g_LumMapSampler, float4(float2(blended2, blended3), 0.0, 0.0)).x * g_emissionMultipliers.w
        : g_emissionMultipliers.z;
    float value12, value34;
    float2 blended5, blended7;
    float3 product30, product37;

    if (!EnableGlassAndPlates)
    {
        float product10 = blended2 * interiorEmissionMapSize.x;
        float product11 = blended3 * interiorEmissionMapSize.y;
        float gradientX = ddx(product10);
        float gradientX1 = ddx(product11);
        float gradientY = ddy(product10);
        float gradientY1 = ddy(product11);

        value12 = log2(max(dot(float2(gradientY, gradientY1), float2(gradientY, gradientY1)),
            dot(float2(gradientX, gradientX1), float2(gradientX, gradientX1))));
    }
    else
    {
        blended5 = lerp(float2(blended2, blended3), product4, max(sum45 * 2.0, 0.0));

        float2 product24 = interiorEmissionMapSize.xy * blended5;
        float2 gradientX2 = ddx(product24);
        float2 gradientY2 = ddy(product24);
        float2 blended6 = lerp(float2(blended2, blended3), product4, max(sum47 * 2.0, 0.0));
        float2 product29 = interiorEmissionMapSize.xy * blended6;
        float2 gradientX3 = ddx(product29);
        float2 gradientY3 = ddy(product29);
        float value31 = max(dot(gradientY3, gradientY3), dot(gradientX3, gradientX3));
        float4 interiorEmissionMapSample2 = g_interiorEmissionMap.SampleLevel(SS_IM_shared, blended6,
            min(max(max(sum25, log2(value31) * 0.33333334), sum48), 9.0));

        product30 = exp2(interiorEmissionMapSample2.w * 9.0)
            * (interiorEmissionMapSample2.xyz * interiorEmissionMapSample2.xyz);
        blended7 = lerp(float2(blended2, blended3), product4, max(sum49 * 2.0, 0.0));

        float2 product31 = blended7 * interiorEmissionMapSize.xy;
        float2 gradientX4 = ddx(product31);
        float2 gradientY4 = ddy(product31);

        value34 = log2(max(dot(gradientY4, gradientY4), dot(gradientX4, gradientX4)));

        float4 interiorEmissionMapSample3 = g_interiorEmissionMap.SampleLevel(SS_IM_shared, blended7,
            min(max(max(value34 * 0.33333334, sum25), sum51), 9.0));

        product37 = sum27 * (sum40
            * (exp2(interiorEmissionMapSample3.w * 9.0)
            * (interiorEmissionMapSample3.xyz * interiorEmissionMapSample3.xyz))) * 0.125;
        value12 = log2(max(dot(gradientY2, gradientY2), dot(gradientX2, gradientX2)));
    }

    float value29 = max(sum25, value12 * 0.33333334);

    if (EnableGlassAndPlates)
    {
        blended2 = blended7.x;
        blended3 = blended7.y;
    }
    else
    {
        value34 = value12;
    }

    float sum50 = value34 * 0.33333334 - (interiorEmissionMapSize.w - interiorAlbedoMapSize.w);
    float value36;

    if (EnableGlassAndPlates)
    {
        value36 = max(max(sum50, sum25), sum51);
    }
    else
    {
        value36 = max(max(sum25, sum50), sum24);
    }

    float3 power2 = pow(g_interiorAlbedoMap.SampleLevel(SS_IM_shared, float2(blended2, blended3),
        min(interiorAlbedoMapSize.w - interiorEmissionMapSize.w + 9.0, value36)).xyz, g_gammaCorrection.x);
    float sum59, dotProduct10, sum54, value38, sum55;
    float2 sum56;
    float3 value32;

    if (!EnableGlassAndPlates)
    {
        float4 interiorEmissionMapSample = g_interiorEmissionMap.SampleLevel(SS_IM_shared, float2(blended2, blended3),
            min(max(value29, sum24), 9.0));
        float3 product25 = exp2(interiorEmissionMapSample.w * 9.0)
            * (interiorEmissionMapSample.xyz * interiorEmissionMapSample.xyz);
        float3 product26 = product25 * 0.125;

        value32 = condition1 ? value * (dot(product25 * 0.041666668, float3(1.0, 1.0, 1.0)) - product25 * 0.125)
            + product26 : product26;
    }
    else
    {
        float4 interiorEmissionMapSample1 = g_interiorEmissionMap.SampleLevel(SS_IM_shared, blended5,
            min(max(value29, sum24 + (condition ? product27 : sum44 * 7.0 + 2.0)), 9.0));
        float3 product28 = sum26
            * (exp2(interiorEmissionMapSample1.w * 9.0)
            * (interiorEmissionMapSample1.xyz * interiorEmissionMapSample1.xyz));
        float3 sum52 = power2 * (sum26 + sum27) + (value14 + power - value14 * power - value15);
        float product33 = sum28 * sum52.x;
        float product34 = sum29 * sum52.y;
        float product35 = sum30 * sum52.z;

        sum54 = (g_innerSide ? product33 * sum41.x + product19 : product33) * product23.x + sum35
            * (sum42 * (product36.x + value24)) * value27;
        sum55 = (g_innerSide ? product35 * sum41.y + product21 : product35) * product23.z + sum35
            * (sum42 * (product36.z + value26)) * value27;
        sum56 = sum27 * (sum39 * product30.xz) * 0.125 + (product37.xz + sum41 * product28.xz * 0.125);

        float2 product38 = sum56 * 0.33333334;

        sum59 = (g_innerSide ? product34 * sum58 + product20 : product34) * product23.y + sum35
            * (sum42 * (product36.y + value25)) * value27;

        float sum60 = sum27 * (sum57 * product30.y) * 0.125 + (product37.y + sum58 * product28.y * 0.125);

        dotProduct10 = dot(float3(product38.x, sum60 * 0.33333334, product38.y), float3(1.0, 1.0, 1.0));
        value38 = condition1 ? lerp(sum60, dotProduct10, value) : sum60;
    }

    float2 value37;

    if (!EnableGlassAndPlates)
    {
        value38 = value32.y;
    }
    else
    {
        value37 = condition1 ? lerp(sum56, dotProduct10, value) : sum56;
    }

    if (!EnableGlassAndPlates)
    {
        value37 = value32.xz;
    }

    float product40 = value30 * value38 * g_emissionTintFwd.y;
    float2 product39 = value30 * value37 * g_emissionTintFwd.xz;
    float value40;

    if (EnableGlassAndPlates)
    {
        value40 = product22.y * product40 * sum43 + (g_innerSide ? sum59 : sum59 * sum58 + product20);
    }
    else
    {
        value40 = power2.y * sum29 + product40;
    }

    float sum62 = value40 * 2.51 + 0.03;
    float sum65 = pow(saturate(value40 * sum62 / (value40 * (value40 * 2.43 + 0.59) + 0.14)), g_gammaCorrection.y)
        * input.texcoord9.w + input.texcoord9.y;
    float value39;
    float2 product41;

    if (EnableGlassAndPlates)
    {
        product41 = product22.xz * product39 * sum43;
        value39 = product41.x + (g_innerSide ? sum54 : sum54 * sum41.x + product19);
    }
    else
    {
        value39 = power2.x * sum28 + product39.x;
    }

    float value41;

    if (EnableGlassAndPlates)
    {
        value41 = product41.y + (g_innerSide ? sum55 : sum55 * sum41.y + product21);
    }
    else
    {
        value41 = power2.z * sum30 + product39.y;
    }

    float sum61 = value39 * 2.51 + 0.03;
    float sum63 = value41 * 2.51 + 0.03;
    float sum64 = pow(saturate(value39 * sum61 / (value39 * (value39 * 2.43 + 0.59) + 0.14)), g_gammaCorrection.y)
        * input.texcoord9.w + input.texcoord9.x;
    float sum66 = pow(saturate(value41 * sum63 / (value41 * (value41 * 2.43 + 0.59) + 0.14)), g_gammaCorrection.y)
        * input.texcoord9.w + input.texcoord9.z;

    output.sv_target0.xyz = 0.0 != g_pyrometerParams.w ? (sum66 + (sum65 + sum64)) * g_pyrometerParams.xyz
        : float3(sum64, sum65, sum66);

    return output;
}


// shader #3 -> fxo_shader_group0()
[maxvertexcount(3)]
void fxo_shader_group0(triangle fxo_geometry_input_3 vertices[3], inout TriangleStream<fxo_geometry_output_3> geometryStream)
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
    fxo_geometry_output_3 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v1[0].zw = vertices[0].field2;
    v1[1].zw = vertices[1].field2;
    v1[2].zw = vertices[2].field2;
    v2[0].xy = vertices[0].field3;
    v2[1].xy = vertices[1].field3;
    v2[2].xy = vertices[2].field3;
    v3[0].xyz = vertices[0].field4;
    v3[1].xyz = vertices[1].field4;
    v3[2].xyz = vertices[2].field4;
    v4[0].xyz = vertices[0].field5;
    v4[1].xyz = vertices[1].field5;
    v4[2].xyz = vertices[2].field5;
    v5[0].xyz = vertices[0].field6;
    v5[1].xyz = vertices[1].field6;
    v5[2].xyz = vertices[2].field6;
    v6[0].xyzw = vertices[0].field7;
    v6[1].xyzw = vertices[1].field7;
    v6[2].xyzw = vertices[2].field7;
    v7[0].xyzw = vertices[0].field8;
    v7[1].xyzw = vertices[1].field8;
    v7[2].xyzw = vertices[2].field8;
    v8[0].xyzw = vertices[0].field9;
    v8[1].xyzw = vertices[1].field9;
    v8[2].xyzw = vertices[2].field9;
    v9[0].xyzw = vertices[0].field10;
    v9[1].xyzw = vertices[1].field10;
    v9[2].xyzw = vertices[2].field10;
    v10[0].xyzw = vertices[0].field11;
    v10[1].xyzw = vertices[1].field11;
    v10[2].xyzw = vertices[2].field11;
    v11[0].xyz = vertices[0].field12;
    v11[1].xyz = vertices[1].field12;
    v11[2].xyz = vertices[2].field12;

    o0.xyzw = (v0[0]).xyzw;

    uint4 fxo_ssa_107_0 = asuint((min(v1[1].zwxy, v1[0].zwxy)));
    uint4 fxo_ssa_116_0 = asuint((min(asfloat(fxo_ssa_107_0), v1[2].zwxy)));

    r0.xyzw = fxo_ssa_116_0.xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;

    uint4 fxo_ssa_129_0 = asuint((max(v1[1].zwxy, v1[0].zwxy)));
    uint4 fxo_ssa_138_0 = asuint((max(asfloat(fxo_ssa_129_0), v1[2].zwxy)));

    r1.xyzw = fxo_ssa_138_0.xyzw;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v2[0].xyxx).xy;
    o3.xyz = (v3[0].xyzx).xyz;
    o4.xyz = (v4[0].xyzx).xyz;
    o5.xyz = (v5[0].xyzx).xyz;
    o6.xyzw = (v6[0]).xyzw;

    precise float4 fxo_precise_181 = ((-v6[0].xyzx) + v6[1].xyzx);
    uint4 fxo_ssa_181_0 = asuint((fxo_precise_181));
    uint4 fxo_ssa_191_0 = asuint((dot(v4[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_181_0).x, asuint(fxo_ssa_181_0).y, asuint(fxo_ssa_181_0).z, asuint(fxo_ssa_181_0).x)).xyz).xxxx));
    uint4 fxo_ssa_199_0 = asuint((dot(v5[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_181_0).x, asuint(fxo_ssa_181_0).y, asuint(fxo_ssa_181_0).z, asuint(fxo_ssa_181_0).x)).xyz).xxxx));
    uint4 fxo_ssa_207_0 = asuint((dot(v3[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_181_0).x, asuint(fxo_ssa_181_0).y, asuint(fxo_ssa_181_0).z, asuint(fxo_ssa_181_0).x)).xyz).xxxx));
    uint4 fxo_ssa_215_0 = asuint((min(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_199_0.y, fxo_ssa_207_0.z, fxo_ssa_191_0.x)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    uint4 fxo_ssa_225_0 = asuint((max(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_199_0.y, fxo_ssa_207_0.z, fxo_ssa_191_0.x)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    precise float4 fxo_precise_235 = ((-v6[0].xyzx) + v6[2].xyzx);
    uint4 fxo_ssa_235_0 = asuint((fxo_precise_235));
    uint4 fxo_ssa_245_0 = asuint((dot(v4[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_235_0).x, asuint(fxo_ssa_235_0).y, asuint(fxo_ssa_235_0).z, asuint(fxo_ssa_235_0).x)).xyz).xxxx));
    uint4 fxo_ssa_253_0 = asuint((dot(v5[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_235_0).x, asuint(fxo_ssa_235_0).y, asuint(fxo_ssa_235_0).z, asuint(fxo_ssa_235_0).x)).xyz).xxxx));
    uint4 fxo_ssa_261_0 = asuint((dot(v3[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_235_0).x, asuint(fxo_ssa_235_0).y, asuint(fxo_ssa_235_0).z, asuint(fxo_ssa_235_0).x)).xyz).xxxx));
    uint4 fxo_ssa_269_0 = asuint((min(asfloat(uint4(fxo_ssa_215_0.x, fxo_ssa_215_0.y, fxo_ssa_215_0.z, fxo_ssa_215_0.x)), asfloat(uint4(fxo_ssa_245_0.x, fxo_ssa_253_0.y, fxo_ssa_261_0.z, fxo_ssa_245_0.x)))));
    uint4 fxo_ssa_276_0 = asuint((max(asfloat(uint4(fxo_ssa_225_0.x, fxo_ssa_225_0.y, fxo_ssa_225_0.z, fxo_ssa_225_0.x)), asfloat(uint4(fxo_ssa_245_0.x, fxo_ssa_253_0.y, fxo_ssa_261_0.z, fxo_ssa_245_0.x)))));
    precise float4 fxo_precise_283 = (asfloat(uint4(fxo_ssa_269_0.x, fxo_ssa_269_0.y, fxo_ssa_269_0.z, fxo_ssa_269_0.x)) + asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.y, fxo_ssa_276_0.z, fxo_ssa_276_0.x)));
    uint4 fxo_ssa_283_0 = asuint((fxo_precise_283));
    precise float4 fxo_precise_290 = ((-asfloat(uint4(fxo_ssa_269_0.x, fxo_ssa_269_0.x, fxo_ssa_269_0.y, fxo_ssa_269_0.y))) + asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.y, fxo_ssa_276_0.y)));
    precise float4 fxo_precise_298 = (asfloat(uint4(asuint(fxo_ssa_283_0).x, asuint(fxo_ssa_283_0).y, asuint(fxo_ssa_283_0).z, asuint(fxo_ssa_283_0).x)) * float4(0.5f, 0.5f, 0.5f, 0.0f));
    uint4 fxo_ssa_298_0 = asuint((fxo_precise_298));
    uint fxo_expr_0 = asuint(fxo_ssa_298_0).y;
    precise float4 fxo_precise_308 = (asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) * v5[0].xyzx);
    uint4 fxo_ssa_308_0 = asuint((fxo_precise_308));
    uint fxo_expr_1 = asuint(fxo_ssa_298_0).x;
    precise float4 fxo_precise_316 = mad(asfloat(uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1)), v4[0].xyxz, asfloat(uint4(asuint(fxo_ssa_308_0).x, asuint(fxo_ssa_308_0).y, asuint(fxo_ssa_308_0).x, asuint(fxo_ssa_308_0).z)));
    uint4 fxo_ssa_316_0 = asuint((fxo_precise_316));
    uint fxo_expr_2 = asuint(fxo_ssa_298_0).z;
    precise float4 fxo_precise_326 = mad(asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)), v3[0].xyzx, asfloat(uint4(asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).y, asuint(fxo_ssa_316_0).w, asuint(fxo_ssa_316_0).x)));
    uint4 fxo_ssa_326_0 = asuint((fxo_precise_326));
    precise float4 fxo_precise_336 = (asfloat(uint4(asuint(fxo_ssa_326_0).x, asuint(fxo_ssa_326_0).y, asuint(fxo_ssa_326_0).z, asuint(fxo_ssa_326_0).x)) + v6[0].xyzx);
    uint4 fxo_ssa_336_0 = asuint((fxo_precise_336));

    r2.xyzw = asuint(fxo_precise_290).xyzw;
    r3.xyz = asuint(fxo_ssa_336_0).xyz;
    r3.w = asuint(fxo_ssa_316_0).w;
    r4.xyz = asuint(fxo_ssa_308_0).xyz;
    r5.x = fxo_ssa_245_0.x;
    r5.y = fxo_ssa_253_0.y;
    r5.z = fxo_ssa_261_0.z;
    o7.xyz = (asfloat(r3.xyzx)).xyz;

    precise float4 fxo_precise_349 = ((-v1[2].xyxx) + v1[1].xyxx);
    uint4 fxo_ssa_349_0 = asuint((fxo_precise_349));
    uint4 fxo_ssa_359_0 = asuint((asfloat(((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(uint4(asuint(fxo_ssa_349_0).x, asuint(fxo_ssa_349_0).y, asuint(fxo_ssa_349_0).x, asuint(fxo_ssa_349_0).x))))) ? 0xffffffffu : 0u)));
    uint fxo_expr_3 = fxo_ssa_359_0.y;
    uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
    uint fxo_expr_5 = fxo_ssa_359_0.x;
    uint4 fxo_expr_6 = uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5);
    uint4 fxo_expr_7 = (fxo_expr_4 & fxo_expr_6);
    precise float4 fxo_precise_392 = ((-v1[2].xyxx) + v1[0].xyxx);
    uint4 fxo_ssa_392_0 = asuint((fxo_precise_392));
    uint4 fxo_ssa_402_0 = asuint((asfloat(((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(uint4(asuint(fxo_ssa_392_0).x, asuint(fxo_ssa_392_0).y, asuint(fxo_ssa_392_0).x, asuint(fxo_ssa_392_0).x))))) ? 0xffffffffu : 0u)));
    uint fxo_expr_8 = fxo_ssa_402_0.y;
    uint4 fxo_expr_9 = uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8);
    uint fxo_expr_10 = fxo_ssa_402_0.x;
    uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
    uint4 fxo_expr_12 = (fxo_expr_9 & fxo_expr_11);
    uint4 fxo_expr_13 = uint4(fxo_expr_7.w, fxo_expr_7.w, fxo_expr_7.w, fxo_expr_7.w);
    float4 fxo_expr_14 = (asuint(asfloat(fxo_expr_13)) != 0u ? float4(asfloat(1u), asfloat(2u), 0.0f, 0.0f) : float4(0.0f, asfloat(1u), asfloat(2u), 0.0f));
    uint4 fxo_ssa_420_0 = asuint((asuint(asfloat(uint4(fxo_expr_12.w, fxo_expr_12.w, fxo_expr_12.w, fxo_expr_12.w))) != 0u ? float4(0.0f, asfloat(2u), asfloat(1u), 0.0f) : asfloat(uint4(asuint(fxo_expr_14).x, asuint(fxo_expr_14).y, asuint(fxo_expr_14).z, asuint(fxo_expr_14).x))));
    precise float4 fxo_precise_432 = ((-v1[asuint((asfloat(uint4(fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z))).x)].wwww) + v1[asuint((asfloat(uint4(fxo_ssa_420_0.x, fxo_ssa_420_0.x, fxo_ssa_420_0.x, fxo_ssa_420_0.x))).x)].wwww);
    uint4 fxo_ssa_432_0 = asuint((fxo_precise_432));
    precise float4 fxo_precise_444 = ((-v1[asuint((asfloat(uint4(fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z))).x)].wwww) + v1[asuint((asfloat(uint4(fxo_ssa_420_0.y, fxo_ssa_420_0.y, fxo_ssa_420_0.y, fxo_ssa_420_0.y))).x)].wwww);
    uint4 fxo_ssa_444_0 = asuint((fxo_precise_444));
    uint4 fxo_ssa_456_0 = asuint((min(abs(asfloat(uint4(asuint(fxo_ssa_432_0).w, asuint(fxo_ssa_432_0).w, asuint(fxo_ssa_432_0).w, asuint(fxo_ssa_432_0).w))), abs(asfloat(uint4(asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x))))));
    precise float4 fxo_precise_465 = ((-asfloat(r0)) + asfloat(r1));
    precise float4 fxo_precise_473 = (asfloat(uint4(fxo_ssa_456_0.w, fxo_ssa_456_0.w, fxo_ssa_456_0.w, fxo_ssa_456_0.w)) / fxo_precise_465.yyyy);
    uint4 fxo_ssa_473_0 = asuint((fxo_precise_473));

    r3.w = asuint(fxo_ssa_473_0).w;
    r4.xyzw = asuint(fxo_precise_465).xyzw;
    r5.xy = fxo_ssa_402_0.xy;
    o7.w = (asfloat(r3.wwww)).w;

    precise float4 fxo_precise_485 = (asfloat(r2) * asfloat(r4.xxyy));
    precise float4 fxo_precise_492 = (fxo_precise_485 / asfloat(r4.zzww));
    precise float4 fxo_precise_499 = (asfloat(r0.zzww) + asfloat(r1.zzww));
    precise float4 fxo_precise_506 = mad(fxo_precise_499, float4(0.5f, 0.5f, 0.5f, 0.5f), (-asfloat(r0.xxyy)));
    precise float4 fxo_precise_519 = (fxo_precise_506 / asfloat(r4.xxyy));
    precise float4 fxo_precise_526 = mad(fxo_precise_519, float4(-1.0f, -1.0f, 1.0f, 1.0f), float4(0.0f, 1.0f, -1.0f, 0.0f));
    precise float4 fxo_precise_541 = (fxo_precise_492 * fxo_precise_526);

    r2.xyzw = asuint(fxo_precise_541).xyzw;
    r4.xyzw = asuint(fxo_precise_526).xyzw;
    r5.xyzw = asuint(fxo_precise_506).xyzw;
    o8.xyzw = (asfloat(r2)).xyzw;
    o9.xyzw = (v9[0]).xyzw;

    uint4 fxo_ssa_559_0 = asuint((min(v2[1].xxxy, v2[0].xxxy)));
    uint4 fxo_ssa_568_0 = asuint((min(asfloat(uint4(fxo_ssa_559_0.z, fxo_ssa_559_0.z, fxo_ssa_559_0.z, fxo_ssa_559_0.w)), v2[2].xxxy)));
    uint4 fxo_ssa_576_0 = asuint((max(v2[1].xxxy, v2[0].xxxy)));
    uint4 fxo_ssa_585_0 = asuint((max(asfloat(uint4(fxo_ssa_576_0.z, fxo_ssa_576_0.z, fxo_ssa_576_0.z, fxo_ssa_576_0.w)), v2[2].xxxy)));
    precise float4 fxo_precise_593 = (asfloat(uint4(fxo_ssa_568_0.z, fxo_ssa_568_0.z, fxo_ssa_568_0.z, fxo_ssa_568_0.w)) + asfloat(uint4(fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.w)));
    uint4 fxo_ssa_593_0 = asuint((fxo_precise_593));
    precise float4 fxo_precise_600 = mad((-asfloat(uint4(asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.w)));
    uint4 fxo_ssa_600_0 = asuint((fxo_precise_600));
    precise float4 fxo_precise_613 = (asfloat(uint4(asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).w)) * float4(0.0f, 0.0f, 0.5f, 0.5f));
    uint4 fxo_ssa_613_0 = asuint((fxo_precise_613));

    r0.zw = asuint(fxo_ssa_613_0).zw;
    r1.zw = asuint(fxo_ssa_600_0).zw;
    o10.xy = (asfloat(r0.zwzz)).xy;
    o10.zw = (abs(asfloat(r1.zzzw))).zw;
    o11.xyz = (v11[0].xyzx).xyz;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    stageVertex.field11 = o10.xyzw;
    stageVertex.field12 = o11.xyz;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[1]).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v2[1].xyxx).xy;
    o3.xyz = (v3[1].xyzx).xyz;
    o4.xyz = (v4[1].xyzx).xyz;
    o5.xyz = (v5[1].xyzx).xyz;
    o6.xyzw = (v6[1]).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r3.wwww)).w;
    o8.xyzw = (asfloat(r2)).xyzw;
    o9.xyzw = (v9[1]).xyzw;
    o10.xy = (asfloat(r0.zwzz)).xy;
    o10.zw = (abs(asfloat(r1.zzzw))).zw;
    o11.xyz = (v11[1].xyzx).xyz;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    stageVertex.field11 = o10.xyzw;
    stageVertex.field12 = o11.xyz;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[2]).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v2[2].xyxx).xy;
    o3.xyz = (v3[2].xyzx).xyz;
    o4.xyz = (v4[2].xyzx).xyz;
    o5.xyz = (v5[2].xyzx).xyz;
    o6.xyzw = (v6[2]).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r3.wwww)).w;
    o8.xyzw = (asfloat(r2)).xyzw;
    o9.xyzw = (v9[2]).xyzw;
    o10.xy = (asfloat(r0.zwzz)).xy;
    o10.zw = (abs(asfloat(r1.zzzw))).zw;
    o11.xyz = (v11[2].xyzx).xyz;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    stageVertex.field11 = o10.xyzw;
    stageVertex.field12 = o11.xyz;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();

    return;

}

// Shader permutation values:
// shader #3


// shader #4 -> fxo_shader_group1()
[maxvertexcount(3)]
void fxo_shader_group1(triangle fxo_geometry_input_4 vertices[3], inout TriangleStream<fxo_geometry_output_4> geometryStream)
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
    fxo_geometry_output_4 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v1[0].zw = vertices[0].field2;
    v1[1].zw = vertices[1].field2;
    v1[2].zw = vertices[2].field2;
    v2[0].xy = vertices[0].field3;
    v2[1].xy = vertices[1].field3;
    v2[2].xy = vertices[2].field3;
    v3[0].xyz = vertices[0].field4;
    v3[1].xyz = vertices[1].field4;
    v3[2].xyz = vertices[2].field4;
    v4[0].xyz = vertices[0].field5;
    v4[1].xyz = vertices[1].field5;
    v4[2].xyz = vertices[2].field5;
    v5[0].xyz = vertices[0].field6;
    v5[1].xyz = vertices[1].field6;
    v5[2].xyz = vertices[2].field6;
    v6[0].xyzw = vertices[0].field7;
    v6[1].xyzw = vertices[1].field7;
    v6[2].xyzw = vertices[2].field7;
    v7[0].xyzw = vertices[0].field8;
    v7[1].xyzw = vertices[1].field8;
    v7[2].xyzw = vertices[2].field8;
    v8[0].xyzw = vertices[0].field9;
    v8[1].xyzw = vertices[1].field9;
    v8[2].xyzw = vertices[2].field9;
    v9[0].xyzw = vertices[0].field10;
    v9[1].xyzw = vertices[1].field10;
    v9[2].xyzw = vertices[2].field10;
    v10[0].xyzw = vertices[0].field11;
    v10[1].xyzw = vertices[1].field11;
    v10[2].xyzw = vertices[2].field11;
    v11[0].xyz = vertices[0].field12;
    v11[1].xyz = vertices[1].field12;
    v11[2].xyz = vertices[2].field12;

    o0.xyzw = (v0[0]).xyzw;

    uint4 fxo_ssa_107_0 = asuint((min(v1[1].zwxy, v1[0].zwxy)));
    uint4 fxo_ssa_116_0 = asuint((min(asfloat(fxo_ssa_107_0), v1[2].zwxy)));

    r0.xyzw = fxo_ssa_116_0.xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;

    uint4 fxo_ssa_129_0 = asuint((max(v1[1].zwxy, v1[0].zwxy)));
    uint4 fxo_ssa_138_0 = asuint((max(asfloat(fxo_ssa_129_0), v1[2].zwxy)));

    r1.xyzw = fxo_ssa_138_0.xyzw;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v2[0].xyxx).xy;
    o3.xyz = (v3[0].xyzx).xyz;
    o4.xyz = (v4[0].xyzx).xyz;
    o5.xyz = (v5[0].xyzx).xyz;
    o6.xyzw = (v6[0]).xyzw;

    precise float4 fxo_precise_181 = ((-v6[0].xyzx) + v6[1].xyzx);
    uint4 fxo_ssa_181_0 = asuint((fxo_precise_181));
    uint4 fxo_ssa_191_0 = asuint((dot(v4[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_181_0).x, asuint(fxo_ssa_181_0).y, asuint(fxo_ssa_181_0).z, asuint(fxo_ssa_181_0).x)).xyz).xxxx));
    uint4 fxo_ssa_199_0 = asuint((dot(v5[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_181_0).x, asuint(fxo_ssa_181_0).y, asuint(fxo_ssa_181_0).z, asuint(fxo_ssa_181_0).x)).xyz).xxxx));
    uint4 fxo_ssa_207_0 = asuint((dot(v3[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_181_0).x, asuint(fxo_ssa_181_0).y, asuint(fxo_ssa_181_0).z, asuint(fxo_ssa_181_0).x)).xyz).xxxx));
    uint4 fxo_ssa_215_0 = asuint((min(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_199_0.y, fxo_ssa_207_0.z, fxo_ssa_191_0.x)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    uint4 fxo_ssa_225_0 = asuint((max(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_199_0.y, fxo_ssa_207_0.z, fxo_ssa_191_0.x)), float4(0.0f, 0.0f, 0.0f, 0.0f))));
    precise float4 fxo_precise_235 = ((-v6[0].xyzx) + v6[2].xyzx);
    uint4 fxo_ssa_235_0 = asuint((fxo_precise_235));
    uint4 fxo_ssa_245_0 = asuint((dot(v4[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_235_0).x, asuint(fxo_ssa_235_0).y, asuint(fxo_ssa_235_0).z, asuint(fxo_ssa_235_0).x)).xyz).xxxx));
    uint4 fxo_ssa_253_0 = asuint((dot(v5[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_235_0).x, asuint(fxo_ssa_235_0).y, asuint(fxo_ssa_235_0).z, asuint(fxo_ssa_235_0).x)).xyz).xxxx));
    uint4 fxo_ssa_261_0 = asuint((dot(v3[0].xyzx.xyz, asfloat(uint4(asuint(fxo_ssa_235_0).x, asuint(fxo_ssa_235_0).y, asuint(fxo_ssa_235_0).z, asuint(fxo_ssa_235_0).x)).xyz).xxxx));
    uint4 fxo_ssa_269_0 = asuint((min(asfloat(uint4(fxo_ssa_215_0.x, fxo_ssa_215_0.y, fxo_ssa_215_0.z, fxo_ssa_215_0.x)), asfloat(uint4(fxo_ssa_245_0.x, fxo_ssa_253_0.y, fxo_ssa_261_0.z, fxo_ssa_245_0.x)))));
    uint4 fxo_ssa_276_0 = asuint((max(asfloat(uint4(fxo_ssa_225_0.x, fxo_ssa_225_0.y, fxo_ssa_225_0.z, fxo_ssa_225_0.x)), asfloat(uint4(fxo_ssa_245_0.x, fxo_ssa_253_0.y, fxo_ssa_261_0.z, fxo_ssa_245_0.x)))));
    precise float4 fxo_precise_283 = (asfloat(uint4(fxo_ssa_269_0.x, fxo_ssa_269_0.y, fxo_ssa_269_0.z, fxo_ssa_269_0.x)) + asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.y, fxo_ssa_276_0.z, fxo_ssa_276_0.x)));
    uint4 fxo_ssa_283_0 = asuint((fxo_precise_283));
    precise float4 fxo_precise_290 = ((-asfloat(uint4(fxo_ssa_269_0.x, fxo_ssa_269_0.x, fxo_ssa_269_0.y, fxo_ssa_269_0.y))) + asfloat(uint4(fxo_ssa_276_0.x, fxo_ssa_276_0.x, fxo_ssa_276_0.y, fxo_ssa_276_0.y)));
    precise float4 fxo_precise_298 = (asfloat(uint4(asuint(fxo_ssa_283_0).x, asuint(fxo_ssa_283_0).y, asuint(fxo_ssa_283_0).z, asuint(fxo_ssa_283_0).x)) * float4(0.5f, 0.5f, 0.5f, 0.0f));
    uint4 fxo_ssa_298_0 = asuint((fxo_precise_298));
    uint fxo_expr_0 = asuint(fxo_ssa_298_0).y;
    precise float4 fxo_precise_308 = (asfloat(uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0)) * v5[0].xyzx);
    uint4 fxo_ssa_308_0 = asuint((fxo_precise_308));
    uint fxo_expr_1 = asuint(fxo_ssa_298_0).x;
    precise float4 fxo_precise_316 = mad(asfloat(uint4(fxo_expr_1, fxo_expr_1, fxo_expr_1, fxo_expr_1)), v4[0].xyxz, asfloat(uint4(asuint(fxo_ssa_308_0).x, asuint(fxo_ssa_308_0).y, asuint(fxo_ssa_308_0).x, asuint(fxo_ssa_308_0).z)));
    uint4 fxo_ssa_316_0 = asuint((fxo_precise_316));
    uint fxo_expr_2 = asuint(fxo_ssa_298_0).z;
    precise float4 fxo_precise_326 = mad(asfloat(uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2)), v3[0].xyzx, asfloat(uint4(asuint(fxo_ssa_316_0).x, asuint(fxo_ssa_316_0).y, asuint(fxo_ssa_316_0).w, asuint(fxo_ssa_316_0).x)));
    uint4 fxo_ssa_326_0 = asuint((fxo_precise_326));
    precise float4 fxo_precise_336 = (asfloat(uint4(asuint(fxo_ssa_326_0).x, asuint(fxo_ssa_326_0).y, asuint(fxo_ssa_326_0).z, asuint(fxo_ssa_326_0).x)) + v6[0].xyzx);
    uint4 fxo_ssa_336_0 = asuint((fxo_precise_336));

    r2.xyzw = asuint(fxo_precise_290).xyzw;
    r3.xyz = asuint(fxo_ssa_336_0).xyz;
    r3.w = asuint(fxo_ssa_316_0).w;
    r4.xyz = asuint(fxo_ssa_308_0).xyz;
    r5.x = fxo_ssa_245_0.x;
    r5.y = fxo_ssa_253_0.y;
    r5.z = fxo_ssa_261_0.z;
    o7.xyz = (asfloat(r3.xyzx)).xyz;

    precise float4 fxo_precise_349 = ((-v1[2].xyxx) + v1[1].xyxx);
    uint4 fxo_ssa_349_0 = asuint((fxo_precise_349));
    uint4 fxo_ssa_359_0 = asuint((asfloat(((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(uint4(asuint(fxo_ssa_349_0).x, asuint(fxo_ssa_349_0).y, asuint(fxo_ssa_349_0).x, asuint(fxo_ssa_349_0).x))))) ? 0xffffffffu : 0u)));
    uint fxo_expr_3 = fxo_ssa_359_0.y;
    uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
    uint fxo_expr_5 = fxo_ssa_359_0.x;
    uint4 fxo_expr_6 = uint4(fxo_expr_5, fxo_expr_5, fxo_expr_5, fxo_expr_5);
    uint4 fxo_expr_7 = (fxo_expr_4 & fxo_expr_6);
    precise float4 fxo_precise_392 = ((-v1[2].xyxx) + v1[0].xyxx);
    uint4 fxo_ssa_392_0 = asuint((fxo_precise_392));
    uint4 fxo_ssa_402_0 = asuint((asfloat(((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(uint4(asuint(fxo_ssa_392_0).x, asuint(fxo_ssa_392_0).y, asuint(fxo_ssa_392_0).x, asuint(fxo_ssa_392_0).x))))) ? 0xffffffffu : 0u)));
    uint fxo_expr_8 = fxo_ssa_402_0.y;
    uint4 fxo_expr_9 = uint4(fxo_expr_8, fxo_expr_8, fxo_expr_8, fxo_expr_8);
    uint fxo_expr_10 = fxo_ssa_402_0.x;
    uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
    uint4 fxo_expr_12 = (fxo_expr_9 & fxo_expr_11);
    uint4 fxo_expr_13 = uint4(fxo_expr_7.w, fxo_expr_7.w, fxo_expr_7.w, fxo_expr_7.w);
    float4 fxo_expr_14 = (asuint(asfloat(fxo_expr_13)) != 0u ? float4(asfloat(1u), asfloat(2u), 0.0f, 0.0f) : float4(0.0f, asfloat(1u), asfloat(2u), 0.0f));
    uint4 fxo_ssa_420_0 = asuint((asuint(asfloat(uint4(fxo_expr_12.w, fxo_expr_12.w, fxo_expr_12.w, fxo_expr_12.w))) != 0u ? float4(0.0f, asfloat(2u), asfloat(1u), 0.0f) : asfloat(uint4(asuint(fxo_expr_14).x, asuint(fxo_expr_14).y, asuint(fxo_expr_14).z, asuint(fxo_expr_14).x))));
    precise float4 fxo_precise_432 = ((-v1[asuint((asfloat(uint4(fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z))).x)].wwww) + v1[asuint((asfloat(uint4(fxo_ssa_420_0.x, fxo_ssa_420_0.x, fxo_ssa_420_0.x, fxo_ssa_420_0.x))).x)].wwww);
    uint4 fxo_ssa_432_0 = asuint((fxo_precise_432));
    precise float4 fxo_precise_444 = ((-v1[asuint((asfloat(uint4(fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z, fxo_ssa_420_0.z))).x)].wwww) + v1[asuint((asfloat(uint4(fxo_ssa_420_0.y, fxo_ssa_420_0.y, fxo_ssa_420_0.y, fxo_ssa_420_0.y))).x)].wwww);
    uint4 fxo_ssa_444_0 = asuint((fxo_precise_444));
    uint4 fxo_ssa_456_0 = asuint((min(abs(asfloat(uint4(asuint(fxo_ssa_432_0).w, asuint(fxo_ssa_432_0).w, asuint(fxo_ssa_432_0).w, asuint(fxo_ssa_432_0).w))), abs(asfloat(uint4(asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x))))));
    precise float4 fxo_precise_465 = ((-asfloat(r0)) + asfloat(r1));
    precise float4 fxo_precise_473 = (asfloat(uint4(fxo_ssa_456_0.w, fxo_ssa_456_0.w, fxo_ssa_456_0.w, fxo_ssa_456_0.w)) / fxo_precise_465.yyyy);
    uint4 fxo_ssa_473_0 = asuint((fxo_precise_473));

    r3.w = asuint(fxo_ssa_473_0).w;
    r4.xyzw = asuint(fxo_precise_465).xyzw;
    r5.xy = fxo_ssa_402_0.xy;
    o7.w = (asfloat(r3.wwww)).w;

    precise float4 fxo_precise_485 = (asfloat(r2) * asfloat(r4.xxyy));
    precise float4 fxo_precise_492 = (fxo_precise_485 / asfloat(r4.zzww));
    precise float4 fxo_precise_499 = (asfloat(r0.zzww) + asfloat(r1.zzww));
    precise float4 fxo_precise_506 = mad(fxo_precise_499, float4(0.5f, 0.5f, 0.5f, 0.5f), (-asfloat(r0.xxyy)));
    precise float4 fxo_precise_519 = (fxo_precise_506 / asfloat(r4.xxyy));
    precise float4 fxo_precise_526 = mad(fxo_precise_519, float4(-1.0f, -1.0f, 1.0f, 1.0f), float4(0.0f, 1.0f, -1.0f, 0.0f));
    precise float4 fxo_precise_541 = (fxo_precise_492 * fxo_precise_526);

    r2.xyzw = asuint(fxo_precise_541).xyzw;
    r4.xyzw = asuint(fxo_precise_526).xyzw;
    r5.xyzw = asuint(fxo_precise_506).xyzw;
    o8.xyzw = (asfloat(r2)).xyzw;
    o9.xyzw = (v9[0]).xyzw;

    uint4 fxo_ssa_559_0 = asuint((min(v2[1].xxxy, v2[0].xxxy)));
    uint4 fxo_ssa_568_0 = asuint((min(asfloat(uint4(fxo_ssa_559_0.z, fxo_ssa_559_0.z, fxo_ssa_559_0.z, fxo_ssa_559_0.w)), v2[2].xxxy)));
    uint4 fxo_ssa_576_0 = asuint((max(v2[1].xxxy, v2[0].xxxy)));
    uint4 fxo_ssa_585_0 = asuint((max(asfloat(uint4(fxo_ssa_576_0.z, fxo_ssa_576_0.z, fxo_ssa_576_0.z, fxo_ssa_576_0.w)), v2[2].xxxy)));
    precise float4 fxo_precise_593 = (asfloat(uint4(fxo_ssa_568_0.z, fxo_ssa_568_0.z, fxo_ssa_568_0.z, fxo_ssa_568_0.w)) + asfloat(uint4(fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.w)));
    uint4 fxo_ssa_593_0 = asuint((fxo_precise_593));
    precise float4 fxo_precise_600 = mad((-asfloat(uint4(asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).w))), float4(0.0f, 0.0f, 0.5f, 0.5f), asfloat(uint4(fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.z, fxo_ssa_585_0.w)));
    uint4 fxo_ssa_600_0 = asuint((fxo_precise_600));
    precise float4 fxo_precise_613 = (asfloat(uint4(asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).z, asuint(fxo_ssa_593_0).w)) * float4(0.0f, 0.0f, 0.5f, 0.5f));
    uint4 fxo_ssa_613_0 = asuint((fxo_precise_613));

    r0.zw = asuint(fxo_ssa_613_0).zw;
    r1.zw = asuint(fxo_ssa_600_0).zw;
    o10.xy = (asfloat(r0.zwzz)).xy;
    o10.zw = (abs(asfloat(r1.zzzw))).zw;
    o11.xyz = (v11[0].xyzx).xyz;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    stageVertex.field11 = o10.xyzw;
    stageVertex.field12 = o11.xyz;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[1]).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v2[1].xyxx).xy;
    o3.xyz = (v3[1].xyzx).xyz;
    o4.xyz = (v4[1].xyzx).xyz;
    o5.xyz = (v5[1].xyzx).xyz;
    o6.xyzw = (v6[1]).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r3.wwww)).w;
    o8.xyzw = (asfloat(r2)).xyzw;
    o9.xyzw = (v9[1]).xyzw;
    o10.xy = (asfloat(r0.zwzz)).xy;
    o10.zw = (abs(asfloat(r1.zzzw))).zw;
    o11.xyz = (v11[1].xyzx).xyz;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    stageVertex.field11 = o10.xyzw;
    stageVertex.field12 = o11.xyz;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[2]).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v2[2].xyxx).xy;
    o3.xyz = (v3[2].xyzx).xyz;
    o4.xyz = (v4[2].xyzx).xyz;
    o5.xyz = (v5[2].xyzx).xyz;
    o6.xyzw = (v6[2]).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r3.wwww)).w;
    o8.xyzw = (asfloat(r2)).xyzw;
    o9.xyzw = (v9[2]).xyzw;
    o10.xy = (asfloat(r0.zwzz)).xy;
    o10.zw = (abs(asfloat(r1.zzzw))).zw;
    o11.xyz = (v11[2].xyzx).xyz;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    stageVertex.field11 = o10.xyzw;
    stageVertex.field12 = o11.xyz;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();

    return;

}

// Shader permutation values:
// shader #4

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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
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
            DepthFunc = GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = NONE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry1();
    }
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = EQUAL;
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
        // シェーダー参照を一意に解決できませんでした。
    }
}

