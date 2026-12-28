// Decompiled by fxopack.

struct fxo_tess_input_1 { float4 field0 : SV_Position0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; };
struct fxo_tess_output_1 { float4 field0 : WORLDPOS0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; };
struct fxo_tess_patch_1 { float SV_InsideTessFactor[1] : SV_InsideTessFactor; float SV_TessFactor[3] : SV_TessFactor; };
struct fxo_tess_input_2 { float4 field0 : WORLDPOS0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; };
struct fxo_tess_output_2 { float4 field0 : SV_Position0; float4 field1 : TEXCOORD0; float4 field2 : TEXCOORD1; float4 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; };
struct fxo_tess_patch_2 { float SV_TessFactor[3] : SV_TessFactor; float SV_InsideTessFactor[1] : SV_InsideTessFactor; };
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
float4 g_tileUVScale < bool exposed = true; string groupName = "Tiles Settings"; string xyName = "Tile UV Scale"; > = float4(1.0, 1.0, 0.0, 0.0);
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float g_displacement < bool exposed = true; string groupName = "Tessellation Settings"; string name = "Displacement"; string control = "Slider"; float4 range = {0, 1, 0.1, 2}; > = 0.2;
float4 g_displacementTileHeightBias < bool exposed = true; string groupName = "Tessellation Settings.Heigh Bias"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; >;
float4 g_displacementTileHeightMul < bool exposed = true; string groupName = "Tessellation Settings.Height Multiplier"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_atlasIndexes < bool exposed = true; string groupName = "Tiles Settings"; string xName = "Tile0 Index"; string yName = "Tile1 Index"; string zName = "Tile2 Index"; string wName = "Blend Index"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 64, 1, 0}; >;
float4 g_fakeShadowsParams < bool exposed = true; string groupName = "Material Settings.Fake Shadows"; string zName = "Enable"; string zControl = "CheckBox"; string xName = "Fake Shadow Distance"; string yName = "Fake Shadow Softness"; string xyControl = "Slider"; float4 xyRange = {0, 1, 0.01, 2}; > = float4(0.5, 0.5, 1.0, 0.0);
float4 g_tile0Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile0 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile1Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile1 Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile2Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile2 Tint Color"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string alphaMode = "Alpha"; string xyzName = "Dirt Color"; string xyzControl = "ColorPicker"; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.43, 0.38, 1.0);
float4 g_dirtParams < bool exposed = true; string groupName = "Dirt Settings"; string xName = "Gloss"; string yName = "Power"; string zName = "Multiplier"; string xyzControl = "Slider"; float4 yRange = {0.1, 100, 0.1, 2}; > = float4(0.1, 20.0, 1.0, 0.0);
float4 g_atlasSizes < bool exposed = true; string groupName = "Tiles Settings"; string xName = "Tile Atlas Width"; string yName = "Tile Atlas Height"; string zName = "Blend Atlas Width"; string wName = "Blend Atlas Height"; float4 range = {0, 64, 1, 0}; > = float4(2.0, 2.0, 8.0, 1.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;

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
selection int g_edgeDrawerModelDrawMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3];
selection bool g_destructibleOverlay < bool exposedRuntime = true; > = false : [true, false];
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
Texture2D globalTex < bool exposed = true; string groupName = "Texture Maps"; string name = "Global Texture"; string desc = "r - displacement, g - normal y, b - albedo, a - normal x"; >;
texture2D atlasAlbedoHeight < bool exposed = true; string groupName = "Texture Maps"; string name = "Albedo Height Atlas"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.atlas;*_AM.dds"; >;
Texture2D atlasNormalGlossSpec < bool exposed = true; string groupName = "Texture Maps"; string name = "Normal Gloss Spec Atlas"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{atlasAlbedoHeight}_GBMT"; string fileFilter = "*_GBMT.atlas;*_GBMT.dds"; >;
Texture2D atlasMetallicAO < bool exposed = true; string groupName = "Texture Maps"; string name = "Metallic AO Atlas"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{atlasAlbedoHeight}_MAO"; string fileFilter = "*_MAO.atlas;*_MAO.dds"; >;
Texture2D atlasBlend < bool exposed = true; string groupName = "Texture Maps"; string name = "Blend Atlas"; string autoValue = "{atlasAlbedoHeight}_blend"; string fileFilter = "*_blend.png;*_blend.dds"; >;
texture2D dirtMap < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Map"; string fileFilter = "*_DM.dds;*_DM.png"; >;

