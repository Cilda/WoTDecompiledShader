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
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
int g_PixelShaderMode < bool exposed = true; string groupName = "VATParam"; string name = "Shader Mode [0 - tile] [1 - ext]"; >;
int g_VATmode < bool exposed = true; string groupName = "VATParam"; string name = "VAT Mode [0] [1]"; > = 1;
int g_Loop < bool exposed = true; string groupName = "VATParam"; string name = "Loop animation [0] [1]"; >;
float g_FrameCount < bool exposed = true; string groupName = "VATParam"; string name = "Frame Count"; > = 1.0;
float g_AnimSpeed < bool exposed = true; string groupName = "VATParam"; string name = "Anim Speed"; string Control = "Slider"; float4 Range = {1, 1000, 0.01, 2}; > = 1.0;
float g_houdiniFPS < bool exposed = true; string groupName = "VATParam"; string name = "Houdini FPS"; string Control = "Slider"; float4 Range = {0, 1000, 0.01, 2}; > = 30.0;
float g_destroyTime < bool exposed = true; string groupName = "VATParam"; string name = "Anim time"; string control = "Slider"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_CPUDeltaT < bool exposed = true; bool hidden = true; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
float4 g_dirtColorParams < bool exposed = true; string xGroupName = "Dirt Settings"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 1, 0.01, 2}; string xName = "Gloss"; string yGroupName = "Tiles Settings"; string yName = "Tiles1 Color Tex Influence"; string zGroupName = "Tiles Settings"; string zName = "Tiles2 Color Tex Influence"; string wGroupName = "Tiles Settings"; string wName = "Tiles3 Color Tex Influence"; > = float4(0.1, 0.0, 0.0, 0.0);
float4 g_tile0Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile1 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile1Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile2 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_tile2Tint < bool exposed = true; string groupName = "Tiles Settings"; string name = "Tile3 Tint Color"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_offsetU < bool exposed = true; string groupName = "Scale and offset texture"; string name = "Offset U"; > = 1.0;
float g_offsetV < bool exposed = true; string groupName = "Scale and offset texture"; string name = "Offset V"; > = 1.0;
float g_scaleU < bool exposed = true; string groupName = "Scale and offset texture"; string name = "Scale U"; > = 1.0;
float g_scaleV < bool exposed = true; string groupName = "Scale and offset texture"; string name = "Scale V"; > = 1.0;
float4 g_fakeShadowsAndDetailParams < bool exposed = true; string xyzGroupName = "Material Settings.Fake Shadows"; string zName = "Enable"; string zControl = "CheckBox"; string xName = "Fake Shadow Distance"; string yName = "Fake Shadow Softness"; string xyControl = "Slider"; float4 xyRange = {0, 1, 0.01, 2}; string wGroupName = "Texture Maps.Global Maps"; string wName = "Color Tex Detail"; float4 wRange = {0, 0.01, 0.0001, 5}; > = float4(0.5, 0.5, 1.0, 0.0);
float4 g_dirtColor < bool exposed = true; string groupName = "Dirt Settings"; string xName = "Dirt Colorization"; float4 xRange = {0, 1, 0.05, 2}; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; > = float4(0.47, 0.43, 0.38, 1.0);
bool g_enableTerrainBlending < bool exposed = true; >;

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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];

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
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
texture2D PosTexture < bool exposed = true; string name = "Position texture"; string groupName = "VATParam.textures"; >;
texture2D RotTexture < bool exposed = true; string name = "Rotation texture"; string groupName = "VATParam.textures"; >;
texture2D PivotTexture < bool exposed = true; string name = "Pivot texture"; string groupName = "VATParam.textures"; >;
texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
texture2D albedoHeightTile0 < bool exposed = true; string groupName = "Texture Maps.Tile 1"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D albedoHeightTile1 < bool exposed = true; string groupName = "Texture Maps.Tile 2"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D albedoHeightTile2 < bool exposed = true; string groupName = "Texture Maps.Tile 3"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D normalGlossSpecTile0 < bool exposed = true; string groupName = "Texture Maps.Tile 1.Normal and Metallic"; string name = "Normal Gloss Spec"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile0}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
texture2D normalGlossSpecTile1 < bool exposed = true; string groupName = "Texture Maps.Tile 2.Normal and Metallic"; string name = "Normal Gloss Spec"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile1}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
texture2D normalGlossSpecTile2 < bool exposed = true; string groupName = "Texture Maps.Tile 3.Normal and Metallic"; string name = "Normal Gloss Spec"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile2}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
texture2D metallicAOTile0 < bool exposed = true; string groupName = "Texture Maps.Tile 1.Normal and Metallic"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile0}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
texture2D metallicAOTile1 < bool exposed = true; string groupName = "Texture Maps.Tile 2.Normal and Metallic"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile1}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
texture2D metallicAOTile2 < bool exposed = true; string groupName = "Texture Maps.Tile 3.Normal and Metallic"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile2}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D blendMask < bool exposed = true; string groupName = "Texture Maps.Global Maps"; string name = "Blend Mask"; >;
texture2D colorTex < bool exposed = true; string groupName = "Texture Maps.Global Maps"; string name = "Color Texture"; string desc = "RGB-albedo, A-empty"; >;
texture2D dirtMap < bool exposed = true; string groupName = "Dirt Settings"; string name = "Dirt Map"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
};
SamplerState SS_VERTEX_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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
        MipLODBias = 0.0;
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

