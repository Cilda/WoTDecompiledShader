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
    float4 g_HDRParams : HDRParams;
    float4 g_envLumMultipliers : EnvLumMultipliers;
    float4 g_gammaCorrection : GammaCorrection;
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
bool dynamicObject < int exposed = 1; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_ditherCoeff < int exposed = 1; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; >;
int alphaReference < int exposed = 1; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
int g_PixelShaderMode < int exposed = 1; string groupName = "VATParam"; string name = "Shader Mode [0 - tile] [1 - ext]"; >;
int g_VATmode < int exposed = 1; string groupName = "VATParam"; string name = "VAT Mode [0] [1]"; >;
int g_Loop < int exposed = 1; string groupName = "VATParam"; string name = "Loop animation [0] [1]"; >;
float g_FrameCount < int exposed = 1; string groupName = "VATParam"; string name = "Frame Count"; >;
float g_AnimSpeed < int exposed = 1; string groupName = "VATParam"; string name = "Anim Speed"; string Control = "Slider"; float4 Range = {1, 1000, 0.01, 2}; >;
float g_houdiniFPS < int exposed = 1; string groupName = "VATParam"; string name = "Houdini FPS"; string Control = "Slider"; float4 Range = {0, 1000, 0.01, 2}; >;
float g_destroyTime < int exposed = 1; string groupName = "VATParam"; string name = "Anim time"; string control = "Slider"; float4 range = {0, 1, 0.01, 4}; >;
float g_CPUDeltaT < int exposed = 1; int hidden = 1; >;
bool g_useNormalPackDXT1 < int exposed = 1; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
float4 g_dirtColorParams < int exposed = 1; string xGroupName = "Dirt Settings"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 1, 0.01, 2}; string xName = "Gloss"; string yGroupName = "Tiles Settings"; string yName = "Tiles1 Color Tex Influence"; string zGroupName = "Tiles Settings"; string zName = "Tiles2 Color Tex Influence"; string wGroupName = "Tiles Settings"; string wName = "Tiles3 Color Tex Influence"; >;
float4 g_tile0Tint < int exposed = 1; string groupName = "Tiles Settings"; string name = "Tile1 Tint Color"; string control = "ColorPicker"; >;
float4 g_tile1Tint < int exposed = 1; string groupName = "Tiles Settings"; string name = "Tile2 Tint Color"; string control = "ColorPicker"; >;
float4 g_tile2Tint < int exposed = 1; string groupName = "Tiles Settings"; string name = "Tile3 Tint Color"; string control = "ColorPicker"; >;
float g_offsetU < int exposed = 1; string groupName = "Scale and offset texture"; string name = "Offset U"; >;
float g_offsetV < int exposed = 1; string groupName = "Scale and offset texture"; string name = "Offset V"; >;
float g_scaleU < int exposed = 1; string groupName = "Scale and offset texture"; string name = "Scale U"; >;
float g_scaleV < int exposed = 1; string groupName = "Scale and offset texture"; string name = "Scale V"; >;
float4 g_fakeShadowsAndDetailParams < int exposed = 1; string xyzGroupName = "Material Settings.Fake Shadows"; string zName = "Enable"; string zControl = "CheckBox"; string xName = "Fake Shadow Distance"; string yName = "Fake Shadow Softness"; string xyControl = "Slider"; float4 xyRange = {0, 1, 0.01, 2}; string wGroupName = "Texture Maps.Global Maps"; string wName = "Color Tex Detail"; float4 wRange = {0, 0.01, 0.0001, 5}; >;
float4 g_dirtColor < int exposed = 1; string groupName = "Dirt Settings"; string xName = "Dirt Colorization"; float4 xRange = {0, 1, 0.05, 2}; string wName = "Gradient"; float4 wRange = {0, 1, 0.05, 2}; >;
bool g_enableTerrainBlending < int exposed = 1; >;

// --- selection variables ($Selection) ---
selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
selection int g_shadowAlgo : ShadowAlgo = 0 : [0, 1, 2, 3];
selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
selection bool g_useWireFrame : UseWireFrame = false : [true, false];
selection bool doubleSided < int exposed = 1; string name = "Double Sided"; string desc = "Whether the material is draw on both sides"; string groupName = "Material Settings.Params"; > = false : [true, false];
selection int srcBlend < int exposed = 1; string name = "Source Blend"; string desc = "D3D Source blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int destBlend < int exposed = 1; string name = "Destination Blend"; string desc = "D3D Destination blend factor for blending with backbuffer"; string groupName = "Material Settings.Blend"; string control = "ComboBox"; string values = "('ZERO', 1);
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
selection int texAddressMode < int exposed = 1; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool alphaTestEnable < int exposed = 1; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection bool ditherTestEnable < int exposed = 1; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];