sampler g_atlasAHSmlSampler = sampler_state
{
    Texture = atlasAlbedoHeight;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_atlasBlendSmlSampler = sampler_state
{
    Texture = atlasBlend;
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

sampler g_atlasMAOSmlSampler = sampler_state
{
    Texture = atlasMetallicAO;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
    };
};

sampler g_atlasGBMTSmlSampler = sampler_state
{
    Texture = atlasNormalGlossSpec;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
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

// fxo_hull_patch_begin
fxo_tess_patch_1 fxo_hull_patch_1(InputPatch<fxo_tess_input_1, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    fxo_tess_patch_1 patchResult;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyzw = vertices[0].field1;
    v1[1].xyzw = vertices[1].field1;
    v1[2].xyzw = vertices[2].field1;
    v2[0].xyzw = vertices[0].field2;
    v2[1].xyzw = vertices[1].field2;
    v2[2].xyzw = vertices[2].field2;
    v3[0].xyzw = vertices[0].field3;
    v3[1].xyzw = vertices[1].field3;
    v3[2].xyzw = vertices[2].field3;
    v4[0].xyz = vertices[0].field4;
    v4[1].xyz = vertices[1].field4;
    v4[2].xyz = vertices[2].field4;
    v5[0].xyz = vertices[0].field5;
    v5[1].xyz = vertices[1].field5;
    v5[2].xyz = vertices[2].field5;
    v6[0].xyz = vertices[0].field6;
    v6[1].xyz = vertices[1].field6;
    v6[2].xyz = vertices[2].field6;

    precise float4 fxo_precise_38 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xyzx + (-v0[1].xyzx));
    uint4 fxo_ssa_38_0 = asuint((fxo_precise_38));
    uint4 fxo_expr_0 = asuint(fxo_ssa_38_0);
    uint4 fxo_expr_1 = uint4(fxo_expr_0.x, fxo_expr_0.y, fxo_expr_0.z, fxo_expr_0.x);
    precise float4 fxo_precise_55 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz + (-v0[2].xxyz));
    uint4 fxo_ssa_55_0 = asuint((fxo_precise_55));
    uint4 fxo_expr_2 = asuint(fxo_ssa_55_0);
    uint4 fxo_expr_3 = uint4(fxo_expr_2.y, fxo_expr_2.z, fxo_expr_2.w, fxo_expr_2.y);
    float4 fxo_expr_4 = asfloat(fxo_expr_1);
    float4 fxo_expr_5 = dot(fxo_expr_4.xyz, fxo_expr_4.xyz).xxxx;
    uint4 fxo_ssa_72_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_5).x, asuint(dot(asfloat(fxo_expr_3).xyz, asfloat(fxo_expr_3).xyz).xxxx).y, asuint(fxo_expr_5).x, asuint(fxo_expr_5).x)))));
    uint4 fxo_ssa_77_0 = asuint((min(asfloat(uint4(fxo_ssa_72_0.y, fxo_ssa_72_0.y, fxo_ssa_72_0.y, fxo_ssa_72_0.y)), asfloat(uint4(fxo_ssa_72_0.x, fxo_ssa_72_0.x, fxo_ssa_72_0.x, fxo_ssa_72_0.x)))));
    precise float4 fxo_precise_84 = (float4(g_cameraPos.x, g_cameraPos.y, g_cameraPos.z, g_cameraPos.w).xxyz + (-v0[0].xxyz));
    uint4 fxo_ssa_84_0 = asuint((fxo_precise_84));
    uint4 fxo_expr_6 = asuint(fxo_ssa_84_0);
    uint4 fxo_expr_7 = uint4(fxo_expr_6.y, fxo_expr_6.z, fxo_expr_6.w, fxo_expr_6.y);
    float4 fxo_expr_8 = asfloat(fxo_expr_7);
    float4 fxo_expr_9 = dot(fxo_expr_8.xyz, fxo_expr_8.xyz).xxxx;
    uint4 fxo_ssa_101_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_9).y, asuint(fxo_expr_9).y, asuint(fxo_expr_9).y, asuint(fxo_expr_9).y)))));
    uint4 fxo_ssa_106_0 = asuint((min(asfloat(uint4(fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x, fxo_ssa_77_0.x)), asfloat(uint4(fxo_ssa_101_0.y, fxo_ssa_101_0.y, fxo_ssa_101_0.y, fxo_ssa_101_0.y)))));
    uint fxo_expr_10 = fxo_ssa_106_0.x;
    uint4 fxo_expr_11 = uint4(fxo_expr_10, fxo_expr_10, fxo_expr_10, fxo_expr_10);
    bool4 fxo_expr_12 = (asfloat(fxo_expr_11) < (asfloat(1101004800u)).xxxx);
    float4 fxo_expr_13 = asfloat((fxo_expr_12) ? 0xffffffffu : 0u);
    r0.x = asuint((asuint(asfloat(uint4(asuint(fxo_expr_13).x, asuint(fxo_expr_13).x, asuint(fxo_expr_13).x, asuint(fxo_expr_13).x))) != 0u ? (asfloat(1115684864u)).xxxx : (asfloat(1065353216u)).xxxx)).x;
    r0.y = fxo_ssa_101_0.y;
    r0.zw = asuint(fxo_ssa_84_0).zw;
    o0.x = (asfloat(r0.xxxx)).x;
    o1.x = (asfloat(r0.xxxx)).x;
    o2.x = (asfloat(r0.xxxx)).x;
    o3.x = (asfloat(r0.xxxx)).x;
    patchResult.SV_TessFactor[0] = o0.x;
    patchResult.SV_TessFactor[1] = o1.x;
    patchResult.SV_TessFactor[2] = o2.x;
    patchResult.SV_InsideTessFactor[0] = o3.x;
    return patchResult;

}
// fxo_hull_patch_end
struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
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
};

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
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

