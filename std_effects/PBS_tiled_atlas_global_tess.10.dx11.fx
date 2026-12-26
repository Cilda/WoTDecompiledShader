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
float4 g_tileUVScale < bool exposed = true; string groupName = "Tiles Settings"; string xyName = "Tile UV Scale"; > = float4(1.0, 1.0, 0.0, 0.0);
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];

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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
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

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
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
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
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
    float texcoord4 : TEXCOORD4;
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
    float value8 = float(input.normal0 >> 8u & 255u);
    float value9 = float(input.normal0 >> 16u & 255u);
    float value10 = float(input.tangent0 >> 8u & 255u);
    float value11 = float(input.tangent0 >> 16u & 255u);
    float value12 = float(input.binormal0 >> 8u & 255u);
    float value13 = float(input.binormal0 >> 16u & 255u);
    output.sv_position0 = float4(transformed, mul(float4(transformed, 1.0), g_jitteredViewProjMat).w);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = float4(product.x, product1.x, value6.y * ratio.x, value7.y * ratio.y);
    output.texcoord2 = float4(ratio.x * value6.z, ratio.y * value7.z, product.y, product1.y);
    output.texcoord3 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value8 * 0.007874016
        - 1.0, value9 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value10 * 0.007874016
        - 1.0, value11 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord5 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value12 * 0.007874016
        - 1.0, value13 * 0.007874016 - 1.0), (float3x3)g_world));
    return output;
}

PS_OUTPUT fxo_entry1(PS_INPUT input, uniform bool AlphaTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 value = dynamicObject ? float2(13.0, 141.0) : float2(12.0, 140.0);
    float value1 = applyOverlay ? value.y : value.x;
    float value2 = g_enableTerrainBlending ? value1 + 64.0 : value1;
    float value3 = (g_applyScreenSpaceMorphing ? 0.0 < input.texcoord7.w : false) ? value2 + 32.0 : value2;
    float3 product = (input.sv_isfrontface ? 1.0 : -1.0) * input.texcoord3;
    float dotProduct = dot(product, -g_sunLight.m_dir);
    float4 ratio = 1.0 / g_atlasSizes;
    float4 atlasBlendSample = tex2Dlod(g_atlasBlendSmlSampler,
        float4(input.texcoord0.zw * ratio.zw + input.texcoord2.zw, 0.0, 0.0));
    float2 product1 = (frac(input.texcoord0.xy) * 0.875 + 0.0625) * ratio.xy;
    float2 sum = product1 + input.texcoord2.xy;
    float4 sum1 = product1.xyxy + input.texcoord1;
    float2 product2 = ratio.xy * ddx(input.texcoord0.xy);
    float2 product3 = ratio.xy * ddy(input.texcoord0.xy);
    float4 product4 = tex2Dgrad(g_atlasAHSmlSampler, sum, product2, product3) * g_tile2Tint;
    float4 product5 = tex2Dgrad(g_atlasAHSmlSampler, sum1.xy, product2, product3) * g_tile0Tint;
    float4 product6 = tex2Dgrad(g_atlasAHSmlSampler, sum1.zw, product2, product3) * g_tile1Tint;
    float factor = saturate(atlasBlendSample.x * product5.w);
    float factor1 = saturate(atlasBlendSample.y * product6.w);
    float factor2 = saturate(saturate(1.0 - atlasBlendSample.x - atlasBlendSample.y) * product4.w);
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
    bool condition = factor2 < factor && factor1 < factor;
    bool condition1 = factor2 < factor1 && factor < factor1;
    float2 value4 = condition ? sum1.xy : condition1 ? sum1.zw : sum;
    float value5 = condition ? product5.w : condition1 ? product6.w : product4.w;
    float4 atlasAlbedoHeightSample = tex2Dgrad(g_atlasAHSmlSampler,
        normalize(float3(dot(input.texcoord4, -g_sunLight.m_dir), dot(input.texcoord5, -g_sunLight.m_dir),
        dotProduct)).xy * g_fakeShadowsParams.x * float2(0.01, -0.01) + value4, product2, product3);
    float sum5 = 1.0 - value5;
    float sum6 = atlasBlendSample.z * 2.0 - 1.0;
    float factor3 = saturate(sum6 * 10.0);
    float4 dirtMapSample = tex2D(g_dirtSmlSampler, input.texcoord0.xy);
    float product16 = saturate((sum6 * sum6 - lerp(sum5, value5, factor3)) * (g_dirtColor.w * 6.0) + sum6 * sum6)
        * dirtMapSample.w;
    float4 atlasNormalGlossSpecSample = tex2Dgrad(g_atlasGBMTSmlSampler, value4, product2, product3);
    float4 atlasMetallicAOSample = tex2Dgrad(g_atlasMAOSmlSampler, value4, product2, product3);
    float2 sum7 = atlasNormalGlossSpecSample.yw * 2.0 - 1.0;
    float value6 = min(dot(sum7.yx, sum7.yx), 1.0);
    float4 globalTexSample = tex2D(g_globalTexSmlSampler, input.texcoord0.zw);
    float2 sum8 = globalTexSample.yw * 2.0 - 1.0;
    float sum9 = globalTexSample.z * 2.0;
    float dotProduct1 = dot(sum8.yx, sum8.yx);
    float3 direction = normalize(float3(sum7.yx + sum8.yx, sqrt((1.0 - min(dotProduct1, 1.0)) * (1.0 - value6))));
    float dotProduct2 = dot(float3(product13, product14, product15), float3(1.0, 1.0, 1.0));
    float ratio1 = product13 / dotProduct2;
    output.sv_target0 = float4(atlasMetallicAOSample.x,
        lerp(atlasNormalGlossSpecSample.x, g_dirtParams.x * atlasNormalGlossSpecSample.x, product16),
        0.0 < g_fakeShadowsParams.z ? saturate((atlasAlbedoHeightSample.w - value5) / g_fakeShadowsParams.y) : 0.0,
        value3 * 0.003921569);
    output.sv_target1 = float4(normalize(direction.z * product
        + (direction.x * input.texcoord4 + direction.y * input.texcoord5)) * 0.5 + 0.5, 1.0 - atlasBlendSample.w
        * atlasMetallicAOSample.y);
    output.sv_target2 = float4(sum9
        * lerp(product4.xyz * (product15 / dotProduct2)
        + (product5.xyz * ratio1 + product14 / dotProduct2 * product6.xyz), dirtMapSample.xyz, product16), 0.0);
    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord7.xy / input.texcoord7.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }
    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }
    return output;
}