Texture2D g_GBufferChannel0 : GBufferChannel0;
Texture2D g_GBufferChannel1 : GBufferChannel1;
Texture2D g_GBufferChannel2 : GBufferChannel2;
Texture2D g_GBufferChannel3 : GBufferChannel3;
Texture2D g_GBufferChannel4 : GBufferChannel4;
Texture2D g_PMREM : PMREM;
Texture2D g_EnvBRDFLut : EnvBRDFLut;
Texture2D g_normalsGGXRough : NormalsGGXRough;
Texture2D g_hierarchicalZMap : HierarchicalZMap;
Texture2D g_staticDirtNormalMap : StaticDirtNormal;
Texture2D g_hammersleyLUT : HammersleyLUT;
Texture2D g_noiseMap : NoiseMap;
Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
Texture2D g_SSRMap : SSRmap;
Texture2D g_SSRSourceMap : SSRSourcemap;
Texture2D g_decalsBuffer0 : DecalsBuffer0;
Texture2D g_decalsBuffer1 : DecalsBuffer1;
Texture2D g_decalsBuffer2 : DecalsBuffer2;
Texture2D g_decalsBuffer3 : DecalsBuffer3;
Texture2D g_decalsBufferDepth : DecalsBufferDepth;
Texture2DArray g_gpuDecalsGradientsAtlas : GpuDecalsGradients;
Texture2DArray g_defaultMicroDetailAtlas : DefaultMicroDetailAtlas;
Texture2D g_ditherTexture : DitherTexture;
Texture2D g_moments : OITMoments;
Texture2D g_opticalDepth : OITOpticalDepth;
Texture3D g_volumetricFogTexture : VolumetricFogTexture;
Texture2D g_asmIndexTexture : AsmIndexTexture;
Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
Texture2D g_asmDemTexture : AsmDemTexture;
Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
Texture3D g_shGrid3D : SHGrid;
Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Texture2D g_forceFieldTexture : ForceFieldTexture;
Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
Texture2D g_atlasTilesHM : TerrainAtlasHM;
Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
Texture2D g_visTunnelParticlesTex : VisibilityTunnelParticlesTexture;
Texture2D g_visTunnelObjectsTex : VisibilityTunnelObjectsTexture;
Texture2DArray g_lightMaskTexture2DArray : LightMaskTexture2DArray;
Texture2D normalMap < int exposed = 1; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D diffuseMap < int exposed = 1; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
texture2D PosTexture < int exposed = 1; string name = "Position texture"; string groupName = "VATParam.textures"; >;
texture2D RotTexture < int exposed = 1; string name = "Rotation texture"; string groupName = "VATParam.textures"; >;
texture2D PivotTexture < int exposed = 1; string name = "Pivot texture"; string groupName = "VATParam.textures"; >;
texture2D metallicGlossMap < int exposed = 1; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
texture2D albedoHeightTile0 < int exposed = 1; string groupName = "Texture Maps.Tile 1"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D albedoHeightTile1 < int exposed = 1; string groupName = "Texture Maps.Tile 2"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D albedoHeightTile2 < int exposed = 1; string groupName = "Texture Maps.Tile 3"; string name = "Albedo Height"; string desc = "RGB-albedo, A-Height"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds"; >;
texture2D normalGlossSpecTile0 < int exposed = 1; string groupName = "Texture Maps.Tile 1.Normal and Metallic"; string name = "Normal Gloss Spec"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile0}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
texture2D normalGlossSpecTile1 < int exposed = 1; string groupName = "Texture Maps.Tile 2.Normal and Metallic"; string name = "Normal Gloss Spec"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile1}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
texture2D normalGlossSpecTile2 < int exposed = 1; string groupName = "Texture Maps.Tile 3.Normal and Metallic"; string name = "Normal Gloss Spec"; string desc = "R-gloss, G-normal.y, B-empty, A-normal.x"; string autoValue = "{albedoHeightTile2}_GBMT"; string fileFilter = "*_GBMT.png;*_GBMT.tga;*_GBMT.dds"; >;
texture2D metallicAOTile0 < int exposed = 1; string groupName = "Texture Maps.Tile 1.Normal and Metallic"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile0}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
texture2D metallicAOTile1 < int exposed = 1; string groupName = "Texture Maps.Tile 2.Normal and Metallic"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile1}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
texture2D metallicAOTile2 < int exposed = 1; string groupName = "Texture Maps.Tile 3.Normal and Metallic"; string name = "Metallic AO"; string desc = "R-metallic, G-AO, B-empty, A-empty"; string autoValue = "{albedoHeightTile2}_MAO"; string fileFilter = "*_MAO.png;*_MAO.tga;*_MAO.dds"; >;
Texture2D blendMask < int exposed = 1; string groupName = "Texture Maps.Global Maps"; string name = "Blend Mask"; >;
texture2D colorTex < int exposed = 1; string groupName = "Texture Maps.Global Maps"; string name = "Color Texture"; string desc = "RGB-albedo, A-empty"; >;
texture2D dirtMap < int exposed = 1; string groupName = "Dirt Settings"; string name = "Dirt Map"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressV = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
        AddressW = ((texAddressMode == 1) ? WRAP : ((texAddressMode == 2) ? MIRROR : CLAMP));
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
        MipLODBias = ((g_mipMapLodBias == 0) ? 0.0 : ((g_mipMapLodBias == 1) ? -0.1 : -1.0));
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
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.x = asfloat(input.binormal0);
    v3.x = asfloat(input.tangent0);
    v4.xy = input.texcoord0;
    v5.xy = input.texcoord1;
    v6.xyzw = input.color0;

    r0.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).wwww) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
        r0.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
        r0.xy = (r0.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r0.yz = asuint((float4(r0.xxyx))).yz;
        r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
        r0.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_541 = mad(asfloat(r0.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r0.xyz = asuint((fxo_shader_fxo_precise_541)).xyz;
        r1.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
        r1.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
        r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r1.yz = asuint((float4(r1.xxyx))).yz;
        r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
        r1.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_1024 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_1024)).xyz;
        r2.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
        r2.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
        r2.xy = (r2.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r2.yz = asuint((float4(r2.xxyx))).yz;
        r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
        r2.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_1516 = mad(asfloat(r2.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r2.xyz = asuint((fxo_shader_fxo_precise_1516)).xyz;
        r0.w = asuint((asfloat((asint(float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).xxxx) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_1853 = float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).zzzz * float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).wwww;
        r1.w = asuint((fxo_shader_fxo_precise_1853)).w;
        precise float4 fxo_shader_fxo_precise_2085 = float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_2085)).w;
        precise float4 fxo_shader_fxo_precise_2264 = asfloat(r1.wwww) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_2264)).w;
        r2.w = asuint((asfloat((asfloat(r2.wwww) >= (-asfloat(r2.wwww))) ? 0xffffffffu : 0u))).w;
        r2.w = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r1.wwww) : (-asfloat(r1.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_2623 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r2.wwww);
        r3.x = asuint((fxo_shader_fxo_precise_2623)).x;
        precise float4 fxo_shader_fxo_precise_2763 = asfloat(r3.xxxx) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
        r3.x = asuint((fxo_shader_fxo_precise_2763)).x;
        r3.x = asuint((frac(asfloat(r3.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_2975 = asfloat(r2.wwww) * asfloat(r3.xxxx);
        r2.w = asuint((fxo_shader_fxo_precise_2975)).w;
        precise float4 fxo_shader_fxo_precise_3101 = asfloat(r2.wwww) / asfloat(r1.wwww);
        r1.w = asuint((fxo_shader_fxo_precise_3101)).w;
        precise float4 fxo_shader_fxo_precise_3227 = (-float4(g_destroyTime, g_CPUDeltaT, asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f).yyyy) + float4(g_destroyTime, g_CPUDeltaT, asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f).xxxx;
        r2.w = asuint((fxo_shader_fxo_precise_3227)).w;
        r0.w = asuint((asuint(asfloat(r0.wwww)) != 0u ? asfloat(r1.wwww) : asfloat(r2.wwww))).w;
        r3.xyzw = asuint((PivotTexture.SampleLevel(SS_VERTEX_shared, v5.xyxx.xy, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_3722 = (-asfloat(r3.yzxy)) + v0.yzxy;
        r3.xyz = asuint((fxo_shader_fxo_precise_3722)).xyz;
        precise float4 fxo_shader_fxo_precise_3846 = asfloat(r0.wwww) * float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).zzzz;
        r0.w = asuint((fxo_shader_fxo_precise_3846)).w;
        precise float4 fxo_shader_fxo_precise_4025 = asfloat(r0.wwww) * float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_4025)).w;
        r1.w = asuint((frac(asfloat(r0.wwww)))).w;
        r2.w = asuint((floor(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_4307 = asfloat(r2.wwww) / float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy;
        r2.w = asuint((fxo_shader_fxo_precise_4307)).w;
        precise float4 fxo_shader_fxo_precise_4486 = asfloat(r2.wwww) + v5.yyyy;
        r4.w = asuint((fxo_shader_fxo_precise_4486)).w;
        r0.w = asuint((ceil(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_4654 = asfloat(r0.wwww) / float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy;
        r0.w = asuint((fxo_shader_fxo_precise_4654)).w;
        precise float4 fxo_shader_fxo_precise_4833 = asfloat(r0.wwww) + v5.yyyy;
        r4.y = asuint((fxo_shader_fxo_precise_4833)).y;
        r4.xz = asuint((v5.xxxx)).xz;
        r5.xyzw = asuint((PosTexture.SampleLevel(SS_VERTEX_shared, asfloat(r4.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        r6.xyzw = asuint((PosTexture.SampleLevel(SS_VERTEX_shared, asfloat(r4.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_5220 = asfloat(r5.xyzx) + (-asfloat(r6.xyzx));
        r5.xyz = asuint((fxo_shader_fxo_precise_5220)).xyz;
        precise float4 fxo_shader_fxo_precise_5353 = mad(asfloat(r1.wwww), asfloat(r5.xyzx), asfloat(r6.xyzx));
        r5.xyz = asuint((fxo_shader_fxo_precise_5353)).xyz;
        r6.xyzw = asuint((RotTexture.SampleLevel(SS_VERTEX_shared, asfloat(r4.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        r4.xyzw = asuint((RotTexture.SampleLevel(SS_VERTEX_shared, asfloat(r4.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_5737 = mad(asfloat(r6.xyzw), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        r6.xyzw = asuint((fxo_shader_fxo_precise_5737)).xyzw;
        precise float4 fxo_shader_fxo_precise_5919 = mad(asfloat(r4.xyzw), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        r4.xyzw = asuint((fxo_shader_fxo_precise_5919)).xyzw;
        precise float4 fxo_shader_fxo_precise_6101 = (-asfloat(r1.wwww)) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_6101)).w;
        r2.w = asuint((dot(asfloat(r4.xyyw).xyzw, asfloat(r6.xyyw).xyzw).xxxx)).w;
        r2.w = asuint((asfloat((asfloat(r2.wwww) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).w;
        precise float4 fxo_shader_fxo_precise_6398 = asfloat(r1.wwww) * asfloat(r6.xyzw);
        r6.xyzw = asuint((fxo_shader_fxo_precise_6398)).xyzw;
        precise float4 fxo_shader_fxo_precise_6530 = mad(asfloat(r0.wwww), asfloat(r4.xyzw), asfloat(r6.xyzw));
        r7.xyzw = asuint((fxo_shader_fxo_precise_6530)).xyzw;
        precise float4 fxo_shader_fxo_precise_6684 = mad(asfloat(r0.wwww), asfloat(r4.xyzw), (-asfloat(r6.xyzw)));
        r4.xyzw = asuint((fxo_shader_fxo_precise_6684)).xyzw;
        r4.xyzw = asuint((asuint(asfloat(r2.wwww)) != 0u ? asfloat(r7.xyzw) : asfloat(r4.xyzw))).xyzw;
        r0.w = asuint((dot(asfloat(r4.xyzw).xyzw, asfloat(r4.xyzw).xyzw).xxxx)).w;
        r0.w = asuint((sqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_7078 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.wwww);
        r0.w = asuint((fxo_shader_fxo_precise_7078)).w;
        precise float4 fxo_shader_fxo_precise_7218 = asfloat(r0.wwww) * asfloat(r4.xyzw);
        r4.xyzw = asuint((fxo_shader_fxo_precise_7218)).xyzw;
        precise float4 fxo_shader_fxo_precise_7350 = asfloat(r3.yzxy) * asfloat(r4.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_7350)).xyz;
        precise float4 fxo_shader_fxo_precise_7480 = mad(asfloat(r4.zxyz), asfloat(r3.zxyz), (-asfloat(r6.xyzx)));
        r6.xyz = asuint((fxo_shader_fxo_precise_7480)).xyz;
        precise float4 fxo_shader_fxo_precise_7635 = mad(asfloat(r3.xyzx), asfloat(r4.wwww), asfloat(r6.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_7635)).xyz;
        precise float4 fxo_shader_fxo_precise_7787 = asfloat(r3.xyzx) * asfloat(r4.zxyz);
        r6.xyz = asuint((fxo_shader_fxo_precise_7787)).xyz;
        precise float4 fxo_shader_fxo_precise_7917 = mad(asfloat(r4.yzxy), asfloat(r3.yzxy), (-asfloat(r6.xyzx)));
        r3.xyz = asuint((fxo_shader_fxo_precise_7917)).xyz;
        precise float4 fxo_shader_fxo_precise_8072 = asfloat(r0.zxyz) * asfloat(r4.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_8072)).xyz;
        precise float4 fxo_shader_fxo_precise_8202 = mad(asfloat(r4.zxyz), asfloat(r0.xyzx), (-asfloat(r6.xyzx)));
        r6.xyz = asuint((fxo_shader_fxo_precise_8202)).xyz;
        precise float4 fxo_shader_fxo_precise_8357 = mad(asfloat(r0.yzxy), asfloat(r4.wwww), asfloat(r6.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_8357)).xyz;
        precise float4 fxo_shader_fxo_precise_8509 = asfloat(r4.zxyz) * asfloat(r6.xyzx);
        r7.xyz = asuint((fxo_shader_fxo_precise_8509)).xyz;
        precise float4 fxo_shader_fxo_precise_8639 = mad(asfloat(r4.yzxy), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
        r6.xyz = asuint((fxo_shader_fxo_precise_8639)).xyz;
        precise float4 fxo_shader_fxo_precise_8794 = mad(asfloat(r6.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_8794)).xyz;
        precise float4 fxo_shader_fxo_precise_8960 = asfloat(r2.zxyz) * asfloat(r4.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_8960)).xyz;
        precise float4 fxo_shader_fxo_precise_9090 = mad(asfloat(r4.zxyz), asfloat(r2.xyzx), (-asfloat(r6.xyzx)));
        r6.xyz = asuint((fxo_shader_fxo_precise_9090)).xyz;
        precise float4 fxo_shader_fxo_precise_9245 = mad(asfloat(r2.yzxy), asfloat(r4.wwww), asfloat(r6.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_9245)).xyz;
        precise float4 fxo_shader_fxo_precise_9397 = asfloat(r4.zxyz) * asfloat(r6.xyzx);
        r7.xyz = asuint((fxo_shader_fxo_precise_9397)).xyz;
        precise float4 fxo_shader_fxo_precise_9527 = mad(asfloat(r4.yzxy), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
        r6.xyz = asuint((fxo_shader_fxo_precise_9527)).xyz;
        precise float4 fxo_shader_fxo_precise_9682 = mad(asfloat(r6.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r2.xyzx));
        r2.xyz = asuint((fxo_shader_fxo_precise_9682)).xyz;
        precise float4 fxo_shader_fxo_precise_9848 = asfloat(r1.zxyz) * asfloat(r4.xyzx);
        r6.xyz = asuint((fxo_shader_fxo_precise_9848)).xyz;
        precise float4 fxo_shader_fxo_precise_9978 = mad(asfloat(r4.zxyz), asfloat(r1.xyzx), (-asfloat(r6.xyzx)));
        r6.xyz = asuint((fxo_shader_fxo_precise_9978)).xyz;
        precise float4 fxo_shader_fxo_precise_10133 = mad(asfloat(r1.yzxy), asfloat(r4.wwww), asfloat(r6.xyzx));
        r6.xyz = asuint((fxo_shader_fxo_precise_10133)).xyz;
        precise float4 fxo_shader_fxo_precise_10287 = asfloat(r4.zxyz) * asfloat(r6.xyzx);
        r7.xyz = asuint((fxo_shader_fxo_precise_10287)).xyz;
        precise float4 fxo_shader_fxo_precise_10419 = mad(asfloat(r4.yzxy), asfloat(r6.yzxy), (-asfloat(r7.xyzx)));
        r4.xyz = asuint((fxo_shader_fxo_precise_10419)).xyz;
        precise float4 fxo_shader_fxo_precise_10576 = mad(asfloat(r4.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), asfloat(r1.xyzx));
        r1.xyz = asuint((fxo_shader_fxo_precise_10576)).xyz;
        precise float4 fxo_shader_fxo_precise_10744 = mad(asfloat(r3.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_10744)).xyz;
        precise float4 fxo_shader_fxo_precise_10903 = mad(asfloat(r5.xyzx), float4(0.01f, 0.01f, 0.01f, 0.0f), asfloat(r3.xyzx));
        r3.xyz = asuint((fxo_shader_fxo_precise_10903)).xyz;
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_11204 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_11204)).xyz;
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_11469 = asfloat(r0.wwww) * asfloat(r1.xyzx);
        r1.xyz = asuint((fxo_shader_fxo_precise_11469)).xyz;
        r0.w = asuint((dot(asfloat(r2.xyzx).xyz, asfloat(r2.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_11734 = asfloat(r0.wwww) * asfloat(r2.xyzx);
        r2.xyz = asuint((fxo_shader_fxo_precise_11734)).xyz;
        precise float4 fxo_shader_fxo_precise_11866 = asfloat(r3.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r4.xyz = asuint((fxo_shader_fxo_precise_11866)).xyz;
        precise float4 fxo_shader_fxo_precise_12053 = mad(asfloat(r3.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r4.xyxz));
        r3.xyw = asuint((fxo_shader_fxo_precise_12053)).xyw;
        precise float4 fxo_shader_fxo_precise_12262 = mad(asfloat(r3.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r3.xywx));
        r3.xyz = asuint((fxo_shader_fxo_precise_12262)).xyz;
        precise float4 fxo_shader_fxo_precise_12471 = asfloat(r3.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
        r3.xyz = asuint((fxo_shader_fxo_precise_12471)).xyz;
        precise float4 fxo_shader_fxo_precise_12658 = asfloat(r3.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r4.xyzw = asuint((fxo_shader_fxo_precise_12658)).xyzw;
        precise float4 fxo_shader_fxo_precise_12871 = mad(asfloat(r3.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r4.xyzw));
        r4.xyzw = asuint((fxo_shader_fxo_precise_12871)).xyzw;
        precise float4 fxo_shader_fxo_precise_13106 = mad(asfloat(r3.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r4.xyzw));
        r4.xyzw = asuint((fxo_shader_fxo_precise_13106)).xyzw;
        precise float4 fxo_shader_fxo_precise_13341 = asfloat(r4.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        o0.xyzw = (fxo_shader_fxo_precise_13341).xyzw;
        precise float4 fxo_shader_fxo_precise_13546 = mad(v4.xyxx, float4(g_offsetU, g_offsetV, g_scaleU, g_scaleV).zwzz, float4(g_offsetU, g_offsetV, g_scaleU, g_scaleV).xyxx);
        r4.xy = asuint((fxo_shader_fxo_precise_13546)).xy;
        precise float4 fxo_shader_fxo_precise_13763 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r5.xyz = asuint((fxo_shader_fxo_precise_13763)).xyz;
        precise float4 fxo_shader_fxo_precise_13950 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r5.xyxz));
        r0.xyw = asuint((fxo_shader_fxo_precise_13950)).xyw;
        precise float4 fxo_shader_fxo_precise_14159 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xywx));
        r0.xyz = asuint((fxo_shader_fxo_precise_14159)).xyz;
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_14501 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        o1.xyz = (fxo_shader_fxo_precise_14501).xyz;
        precise float4 fxo_shader_fxo_precise_14625 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_14625)).xyz;
        precise float4 fxo_shader_fxo_precise_14812 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_14812)).xyz;
        precise float4 fxo_shader_fxo_precise_15021 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_15021)).xyz;
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_15363 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        o2.xyz = (fxo_shader_fxo_precise_15363).xyz;
        precise float4 fxo_shader_fxo_precise_15487 = asfloat(r2.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_15487)).xyz;
        precise float4 fxo_shader_fxo_precise_15674 = mad(asfloat(r2.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_15674)).xyz;
        precise float4 fxo_shader_fxo_precise_15883 = mad(asfloat(r2.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_15883)).xyz;
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_16225 = asfloat(r0.wwww) * asfloat(r0.xyzx);
        o3.xyz = (fxo_shader_fxo_precise_16225).xyz;
        o5.xyz = (asfloat(r3.xyzx)).xyz;
    }
    else {
        precise float4 fxo_shader_fxo_precise_16407 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_16407)).xyz;
        precise float4 fxo_shader_fxo_precise_16585 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_16585)).xyz;
        precise float4 fxo_shader_fxo_precise_16785 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_16785)).xyz;
        precise float4 fxo_shader_fxo_precise_16985 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_16985)).xyz;
        r1.y = (asuint(v1.xxxx) >> ((8u).xxxx & 31u)).y;
        r1.z = (asuint(v1.xxxx) >> ((16u).xxxx & 31u)).z;
        r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r1.yz = asuint((float4(r1.xxyx))).yz;
        r0.w = (asuint(v1.xxxx) & (255u).xxxx).w;
        r1.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_17485 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_17485)).xyz;
        precise float4 fxo_shader_fxo_precise_17667 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_17667)).xyz;
        precise float4 fxo_shader_fxo_precise_17854 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_17854)).xyw;
        precise float4 fxo_shader_fxo_precise_18063 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_18063)).xyz;
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_18405 = asfloat(r0.wwww) * asfloat(r1.xyzx);
        o1.xyz = (fxo_shader_fxo_precise_18405).xyz;
        precise float4 fxo_shader_fxo_precise_18529 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r1.xyzw = asuint((fxo_shader_fxo_precise_18529)).xyzw;
        precise float4 fxo_shader_fxo_precise_18742 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_18742)).xyzw;
        precise float4 fxo_shader_fxo_precise_18977 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_18977)).xyzw;
        precise float4 fxo_shader_fxo_precise_19212 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
        o0.xyzw = (fxo_shader_fxo_precise_19212).xyzw;
        r1.y = (asuint(v3.xxxx) >> ((8u).xxxx & 31u)).y;
        r1.z = (asuint(v3.xxxx) >> ((16u).xxxx & 31u)).z;
        r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r1.yz = asuint((float4(r1.xxyx))).yz;
        r0.w = (asuint(v3.xxxx) & (255u).xxxx).w;
        r1.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_19730 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_19730)).xyz;
        precise float4 fxo_shader_fxo_precise_19912 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_19912)).xyz;
        precise float4 fxo_shader_fxo_precise_20099 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_20099)).xyw;
        precise float4 fxo_shader_fxo_precise_20308 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_20308)).xyz;
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_20650 = asfloat(r0.wwww) * asfloat(r1.xyzx);
        o2.xyz = (fxo_shader_fxo_precise_20650).xyz;
        r1.y = (asuint(v2.xxxx) >> ((8u).xxxx & 31u)).y;
        r1.z = (asuint(v2.xxxx) >> ((16u).xxxx & 31u)).z;
        r1.xy = (r1.yzyy & uint4(255u, 255u, 0u, 0u)).xy;
        r1.yz = asuint((float4(r1.xxyx))).yz;
        r0.w = (asuint(v2.xxxx) & (255u).xxxx).w;
        r1.x = asuint((float4(r0.wwww))).x;
        precise float4 fxo_shader_fxo_precise_21087 = mad(asfloat(r1.xyzx), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        r1.xyz = asuint((fxo_shader_fxo_precise_21087)).xyz;
        precise float4 fxo_shader_fxo_precise_21270 = asfloat(r1.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_21270)).xyz;
        precise float4 fxo_shader_fxo_precise_21457 = mad(asfloat(r1.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r2.xyxz));
        r1.xyw = asuint((fxo_shader_fxo_precise_21457)).xyw;
        precise float4 fxo_shader_fxo_precise_21666 = mad(asfloat(r1.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xywx));
        r1.xyz = asuint((fxo_shader_fxo_precise_21666)).xyz;
        r0.w = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_22008 = asfloat(r0.wwww) * asfloat(r1.xyzx);
        o3.xyz = (fxo_shader_fxo_precise_22008).xyz;
        precise float4 fxo_shader_fxo_precise_22132 = mad(v4.xyxx, float4(g_offsetU, g_offsetV, g_scaleU, g_scaleV).zwzz, float4(g_offsetU, g_offsetV, g_scaleU, g_scaleV).xyxx);
        r4.xy = asuint((fxo_shader_fxo_precise_22132)).xy;
        o5.xyz = (asfloat(r0.xyzx)).xyz;
    }
    r4.zw = asuint((v4.xxxy)).zw;
    o4.xyzw = (asfloat(r4.zwxy)).xyzw;
    output.sv_position0 = o0.xyzw;
    output.normal0 = o1.xyz;
    output.tangent0 = o2.xyz;
    output.texcoord5 = o3.xyz;
    output.texcoord0 = o4.xyzw;
    output.texcoord3 = o5.xyz;
    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input6 : SV_IsFrontFace, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform bool fxo_selection2)
{
    PS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 v5 = 0;
    float4 v6 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;
    uint4 r9 = 0u;
    uint4 r10 = 0u;
    uint4 r11 = 0u;

    v0.xyzw = input.sv_position0;
    v1.xyz = input.normal0;
    v2.xyz = input.tangent0;
    v3.xyz = input.texcoord5;
    v4.xyzw = input.texcoord0;
    v5.xyz = input.texcoord3;
    v6.x = asfloat(input6 ? 0xffffffffu : 0u);
    if (fxo_selection1 == true) {

        precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(0.0078125f, 0.0078125f, 0.0f, 0.0f);
        r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
        r0.xyzw = asuint((tex2Dlod(g_ditherTextureSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        r0.y = asuint((asfloat((float4(0.0f, 0.0f, 0.0f, 0.0f) != float4(g_TAAParams2.x, g_TAAParams2.y, g_TAAParams2.z, g_TAAParams2.w).yyyy) ? 0xffffffffu : 0u))).y;
        precise float4 fxo_shader_fxo_precise_392 = mad(float4(g_time.x, g_time.y, g_time.z, g_time.w).zzzz, (1.618034f).xxxx, asfloat(r0.xxxx));
        r0.z = asuint((fxo_shader_fxo_precise_392)).z;
        r0.z = asuint((frac(asfloat(r0.zzzz)))).z;
        precise float4 fxo_shader_fxo_precise_606 = (-asfloat(r0.zzzz)) + (1.0f).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_606)).w;
        r0.z = asuint((min(asfloat(r0.zzzz), asfloat(r0.wwww)))).z;
        precise float4 fxo_shader_fxo_precise_784 = asfloat(r0.zzzz) + asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_784)).z;
        r0.x = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r0.zzzz) : asfloat(r0.xxxx))).x;
        r0.x = asuint((max(asfloat(r0.xxxx), (1e-04f).xxxx))).x;
        r0.x = asuint((min(asfloat(r0.xxxx), (0.9999f).xxxx))).x;
        precise float4 fxo_shader_fxo_precise_1111 = mad(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).xxxx, (0.01f).xxxx, (-asfloat(r0.xxxx)));
        r0.x = asuint((fxo_shader_fxo_precise_1111)).x;
        r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        if (asuint((asfloat(r0.xxxx)).x) != 0u) {
            discard;
        }
    }
    r0.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).zzzz) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).zzzz).x) == 0u) {
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                r0.y = asuint((float4(asint(asuint(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).yyyy))))).y;
                precise float4 fxo_shader_fxo_precise_1949 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_1949)).y;
                r0.y = asuint((asfloat((asfloat(r0.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    discard;
                }
            }
        }
        else {
            if (fxo_selection0 == true) {
                r0.y = asuint((float4(asint(asuint(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).yyyy))))).y;
                precise float4 fxo_shader_fxo_precise_462 = mad((-asfloat(r0.yyyy)), (0.003921569f).xxxx, (1.0f).xxxx);
                r0.y = asuint((fxo_shader_fxo_precise_462)).y;
                r0.y = asuint((asfloat((asfloat(r0.yyyy) < (0.0f).xxxx) ? 0xffffffffu : 0u))).y;
                if (asuint((asfloat(r0.yyyy)).x) != 0u) {
                    discard;
                }
            }
        }
        r0.y = asuint((asuint(v6.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).y;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_2338 = asfloat(r0.yyyy) * v1.xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_2338)).yzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_1876 = asfloat(r0.yyyy) * v1.xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_1876)).yzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_844 = asfloat(r0.yyyy) * v1.xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_844)).yzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_387 = asfloat(r0.yyyy) * v1.xxyz;
                r0.yzw = asuint((fxo_shader_fxo_precise_387)).yzw;
            }
        }
        r1.xyzw = asuint((albedoHeightTile0.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy).xyzw)).xyzw;
        r2.xyzw = asuint((albedoHeightTile1.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy).xyzw)).xyzw;
        r3.xyzw = asuint((albedoHeightTile2.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy).xyzw)).xyzw;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_2807 = asfloat(r1.xyzw) * float4(g_tile0Tint.x, g_tile0Tint.y, g_tile0Tint.z, g_tile0Tint.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_2807)).xyzw;
                precise float4 fxo_shader_fxo_precise_2994 = asfloat(r2.xyzw) * float4(g_tile1Tint.x, g_tile1Tint.y, g_tile1Tint.z, g_tile1Tint.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2994)).xyzw;
                precise float4 fxo_shader_fxo_precise_3181 = asfloat(r3.wxyz) * float4(g_tile2Tint.x, g_tile2Tint.y, g_tile2Tint.z, g_tile2Tint.w).wxyz;
                r3.xyzw = asuint((fxo_shader_fxo_precise_3181)).xyzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_2345 = asfloat(r1.xyzw) * float4(g_tile0Tint.x, g_tile0Tint.y, g_tile0Tint.z, g_tile0Tint.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_2345)).xyzw;
                precise float4 fxo_shader_fxo_precise_2532 = asfloat(r2.xyzw) * float4(g_tile1Tint.x, g_tile1Tint.y, g_tile1Tint.z, g_tile1Tint.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_2532)).xyzw;
                precise float4 fxo_shader_fxo_precise_2719 = asfloat(r3.wxyz) * float4(g_tile2Tint.x, g_tile2Tint.y, g_tile2Tint.z, g_tile2Tint.w).wxyz;
                r3.xyzw = asuint((fxo_shader_fxo_precise_2719)).xyzw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_1311 = asfloat(r1.xyzw) * float4(g_tile0Tint.x, g_tile0Tint.y, g_tile0Tint.z, g_tile0Tint.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_1311)).xyzw;
                precise float4 fxo_shader_fxo_precise_1498 = asfloat(r2.xyzw) * float4(g_tile1Tint.x, g_tile1Tint.y, g_tile1Tint.z, g_tile1Tint.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1498)).xyzw;
                precise float4 fxo_shader_fxo_precise_1685 = asfloat(r3.wxyz) * float4(g_tile2Tint.x, g_tile2Tint.y, g_tile2Tint.z, g_tile2Tint.w).wxyz;
                r3.xyzw = asuint((fxo_shader_fxo_precise_1685)).xyzw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_854 = asfloat(r1.xyzw) * float4(g_tile0Tint.x, g_tile0Tint.y, g_tile0Tint.z, g_tile0Tint.w).xyzw;
                r1.xyzw = asuint((fxo_shader_fxo_precise_854)).xyzw;
                precise float4 fxo_shader_fxo_precise_1039 = asfloat(r2.xyzw) * float4(g_tile1Tint.x, g_tile1Tint.y, g_tile1Tint.z, g_tile1Tint.w).xyzw;
                r2.xyzw = asuint((fxo_shader_fxo_precise_1039)).xyzw;
                precise float4 fxo_shader_fxo_precise_1226 = asfloat(r3.wxyz) * float4(g_tile2Tint.x, g_tile2Tint.y, g_tile2Tint.z, g_tile2Tint.w).wxyz;
                r3.xyzw = asuint((fxo_shader_fxo_precise_1226)).xyzw;
            }
        }
        r4.xyzw = asuint((tex2Dlod(g_blendMaskSmlSampler, float4(v4.xyxx.xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_3480 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r5.x = asuint((fxo_shader_fxo_precise_3480)).x;
                precise float4 fxo_shader_fxo_precise_3604 = saturate((-asfloat(r4.yyyy)) + asfloat(r5.xxxx));
                r5.z = asuint((fxo_shader_fxo_precise_3604)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_3018 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r5.x = asuint((fxo_shader_fxo_precise_3018)).x;
                precise float4 fxo_shader_fxo_precise_3142 = saturate((-asfloat(r4.yyyy)) + asfloat(r5.xxxx));
                r5.z = asuint((fxo_shader_fxo_precise_3142)).z;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_1983 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r5.x = asuint((fxo_shader_fxo_precise_1983)).x;
                precise float4 fxo_shader_fxo_precise_2106 = saturate((-asfloat(r4.yyyy)) + asfloat(r5.xxxx));
                r5.z = asuint((fxo_shader_fxo_precise_2106)).z;
            }
            else {
                precise float4 fxo_shader_fxo_precise_1524 = (-asfloat(r4.xxxx)) + (1.0f).xxxx;
                r5.x = asuint((fxo_shader_fxo_precise_1524)).x;
                precise float4 fxo_shader_fxo_precise_1647 = saturate((-asfloat(r4.yyyy)) + asfloat(r5.xxxx));
                r5.z = asuint((fxo_shader_fxo_precise_1647)).z;
            }
        }
        r6.x = asuint((asfloat(r1.wwww))).x;
        r6.y = asuint((asfloat(r2.wwww))).y;
        r6.z = asuint((asfloat(r3.xxxx))).z;
        r5.xy = asuint((asfloat(r4.xyxx))).xy;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_3925 = saturate(asfloat(r5.xyzx) * asfloat(r6.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_3925)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_3463 = saturate(asfloat(r5.xyzx) * asfloat(r6.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_3463)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_2427 = saturate(asfloat(r5.xyzx) * asfloat(r6.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_2427)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_1968 = saturate(asfloat(r5.xyzx) * asfloat(r6.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_1968)).xyz;
            }
        }
        r6.x = asuint((dot(v2.xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).x;
        r6.y = asuint((dot(v3.xyzx.xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).y;
        r6.z = asuint((dot(asfloat(r0.yzwy).xyz, (-float4(g_sunLight.m_dir.x, g_sunLight.m_dir.y, g_sunLight.m_dir.z, 0.0f).xyzx).xyz).xxxx)).z;
        r4.x = asuint((dot(asfloat(r6.xyzx).xyz, asfloat(r6.xyzx).xyz).xxxx)).x;
        r4.x = asuint((rsqrt(asfloat(r4.xxxx)))).x;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_4615 = asfloat(r4.xxxx) * asfloat(r6.xyxx);
                r4.xy = asuint((fxo_shader_fxo_precise_4615)).xy;
            }
            else {
                precise float4 fxo_shader_fxo_precise_4153 = asfloat(r4.xxxx) * asfloat(r6.xyxx);
                r4.xy = asuint((fxo_shader_fxo_precise_4153)).xy;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_3117 = asfloat(r4.xxxx) * asfloat(r6.xyxx);
                r4.xy = asuint((fxo_shader_fxo_precise_3117)).xy;
            }
            else {
                precise float4 fxo_shader_fxo_precise_2658 = asfloat(r4.xxxx) * asfloat(r6.xyxx);
                r4.xy = asuint((fxo_shader_fxo_precise_2658)).xy;
            }
        }
        r6.y = asuint(((1.0f).xxxx)).y;
        r6.z = asuint((float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).xxxx)).z;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_4951 = asfloat(r4.xxyx) * asfloat(r6.yyzy);
                r6.yz = asuint((fxo_shader_fxo_precise_4951)).yz;
                precise float4 fxo_shader_fxo_precise_5079 = asfloat(r6.yyyy) * float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).xxxx;
                r6.x = asuint((fxo_shader_fxo_precise_5079)).x;
                precise float4 fxo_shader_fxo_precise_5328 = mad(asfloat(r6.xzxx), float4(0.01f, -0.01f, 0.0f, 0.0f), v4.zwzz);
                r4.xy = asuint((fxo_shader_fxo_precise_5328)).xy;
            }
            else {
                precise float4 fxo_shader_fxo_precise_4489 = asfloat(r4.xxyx) * asfloat(r6.yyzy);
                r6.yz = asuint((fxo_shader_fxo_precise_4489)).yz;
                precise float4 fxo_shader_fxo_precise_4617 = asfloat(r6.yyyy) * float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).xxxx;
                r6.x = asuint((fxo_shader_fxo_precise_4617)).x;
                precise float4 fxo_shader_fxo_precise_4866 = mad(asfloat(r6.xzxx), float4(0.01f, -0.01f, 0.0f, 0.0f), v4.zwzz);
                r4.xy = asuint((fxo_shader_fxo_precise_4866)).xy;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_3452 = asfloat(r4.xxyx) * asfloat(r6.yyzy);
                r6.yz = asuint((fxo_shader_fxo_precise_3452)).yz;
                precise float4 fxo_shader_fxo_precise_3580 = asfloat(r6.yyyy) * float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).xxxx;
                r6.x = asuint((fxo_shader_fxo_precise_3580)).x;
                precise float4 fxo_shader_fxo_precise_3829 = mad(asfloat(r6.xzxx), float4(0.01f, -0.01f, 0.0f, 0.0f), v4.zwzz);
                r4.xy = asuint((fxo_shader_fxo_precise_3829)).xy;
            }
            else {
                precise float4 fxo_shader_fxo_precise_2993 = asfloat(r4.xxyx) * asfloat(r6.yyzy);
                r6.yz = asuint((fxo_shader_fxo_precise_2993)).yz;
                precise float4 fxo_shader_fxo_precise_3121 = asfloat(r6.yyyy) * float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).xxxx;
                r6.x = asuint((fxo_shader_fxo_precise_3121)).x;
                precise float4 fxo_shader_fxo_precise_3370 = mad(asfloat(r6.xzxx), float4(0.01f, -0.01f, 0.0f, 0.0f), v4.zwzz);
                r4.xy = asuint((fxo_shader_fxo_precise_3370)).xy;
            }
        }
        r6.xy = asuint((ddx(v4.zwzz))).xy;
        r6.zw = asuint((ddy(v4.zzzw))).zw;
        r7.xy = asuint((asfloat((asfloat(r5.yzyy) < asfloat(r5.xxxx)) ? 0xffffffffu : 0u))).xy;
        r5.w = (r7.yyyy & r7.xxxx).w;
        if (asuint((asfloat(r5.wwww)).x) != 0u) {
            r7.xyzw = asuint((albedoHeightTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, asfloat(r4.xyxx).xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).wxyz)).xyzw;
            r8.xyzw = asuint((normalGlossSpecTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).ywxz)).xyzw;
            r9.xyzw = asuint((metallicAOTile0.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).yxzw)).xyzw;
            r10.y = asuint((asfloat(r9.yyyy))).y;
            r3.x = asuint((asfloat(r1.wwww))).x;
        }
        else {
            r11.xy = asuint((asfloat((asfloat(r5.xzxx) < asfloat(r5.yyyy)) ? 0xffffffffu : 0u))).xy;
            r1.w = (r11.yyyy & r11.xxxx).w;
            if (asuint((asfloat(r1.wwww)).x) != 0u) {
                r7.xyzw = asuint((albedoHeightTile1.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, asfloat(r4.xyxx).xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).wxyz)).xyzw;
                r8.xyzw = asuint((normalGlossSpecTile1.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).ywxz)).xyzw;
                r9.xyzw = asuint((metallicAOTile1.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).yxzw)).xyzw;
                r10.y = asuint((asfloat(r9.yyyy))).y;
                r3.x = asuint((asfloat(r2.wwww))).x;
            }
            else {
                r7.xyzw = asuint((albedoHeightTile2.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, asfloat(r4.xyxx).xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).wxyz)).xyzw;
                r8.xyzw = asuint((normalGlossSpecTile2.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).ywxz)).xyzw;
                r9.xyzw = asuint((metallicAOTile2.SampleGrad(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy, asfloat(r6.xyxx).xy, asfloat(r6.zwzz).xy).yxzw)).xyzw;
                r10.y = asuint((asfloat(r9.yyyy))).y;
            }
        }
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7842 = (-asfloat(r3.xxxx)) + asfloat(r7.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_7842)).w;
                precise float4 fxo_shader_fxo_precise_7971 = saturate(asfloat(r1.wwww) / float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).yyyy);
                r1.w = asuint((fxo_shader_fxo_precise_7971)).w;
                precise float4 fxo_shader_fxo_precise_8230 = asfloat(r5.xyzx) + float4(0.0f, 0.0f, 0.01f, 0.0f);
                r5.xyz = asuint((fxo_shader_fxo_precise_8230)).xyz;
                precise float4 fxo_shader_fxo_precise_8374 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_8374)).xyz;
                precise float4 fxo_shader_fxo_precise_8504 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_8504)).xyz;
                precise float4 fxo_shader_fxo_precise_8634 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_8634)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_7380 = (-asfloat(r3.xxxx)) + asfloat(r7.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_7380)).w;
                precise float4 fxo_shader_fxo_precise_7509 = saturate(asfloat(r1.wwww) / float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).yyyy);
                r1.w = asuint((fxo_shader_fxo_precise_7509)).w;
                precise float4 fxo_shader_fxo_precise_7768 = asfloat(r5.xyzx) + float4(0.0f, 0.0f, 0.01f, 0.0f);
                r5.xyz = asuint((fxo_shader_fxo_precise_7768)).xyz;
                precise float4 fxo_shader_fxo_precise_7912 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_7912)).xyz;
                precise float4 fxo_shader_fxo_precise_8042 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_8042)).xyz;
                precise float4 fxo_shader_fxo_precise_8172 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_8172)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_6342 = (-asfloat(r3.xxxx)) + asfloat(r7.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_6342)).w;
                precise float4 fxo_shader_fxo_precise_6471 = saturate(asfloat(r1.wwww) / float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).yyyy);
                r1.w = asuint((fxo_shader_fxo_precise_6471)).w;
                precise float4 fxo_shader_fxo_precise_6730 = asfloat(r5.xyzx) + float4(0.0f, 0.0f, 0.01f, 0.0f);
                r5.xyz = asuint((fxo_shader_fxo_precise_6730)).xyz;
                precise float4 fxo_shader_fxo_precise_6874 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_6874)).xyz;
                precise float4 fxo_shader_fxo_precise_7004 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_7004)).xyz;
                precise float4 fxo_shader_fxo_precise_7134 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_7134)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_5880 = (-asfloat(r3.xxxx)) + asfloat(r7.xxxx);
                r1.w = asuint((fxo_shader_fxo_precise_5880)).w;
                precise float4 fxo_shader_fxo_precise_6009 = saturate(asfloat(r1.wwww) / float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).yyyy);
                r1.w = asuint((fxo_shader_fxo_precise_6009)).w;
                precise float4 fxo_shader_fxo_precise_6268 = asfloat(r5.xyzx) + float4(0.0f, 0.0f, 0.01f, 0.0f);
                r5.xyz = asuint((fxo_shader_fxo_precise_6268)).xyz;
                precise float4 fxo_shader_fxo_precise_6412 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_6412)).xyz;
                precise float4 fxo_shader_fxo_precise_6542 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_6542)).xyz;
                precise float4 fxo_shader_fxo_precise_6672 = asfloat(r5.xyzx) * asfloat(r5.xyzx);
                r5.xyz = asuint((fxo_shader_fxo_precise_6672)).xyz;
            }
        }
        r2.w = asuint((dot(asfloat(r5.xyzx).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx)).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8859 = asfloat(r5.xyzx) / asfloat(r2.wwww);
                r5.xyz = asuint((fxo_shader_fxo_precise_8859)).xyz;
                precise float4 fxo_shader_fxo_precise_8989 = asfloat(r2.xyzx) * asfloat(r5.yyyy);
                r2.xyz = asuint((fxo_shader_fxo_precise_8989)).xyz;
                precise float4 fxo_shader_fxo_precise_9119 = mad(asfloat(r1.xyzx), asfloat(r5.xxxx), asfloat(r2.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_9119)).xyz;
                precise float4 fxo_shader_fxo_precise_9271 = mad(asfloat(r3.yzwy), asfloat(r5.zzzz), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_9271)).xyz;
                precise float4 fxo_shader_fxo_precise_9423 = mad(asfloat(r8.yxyy), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                r2.xy = asuint((fxo_shader_fxo_precise_9423)).xy;
                precise float4 fxo_shader_fxo_precise_9601 = mad(asfloat(r2.yyyx), float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).wwww, v4.xxxy);
                r2.zw = asuint((fxo_shader_fxo_precise_9601)).zw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8397 = asfloat(r5.xyzx) / asfloat(r2.wwww);
                r5.xyz = asuint((fxo_shader_fxo_precise_8397)).xyz;
                precise float4 fxo_shader_fxo_precise_8527 = asfloat(r2.xyzx) * asfloat(r5.yyyy);
                r2.xyz = asuint((fxo_shader_fxo_precise_8527)).xyz;
                precise float4 fxo_shader_fxo_precise_8657 = mad(asfloat(r1.xyzx), asfloat(r5.xxxx), asfloat(r2.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_8657)).xyz;
                precise float4 fxo_shader_fxo_precise_8809 = mad(asfloat(r3.yzwy), asfloat(r5.zzzz), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_8809)).xyz;
                precise float4 fxo_shader_fxo_precise_8961 = mad(asfloat(r8.yxyy), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                r2.xy = asuint((fxo_shader_fxo_precise_8961)).xy;
                precise float4 fxo_shader_fxo_precise_9139 = mad(asfloat(r2.yyyx), float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).wwww, v4.xxxy);
                r2.zw = asuint((fxo_shader_fxo_precise_9139)).zw;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_7359 = asfloat(r5.xyzx) / asfloat(r2.wwww);
                r5.xyz = asuint((fxo_shader_fxo_precise_7359)).xyz;
                precise float4 fxo_shader_fxo_precise_7489 = asfloat(r2.xyzx) * asfloat(r5.yyyy);
                r2.xyz = asuint((fxo_shader_fxo_precise_7489)).xyz;
                precise float4 fxo_shader_fxo_precise_7619 = mad(asfloat(r1.xyzx), asfloat(r5.xxxx), asfloat(r2.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_7619)).xyz;
                precise float4 fxo_shader_fxo_precise_7771 = mad(asfloat(r3.yzwy), asfloat(r5.zzzz), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_7771)).xyz;
                precise float4 fxo_shader_fxo_precise_7923 = mad(asfloat(r8.yxyy), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                r2.xy = asuint((fxo_shader_fxo_precise_7923)).xy;
                precise float4 fxo_shader_fxo_precise_8101 = mad(asfloat(r2.yyyx), float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).wwww, v4.xxxy);
                r2.zw = asuint((fxo_shader_fxo_precise_8101)).zw;
            }
            else {
                precise float4 fxo_shader_fxo_precise_6897 = asfloat(r5.xyzx) / asfloat(r2.wwww);
                r5.xyz = asuint((fxo_shader_fxo_precise_6897)).xyz;
                precise float4 fxo_shader_fxo_precise_7027 = asfloat(r2.xyzx) * asfloat(r5.yyyy);
                r2.xyz = asuint((fxo_shader_fxo_precise_7027)).xyz;
                precise float4 fxo_shader_fxo_precise_7157 = mad(asfloat(r1.xyzx), asfloat(r5.xxxx), asfloat(r2.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_7157)).xyz;
                precise float4 fxo_shader_fxo_precise_7309 = mad(asfloat(r3.yzwy), asfloat(r5.zzzz), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_7309)).xyz;
                precise float4 fxo_shader_fxo_precise_7461 = mad(asfloat(r8.yxyy), float4(2.0f, 2.0f, 0.0f, 0.0f), float4(-1.0f, -1.0f, 0.0f, 0.0f));
                r2.xy = asuint((fxo_shader_fxo_precise_7461)).xy;
                precise float4 fxo_shader_fxo_precise_7639 = mad(asfloat(r2.yyyx), float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).wwww, v4.xxxy);
                r2.zw = asuint((fxo_shader_fxo_precise_7639)).zw;
            }
        }
        r6.xyzw = asuint((colorTex.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, asfloat(r2.zwzz).xy).xyzw)).xyzw;
        r2.z = asuint((dot(asfloat(r5.xyzx).xyz, float4(g_dirtColorParams.x, g_dirtColorParams.y, g_dirtColorParams.z, g_dirtColorParams.w).yzwy.xyz).xxxx)).z;
        r2.w = asuint((dot(asfloat(r2.xyxx).xy, asfloat(r2.xyxx).xy).xxxx)).w;
        r2.w = asuint((min(asfloat(r2.wwww), (1.0f).xxxx))).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10283 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_10283)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9821 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_9821)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8783 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_8783)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8321 = (-asfloat(r2.wwww)) + (1.0f).xxxx;
                r2.w = asuint((fxo_shader_fxo_precise_8321)).w;
            }
        }
        r2.w = asuint((sqrt(asfloat(r2.wwww)))).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_10460 = mad(asfloat(r6.xxyz), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_10460)).yzw;
                precise float4 fxo_shader_fxo_precise_10642 = mad(asfloat(r2.zzzz), asfloat(r3.yzwy), float4(1.0f, 1.0f, 1.0f, 0.0f));
                r5.xyz = asuint((fxo_shader_fxo_precise_10642)).xyz;
                precise float4 fxo_shader_fxo_precise_10810 = asfloat(r1.xyzx) * asfloat(r5.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_10810)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9996 = mad(asfloat(r6.xxyz), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_9996)).yzw;
                precise float4 fxo_shader_fxo_precise_10176 = mad(asfloat(r2.zzzz), asfloat(r3.yzwy), float4(1.0f, 1.0f, 1.0f, 0.0f));
                r5.xyz = asuint((fxo_shader_fxo_precise_10176)).xyz;
                precise float4 fxo_shader_fxo_precise_10344 = asfloat(r1.xyzx) * asfloat(r5.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_10344)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_8958 = mad(asfloat(r6.xxyz), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_8958)).yzw;
                precise float4 fxo_shader_fxo_precise_9138 = mad(asfloat(r2.zzzz), asfloat(r3.yzwy), float4(1.0f, 1.0f, 1.0f, 0.0f));
                r5.xyz = asuint((fxo_shader_fxo_precise_9138)).xyz;
                precise float4 fxo_shader_fxo_precise_9304 = asfloat(r1.xyzx) * asfloat(r5.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_9304)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_8496 = mad(asfloat(r6.xxyz), float4(0.0f, 2.0f, 2.0f, 2.0f), float4(0.0f, -1.0f, -1.0f, -1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_8496)).yzw;
                precise float4 fxo_shader_fxo_precise_8676 = mad(asfloat(r2.zzzz), asfloat(r3.yzwy), float4(1.0f, 1.0f, 1.0f, 0.0f));
                r5.xyz = asuint((fxo_shader_fxo_precise_8676)).xyz;
                precise float4 fxo_shader_fxo_precise_8842 = asfloat(r1.xyzx) * asfloat(r5.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_8842)).xyz;
            }
        }
        r5.xyzw = asuint((dirtMap.Sample(SS_FILTER_TAA_AUTO_ADDRESS_WRAP_shared, v4.zwzz.xy).xyzw)).xyzw;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_11048 = mad(asfloat(r4.zzzz), (2.0f).xxxx, (-1.0f).xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_11048)).x;
                precise float4 fxo_shader_fxo_precise_11188 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
                r4.y = asuint((fxo_shader_fxo_precise_11188)).y;
                precise float4 fxo_shader_fxo_precise_11314 = saturate(asfloat(r4.xxxx) * (10.0f).xxxx);
                r4.z = asuint((fxo_shader_fxo_precise_11314)).z;
                precise float4 fxo_shader_fxo_precise_11447 = asfloat(r3.xxxx) + (-asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_11447)).x;
                precise float4 fxo_shader_fxo_precise_11578 = mad(asfloat(r4.zzzz), asfloat(r3.xxxx), asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_11578)).x;
                precise float4 fxo_shader_fxo_precise_11728 = asfloat(r4.xxxx) * asfloat(r4.xxxx);
                r4.y = asuint((fxo_shader_fxo_precise_11728)).y;
                precise float4 fxo_shader_fxo_precise_11856 = float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).wwww * (6.0f).xxxx;
                r4.z = asuint((fxo_shader_fxo_precise_11856)).z;
                precise float4 fxo_shader_fxo_precise_12034 = mad(asfloat(r4.xxxx), asfloat(r4.xxxx), (-asfloat(r3.xxxx)));
                r3.x = asuint((fxo_shader_fxo_precise_12034)).x;
                precise float4 fxo_shader_fxo_precise_12187 = saturate(mad(asfloat(r3.xxxx), asfloat(r4.zzzz), asfloat(r4.yyyy)));
                r3.x = asuint((fxo_shader_fxo_precise_12187)).x;
                precise float4 fxo_shader_fxo_precise_12347 = asfloat(r5.wwww) * asfloat(r3.xxxx);
                r3.x = asuint((fxo_shader_fxo_precise_12347)).x;
                precise float4 fxo_shader_fxo_precise_12475 = asfloat(r2.zzzz) * float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_12475)).z;
                precise float4 fxo_shader_fxo_precise_12658 = mad(asfloat(r2.zzzz), asfloat(r3.yyzw), float4(0.0f, 1.0f, 1.0f, 1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_12658)).yzw;
                precise float4 fxo_shader_fxo_precise_12826 = mad(asfloat(r5.xxyz), asfloat(r3.yyzw), (-asfloat(r1.xxyz)));
                r3.yzw = asuint((fxo_shader_fxo_precise_12826)).yzw;
                precise float4 fxo_shader_fxo_precise_12983 = mad(asfloat(r3.xxxx), asfloat(r3.yzwy), asfloat(r1.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_12983)).xyz;
                precise float4 fxo_shader_fxo_precise_13137 = mad(float4(g_dirtColorParams.x, g_dirtColorParams.y, g_dirtColorParams.z, g_dirtColorParams.w).xxxx, asfloat(r8.zzzz), (-asfloat(r8.zzzz)));
                r1.x = asuint((fxo_shader_fxo_precise_13137)).x;
                precise float4 fxo_shader_fxo_precise_13369 = mad(asfloat(r3.xxxx), asfloat(r1.xxxx), asfloat(r8.zzzz));
                r10.x = asuint((fxo_shader_fxo_precise_13369)).x;
                precise float4 fxo_shader_fxo_precise_13520 = asfloat(r2.yyyy) * v3.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_13520)).xyz;
                precise float4 fxo_shader_fxo_precise_13643 = mad(asfloat(r2.xxxx), v2.xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13643)).xyz;
                precise float4 fxo_shader_fxo_precise_13788 = mad(asfloat(r2.wwww), asfloat(r0.yzwy), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13788)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_10582 = mad(asfloat(r4.zzzz), (2.0f).xxxx, (-1.0f).xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_10582)).x;
                precise float4 fxo_shader_fxo_precise_10722 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
                r4.y = asuint((fxo_shader_fxo_precise_10722)).y;
                precise float4 fxo_shader_fxo_precise_10848 = saturate(asfloat(r4.xxxx) * (10.0f).xxxx);
                r4.z = asuint((fxo_shader_fxo_precise_10848)).z;
                precise float4 fxo_shader_fxo_precise_10981 = asfloat(r3.xxxx) + (-asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_10981)).x;
                precise float4 fxo_shader_fxo_precise_11112 = mad(asfloat(r4.zzzz), asfloat(r3.xxxx), asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_11112)).x;
                precise float4 fxo_shader_fxo_precise_11262 = asfloat(r4.xxxx) * asfloat(r4.xxxx);
                r4.y = asuint((fxo_shader_fxo_precise_11262)).y;
                precise float4 fxo_shader_fxo_precise_11390 = float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).wwww * (6.0f).xxxx;
                r4.z = asuint((fxo_shader_fxo_precise_11390)).z;
                precise float4 fxo_shader_fxo_precise_11568 = mad(asfloat(r4.xxxx), asfloat(r4.xxxx), (-asfloat(r3.xxxx)));
                r3.x = asuint((fxo_shader_fxo_precise_11568)).x;
                precise float4 fxo_shader_fxo_precise_11721 = saturate(mad(asfloat(r3.xxxx), asfloat(r4.zzzz), asfloat(r4.yyyy)));
                r3.x = asuint((fxo_shader_fxo_precise_11721)).x;
                precise float4 fxo_shader_fxo_precise_11881 = asfloat(r5.wwww) * asfloat(r3.xxxx);
                r3.x = asuint((fxo_shader_fxo_precise_11881)).x;
                precise float4 fxo_shader_fxo_precise_12009 = asfloat(r2.zzzz) * float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_12009)).z;
                precise float4 fxo_shader_fxo_precise_12192 = mad(asfloat(r2.zzzz), asfloat(r3.yyzw), float4(0.0f, 1.0f, 1.0f, 1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_12192)).yzw;
                precise float4 fxo_shader_fxo_precise_12360 = mad(asfloat(r5.xxyz), asfloat(r3.yyzw), (-asfloat(r1.xxyz)));
                r3.yzw = asuint((fxo_shader_fxo_precise_12360)).yzw;
                precise float4 fxo_shader_fxo_precise_12517 = mad(asfloat(r3.xxxx), asfloat(r3.yzwy), asfloat(r1.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_12517)).xyz;
                precise float4 fxo_shader_fxo_precise_12671 = mad(float4(g_dirtColorParams.x, g_dirtColorParams.y, g_dirtColorParams.z, g_dirtColorParams.w).xxxx, asfloat(r8.zzzz), (-asfloat(r8.zzzz)));
                r1.x = asuint((fxo_shader_fxo_precise_12671)).x;
                precise float4 fxo_shader_fxo_precise_12903 = mad(asfloat(r3.xxxx), asfloat(r1.xxxx), asfloat(r8.zzzz));
                r10.x = asuint((fxo_shader_fxo_precise_12903)).x;
                precise float4 fxo_shader_fxo_precise_13054 = asfloat(r2.yyyy) * v3.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_13054)).xyz;
                precise float4 fxo_shader_fxo_precise_13177 = mad(asfloat(r2.xxxx), v2.xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13177)).xyz;
                precise float4 fxo_shader_fxo_precise_13322 = mad(asfloat(r2.wwww), asfloat(r0.yzwy), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_13322)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_9540 = mad(asfloat(r4.zzzz), (2.0f).xxxx, (-1.0f).xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_9540)).x;
                precise float4 fxo_shader_fxo_precise_9678 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
                r4.y = asuint((fxo_shader_fxo_precise_9678)).y;
                precise float4 fxo_shader_fxo_precise_9802 = saturate(asfloat(r4.xxxx) * (10.0f).xxxx);
                r4.z = asuint((fxo_shader_fxo_precise_9802)).z;
                precise float4 fxo_shader_fxo_precise_9933 = asfloat(r3.xxxx) + (-asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_9933)).x;
                precise float4 fxo_shader_fxo_precise_10062 = mad(asfloat(r4.zzzz), asfloat(r3.xxxx), asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_10062)).x;
                precise float4 fxo_shader_fxo_precise_10212 = asfloat(r4.xxxx) * asfloat(r4.xxxx);
                r4.y = asuint((fxo_shader_fxo_precise_10212)).y;
                precise float4 fxo_shader_fxo_precise_10340 = float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).wwww * (6.0f).xxxx;
                r4.z = asuint((fxo_shader_fxo_precise_10340)).z;
                precise float4 fxo_shader_fxo_precise_10518 = mad(asfloat(r4.xxxx), asfloat(r4.xxxx), (-asfloat(r3.xxxx)));
                r3.x = asuint((fxo_shader_fxo_precise_10518)).x;
                precise float4 fxo_shader_fxo_precise_10671 = saturate(mad(asfloat(r3.xxxx), asfloat(r4.zzzz), asfloat(r4.yyyy)));
                r3.x = asuint((fxo_shader_fxo_precise_10671)).x;
                precise float4 fxo_shader_fxo_precise_10831 = asfloat(r5.wwww) * asfloat(r3.xxxx);
                r3.x = asuint((fxo_shader_fxo_precise_10831)).x;
                precise float4 fxo_shader_fxo_precise_10959 = asfloat(r2.zzzz) * float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_10959)).z;
                precise float4 fxo_shader_fxo_precise_11142 = mad(asfloat(r2.zzzz), asfloat(r3.yyzw), float4(0.0f, 1.0f, 1.0f, 1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_11142)).yzw;
                precise float4 fxo_shader_fxo_precise_11310 = mad(asfloat(r5.xxyz), asfloat(r3.yyzw), (-asfloat(r1.xxyz)));
                r3.yzw = asuint((fxo_shader_fxo_precise_11310)).yzw;
                precise float4 fxo_shader_fxo_precise_11467 = mad(asfloat(r3.xxxx), asfloat(r3.yzwy), asfloat(r1.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_11467)).xyz;
                precise float4 fxo_shader_fxo_precise_11621 = mad(float4(g_dirtColorParams.x, g_dirtColorParams.y, g_dirtColorParams.z, g_dirtColorParams.w).xxxx, asfloat(r8.zzzz), (-asfloat(r8.zzzz)));
                r1.x = asuint((fxo_shader_fxo_precise_11621)).x;
                precise float4 fxo_shader_fxo_precise_11853 = mad(asfloat(r3.xxxx), asfloat(r1.xxxx), asfloat(r8.zzzz));
                r10.x = asuint((fxo_shader_fxo_precise_11853)).x;
                precise float4 fxo_shader_fxo_precise_12004 = asfloat(r2.yyyy) * v3.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_12004)).xyz;
                precise float4 fxo_shader_fxo_precise_12127 = mad(asfloat(r2.xxxx), v2.xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_12127)).xyz;
                precise float4 fxo_shader_fxo_precise_12272 = mad(asfloat(r2.wwww), asfloat(r0.yzwy), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_12272)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_9078 = mad(asfloat(r4.zzzz), (2.0f).xxxx, (-1.0f).xxxx);
                r4.x = asuint((fxo_shader_fxo_precise_9078)).x;
                precise float4 fxo_shader_fxo_precise_9216 = (-asfloat(r3.xxxx)) + (1.0f).xxxx;
                r4.y = asuint((fxo_shader_fxo_precise_9216)).y;
                precise float4 fxo_shader_fxo_precise_9340 = saturate(asfloat(r4.xxxx) * (10.0f).xxxx);
                r4.z = asuint((fxo_shader_fxo_precise_9340)).z;
                precise float4 fxo_shader_fxo_precise_9471 = asfloat(r3.xxxx) + (-asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_9471)).x;
                precise float4 fxo_shader_fxo_precise_9600 = mad(asfloat(r4.zzzz), asfloat(r3.xxxx), asfloat(r4.yyyy));
                r3.x = asuint((fxo_shader_fxo_precise_9600)).x;
                precise float4 fxo_shader_fxo_precise_9748 = asfloat(r4.xxxx) * asfloat(r4.xxxx);
                r4.y = asuint((fxo_shader_fxo_precise_9748)).y;
                precise float4 fxo_shader_fxo_precise_9874 = float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).wwww * (6.0f).xxxx;
                r4.z = asuint((fxo_shader_fxo_precise_9874)).z;
                precise float4 fxo_shader_fxo_precise_10050 = mad(asfloat(r4.xxxx), asfloat(r4.xxxx), (-asfloat(r3.xxxx)));
                r3.x = asuint((fxo_shader_fxo_precise_10050)).x;
                precise float4 fxo_shader_fxo_precise_10203 = saturate(mad(asfloat(r3.xxxx), asfloat(r4.zzzz), asfloat(r4.yyyy)));
                r3.x = asuint((fxo_shader_fxo_precise_10203)).x;
                precise float4 fxo_shader_fxo_precise_10363 = asfloat(r5.wwww) * asfloat(r3.xxxx);
                r3.x = asuint((fxo_shader_fxo_precise_10363)).x;
                precise float4 fxo_shader_fxo_precise_10491 = asfloat(r2.zzzz) * float4(g_dirtColor.x, g_dirtColor.y, g_dirtColor.z, g_dirtColor.w).xxxx;
                r2.z = asuint((fxo_shader_fxo_precise_10491)).z;
                precise float4 fxo_shader_fxo_precise_10674 = mad(asfloat(r2.zzzz), asfloat(r3.yyzw), float4(0.0f, 1.0f, 1.0f, 1.0f));
                r3.yzw = asuint((fxo_shader_fxo_precise_10674)).yzw;
                precise float4 fxo_shader_fxo_precise_10842 = mad(asfloat(r5.xxyz), asfloat(r3.yyzw), (-asfloat(r1.xxyz)));
                r3.yzw = asuint((fxo_shader_fxo_precise_10842)).yzw;
                precise float4 fxo_shader_fxo_precise_10999 = mad(asfloat(r3.xxxx), asfloat(r3.yzwy), asfloat(r1.xyzx));
                r5.xyz = asuint((fxo_shader_fxo_precise_10999)).xyz;
                precise float4 fxo_shader_fxo_precise_11153 = mad(float4(g_dirtColorParams.x, g_dirtColorParams.y, g_dirtColorParams.z, g_dirtColorParams.w).xxxx, asfloat(r8.zzzz), (-asfloat(r8.zzzz)));
                r1.x = asuint((fxo_shader_fxo_precise_11153)).x;
                precise float4 fxo_shader_fxo_precise_11385 = mad(asfloat(r3.xxxx), asfloat(r1.xxxx), asfloat(r8.zzzz));
                r10.x = asuint((fxo_shader_fxo_precise_11385)).x;
                precise float4 fxo_shader_fxo_precise_11536 = asfloat(r2.yyyy) * v3.xyzx;
                r1.xyz = asuint((fxo_shader_fxo_precise_11536)).xyz;
                precise float4 fxo_shader_fxo_precise_11659 = mad(asfloat(r2.xxxx), v2.xyzx, asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_11659)).xyz;
                precise float4 fxo_shader_fxo_precise_11804 = mad(asfloat(r2.wwww), asfloat(r0.yzwy), asfloat(r1.xyzx));
                r1.xyz = asuint((fxo_shader_fxo_precise_11804)).xyz;
            }
        }
        r2.x = asuint((dot(asfloat(r1.xyzx).xyz, asfloat(r1.xyzx).xyz).xxxx)).x;
        r2.x = asuint((rsqrt(asfloat(r2.xxxx)))).x;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14075 = asfloat(r1.xyzx) * asfloat(r2.xxxx);
                r1.xyz = asuint((fxo_shader_fxo_precise_14075)).xyz;
                precise float4 fxo_shader_fxo_precise_14207 = mad((-asfloat(r4.wwww)), asfloat(r9.xxxx), (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_14207)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_13609 = asfloat(r1.xyzx) * asfloat(r2.xxxx);
                r1.xyz = asuint((fxo_shader_fxo_precise_13609)).xyz;
                precise float4 fxo_shader_fxo_precise_13741 = mad((-asfloat(r4.wwww)), asfloat(r9.xxxx), (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_13741)).w;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_12559 = asfloat(r1.xyzx) * asfloat(r2.xxxx);
                r1.xyz = asuint((fxo_shader_fxo_precise_12559)).xyz;
                precise float4 fxo_shader_fxo_precise_12691 = mad((-asfloat(r4.wwww)), asfloat(r9.xxxx), (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_12691)).w;
            }
            else {
                precise float4 fxo_shader_fxo_precise_12091 = asfloat(r1.xyzx) * asfloat(r2.xxxx);
                r1.xyz = asuint((fxo_shader_fxo_precise_12091)).xyz;
                precise float4 fxo_shader_fxo_precise_12223 = mad((-asfloat(r4.wwww)), asfloat(r9.xxxx), (1.0f).xxxx);
                r2.w = asuint((fxo_shader_fxo_precise_12223)).w;
            }
        }
        r3.x = asuint((asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u)).zzzz) != 0u ? (5.0f).xxxx : (4.0f).xxxx)).x;
        r4.x = asuint((asfloat((asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
        r4.y = asuint((asfloat((asint(float4(asfloat((g_enableTerrainBlending) ? 0xffffffffu : 0u), 0.0f, 0.0f, 0.0f).xxxx) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).y;
        r3.y = asuint((asfloat(((0.0f).xxxx < float4(g_fakeShadowsAndDetailParams.x, g_fakeShadowsAndDetailParams.y, g_fakeShadowsAndDetailParams.z, g_fakeShadowsAndDetailParams.w).zzzz) ? 0xffffffffu : 0u))).y;
        r10.z = (r1.wwww & r3.yyyy).z;
        r1.w = asuint(((1.0f).xxxx)).w;
    }
    else {
        r3.x = asuint(((0.0f).xxxx)).x;
        r0.yzw = asuint((v1.xxyz)).yzw;
        r5.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r1.xyzw = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyzw;
        r2.w = asuint(((0.0f).xxxx)).w;
        r10.xyz = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xyz;
        r4.xy = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f))).xy;
    }
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r6.xyzw = asuint((normalMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v4.xyxx.xy).xyzw)).xyzw;
        r6.x = asuint((asuint(float4(g_destroyTime, g_CPUDeltaT, asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f).zzzz) != 0u ? asfloat(r6.xxxx) : asfloat(r6.wwww))).x;
        r10.xyzw = asuint((metallicGlossMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v4.xyxx.xy).xyzw)).xyzw;
        r5.xyzw = asuint((diffuseMap.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared, v4.xyxx.xy).xyzw)).xyzw;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16197 = mad(asfloat(r6.xxyx), float4(0.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, -1.0f, -1.0f, 0.0f));
                r3.yz = asuint((fxo_shader_fxo_precise_16197)).yz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15731 = mad(asfloat(r6.xxyx), float4(0.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, -1.0f, -1.0f, 0.0f));
                r3.yz = asuint((fxo_shader_fxo_precise_15731)).yz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_14681 = mad(asfloat(r6.xxyx), float4(0.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, -1.0f, -1.0f, 0.0f));
                r3.yz = asuint((fxo_shader_fxo_precise_14681)).yz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_14213 = mad(asfloat(r6.xxyx), float4(0.0f, 2.0f, 2.0f, 0.0f), float4(0.0f, -1.0f, -1.0f, 0.0f));
                r3.yz = asuint((fxo_shader_fxo_precise_14213)).yz;
            }
        }
        r0.x = asuint((dot(asfloat(r3.yzyy).xy, asfloat(r3.yzyy).xy).xxxx)).x;
        r0.x = asuint((min(asfloat(r0.xxxx), (1.0f).xxxx))).x;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16520 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16520)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16053 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_16053)).x;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15003 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_15003)).x;
            }
            else {
                precise float4 fxo_shader_fxo_precise_14535 = (-asfloat(r0.xxxx)) + (1.0f).xxxx;
                r0.x = asuint((fxo_shader_fxo_precise_14535)).x;
            }
        }
        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
        r3.w = asuint((asuint(v6.xxxx) != 0u ? (1.0f).xxxx : (-1.0f).xxxx)).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_16778 = asfloat(r0.yyzw) * asfloat(r3.wwww);
                r0.yzw = asuint((fxo_shader_fxo_precise_16778)).yzw;
                precise float4 fxo_shader_fxo_precise_16910 = asfloat(r3.zzzz) * v3.xyzx;
                r6.xyz = asuint((fxo_shader_fxo_precise_16910)).xyz;
                precise float4 fxo_shader_fxo_precise_17033 = mad(asfloat(r3.yyyy), v2.xxyz, asfloat(r6.xxyz));
                r3.yzw = asuint((fxo_shader_fxo_precise_17033)).yzw;
                precise float4 fxo_shader_fxo_precise_17178 = mad(asfloat(r0.xxxx), asfloat(r0.yzwy), asfloat(r3.yzwy));
                r0.xyz = asuint((fxo_shader_fxo_precise_17178)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16309 = asfloat(r0.yyzw) * asfloat(r3.wwww);
                r0.yzw = asuint((fxo_shader_fxo_precise_16309)).yzw;
                precise float4 fxo_shader_fxo_precise_16441 = asfloat(r3.zzzz) * v3.xyzx;
                r6.xyz = asuint((fxo_shader_fxo_precise_16441)).xyz;
                precise float4 fxo_shader_fxo_precise_16564 = mad(asfloat(r3.yyyy), v2.xxyz, asfloat(r6.xxyz));
                r3.yzw = asuint((fxo_shader_fxo_precise_16564)).yzw;
                precise float4 fxo_shader_fxo_precise_16709 = mad(asfloat(r0.xxxx), asfloat(r0.yzwy), asfloat(r3.yzwy));
                r0.xyz = asuint((fxo_shader_fxo_precise_16709)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15258 = asfloat(r0.yyzw) * asfloat(r3.wwww);
                r0.yzw = asuint((fxo_shader_fxo_precise_15258)).yzw;
                precise float4 fxo_shader_fxo_precise_15390 = asfloat(r3.zzzz) * v3.xyzx;
                r6.xyz = asuint((fxo_shader_fxo_precise_15390)).xyz;
                precise float4 fxo_shader_fxo_precise_15513 = mad(asfloat(r3.yyyy), v2.xxyz, asfloat(r6.xxyz));
                r3.yzw = asuint((fxo_shader_fxo_precise_15513)).yzw;
                precise float4 fxo_shader_fxo_precise_15658 = mad(asfloat(r0.xxxx), asfloat(r0.yzwy), asfloat(r3.yzwy));
                r0.xyz = asuint((fxo_shader_fxo_precise_15658)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_14790 = asfloat(r0.yyzw) * asfloat(r3.wwww);
                r0.yzw = asuint((fxo_shader_fxo_precise_14790)).yzw;
                precise float4 fxo_shader_fxo_precise_14922 = asfloat(r3.zzzz) * v3.xyzx;
                r6.xyz = asuint((fxo_shader_fxo_precise_14922)).xyz;
                precise float4 fxo_shader_fxo_precise_15045 = mad(asfloat(r3.yyyy), v2.xxyz, asfloat(r6.xxyz));
                r3.yzw = asuint((fxo_shader_fxo_precise_15045)).yzw;
                precise float4 fxo_shader_fxo_precise_15190 = mad(asfloat(r0.xxxx), asfloat(r0.yzwy), asfloat(r3.yzwy));
                r0.xyz = asuint((fxo_shader_fxo_precise_15190)).xyz;
            }
        }
        r0.w = asuint((dot(asfloat(r0.xyzx).xyz, asfloat(r0.xyzx).xyz).xxxx)).w;
        r0.w = asuint((rsqrt(asfloat(r0.wwww)))).w;
        if (fxo_selection1 == true) {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_17465 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_17465)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_16996 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_16996)).xyz;
            }
        }
        else {
            if (fxo_selection0 == true) {
                precise float4 fxo_shader_fxo_precise_15945 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_15945)).xyz;
            }
            else {
                precise float4 fxo_shader_fxo_precise_15477 = asfloat(r0.wwww) * asfloat(r0.xyzx);
                r1.xyz = asuint((fxo_shader_fxo_precise_15477)).xyz;
            }
        }
        r3.x = asuint((asuint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u)).zzzz) != 0u ? (5.0f).xxxx : (4.0f).xxxx)).x;
        r4.x = asuint((asfloat((asint(float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat((dynamicObject) ? 0xffffffffu : 0u), asfloat((applyOverlay) ? 0xffffffffu : 0u)).wwww) != asint((0.0f).xxxx)) ? 0xffffffffu : 0u))).x;
        r1.w = asuint(((0.0f).xxxx)).w;
        r2.w = asuint(((0.0f).xxxx)).w;
        r10.z = asuint(((0.0f).xxxx)).z;
        r4.y = asuint(((0.0f).xxxx)).y;
    }
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_18210 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            r2.xyz = asuint((fxo_shader_fxo_precise_18210)).xyz;
            precise float4 fxo_shader_fxo_precise_18392 = mad(asfloat(r1.wwww), (8.0f).xxxx, asfloat(r3.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_18392)).x;
            precise float4 fxo_shader_fxo_precise_18530 = asfloat(r0.xxxx) + (128.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_18530)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_17741 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            r2.xyz = asuint((fxo_shader_fxo_precise_17741)).xyz;
            precise float4 fxo_shader_fxo_precise_17923 = mad(asfloat(r1.wwww), (8.0f).xxxx, asfloat(r3.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_17923)).x;
            precise float4 fxo_shader_fxo_precise_18061 = asfloat(r0.xxxx) + (128.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_18061)).y;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_16683 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            r2.xyz = asuint((fxo_shader_fxo_precise_16683)).xyz;
            precise float4 fxo_shader_fxo_precise_16861 = mad(asfloat(r1.wwww), (8.0f).xxxx, asfloat(r3.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_16861)).x;
            precise float4 fxo_shader_fxo_precise_16999 = asfloat(r0.xxxx) + (128.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_16999)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_16215 = mad(asfloat(r1.xyzx), float4(0.5f, 0.5f, 0.5f, 0.0f), float4(0.5f, 0.5f, 0.5f, 0.0f));
            r2.xyz = asuint((fxo_shader_fxo_precise_16215)).xyz;
            precise float4 fxo_shader_fxo_precise_16390 = mad(asfloat(r1.wwww), (8.0f).xxxx, asfloat(r3.xxxx));
            r0.x = asuint((fxo_shader_fxo_precise_16390)).x;
            precise float4 fxo_shader_fxo_precise_16528 = asfloat(r0.xxxx) + (128.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_16528)).y;
        }
    }
    r0.x = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.xxxx))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_18739 = asfloat(r0.xxxx) + (64.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_18739)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_18270 = asfloat(r0.xxxx) + (64.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_18270)).y;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17208 = asfloat(r0.xxxx) + (64.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_17208)).y;
        }
        else {
            precise float4 fxo_shader_fxo_precise_16737 = asfloat(r0.xxxx) + (64.0f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_16737)).y;
        }
    }
    r0.x = asuint((asuint(asfloat(r4.yyyy)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.xxxx))).x;
    if (fxo_selection1 == true) {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_18948 = asfloat(r0.xxxx) * (0.003921569f).xxxx;
            r10.w = asuint((fxo_shader_fxo_precise_18948)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_18479 = asfloat(r0.xxxx) * (0.003921569f).xxxx;
            r10.w = asuint((fxo_shader_fxo_precise_18479)).w;
        }
    }
    else {
        if (fxo_selection0 == true) {
            precise float4 fxo_shader_fxo_precise_17417 = asfloat(r0.xxxx) * (0.003921569f).xxxx;
            r10.w = asuint((fxo_shader_fxo_precise_17417)).w;
        }
        else {
            precise float4 fxo_shader_fxo_precise_16946 = asfloat(r0.xxxx) * (0.003921569f).xxxx;
            r10.w = asuint((fxo_shader_fxo_precise_16946)).w;
        }
    }
    o0.xyzw = (asfloat(r10.yxzw)).xyzw;
    o1.xyzw = (asfloat(r2.xyzw)).xyzw;
    o2.xyz = (asfloat(r5.xyzx)).xyz;
    o2.w = ((0.0f).xxxx).w;
    o3.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    o4.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
    output.sv_target0 = o0.xyzw;
    output.sv_target1 = o1.xyzw;
    output.sv_target2 = o2.xyzw;
    output.sv_target3 = o3.xyzw;
    output.sv_target4 = o4.xyzw;
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input, uniform int fxo_selection0)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 v3 = 0;
    float4 v4 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;

    v0.xyzw = input.position0;
    v1.x = asfloat(input.normal0);
    v2.xy = input.texcoord0;
    v3.xy = input.texcoord1;
    v4.xyzw = input.color0;

    r0.x = asuint((asfloat((asint(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).wwww) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
    if (asuint((asfloat(r0.xxxx)).x) != 0u) {
        r0.x = asuint((asfloat((asint(float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).xxxx) == asint((asfloat(1u)).xxxx)) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_384 = float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).zzzz * float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).wwww;
        r0.y = asuint((fxo_shader_fxo_precise_384)).y;
        precise float4 fxo_shader_fxo_precise_614 = float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy / asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_614)).y;
        precise float4 fxo_shader_fxo_precise_791 = asfloat(r0.yyyy) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_791)).z;
        r0.z = asuint((asfloat((asfloat(r0.zzzz) >= (-asfloat(r0.zzzz))) ? 0xffffffffu : 0u))).z;
        r0.z = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r0.yyyy) : (-asfloat(r0.yyyy)))).z;
        precise float4 fxo_shader_fxo_precise_1148 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.zzzz);
        r0.w = asuint((fxo_shader_fxo_precise_1148)).w;
        precise float4 fxo_shader_fxo_precise_1284 = asfloat(r0.wwww) * float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx;
        r0.w = asuint((fxo_shader_fxo_precise_1284)).w;
        r0.w = asuint((frac(asfloat(r0.wwww)))).w;
        precise float4 fxo_shader_fxo_precise_1496 = asfloat(r0.wwww) * asfloat(r0.zzzz);
        r0.z = asuint((fxo_shader_fxo_precise_1496)).z;
        precise float4 fxo_shader_fxo_precise_1622 = asfloat(r0.zzzz) / asfloat(r0.yyyy);
        r0.y = asuint((fxo_shader_fxo_precise_1622)).y;
        precise float4 fxo_shader_fxo_precise_1748 = (-float4(g_destroyTime, g_CPUDeltaT, asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f).yyyy) + float4(g_destroyTime, g_CPUDeltaT, asfloat((g_useNormalPackDXT1) ? 0xffffffffu : 0u), 0.0f).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_1748)).z;
        r0.x = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r0.yyyy) : asfloat(r0.zzzz))).x;
        r1.xyzw = asuint((PivotTexture.SampleLevel(SS_VERTEX_shared, v3.xyxx.xy, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_2242 = (-asfloat(r1.yyzx)) + v0.yyzx;
        r0.yzw = asuint((fxo_shader_fxo_precise_2242)).yzw;
        precise float4 fxo_shader_fxo_precise_2366 = asfloat(r0.xxxx) * float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).zzzz;
        r0.x = asuint((fxo_shader_fxo_precise_2366)).x;
        precise float4 fxo_shader_fxo_precise_2545 = asfloat(r0.xxxx) * float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy;
        r0.x = asuint((fxo_shader_fxo_precise_2545)).x;
        r1.x = asuint((frac(asfloat(r0.xxxx)))).x;
        r1.y = asuint((floor(asfloat(r0.xxxx)))).y;
        precise float4 fxo_shader_fxo_precise_2827 = asfloat(r1.yyyy) / float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy;
        r1.y = asuint((fxo_shader_fxo_precise_2827)).y;
        precise float4 fxo_shader_fxo_precise_3006 = asfloat(r1.yyyy) + v3.yyyy;
        r2.w = asuint((fxo_shader_fxo_precise_3006)).w;
        r0.x = asuint((ceil(asfloat(r0.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_3174 = asfloat(r0.xxxx) / float4(asfloat(g_Loop), g_FrameCount, g_AnimSpeed, g_houdiniFPS).yyyy;
        r0.x = asuint((fxo_shader_fxo_precise_3174)).x;
        precise float4 fxo_shader_fxo_precise_3353 = asfloat(r0.xxxx) + v3.yyyy;
        r2.y = asuint((fxo_shader_fxo_precise_3353)).y;
        r2.xz = asuint((v3.xxxx)).xz;
        r3.xyzw = asuint((PosTexture.SampleLevel(SS_VERTEX_shared, asfloat(r2.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        r4.xyzw = asuint((PosTexture.SampleLevel(SS_VERTEX_shared, asfloat(r2.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_3738 = asfloat(r3.xxyz) + (-asfloat(r4.xxyz));
        r1.yzw = asuint((fxo_shader_fxo_precise_3738)).yzw;
        precise float4 fxo_shader_fxo_precise_3871 = mad(asfloat(r1.xxxx), asfloat(r1.yyzw), asfloat(r4.xxyz));
        r1.yzw = asuint((fxo_shader_fxo_precise_3871)).yzw;
        r3.xyzw = asuint((RotTexture.SampleLevel(SS_VERTEX_shared, asfloat(r2.xyxx).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        r2.xyzw = asuint((RotTexture.SampleLevel(SS_VERTEX_shared, asfloat(r2.zwzz).xy, (0.0f).xxxx.x).xyzw)).xyzw;
        precise float4 fxo_shader_fxo_precise_4254 = mad(asfloat(r3.xyzw), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        r3.xyzw = asuint((fxo_shader_fxo_precise_4254)).xyzw;
        precise float4 fxo_shader_fxo_precise_4436 = mad(asfloat(r2.xyzw), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        r2.xyzw = asuint((fxo_shader_fxo_precise_4436)).xyzw;
        precise float4 fxo_shader_fxo_precise_4618 = (-asfloat(r1.xxxx)) + (1.0f).xxxx;
        r0.x = asuint((fxo_shader_fxo_precise_4618)).x;
        r4.x = asuint((dot(asfloat(r2.xyyw).xyzw, asfloat(r3.xyyw).xyzw).xxxx)).x;
        r4.x = asuint((asfloat((asfloat(r4.xxxx) >= (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_shader_fxo_precise_4915 = asfloat(r1.xxxx) * asfloat(r3.xyzw);
        r3.xyzw = asuint((fxo_shader_fxo_precise_4915)).xyzw;
        precise float4 fxo_shader_fxo_precise_5047 = mad(asfloat(r0.xxxx), asfloat(r2.xyzw), asfloat(r3.xyzw));
        r5.xyzw = asuint((fxo_shader_fxo_precise_5047)).xyzw;
        precise float4 fxo_shader_fxo_precise_5201 = mad(asfloat(r0.xxxx), asfloat(r2.xyzw), (-asfloat(r3.xyzw)));
        r2.xyzw = asuint((fxo_shader_fxo_precise_5201)).xyzw;
        r2.xyzw = asuint((asuint(asfloat(r4.xxxx)) != 0u ? asfloat(r5.xyzw) : asfloat(r2.xyzw))).xyzw;
        r0.x = asuint((dot(asfloat(r2.xyzw).xyzw, asfloat(r2.xyzw).xyzw).xxxx)).x;
        r0.x = asuint((sqrt(asfloat(r0.xxxx)))).x;
        precise float4 fxo_shader_fxo_precise_5595 = float4(1.0f, 1.0f, 1.0f, 1.0f) / asfloat(r0.xxxx);
        r0.x = asuint((fxo_shader_fxo_precise_5595)).x;
        precise float4 fxo_shader_fxo_precise_5735 = asfloat(r0.xxxx) * asfloat(r2.xyzw);
        r2.xyzw = asuint((fxo_shader_fxo_precise_5735)).xyzw;
        precise float4 fxo_shader_fxo_precise_5867 = asfloat(r0.zwyz) * asfloat(r2.xyzx);
        r3.xyz = asuint((fxo_shader_fxo_precise_5867)).xyz;
        precise float4 fxo_shader_fxo_precise_5997 = mad(asfloat(r2.zxyz), asfloat(r0.wyzw), (-asfloat(r3.xyzx)));
        r3.xyz = asuint((fxo_shader_fxo_precise_5997)).xyz;
        precise float4 fxo_shader_fxo_precise_6152 = mad(asfloat(r0.yzwy), asfloat(r2.wwww), asfloat(r3.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_6152)).xyz;
        precise float4 fxo_shader_fxo_precise_6304 = asfloat(r0.xyzx) * asfloat(r2.zxyz);
        r3.xyz = asuint((fxo_shader_fxo_precise_6304)).xyz;
        precise float4 fxo_shader_fxo_precise_6434 = mad(asfloat(r2.yzxy), asfloat(r0.yzxy), (-asfloat(r3.xyzx)));
        r0.xyz = asuint((fxo_shader_fxo_precise_6434)).xyz;
        precise float4 fxo_shader_fxo_precise_6589 = mad(asfloat(r0.xyzx), float4(2.0f, 2.0f, 2.0f, 0.0f), v0.xyzx);
        r0.xyz = asuint((fxo_shader_fxo_precise_6589)).xyz;
        precise float4 fxo_shader_fxo_precise_6746 = mad(asfloat(r1.yzwy), float4(0.01f, 0.01f, 0.01f, 0.0f), asfloat(r0.xyzx));
        r0.xyz = asuint((fxo_shader_fxo_precise_6746)).xyz;
        precise float4 fxo_shader_fxo_precise_6912 = asfloat(r0.yyyy) * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
        r1.xyz = asuint((fxo_shader_fxo_precise_6912)).xyz;
        precise float4 fxo_shader_fxo_precise_7097 = mad(asfloat(r0.xxxx), float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyxz, asfloat(r1.xyxz));
        r0.xyw = asuint((fxo_shader_fxo_precise_7097)).xyw;
        precise float4 fxo_shader_fxo_precise_7304 = mad(asfloat(r0.zzzz), float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r0.xywx));
        r0.xyz = asuint((fxo_shader_fxo_precise_7304)).xyz;
        precise float4 fxo_shader_fxo_precise_7511 = asfloat(r0.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
        r0.xyz = asuint((fxo_shader_fxo_precise_7511)).xyz;
        precise float4 fxo_shader_fxo_precise_7696 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
        r1.xyzw = asuint((fxo_shader_fxo_precise_7696)).xyzw;
        precise float4 fxo_shader_fxo_precise_7907 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r1.xyzw));
        r1.xyzw = asuint((fxo_shader_fxo_precise_7907)).xyzw;
        precise float4 fxo_shader_fxo_precise_8140 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r1.xyzw));
        if (fxo_selection0 == 0) {
            r0.xyzw = asuint((fxo_shader_fxo_precise_8140)).xyzw;
            precise float4 fxo_shader_fxo_precise_8373 = asfloat(r0.zxyw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).zxyw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_8373)).xyzw;
            r1.xyz = asuint((asfloat(r0.yzwy))).xyz;
        }
        else if (fxo_selection0 == 1 || fxo_selection0 == 2) {
            r0.xyzw = asuint((fxo_shader_fxo_precise_8140)).xyzw;
            precise float4 fxo_shader_fxo_precise_8373 = asfloat(r0.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_8373)).xyzw;
        }
        else {
            r1.xyzw = asuint((fxo_shader_fxo_precise_8140)).xyzw;
            precise float4 fxo_shader_fxo_precise_8373 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_8373)).xyzw;
        }
    }
    else {
        if (fxo_selection0 == 0) {
            precise float4 fxo_shader_fxo_precise_8650 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_8650)).xyz;
            precise float4 fxo_shader_fxo_precise_8826 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_8826)).xyz;
            precise float4 fxo_shader_fxo_precise_9024 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_9024)).xyz;
            precise float4 fxo_shader_fxo_precise_9222 = asfloat(r2.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_9222)).xyz;
            precise float4 fxo_shader_fxo_precise_9407 = asfloat(r2.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r3.xyzw = asuint((fxo_shader_fxo_precise_9407)).xyzw;
            precise float4 fxo_shader_fxo_precise_9618 = mad(asfloat(r2.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r3.xyzw));
            r3.xyzw = asuint((fxo_shader_fxo_precise_9618)).xyzw;
            precise float4 fxo_shader_fxo_precise_9851 = mad(asfloat(r2.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r3.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_9851)).xyzw;
            precise float4 fxo_shader_fxo_precise_10084 = asfloat(r2.zxyw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).zxyw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_10084)).xyzw;
            r1.xyz = asuint((asfloat(r0.yzwy))).xyz;
        }
        else if (fxo_selection0 == 1 || fxo_selection0 == 2) {
            precise float4 fxo_shader_fxo_precise_8601 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_8601)).xyz;
            precise float4 fxo_shader_fxo_precise_8777 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_8777)).xyz;
            precise float4 fxo_shader_fxo_precise_8975 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r1.xyzx));
            r1.xyz = asuint((fxo_shader_fxo_precise_8975)).xyz;
            precise float4 fxo_shader_fxo_precise_9173 = asfloat(r1.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r1.xyz = asuint((fxo_shader_fxo_precise_9173)).xyz;
            precise float4 fxo_shader_fxo_precise_9358 = asfloat(r1.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_9358)).xyzw;
            precise float4 fxo_shader_fxo_precise_9569 = mad(asfloat(r1.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_9569)).xyzw;
            precise float4 fxo_shader_fxo_precise_9802 = mad(asfloat(r1.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r1.xyzw = asuint((fxo_shader_fxo_precise_9802)).xyzw;
            precise float4 fxo_shader_fxo_precise_10035 = asfloat(r1.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r0.xyzw = asuint((fxo_shader_fxo_precise_10035)).xyzw;
        }
        else {
            precise float4 fxo_shader_fxo_precise_8601 = v0.yyyy * float4(g_world[1][0], g_world[1][1], g_world[1][2], g_world[1][3]).xyzx;
            r2.xyz = asuint((fxo_shader_fxo_precise_8601)).xyz;
            precise float4 fxo_shader_fxo_precise_8777 = mad(v0.xxxx, float4(g_world[0][0], g_world[0][1], g_world[0][2], g_world[0][3]).xyzx, asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_8777)).xyz;
            precise float4 fxo_shader_fxo_precise_8975 = mad(v0.zzzz, float4(g_world[2][0], g_world[2][1], g_world[2][2], g_world[2][3]).xyzx, asfloat(r2.xyzx));
            r2.xyz = asuint((fxo_shader_fxo_precise_8975)).xyz;
            precise float4 fxo_shader_fxo_precise_9173 = asfloat(r2.xyzx) + float4(g_world[3][0], g_world[3][1], g_world[3][2], g_world[3][3]).xyzx;
            r0.xyz = asuint((fxo_shader_fxo_precise_9173)).xyz;
            precise float4 fxo_shader_fxo_precise_9358 = asfloat(r0.yyyy) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]).xyzw;
            r2.xyzw = asuint((fxo_shader_fxo_precise_9358)).xyzw;
            precise float4 fxo_shader_fxo_precise_9569 = mad(asfloat(r0.xxxx), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_9569)).xyzw;
            precise float4 fxo_shader_fxo_precise_9802 = mad(asfloat(r0.zzzz), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]).xyzw, asfloat(r2.xyzw));
            r2.xyzw = asuint((fxo_shader_fxo_precise_9802)).xyzw;
            precise float4 fxo_shader_fxo_precise_10035 = asfloat(r2.xyzw) + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]).xyzw;
            r1.xyzw = asuint((fxo_shader_fxo_precise_10035)).xyzw;
        }
    }
    if (fxo_selection0 == 0) {
        precise float4 fxo_shader_fxo_precise_10352 = float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx;
        r0.z = asuint((fxo_shader_fxo_precise_10352)).z;
        precise float4 fxo_shader_fxo_precise_10550 = mad(asfloat(r0.zzzz), asfloat(r1.zzzz), asfloat(r0.xxxx));
        r1.w = asuint((fxo_shader_fxo_precise_10550)).w;
        o0.xyzw = (asfloat(r1.xywz)).xyzw;
    }
    else if (fxo_selection0 == 1 || fxo_selection0 == 2) {
        o0.xyzw = (asfloat(r0.xyzw)).xyzw;
    }
    else {
        precise float4 fxo_shader_fxo_precise_10254 = asfloat(r0.yyyy) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx;
        r2.xyz = asuint((fxo_shader_fxo_precise_10254)).xyz;
        precise float4 fxo_shader_fxo_precise_10469 = mad(asfloat(r0.xxxx), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(r2.xyxz));
        r0.xyw = asuint((fxo_shader_fxo_precise_10469)).xyw;
        precise float4 fxo_shader_fxo_precise_10706 = mad(asfloat(r0.zzzz), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(r0.xywx));
        r0.xyz = asuint((fxo_shader_fxo_precise_10706)).xyz;
        precise float4 fxo_shader_fxo_precise_10943 = asfloat(r0.xyzx) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx;
        o2.xyz = (fxo_shader_fxo_precise_10943).xyz;
        o0.xyzw = (asfloat(r1.xyzw)).xyzw;
    }
    o1.xy = (v2.xyxx).xy;
    o1.zw = (v3.xxxy).zw;
    if (fxo_selection0 == 0) {
        r0.y = asuint(((0.0f).xxxx)).y;
        o2.xyzw = (asfloat(r0.yyyx)).xyzw;
    }
    else if (fxo_selection0 == 1 || fxo_selection0 == 2) {
        o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
        o2.w = (asfloat(r0.zzzz)).w;
    }
    else {
        o2.w = (asfloat(r1.zzzz)).w;
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xyzw;
    output.texcoord1 = o2.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input, uniform bool fxo_selection0, uniform bool fxo_selection1, uniform int fxo_selection2)
{
    PS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 v2 = 0;
    float4 o0 = 0;
    if (fxo_selection2 == 0 || fxo_selection2 == 1) {
        if (fxo_selection1 == true) {
            uint4 r0 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xyzw = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(0.0078125f, 0.0078125f, 0.0f, 0.0f);
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xyzw = asuint((tex2Dlod(g_ditherTextureSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((max(asfloat(r0.xxxx), (1e-04f).xxxx))).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (0.9999f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_348 = mad(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).xxxx, (0.01f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_348)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
        }
    }
    else if (fxo_selection2 == 2) {
        if (fxo_selection1 == true) {
            uint4 r0 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xyzw = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(0.0078125f, 0.0078125f, 0.0f, 0.0f);
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xyzw = asuint((tex2Dlod(g_ditherTextureSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((max(asfloat(r0.xxxx), (1e-04f).xxxx))).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (0.9999f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_348 = mad(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).xxxx, (0.01f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_348)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
        else {
            uint4 r0 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
    }
    else {
        if (fxo_selection1 == true) {
            uint4 r0 = 0u;
            uint4 r1 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xyzw = input.texcoord1;

            precise float4 fxo_shader_fxo_precise_0 = v0.xyxx * float4(0.0078125f, 0.0078125f, 0.0f, 0.0f);
            r0.xy = asuint((fxo_shader_fxo_precise_0)).xy;
            r0.xyzw = asuint((tex2Dlod(g_ditherTextureSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((max(asfloat(r0.xxxx), (1e-04f).xxxx))).x;
            r0.x = asuint((min(asfloat(r0.xxxx), (0.9999f).xxxx))).x;
            precise float4 fxo_shader_fxo_precise_348 = mad(float4(g_ditherCoeff, asfloat(alphaReference), asfloat(g_PixelShaderMode), asfloat(g_VATmode)).xxxx, (0.01f).xxxx, (-asfloat(r0.xxxx)));
            r0.x = asuint((fxo_shader_fxo_precise_348)).x;
            r0.x = asuint((asfloat((asfloat(r0.xxxx) < (0.0f).xxxx) ? 0xffffffffu : 0u))).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.xyzw = asuint((tex2Dlod(g_asmIndexSampler, float4(v2.xyxx.xy, 0.0f, (2.0f).xxxx.x)).xyzw)).xyzw;
            r1.x = asuint((floor(abs(asfloat(r0.wwww))))).x;
            precise float4 fxo_shader_fxo_precise_875 = asfloat(r1.xxxx) * float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_875)).xy;
            precise float4 fxo_shader_fxo_precise_1048 = mad(asfloat(r1.xyxx), v2.xyxx, asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_1048)).xy;
            precise float4 fxo_shader_fxo_precise_1181 = asfloat(r0.zzzz) + v2.zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_1181)).z;
            precise float4 fxo_shader_fxo_precise_1290 = mad(float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx, float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_1290)).xy;
            r1.xyzw = asuint((tex2Dlod(g_asmDemSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((asfloat(((0.0f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_1697 = asfloat(r1.xxxx) + (0.004f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_1697)).y;
            r0.y = asuint((asfloat((asfloat(r0.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
        else {
            uint4 r0 = 0u;
            uint4 r1 = 0u;

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xyzw = input.texcoord1;

            r0.xyzw = asuint((tex2Dlod(g_asmIndexSampler, float4(v2.xyxx.xy, 0.0f, (2.0f).xxxx.x)).xyzw)).xyzw;
            r1.x = asuint((floor(abs(asfloat(r0.wwww))))).x;
            precise float4 fxo_shader_fxo_precise_156 = asfloat(r1.xxxx) * float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx;
            r1.xy = asuint((fxo_shader_fxo_precise_156)).xy;
            precise float4 fxo_shader_fxo_precise_329 = mad(asfloat(r1.xyxx), v2.xyxx, asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_329)).xy;
            precise float4 fxo_shader_fxo_precise_460 = asfloat(r0.zzzz) + v2.zzzz;
            r0.z = asuint((fxo_shader_fxo_precise_460)).z;
            precise float4 fxo_shader_fxo_precise_567 = mad(float4(g_asmParams.x, g_asmParams.y, g_asmParams.z, g_asmParams.w).xyxx, float4(0.5f, 0.5f, 0.0f, 0.0f), asfloat(r0.xyxx));
            r0.xy = asuint((fxo_shader_fxo_precise_567)).xy;
            r1.xyzw = asuint((tex2Dlod(g_asmDemSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw)).xyzw;
            r0.x = asuint((asfloat(((0.0f).xxxx < asfloat(r0.wwww)) ? 0xffffffffu : 0u))).x;
            precise float4 fxo_shader_fxo_precise_966 = asfloat(r1.xxxx) + (0.004f).xxxx;
            r0.y = asuint((fxo_shader_fxo_precise_966)).y;
            r0.y = asuint((asfloat((asfloat(r0.zzzz) < asfloat(r0.yyyy)) ? 0xffffffffu : 0u))).y;
            r0.x = (r0.yyyy & r0.xxxx).x;
            if (asuint((asfloat(r0.xxxx)).x) != 0u) {
                discard;
            }
            r0.x = asuint((ddx(v2.wwww))).x;
            r0.y = asuint((ddy(v2.wwww))).y;
            r0.x = asuint((((abs(asfloat(r0.yyyy)) >= abs(asfloat(r0.xxxx)) || isnan(abs(asfloat(r0.xxxx)))) ? abs(asfloat(r0.yyyy)) : abs(asfloat(r0.xxxx))))).x;
            o0.xyzw = (min(asfloat(r0.xxxx), float4(1.0f, 1.0f, 1.0f, 1.0f))).xyzw;
        }
    }
    if (fxo_selection2 == 0 || fxo_selection2 == 1) {
        if (fxo_selection1 == false) {

            v0.xyzw = input.sv_position0;
            v1.xyzw = input.texcoord0;
            v2.xyzw = input.texcoord1;
        }
        o0.xyzw = (v2.wwww).xyzw;
    }
    output.sv_target0 = o0.xyzw;
    return output;
}

technique Color < int renderType = 0; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 1; >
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
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
            FillMode = ((g_useWireFrame) ? WIREFRAME : SOLID);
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
            ColorWriteMask3 = ((g_writeGBufferVelocity) ? ALL : NONE);
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique Shadow < int renderType = 1; int channelType = 0; int skinned = 0; int instanced = 0; int dualUV = 1; >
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
            SlopeScaledDepthBias = ((g_useSlopeScaledDepthBias) ? 2.0 : 0.0);
            DepthFunc = ((g_reverseDepthEnable) ? GEQUAL : LEQUAL);
            CullMode = ((doubleSided) ? NONE : CCW);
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