struct PS_INPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    bool sv_isfrontface : SV_IsFrontFace;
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
    int4 value = int4(g_atlasIndexes);
    int2 value1 = int2(g_atlasSizes.xz);
    uint4 value2 = uint4(max(value, -value)) / uint4(max(value1.xxxy, -value1.xxxy));
    int4 value3 = value1.xxxy - value;
    int4 value4 = int4(min(float4(max(-value3, value3)), 1.0));
    int4 value5 = int4(((value ^ value1.xxxy) & int(0x80000000)) != 0 ? uint4(-int4(value2)) : value2) * value4
        - value4 + 1;
    float4 ratio = 1.0 / g_atlasSizes;
    float4 value7 = float4(value5);
    float4 value6 = float4(value - value1.xxxy * value5);
    float2 product = ratio.xz * value6.xw;
    float2 product1 = ratio.yw * value7.xw;
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product2 = sum1 * sum5;
    float product3 = sum2 * sum3;
    float sum7 = sum2 * sum5 - sum * sum4;

    output.sv_position0 = float4(transformed, mul(float4(transformed, 1.0), g_jitteredViewProjMat).w);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = float4(product.x, product1.x, value6.y * ratio.x, value7.y * ratio.y);
    output.texcoord2 = float4(ratio.x * value6.z, ratio.y * value7.z, product.y, product1.y);
    output.texcoord3 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord5 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product2), sum6
        * (sum1 * sum4 - product3)), (float3x3)g_world));

    return output;
}