[domain("tri")]
fxo_tess_output_2 fxo_entry2(fxo_tess_patch_2 patchConstants, float3 domainLocation : SV_DomainLocation, const OutputPatch<fxo_tess_input_2, 3> vertices)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    float4 o8 = 0;
    fxo_tess_output_2 stageVertex;
    float4 patch0 = 0;
    float4 patch1 = 0;
    float4 patch2 = 0;
    float4 patch3 = 0;
    float4 domainPoint = float4(domainLocation, 0.0f);
    uint4 r0 = 0u;
    uint4 r1 = 0u;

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
    patch0.x = patchConstants.SV_TessFactor[0];
    patch1.x = patchConstants.SV_TessFactor[1];
    patch2.x = patchConstants.SV_TessFactor[2];
    patch3.x = patchConstants.SV_InsideTessFactor[0];

    precise float4 fxo_tmp_precise_s1 = (domainPoint.yyyy * v4[1].xyzx);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    precise float4 fxo_tmp_precise_s3 = mad(domainPoint.xxxx, v4[0].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
    uint4 fxo_tmp_ssa_s4 = asuint((fxo_tmp_precise_s3));
    precise float4 fxo_tmp_precise_s5 = mad(domainPoint.zzzz, v4[2].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s4).x, asuint(fxo_tmp_ssa_s4).y, asuint(fxo_tmp_ssa_s4).z, asuint(fxo_tmp_ssa_s4).x)));
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    uint4 fxo_tmp_expr_s7 = asuint(fxo_tmp_ssa_s6);
    uint4 fxo_tmp_expr_s8 = uint4(fxo_tmp_expr_s7.x, fxo_tmp_expr_s7.y, fxo_tmp_expr_s7.z, fxo_tmp_expr_s7.x);
    float4 fxo_tmp_expr_s9 = asfloat(fxo_tmp_expr_s8);
    float4 fxo_tmp_expr_s10 = dot(fxo_tmp_expr_s9.xyz, fxo_tmp_expr_s9.xyz).xxxx;
    uint4 fxo_tmp_ssa_s11 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s10).w, asuint(fxo_tmp_expr_s10).w, asuint(fxo_tmp_expr_s10).w, asuint(fxo_tmp_expr_s10).w)))));
    precise float4 fxo_tmp_precise_s12 = (asfloat(uint4(fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s6).x, asuint(fxo_tmp_ssa_s6).y, asuint(fxo_tmp_ssa_s6).z, asuint(fxo_tmp_ssa_s6).x)));
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    r0.xyz = asuint(fxo_tmp_ssa_s6).xyz;
    r0.w = fxo_tmp_ssa_s11.w;
    r1.xyz = asuint(fxo_tmp_ssa_s13).xyz;
    o4.xyz = (asfloat(r0.xyzx)).xyz;
    precise float4 fxo_tmp_precise_s14 = (domainPoint.yyyy * v1[1]);
    precise float4 fxo_tmp_precise_s15 = mad(domainPoint.xxxx, v1[0], fxo_tmp_precise_s14);
    precise float4 fxo_tmp_precise_s16 = mad(domainPoint.zzzz, v1[2], fxo_tmp_precise_s15);
    uint4 fxo_tmp_ssa_s17 = asuint((tex2Dlod(g_globalTexSmlSampler, float4(asfloat(asuint(fxo_tmp_precise_s16).xyzw.zwzz).xy, 0.0f, (0.0f).xxxx.x)).yzwx));
    r0.xyzw = asuint(fxo_tmp_precise_s16).xyzw;
    r1.w = fxo_tmp_ssa_s17.w;
    o1.xyzw = (asfloat(r0)).xyzw;
    precise float4 fxo_tmp_precise_s18 = (asfloat(r1.wwww) + (-0.5f).xxxx);
    uint4 fxo_tmp_ssa_s19 = asuint((fxo_tmp_precise_s18));
    uint fxo_tmp_expr_s20 = asuint(fxo_tmp_ssa_s19).x;
    precise float4 fxo_tmp_precise_s21 = (asfloat(uint4(fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20)) * asfloat(r1.xyzx));
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    precise float4 fxo_tmp_precise_s23 = (domainPoint.yyyy * v0[1]);
    precise float4 fxo_tmp_precise_s24 = mad(domainPoint.xxxx, v0[0], fxo_tmp_precise_s23);
    precise float4 fxo_tmp_precise_s25 = mad(domainPoint.zzzz, v0[2], fxo_tmp_precise_s24);
    precise float4 fxo_tmp_precise_s26 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s22).x, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).x)), float4(g_edgeDrawerData, asfloat(alphaReference), g_displacement, 0.0f).zzzz, fxo_tmp_precise_s25.xyzx);
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    r0.xyz = asuint(fxo_tmp_ssa_s27).xyz;
    r1.xyzw = asuint(fxo_tmp_precise_s25).xyzw;
    o7.w = (asfloat(r1.wwww)).w;
    precise float4 fxo_tmp_precise_s28 = (asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
    precise float4 fxo_tmp_precise_s29 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), fxo_tmp_precise_s28);
    precise float4 fxo_tmp_precise_s30 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s29);
    r1.xyzw = asuint(fxo_tmp_precise_s30).xyzw;
    o7.xyz = (asfloat(r0.xyzx)).xyz;
    precise float4 fxo_tmp_precise_s31 = (asfloat(r1) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
    o0.xyzw = (fxo_tmp_precise_s31).xyzw;
    precise float4 fxo_tmp_precise_s32 = (domainPoint.yyyy * v2[1]);
    precise float4 fxo_tmp_precise_s33 = mad(domainPoint.xxxx, v2[0], fxo_tmp_precise_s32);
    precise float4 fxo_tmp_precise_s34 = mad(domainPoint.zzzz, v2[2], fxo_tmp_precise_s33);
    o2.xyzw = (fxo_tmp_precise_s34).xyzw;
    precise float4 fxo_tmp_precise_s35 = (domainPoint.yyyy * v3[1]);
    precise float4 fxo_tmp_precise_s36 = mad(domainPoint.xxxx, v3[0], fxo_tmp_precise_s35);
    precise float4 fxo_tmp_precise_s37 = mad(domainPoint.zzzz, v3[2], fxo_tmp_precise_s36);
    o3.xyzw = (fxo_tmp_precise_s37).xyzw;
    precise float4 fxo_tmp_precise_s38 = (domainPoint.yyyy * v5[1].xyzx);
    uint4 fxo_tmp_ssa_s39 = asuint((fxo_tmp_precise_s38));
    precise float4 fxo_tmp_precise_s40 = mad(domainPoint.xxxx, v5[0].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s39).x, asuint(fxo_tmp_ssa_s39).y, asuint(fxo_tmp_ssa_s39).z, asuint(fxo_tmp_ssa_s39).x)));
    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));
    precise float4 fxo_tmp_precise_s42 = mad(domainPoint.zzzz, v5[2].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s41).x, asuint(fxo_tmp_ssa_s41).y, asuint(fxo_tmp_ssa_s41).z, asuint(fxo_tmp_ssa_s41).x)));
    o5.xyz = (fxo_tmp_precise_s42).xyz;
    precise float4 fxo_tmp_precise_s43 = (domainPoint.yyyy * v6[1].xyzx);
    uint4 fxo_tmp_ssa_s44 = asuint((fxo_tmp_precise_s43));
    precise float4 fxo_tmp_precise_s45 = mad(domainPoint.xxxx, v6[0].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s44).x, asuint(fxo_tmp_ssa_s44).y, asuint(fxo_tmp_ssa_s44).z, asuint(fxo_tmp_ssa_s44).x)));
    uint4 fxo_tmp_ssa_s46 = asuint((fxo_tmp_precise_s45));
    precise float4 fxo_tmp_precise_s47 = mad(domainPoint.zzzz, v6[2].xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s46).x, asuint(fxo_tmp_ssa_s46).y, asuint(fxo_tmp_ssa_s46).z, asuint(fxo_tmp_ssa_s46).x)));
    o6.xyz = (fxo_tmp_precise_s47).xyz;
    o8.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    r0.xyz = asuint(fxo_tmp_ssa_s46).xyz;
    r0.w = asuint(fxo_tmp_precise_s36).w;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyzw;
    stageVertex.field2 = o2.xyzw;
    stageVertex.field3 = o3.xyzw;
    stageVertex.field4 = o4.xyz;
    stageVertex.field5 = o5.xyz;
    stageVertex.field6 = o6.xyz;
    stageVertex.field7 = o7.xyzw;
    stageVertex.field8 = o8.xyzw;
    return stageVertex;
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
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][1];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][0];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    int4 value1 = int4(g_atlasIndexes);
    int2 value2 = int2(g_atlasSizes.xz);
    uint4 value3 = uint4(max(value1, -value1)) / uint4(max(value2.xxxy, -value2.xxxy));
    int4 value4 = value2.xxxy - value1;
    int4 value5 = int4(min(float4(max(-value4, value4)), 1.0));
    int4 value6 = int4(((value1 ^ value2.xxxy) & int(0x80000000)) != 0 ? uint4(-int4(value3)) : value3) * value5
        - value5 + 1;
    float4 ratio = 1.0 / g_atlasSizes;
    float4 value8 = float4(value6);
    float4 value7 = float4(value1 - value2.xxxy * value6);
    float2 product = ratio.xz * value7.xw;
    float2 product1 = ratio.yw * value8.xw;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    output.sv_position0 = float4(dotProduct1, dotProduct, dotProduct2,
        mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat).w);
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = float4(product.x, product1.x, value7.y * ratio.x, value8.y * ratio.y);
    output.texcoord2 = float4(ratio.x * value7.z, ratio.y * value8.z, product.y, product1.y);
    output.texcoord3 = normalize(float3(dot(instancingStream1.xyz, float3(sum, sum1, sum2)),
        dot(instancingStream.xyz, float3(sum, sum1, sum2)), dot(instancingStream2.xyz, float3(sum, sum1, sum2))));
    output.texcoord4 = normalize(float3(dot(instancingStream1.xyz, float3(sum3, sum4, sum5)),
        dot(instancingStream.xyz, float3(sum3, sum4, sum5)), dot(instancingStream2.xyz, float3(sum3, sum4, sum5))));
    output.texcoord5 = normalize(float3(dot(instancingStream1.xyz, float3(sum6, sum7, sum8)),
        dot(instancingStream.xyz, float3(sum6, sum7, sum8)), dot(instancingStream2.xyz, float3(sum6, sum7, sum8))));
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
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed1.w + transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed1.z;
    }
    output.sv_position0.xyw = transformed1.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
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

PS_OUTPUT_2 fxo_entry8(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_2 output;
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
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
    }
    return output;
}

VS_OUTPUT_2 fxo_entry9(VS_INPUT_3 input, uniform int ShadowAlgo)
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
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_writeGBufferVelocity);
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_writeGBufferVelocity);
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
        VertexShader = compile vs_4_0 fxo_entry7(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(alphaTestEnable, g_shadowAlgo);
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
        VertexShader = compile vs_4_0 fxo_entry9(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry8(alphaTestEnable, g_shadowAlgo);
    }
}