sampler g_ditherTextureSampler = sampler_state
{
    Texture = g_ditherTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 normal0 : NORMAL0;
    float3 tangent0 : TANGENT0;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord3 : TEXCOORD3;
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
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value9, value10;
    float3 value12, value13, value14, transformed;
    float4 value11;

    if (g_VATmode == 1)
    {
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
        float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
        float sum6 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
        float sum7 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
        float sum8 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
        bool condition = g_Loop == 1;
        float ratio = g_FrameCount / (g_AnimSpeed * g_houdiniFPS);
        float product = ratio * g_time.x;
        float value = product >= -product ? ratio : -ratio;
        float product1 = 1.0 / value * g_time.x;
        float3 sum9 = input.position0.xyz - PivotTexture.SampleLevel(SS_VERTEX_shared, input.texcoord1, 0.0).xyz;
        float product2 = (condition ? value * frac(product1) / ratio : g_destroyTime - g_CPUDeltaT) * g_AnimSpeed
            * g_FrameCount;
        float value1 = frac(product2);
        float sum10 = floor(product2) / g_FrameCount + input.texcoord1.y;
        float sum11 = ceil(product2) / g_FrameCount + input.texcoord1.y;
        float4 posTextureSample = PosTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum11), 0.0);
        float4 posTextureSample1 = PosTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum10), 0.0);
        float4 sum12 = RotTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum11), 0.0) * 2.0 - 1.0;
        float4 sum13 = RotTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum10), 0.0) * 2.0 - 1.0;
        float4 product3 = value1 * sum12;
        float4 product4 = (1.0 - value1) * sum13;
        float4 value2 = dot(sum13.xyyw, sum12.xyyw) >= 0.0 ? product4 + product3 : product4 - product3;
        float4 product5 = 1.0 / length(value2) * value2;
        float3 sum14 = sum9 * product5.w + (product5.yzx * sum9.zxy - sum9.yzx * product5.zxy);
        float sum15 = sum1 * product5.w + (product5.z * sum - sum2 * product5.x);
        float sum16 = sum2 * product5.w + (product5.x * sum1 - sum * product5.y);
        float sum17 = sum * product5.w + (product5.y * sum2 - sum1 * product5.z);
        float product6 = product5.y * sum17;
        float sum18 = product5.y * sum16 - product5.z * sum15;
        float sum19 = product5.z * sum17 - product5.x * sum16;
        float sum20 = sum7 * product5.w + (product5.z * sum6 - sum8 * product5.x);
        float sum21 = sum8 * product5.w + (product5.x * sum7 - sum6 * product5.y);
        float sum22 = sum6 * product5.w + (product5.y * sum8 - sum7 * product5.z);
        float product7 = product5.y * sum22;
        float sum23 = product5.y * sum21 - product5.z * sum20;
        float sum24 = product5.z * sum22 - product5.x * sum21;
        float sum25 = sum4 * product5.w + (product5.z * sum3 - sum5 * product5.x);
        float sum26 = sum5 * product5.w + (product5.x * sum4 - sum3 * product5.y);
        float sum27 = sum3 * product5.w + (product5.y * sum5 - sum4 * product5.z);
        float product8 = product5.y * sum27;
        float sum28 = product5.y * sum26 - product5.z * sum25;
        float sum29 = product5.z * sum27 - product5.x * sum26;

        transformed = mul(float4(lerp(posTextureSample1.xyz, posTextureSample.xyz, value1) * 0.01
            + ((product5.yzx * sum14.zxy - sum14.yzx * product5.zxy) * 2.0 + input.position0.xyz), 1.0), g_world).xyz;
        value9 = input.texcoord0.x * g_scaleU + g_offsetU;
        value11 = mul(float4(transformed, 1.0), g_viewProjMat);
        value12 = normalize(mul(normalize(float3(sum18 * 2.0 + sum, sum19 * 2.0 + sum1, (product5.x * sum15 - product6)
            * 2.0 + sum2)), (float3x3)g_world));
        value13 = normalize(mul(normalize(float3(sum28 * 2.0 + sum3, sum29 * 2.0 + sum4,
            (product5.x * sum25 - product8) * 2.0 + sum5)), (float3x3)g_world));
        value14 = normalize(mul(normalize(float3(sum23 * 2.0 + sum6, sum24 * 2.0 + sum7,
            (product5.x * sum20 - product7) * 2.0 + sum8)), (float3x3)g_world));
        value10 = input.texcoord0.y * g_scaleV + g_offsetV;
    }
    else
    {
        transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;

        float value3 = float(input.normal0 >> 8u & 255u);
        float value4 = float(input.normal0 >> 16u & 255u);
        float value5 = float(input.tangent0 >> 8u & 255u);
        float value6 = float(input.tangent0 >> 16u & 255u);
        float value7 = float(input.binormal0 >> 8u & 255u);
        float value8 = float(input.binormal0 >> 16u & 255u);

        value9 = input.texcoord0.x * g_scaleU + g_offsetU;
        value11 = mul(float4(transformed, 1.0), g_viewProjMat);
        value12 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value3 * 0.007874016 - 1.0,
            value4 * 0.007874016 - 1.0), (float3x3)g_world));
        value13 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value5 * 0.007874016 - 1.0,
            value6 * 0.007874016 - 1.0), (float3x3)g_world));
        value14 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value7 * 0.007874016 - 1.0,
            value8 * 0.007874016 - 1.0), (float3x3)g_world));
        value10 = input.texcoord0.y * g_scaleV + g_offsetV;
    }

    output.sv_position0 = value11;
    output.normal0 = value12;
    output.tangent0 = value13;
    output.texcoord5 = value14;
    output.texcoord0 = float4(input.texcoord0, value9, value10);
    output.texcoord3 = transformed;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input6 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;

    output.sv_target3 = 0.0;
    output.sv_target4 = 0.0;

    if (DitherTestEnable)
    {
        float4 ditherTextureSample = tex2Dlod(g_ditherTextureSampler,
            float4(input.sv_position0.xy * 0.0078125, 0.0, 0.0));
        float value = frac(g_time.z * 1.618034 + ditherTextureSample.x);
        float value1 = min(value, 1.0 - value);

        if (g_ditherCoeff * 0.01
            - min(max(0.0 != g_TAAParams2.y ? value1 * 2.0 : ditherTextureSample.x, 0.0001), 0.9999) < 0.0)
        {
            discard;
        }
    }

    bool value8, value7;
    float value9, value4, value5, value6, value11, value10;
    float3 product, diffuseMapXyz, value3;

    if (g_PixelShaderMode == 0)
    {
        product = (input6 ? 1.0 : -1.0) * input.normal0;

        float4 product1 = albedoHeightTile0.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw)
            * g_tile0Tint;
        float4 product2 = albedoHeightTile1.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw)
            * g_tile1Tint;
        float4 product3 = albedoHeightTile2.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw)
            * g_tile2Tint;
        float4 blendMaskSample = tex2Dlod(g_blendMaskSmlSampler, float4(input.texcoord0.xy, 0.0, 0.0));
        float factor = saturate(blendMaskSample.x * product1.w);
        float factor1 = saturate(blendMaskSample.y * product2.w);
        float factor2 = saturate(saturate(1.0 - blendMaskSample.x - blendMaskSample.y) * product3.w);
        float2 sum = normalize(float3(dot(input.tangent0, -g_sunLight.m_dir), dot(input.texcoord5, -g_sunLight.m_dir),
            dot(product, -g_sunLight.m_dir))).xy * g_fakeShadowsAndDetailParams.x * float2(0.01, -0.01)
            + input.texcoord0.zw;
        float2 gradientX = ddx(input.texcoord0.zw);
        float2 gradientY = ddy(input.texcoord0.zw);
        float value2, albedoHeightTile0W;
        float2 metallicAOTile0Xy;
        float3 normalGlossSpecTile0Xyw;

        if (factor2 < factor && factor1 < factor)
        {
            value2 = product1.w;
            albedoHeightTile0W = albedoHeightTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum, gradientX,
                gradientY).w;
            normalGlossSpecTile0Xyw = normalGlossSpecTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared,
                input.texcoord0.zw, gradientX, gradientY).xyw;
            metallicAOTile0Xy = metallicAOTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw,
                gradientX, gradientY).xy;
        }
        else if (factor2 < factor1 && factor < factor1)
        {
            value2 = product2.w;
            albedoHeightTile0W = albedoHeightTile1.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum, gradientX,
                gradientY).w;
            normalGlossSpecTile0Xyw = normalGlossSpecTile1.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared,
                input.texcoord0.zw, gradientX, gradientY).xyw;
            metallicAOTile0Xy = metallicAOTile1.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw,
                gradientX, gradientY).xy;
        }
        else
        {
            value2 = product3.w;
            albedoHeightTile0W = albedoHeightTile2.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum, gradientX,
                gradientY).w;
            normalGlossSpecTile0Xyw = normalGlossSpecTile2.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared,
                input.texcoord0.zw, gradientX, gradientY).xyw;
            metallicAOTile0Xy = metallicAOTile2.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw,
                gradientX, gradientY).xy;
        }

        float sum1 = factor + 0.0;
        float sum2 = factor1 + 0.0;
        float sum3 = factor2 + 0.01;
        float product4 = sum1 * sum1;
        float product5 = sum2 * sum2;
        float product6 = sum3 * sum3;
        float product7 = product4 * product4;
        float product8 = product5 * product5;
        float product9 = product6 * product6;
        float product10 = product7 * product7;
        float product11 = product8 * product8;
        float product12 = product9 * product9;
        float dotProduct = dot(float3(product10, product11, product12), float3(1.0, 1.0, 1.0));
        float ratio = product10 / dotProduct;
        float ratio1 = product11 / dotProduct;
        float ratio2 = product12 / dotProduct;
        float3 product13 = product2.xyz * ratio1;
        float2 sum4 = normalGlossSpecTile0Xyw.yz * 2.0 - 1.0;
        float dotProduct1 = dot(float3(ratio, ratio1, ratio2), g_dirtColorParams.yzw);
        float dotProduct2 = dot(sum4.yx, sum4.yx);
        float3 sum5 = colorTex.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, sum4 * g_fakeShadowsAndDetailParams.w
            + input.texcoord0.xy).xyz * 2.0 - 1.0;
        float4 dirtMapSample = dirtMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, input.texcoord0.zw);
        float sum6 = blendMaskSample.z * 2.0 - 1.0;
        float sum7 = 1.0 - value2;
        float factor3 = saturate(sum6 * 10.0);
        float product14 = dirtMapSample.w
            * saturate((sum6 * sum6 - lerp(sum7, value2, factor3)) * (g_dirtColor.w * 6.0) + sum6 * sum6);

        if (AlphaTestEnable)
        {
            if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
            {
                discard;
            }
        }

        value4 = 1.0;
        value5 = 1.0 - blendMaskSample.w * metallicAOTile0Xy.y;
        value6 = dynamicObject ? 5.0 : 4.0;
        value7 = applyOverlay;
        diffuseMapXyz = lerp((product3.xyz * ratio2 + (product1.xyz * ratio + product13)) * (dotProduct1 * sum5 + 1.0),
            dirtMapSample.xyz * (dotProduct1 * g_dirtColor.x * sum5 + 1.0), product14);
        value9 = lerp(normalGlossSpecTile0Xyw.x, g_dirtColorParams.x * normalGlossSpecTile0Xyw.x, product14);
        value3 = normalize(sqrt(1.0 - min(dotProduct2, 1.0)) * product
            + (sum4.y * input.tangent0 + sum4.x * input.texcoord5));
        value8 = g_enableTerrainBlending;
        value11 = 0.0 < g_fakeShadowsAndDetailParams.z
            ? saturate((albedoHeightTile0W - value2) / g_fakeShadowsAndDetailParams.y) : 0.0;
        value10 = metallicAOTile0Xy.x;
    }
    else
    {
        product = input.normal0;
        value4 = 0.0;
        value5 = 0.0;
        value6 = 0.0;
        value7 = false;
        diffuseMapXyz = 0.0;
        value9 = 0.0;
        value3 = 0.0;
        value8 = false;
        value11 = 0.0;
        value10 = 0.0;
    }

    float2 metallicGlossMapXy;

    if (g_PixelShaderMode == 1)
    {
        float4 normalMapSample = normalMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy);
        float sum8 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
        float sum9 = normalMapSample.y * 2.0 - 1.0;
        float sum10 = 1.0 - min(dot(float2(sum8, sum9), float2(sum8, sum9)), 1.0);

        value4 = 0.0;
        value5 = 0.0;
        value6 = dynamicObject ? 5.0 : 4.0;
        value8 = false;
        diffuseMapXyz = diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy).xyz;
        value11 = 0.0;
        value3 = normalize(sqrt(sum10) * (product * (input6 ? 1.0 : -1.0))
            + (sum8 * input.tangent0 + sum9 * input.texcoord5));
        value7 = applyOverlay;
        metallicGlossMapXy = metallicGlossMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, input.texcoord0.xy).xy;
    }
    else
    {
        metallicGlossMapXy = float2(value9, value10);
    }

    float sum11 = value4 * 8.0 + value6;
    float value12 = value7 ? sum11 + 128.0 : sum11;

    output.sv_target0 = float4(metallicGlossMapXy.yx, value11, (value8 ? value12 + 64.0 : value12) * 0.003921569);
    output.sv_target1 = float4(value3 * 0.5 + 0.5, value5);
    output.sv_target2 = float4(diffuseMapXyz, 0.0);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_1 output;
    float3 transformed;
    float4 value3;

    if (g_VATmode == 1)
    {
        bool condition = g_Loop == 1;
        float ratio = g_FrameCount / (g_AnimSpeed * g_houdiniFPS);
        float product = ratio * g_time.x;
        float value = product >= -product ? ratio : -ratio;
        float product1 = 1.0 / value * g_time.x;
        float3 sum = input.position0.xyz - PivotTexture.SampleLevel(SS_VERTEX_shared, input.texcoord1, 0.0).xyz;
        float product2 = (condition ? frac(product1) * value / ratio : g_destroyTime - g_CPUDeltaT) * g_AnimSpeed
            * g_FrameCount;
        float value1 = frac(product2);
        float sum1 = floor(product2) / g_FrameCount + input.texcoord1.y;
        float sum2 = ceil(product2) / g_FrameCount + input.texcoord1.y;
        float4 posTextureSample = PosTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum2), 0.0);
        float4 posTextureSample1 = PosTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum1), 0.0);
        float4 sum3 = RotTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum2), 0.0) * 2.0 - 1.0;
        float4 sum4 = RotTexture.SampleLevel(SS_VERTEX_shared, float2(input.texcoord1.x, sum1), 0.0) * 2.0 - 1.0;
        float4 product3 = value1 * sum3;
        float4 product4 = (1.0 - value1) * sum4;
        float4 value2 = dot(sum4.xyyw, sum3.xyyw) >= 0.0 ? product4 + product3 : product4 - product3;
        float4 product5 = 1.0 / length(value2) * value2;
        float3 sum5 = sum * product5.w + (product5.yzx * sum.zxy - sum.yzx * product5.zxy);

        transformed = mul(float4(lerp(posTextureSample1.xyz, posTextureSample.xyz, value1) * 0.01
            + ((product5.yzx * sum5.zxy - sum5.yzx * product5.zxy) * 2.0 + input.position0.xyz), 1.0), g_world).xyz;
        value3 = mul(float4(transformed, 1.0), g_viewProjMat);
    }
    else
    {
        transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        value3 = mul(float4(transformed, 1.0), g_viewProjMat);
    }

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * value3.w + value3.z;
    }
    else
    {
        output.sv_position0.z = value3.z;
    }

    output.sv_position0.xyw = value3.xyw;
    output.texcoord0 = float4(input.texcoord0, input.texcoord1);

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(transformed, 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = value3.z;

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input, uniform bool AlphaTestEnable, uniform bool DitherTestEnable,
    uniform int ShadowAlgo)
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

    if (DitherTestEnable)
    {
        if (g_ditherCoeff * 0.01
            - min(max(tex2Dlod(g_ditherTextureSampler, float4(input.sv_position0.xy * 0.0078125, 0.0, 0.0)).x, 0.0001),
            0.9999) < 0.0)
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
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, ditherTestEnable, g_shadowAlgo);
    }
}