PS_OUTPUT fxo_entry1(PS_INPUT input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
    uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float3 product = (input.sv_isfrontface ? 1.0 : -1.0) * input.texcoord3;
    float4 ratio = 1.0 / g_atlasSizes;
    float2 product1 = (frac(input.texcoord0.xy) * 0.875 + 0.0625) * ratio.xy;
    float4 sum = product1.xyxy + input.texcoord1;
    float2 sum1 = product1 + input.texcoord2.xy;
    float2 product2 = ratio.xy * ddx(input.texcoord0.xy);
    float2 product3 = ratio.xy * ddy(input.texcoord0.xy);
    float4 product4 = tex2Dgrad(g_atlasAHSmlSampler, sum.xy, product2, product3) * g_tile0Tint;
    float4 product5 = tex2Dgrad(g_atlasAHSmlSampler, sum.zw, product2, product3) * g_tile1Tint;
    float4 product6 = tex2Dgrad(g_atlasAHSmlSampler, sum1, product2, product3) * g_tile2Tint;
    float4 atlasBlendSample = tex2Dlod(g_atlasBlendSmlSampler,
        float4(input.texcoord0.zw * ratio.zw + input.texcoord2.zw, 0.0, 0.0));
    float factor = saturate(atlasBlendSample.x * product4.w);
    float factor1 = saturate(atlasBlendSample.y * product5.w);
    float factor2 = saturate(saturate(1.0 - atlasBlendSample.x - atlasBlendSample.y) * product6.w);
    bool condition = factor2 < factor && factor1 < factor;
    bool condition1 = factor2 < factor1 && factor < factor1;
    float2 value1 = condition ? sum.xy : condition1 ? sum.zw : sum1;
    float value2 = condition ? product4.w : condition1 ? product5.w : product6.w;
    float4 atlasNormalGlossSpecSample = tex2Dgrad(g_atlasGBMTSmlSampler, value1, product2, product3);
    float4 atlasMetallicAOSample = tex2Dgrad(g_atlasMAOSmlSampler, value1, product2, product3);
    float sum2 = factor + 0.0;
    float sum3 = factor1 + 0.0;
    float sum4 = factor2 + 0.01;
    float product7 = sum2 * sum2;
    float product8 = sum3 * sum3;
    float product9 = sum4 * sum4;
    float product10 = product7 * product7;
    float product11 = product8 * product8;
    float product12 = product9 * product9;
    float product13 = product10 * product10;
    float product14 = product11 * product11;
    float product15 = product12 * product12;
    float dotProduct = dot(float3(product13, product14, product15), float3(1.0, 1.0, 1.0));
    float4 dirtMapSample = tex2D(g_dirtSmlSampler, input.texcoord0.xy);
    float sum5 = atlasBlendSample.z * 2.0 - 1.0;
    float sum6 = 1.0 - value2;
    float factor3 = saturate(sum5 * 10.0);
    float product16 = dirtMapSample.w
        * saturate((sum5 * sum5 - lerp(sum6, value2, factor3)) * (g_dirtColor.w * 6.0) + sum5 * sum5);
    float3 blended = lerp(product6.xyz * (product15 / dotProduct)
        + (product4.xyz * (product13 / dotProduct) + product5.xyz * (product14 / dotProduct)), dirtMapSample.xyz,
        product16);
    float blended1 = lerp(atlasNormalGlossSpecSample.x, g_dirtParams.x * atlasNormalGlossSpecSample.x, product16);
    float2 sum7 = atlasNormalGlossSpecSample.yw * 2.0 - 1.0;

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum8 = blended - 0.5;

        blended = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum8 + 0.5, blended, min(abs(sum8 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float4 globalTexSample = tex2D(g_globalTexSmlSampler, input.texcoord0.zw);
    float2 sum9 = globalTexSample.yw * 2.0 - 1.0;
    float2 sum10 = sum7 + sum9;
    float value3 = min(dot(sum7.yx, sum7.yx), 1.0);
    float3 direction = normalize(float3(sum10.yx, sqrt((1.0 - min(dot(sum9.yx, sum9.yx), 1.0)) * (1.0 - value3))));
    float2 direction1 = normalize(float3(dot(input.texcoord4, -g_sunLight.m_dir),
        dot(input.texcoord5, -g_sunLight.m_dir), dot(product, -g_sunLight.m_dir))).xy;
    float factor4 = saturate((tex2Dgrad(g_atlasAHSmlSampler, direction1 * g_fakeShadowsParams.x * float2(0.01, -0.01)
        + value1, product2, product3).w - value2) / g_fakeShadowsParams.y);
    float2 value4 = dynamicObject ? float2(13.0, 141.0) : float2(12.0, 140.0);
    float value5 = applyOverlay ? value4.y : value4.x;
    float value6 = g_enableTerrainBlending ? value5 + 64.0 : value5;

    output.sv_target0 = float4(atlasMetallicAOSample.x, blended1, 0.0 < g_fakeShadowsParams.z ? factor4 : 0.0,
        ((g_applyScreenSpaceMorphing ? 0.0 < input.texcoord7.w : false) ? value6 + 32.0 : value6) * 0.003921569);
    output.sv_target1 = float4(normalize(direction.z * product
        + (direction.x * input.texcoord4 + direction.y * input.texcoord5)) * 0.5 + 0.5, 1.0 - atlasBlendSample.w
        * atlasMetallicAOSample.y);
    output.sv_target2 = float4(globalTexSample.z * 2.0 * blended, 0.0);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord7.xy / input.texcoord7.z;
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

    return output;
}

[domain("tri")]
fxo_tess_output_2 fxo_entry2(fxo_tess_patch_2 patchConstants, float3 domainLocation : SV_DomainLocation,
    const OutputPatch<fxo_tess_input_2, 3> vertices)
{
    fxo_tess_output_2 output;
    float3 sum = domainLocation.z * vertices[2].field4
        + (domainLocation.x * vertices[0].field4 + domainLocation.y * vertices[1].field4);
    float4 sum1 = domainLocation.z * vertices[2].field1
        + (domainLocation.x * vertices[0].field1 + domainLocation.y * vertices[1].field1);
    float4 sum2 = domainLocation.z * vertices[2].field0
        + (domainLocation.x * vertices[0].field0 + domainLocation.y * vertices[1].field0);
    float3 sum3 = (tex2Dlod(g_globalTexSmlSampler, float4(sum1.zw, 0.0, 0.0)).x - 0.5) * normalize(sum)
        * g_displacement + sum2.xyz;

    output.field0 = mul(float4(sum3, 1.0), g_viewProjMat);
    output.field1 = sum1;
    output.field2 = domainLocation.z * vertices[2].field2
        + (domainLocation.x * vertices[0].field2 + domainLocation.y * vertices[1].field2);
    output.field3 = domainLocation.z * vertices[2].field3
        + (domainLocation.x * vertices[0].field3 + domainLocation.y * vertices[1].field3);
    output.field4 = sum;
    output.field5 = domainLocation.z * vertices[2].field5
        + (domainLocation.x * vertices[0].field5 + domainLocation.y * vertices[1].field5);
    output.field6 = domainLocation.z * vertices[2].field6
        + (domainLocation.x * vertices[0].field6 + domainLocation.y * vertices[1].field6);
    output.field7 = float4(sum3, sum2.w);
    output.field8 = 0.0;

    return output;
}


[domain("tri")]
[partitioning("fractional_odd")]
[outputtopology("triangle_cw")]
[outputcontrolpoints(3)]
[patchconstantfunc("fxo_hull_patch_1")]
[maxtessfactor(64.000000)]
fxo_tess_output_1 fxo_entry3(InputPatch<fxo_tess_input_1, 3> vertices, uint controlPointID : SV_OutputControlPointID)
{
    fxo_tess_output_1 stageVertex;

    stageVertex.field0 = vertices[controlPointID].field0;
    stageVertex.field1 = vertices[controlPointID].field1;
    stageVertex.field2 = vertices[controlPointID].field2;
    stageVertex.field3 = vertices[controlPointID].field3;
    stageVertex.field4 = vertices[controlPointID].field4;
    stageVertex.field5 = vertices[controlPointID].field5;
    stageVertex.field6 = vertices[controlPointID].field6;

    return stageVertex;
}

VS_OUTPUT fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    int3 value1 = value + int3(1, 2, 3);
    float4 instancingStreamSample = g_instancingStream.Load(value);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.z);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample3 = g_instancingStream.Load(value1.y);
    float dotProduct = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.y, instancingStreamSample2.y, instancingStreamSample3.y,
        instancingStreamSample1.y));
    float dotProduct1 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.x, instancingStreamSample2.x, instancingStreamSample3.x,
        instancingStreamSample1.x));
    float dotProduct2 = dot(float4(input.position0.xyz, 1.0),
        float4(instancingStreamSample.z, instancingStreamSample2.z, instancingStreamSample3.z,
        instancingStreamSample1.z));
    int4 value2 = int4(g_atlasIndexes);
    int2 value3 = int2(g_atlasSizes.xz);
    uint4 value4 = uint4(max(value2, -value2)) / uint4(max(value3.xxxy, -value3.xxxy));
    int4 value5 = value3.xxxy - value2;
    int4 value6 = int4(min(float4(max(-value5, value5)), 1.0));
    int4 value7 = int4(((value2 ^ value3.xxxy) & int(0x80000000)) != 0 ? uint4(-int4(value4)) : value4) * value6
        - value6 + 1;
    float4 ratio = 1.0 / g_atlasSizes;
    float4 value9 = float4(value7);
    float4 value8 = float4(value2 - value3.xxxy * value7);
    float2 product = ratio.xz * value8.xw;
    float2 product1 = ratio.yw * value9.xw;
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

    output.sv_position0 = float4(dotProduct1, dotProduct, dotProduct2,
        mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat).w);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = float4(product.x, product1.x, value8.y * ratio.x, value9.y * ratio.y);
    output.texcoord2 = float4(ratio.x * value8.z, ratio.y * value9.z, product.y, product1.y);
    output.texcoord3 = normalize(sum * instancingStreamSample3.xyz
        + (sum1 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum2));
    output.texcoord4 = normalize(sum5 * instancingStreamSample3.xyz
        + (sum3 * instancingStreamSample.xyz + instancingStreamSample2.xyz * sum4));
    output.texcoord5 = normalize(sum6 * sum9 * instancingStreamSample3.xyz
        + (sum6 * sum7 * instancingStreamSample.xyz + instancingStreamSample2.xyz * (sum6 * sum8)));

    return output;
}

VS_OUTPUT_1 fxo_entry5(VS_INPUT input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_2 fxo_entry7(VS_INPUT_2 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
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

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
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

    if (ShadowAlgo == 4)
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

VS_OUTPUT_2 fxo_entry9(VS_INPUT_3 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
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
        HullShader = compile hs_5_0 fxo_entry3();
        DomainShader = compile ds_5_0 fxo_entry2();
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
        HullShader = compile hs_5_0 fxo_entry3();
        DomainShader = compile ds_5_0 fxo_entry2();
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            DepthAccess = (g_edgeDrawerModelDrawMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_edgeDrawerModelDrawMode == 2) ? 0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_edgeDrawerModelDrawMode == 0 || g_edgeDrawerModelDrawMode == 3) ? GREATER : LESS;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 7;
            StencilMask = 7;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry5();
        PixelShader = compile ps_4_0 fxo_entry6();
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
        VertexShader = compile vs_4_0 fxo_entry7(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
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
        VertexShader = compile vs_4_0 fxo_entry9(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

