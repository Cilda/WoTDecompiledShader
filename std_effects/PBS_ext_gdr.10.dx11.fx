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

ubuffer CurrentDataParams
{
    uint g_currentHashOffset;
    uint g_currentTask;
    uint g_currentTaskCount;
    uint g_currentTechnique;
    uint g_instanceCount;
    uint g_subMeshCount;
    uint2 g_padding;
    float4 g_lodThresholds;
    float4 g_lodDistancesSquared;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_tankSize < bool exposed = true; string xName = "Tank Size Min"; string yName = "Tank Size Max"; string zName = "Tank Size Offset"; string groupName = "Dirt Settings"; float4 range = {0, 100, 0.01, 2}; > = float4(0.0, 1.9, 0.5, 0.0);
float4 g_dirtWetParams < bool exposed = true; string xName = "Wet Dirt Level Start"; string yName = "Wet Dirt Level End"; string zName = "Wet Level"; string wName = "Wet Strength"; string groupName = "Dirt Settings"; > = float4(0.0, 0.0, 0.0, 1.0);
float g_waterLevelWS < bool exposed = true; string name = "Water level WS"; string groupName = "Dirt Settings"; > = -1000.0;
uint g_ldsGroupCount;
uint g_ldsGlobalStartOffset;
uint g_scanBuffer[512];
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
bool g_applyScreenSpaceMorphing < bool exposed = true; string name = "Apply screen space morphing"; string desc = "Apply screen space morphing for lod transition"; string groupName = "Material Settings.Params"; > = true;
bool g_enableTransmission < bool exposed = true; string name = "Use Transmission"; string groupName = "Material Settings.Params"; >;
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;
float4 g_tintColor < bool exposed = true; string name = "Tint Color"; string groupName = "Material Settings.Shading"; string control = "ColorPicker"; string alphaMode = "None"; > = float4(1.0, 1.0, 1.0, 1.0);
bool g_useTintColor < bool exposed = true; string name = "Tint Color Enable"; string groupName = "Material Settings.Shading"; >;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection bool g_canWriteToEmissive : CanWriteToEmissive = false : [true, false];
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
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection int g_vertexColorMode < bool exposed = true; string name = "Vertex color mode"; string desc = "Vertex color mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Disabled', 0);
('Vertex animation deferred', 1);
('Height based alpha test', 2);
('Vertex AO', 3);
('Vertex animation forward and deferred', 4);"; > = 0 : [0, 1, 2, 3, 4];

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
StructuredBuffer g_debugDrawCommandsStatic;
StructuredBuffer g_drawHashesHashMap;
ByteAddressBuffer g_globalVertexBuffer;
ByteAddressBuffer g_globalColorBuffer;
ByteAddressBuffer g_meshletTriangles;
StructuredBuffer g_cullingParams;
struct fxo_structured_element_152 { uint words[38]; };
StructuredBuffer<fxo_structured_element_152> g_instanceParams;
StructuredBuffer g_meshParams;
StructuredBuffer g_subMeshes;
StructuredBuffer g_meshlets;
struct fxo_structured_element_216 { uint words[54]; };
StructuredBuffer<fxo_structured_element_216> g_packedMaterialsBase;
struct fxo_structured_element_360 { uint words[90]; };
StructuredBuffer<fxo_structured_element_360> g_packedMaterialsCold;
struct fxo_structured_element_52 { uint words[13]; };
StructuredBuffer<fxo_structured_element_52> g_packedMaterialsHot;
StructuredBuffer g_visibleSubMeshesSRV;
struct fxo_structured_element_32 { uint words[8]; };
StructuredBuffer<fxo_structured_element_32> g_visibleMeshlets;
StructuredBuffer<uint> g_hashCountsAndOffsetsSRV;
StructuredBuffer g_countersSRV;
StructuredBuffer g_materialManifest;
Texture2D g_dirtTexture;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
RWBuffer g_gpuDebugIndirectArgs;
RWStructuredBuffer g_debugDrawCommands;
RWStructuredBuffer g_visibleSubMeshesUAV;
RWStructuredBuffer g_visibleMeshletsUAV;
RWBuffer g_indirectDrawArgs;
RWBuffer g_indirectArgsMeshlets;
RWBuffer g_indirectArgsSubMeshes;
RWStructuredBuffer g_hashCountsAndOffsetsUAV;
RWStructuredBuffer g_countersUAV;

SamplerState SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_visTunnelObjectsSampler = sampler_state
{
    Texture = g_visTunnelObjectsTex;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_POSITION0;
    float3 normal0 : NORMAL0;
    uint3 texcoord1 : TEXCOORD1;
    uint texcoord2 : TEXCOORD2;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord7 : TEXCOORD7;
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
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    uint texcoord2 : TEXCOORD2;
    uint texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    v0.x = asfloat(input.sv_vertexid0);
    v1.x = asfloat(input.sv_instanceid0);

    uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 3u]))));
        o2.y = (asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((24u).xxxx).x >> 2u) + 0u]))).y;
        uint4 fxo_expr_0 = (fxo_tmp_ssa_s3.xxxx + asuint(v0.xxxx));
        uint4 fxo_expr_1 = (fxo_tmp_ssa_s3.xxxx + asuint(v0.xxxx));
        uint4 fxo_ssa_134_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x, asint(fxo_expr_1).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_145_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x, asint(fxo_expr_0).x) & (4294967292u).xxxx).z)).x)).xxxx));
        uint4 fxo_ssa_154_0 = (uint4(fxo_ssa_145_0.z, fxo_ssa_145_0.z, fxo_ssa_145_0.z, fxo_ssa_145_0.z) >> (uint4(fxo_ssa_134_0.x, fxo_ssa_134_0.x, fxo_ssa_134_0.x, fxo_ssa_134_0.x) & 31u));
        uint fxo_expr_2 = fxo_ssa_154_0.x;
        uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
        uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
        uint4 fxo_ssa_177_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzw));
        uint4 fxo_expr_5 = uint4(fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x, fxo_expr_4.x);
        int4 fxo_expr_6 = (fxo_expr_5 * (24u).xxxx);
        uint fxo_tmp_expr_s14 = fxo_tmp_ssa_s2.y;
        uint4 fxo_tmp_expr_s15 = uint4(fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14, fxo_tmp_expr_s14);
        int4 fxo_expr_9 = (fxo_expr_6 + fxo_tmp_expr_s15);
        o3.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s17 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s18 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s19 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s3.xyzw.yyyy).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s21 = asuint(((1.0f).xxxx));
        uint4 fxo_ssa_276_0 = asuint((dot(asfloat(uint4(fxo_ssa_177_0.x, fxo_ssa_177_0.y, fxo_ssa_177_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.z, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s20.y, fxo_tmp_ssa_s17.y)).xyzw).xxxx));
        precise float4 fxo_precise_283 = (asfloat(uint4(fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y, fxo_ssa_276_0.y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint4 fxo_ssa_321_0 = asuint((dot(asfloat(uint4(fxo_ssa_177_0.x, fxo_ssa_177_0.y, fxo_ssa_177_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.y, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s20.x, fxo_tmp_ssa_s17.x)).xyzw).xxxx));
        precise float4 fxo_precise_328 = mad(asfloat(uint4(fxo_ssa_321_0.x, fxo_ssa_321_0.x, fxo_ssa_321_0.x, fxo_ssa_321_0.x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_283);
        uint4 fxo_ssa_338_0 = asuint((dot(asfloat(uint4(fxo_ssa_177_0.x, fxo_ssa_177_0.y, fxo_ssa_177_0.z, fxo_tmp_ssa_s21.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s18.x, fxo_tmp_ssa_s19.z, fxo_tmp_ssa_s20.z, fxo_tmp_ssa_s17.z)).xyzw).xxxx));
        precise float4 fxo_precise_345 = mad(asfloat(uint4(fxo_ssa_338_0.z, fxo_ssa_338_0.z, fxo_ssa_338_0.z, fxo_ssa_338_0.z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_328);
        r0.xyz = fxo_ssa_177_0.xyz;
        r0.w = fxo_tmp_ssa_s21.w;
        r1.xyzw = fxo_tmp_ssa_s3.xyzw;
        r2.xyz = fxo_tmp_ssa_s17.xyz;
        r2.w = fxo_ssa_177_0.w;
        r3.x = fxo_tmp_ssa_s18.z;
        r3.y = fxo_tmp_ssa_s19.x;
        r3.z = fxo_tmp_ssa_s20.y;
        r3.w = fxo_tmp_ssa_s17.y;
        r4.x = fxo_tmp_ssa_s18.x;
        r4.y = fxo_tmp_ssa_s19.z;
        r4.z = fxo_tmp_ssa_s20.z;
        r4.w = fxo_tmp_ssa_s17.z;
        r5.x = fxo_tmp_ssa_s18.y;
        r5.y = fxo_tmp_ssa_s19.y;
        r5.z = fxo_tmp_ssa_s20.x;
        r5.w = fxo_tmp_ssa_s17.x;
        r6.xyzw = asuint(fxo_precise_345).xyzw;
        r7.x = fxo_ssa_321_0.x;
        r7.y = fxo_ssa_276_0.y;
        r7.z = fxo_ssa_338_0.z;
        r8.xyzw = asuint(fxo_precise_283).xyzw;
    }
    else {
        uint4 fxo_tmp_ssa_s68 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
        uint4 fxo_tmp_ssa_s69 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_expr_0 = (fxo_tmp_ssa_s68.zzzz + asuint(v0.xxxx));
        uint4 fxo_expr_1 = (fxo_tmp_ssa_s68.zzzz + asuint(v0.xxxx));
        uint4 fxo_ssa_130_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).w, asint(fxo_expr_1).w, asint(fxo_expr_1).w, asint(fxo_expr_1).w)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_141_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w, asint(fxo_expr_0).w) & (4294967292u).xxxx).z)).x)).xxxx));
        uint4 fxo_ssa_150_0 = (uint4(fxo_ssa_141_0.z, fxo_ssa_141_0.z, fxo_ssa_141_0.z, fxo_ssa_141_0.z) >> (uint4(fxo_ssa_130_0.w, fxo_ssa_130_0.w, fxo_ssa_130_0.w, fxo_ssa_130_0.w) & 31u));
        uint4 fxo_ssa_164_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u))) | ((asuint(uint4(fxo_ssa_150_0.w, fxo_ssa_150_0.w, fxo_ssa_150_0.w, fxo_ssa_150_0.w)) << (asuint((2u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u)))));
        uint4 fxo_ssa_182_0 = asuint((asfloat(g_globalColorBuffer.Load4(asuint(uint4(asint((uint4(fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w) + uint4(fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y))).w, asint((uint4(fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w) + uint4(fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y))).w, asint((uint4(fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w) + uint4(fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y))).w, asint((uint4(fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w, fxo_ssa_164_0.w) + uint4(fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y, fxo_tmp_ssa_s68.y))).w)).x)).xxxx));
        uint fxo_expr_2 = fxo_ssa_150_0.w;
        uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
        uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
        uint4 fxo_ssa_200_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)).x, ((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)).x, ((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)).x, ((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + uint4(fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x, fxo_tmp_ssa_s68.x)).x)).x)).xyzw));
        uint4 fxo_expr_5 = uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z);
        int4 fxo_expr_6 = (fxo_expr_5 * (24u).xxxx);
        uint fxo_tmp_expr_s82 = fxo_tmp_ssa_s68.x;
        uint4 fxo_tmp_expr_s83 = uint4(fxo_tmp_expr_s82, fxo_tmp_expr_s82, fxo_tmp_expr_s82, fxo_tmp_expr_s82);
        int4 fxo_expr_9 = (fxo_expr_6 + fxo_tmp_expr_s83);
        o3.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x, fxo_expr_9.x) + (16u).xxxx)).x)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s85 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s86 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s87 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s88 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w, fxo_tmp_ssa_s68.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_ssa_294_0 = asuint(((1.0f).xxxx));
        uint4 fxo_ssa_299_0 = asuint((dot(asfloat(uint4(fxo_ssa_200_0.x, fxo_ssa_200_0.y, fxo_ssa_200_0.z, fxo_ssa_294_0.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s85.y, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s88.x)).xyzw).xxxx));
        uint4 fxo_ssa_331_0 = asuint((dot(asfloat(uint4(fxo_ssa_200_0.x, fxo_ssa_200_0.y, fxo_ssa_200_0.z, fxo_ssa_294_0.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s85.x, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s88.y)).xyzw).xxxx));
        uint4 fxo_ssa_343_0 = asuint((dot(asfloat(uint4(fxo_ssa_200_0.x, fxo_ssa_200_0.y, fxo_ssa_200_0.z, fxo_ssa_294_0.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s86.y, fxo_tmp_ssa_s87.z, fxo_tmp_ssa_s88.z)).xyzw).xxxx));
        precise float4 fxo_precise_350 = ((-asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x))) + asfloat(uint4(fxo_ssa_299_0.x, fxo_ssa_331_0.y, fxo_ssa_343_0.z, fxo_ssa_299_0.x)));
        uint4 fxo_ssa_350_0 = asuint((fxo_precise_350));
        uint4 fxo_expr_10 = asuint(fxo_ssa_350_0);
        uint4 fxo_expr_11 = uint4(fxo_expr_10.x, fxo_expr_10.y, fxo_expr_10.z, fxo_expr_10.x);
        float4 fxo_expr_12 = asfloat(fxo_expr_11);
        float4 fxo_expr_13 = dot(fxo_expr_12.xyz, fxo_expr_12.xyz).xxxx;
        uint4 fxo_ssa_365_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_13).w, asuint(fxo_expr_13).w, asuint(fxo_expr_13).w, asuint(fxo_expr_13).w)))));
        float4 fxo_expr_14 = asfloat(fxo_expr_11);
        float4 fxo_expr_15 = dot(fxo_expr_14.xyz, fxo_expr_14.xyz).xxxx;
        uint4 fxo_ssa_370_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w, asuint(fxo_expr_15).w)))));
        precise float4 fxo_precise_375 = (asfloat(uint4(asuint(fxo_ssa_350_0).x, asuint(fxo_ssa_350_0).y, asuint(fxo_ssa_350_0).z, asuint(fxo_ssa_350_0).x)) * asfloat(uint4(fxo_ssa_365_0.w, fxo_ssa_365_0.w, fxo_ssa_365_0.w, fxo_ssa_365_0.w)));
        uint4 fxo_ssa_375_0 = asuint((fxo_precise_375));
        precise float4 fxo_precise_382 = mad(asfloat(uint4(asuint(fxo_ssa_375_0).x, asuint(fxo_ssa_375_0).y, asuint(fxo_ssa_375_0).z, asuint(fxo_ssa_375_0).x)), asfloat(uint4(fxo_ssa_370_0.w, fxo_ssa_370_0.w, fxo_ssa_370_0.w, fxo_ssa_370_0.w)), asfloat(uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x)));
        uint4 fxo_ssa_382_0 = asuint((fxo_precise_382));
        uint4 fxo_ssa_401_0 = ((uint4)((asuint(uint4(fxo_ssa_182_0.w, fxo_ssa_182_0.w, fxo_ssa_182_0.w, fxo_ssa_182_0.w)) >> (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u)))));
        uint4 fxo_ssa_416_0 = asuint((float4(uint4(fxo_ssa_401_0.y, fxo_ssa_401_0.y, fxo_ssa_401_0.z, fxo_ssa_401_0.y))));
        uint4 fxo_tmp_expr_s106 = uint4(fxo_tmp_ssa_s88.x, fxo_tmp_ssa_s88.y, fxo_tmp_ssa_s88.z, fxo_tmp_ssa_s88.x);
        precise float4 fxo_tmp_expr_s107 = dot(asfloat(fxo_tmp_expr_s106).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_precise_421 = mad(asfloat(uint4(fxo_ssa_416_0.z, fxo_ssa_416_0.z, fxo_ssa_416_0.z, fxo_ssa_416_0.z)), (0.003921569f).xxxx, asfloat(uint4(asuint(fxo_tmp_expr_s107).x, asuint(fxo_tmp_expr_s107).x, asuint(fxo_tmp_expr_s107).x, asuint(fxo_tmp_expr_s107).x)));
        uint4 fxo_ssa_421_0 = asuint((fxo_precise_421));
        uint4 fxo_ssa_430_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_382_0).x, asuint(fxo_ssa_382_0).y, asuint(fxo_ssa_382_0).z, asuint(fxo_ssa_382_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y)).xyz).xxxx));
        precise float4 fxo_precise_437 = (asfloat(uint4(fxo_ssa_430_0.x, fxo_ssa_430_0.x, asuint(fxo_ssa_421_0).y, asuint(fxo_ssa_421_0).y)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
        precise float4 fxo_precise_445 = (fxo_precise_437 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_455_0 = asuint((frac(fxo_precise_445)));
        precise float4 fxo_precise_460 = mad(asfloat(fxo_ssa_455_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s115 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s116 = asuint((fxo_tmp_precise_s115));
        precise float4 fxo_precise_483 = mad(fxo_precise_460, asfloat(uint4(asuint(fxo_tmp_ssa_s116).x, asuint(fxo_tmp_ssa_s116).x, asuint(fxo_tmp_ssa_s116).x, asuint(fxo_tmp_ssa_s116).x)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_495_0 = asuint((frac(fxo_precise_483)));
        precise float4 fxo_precise_500 = mad(asfloat(fxo_ssa_495_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_515 = (abs(fxo_precise_500) * abs(fxo_precise_500));
        precise float4 fxo_precise_524 = mad((-abs(fxo_precise_500)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_540 = (fxo_precise_524 * fxo_precise_515);
        precise float4 fxo_precise_547 = (fxo_precise_540.ywyy + fxo_precise_540.xzxx);
        uint4 fxo_ssa_547_0 = asuint((fxo_precise_547));
        uint4 fxo_ssa_554_0 = ((uint4)((asuint(uint4(fxo_ssa_200_0.w, fxo_ssa_200_0.w, fxo_ssa_200_0.w, fxo_ssa_200_0.w)) >> (asuint(uint4(0u, 0u, 8u, 16u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(0u, 0u, 8u, 8u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 0u, 8u, 8u)), 32u) != 0u)))));
        uint fxo_expr_18 = fxo_ssa_200_0.w;
        uint4 fxo_expr_19 = uint4(fxo_expr_18, fxo_expr_18, fxo_expr_18, fxo_expr_18);
        uint4 fxo_expr_20 = (fxo_expr_19 & (255u).xxxx);
        uint4 fxo_ssa_576_0 = asuint((float4(uint4(fxo_expr_20.w, fxo_expr_20.w, fxo_expr_20.w, fxo_expr_20.w))));
        uint4 fxo_ssa_581_0 = asuint((float4(uint4(fxo_ssa_554_0.z, fxo_ssa_554_0.z, fxo_ssa_554_0.w, fxo_ssa_554_0.z))));
        precise float4 fxo_precise_586 = mad(asfloat(uint4(fxo_ssa_576_0.x, fxo_ssa_581_0.y, fxo_ssa_581_0.z, fxo_ssa_576_0.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_ssa_586_0 = asuint((fxo_precise_586));
        uint4 fxo_ssa_601_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_586_0).x, asuint(fxo_ssa_586_0).y, asuint(fxo_ssa_586_0).z, asuint(fxo_ssa_586_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s85.y, fxo_tmp_ssa_s86.x, fxo_tmp_ssa_s87.x, fxo_tmp_ssa_s85.y)).xyz).xxxx));
        uint4 fxo_ssa_608_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_586_0).x, asuint(fxo_ssa_586_0).y, asuint(fxo_ssa_586_0).z, asuint(fxo_ssa_586_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s85.x, fxo_tmp_ssa_s86.z, fxo_tmp_ssa_s87.y, fxo_tmp_ssa_s85.x)).xyz).xxxx));
        uint4 fxo_ssa_615_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_586_0).x, asuint(fxo_ssa_586_0).y, asuint(fxo_ssa_586_0).z, asuint(fxo_ssa_586_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s85.z, fxo_tmp_ssa_s86.y, fxo_tmp_ssa_s87.z, fxo_tmp_ssa_s85.z)).xyz).xxxx));
        uint4 fxo_expr_21 = uint4(fxo_ssa_601_0.x, fxo_ssa_608_0.y, fxo_ssa_615_0.z, fxo_ssa_601_0.x);
        float4 fxo_expr_22 = asfloat(fxo_expr_21);
        float4 fxo_expr_23 = dot(fxo_expr_22.xyz, fxo_expr_22.xyz).xxxx;
        uint4 fxo_ssa_629_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_23).w, asuint(fxo_expr_23).w, asuint(fxo_expr_23).w, asuint(fxo_expr_23).w)))));
        precise float4 fxo_precise_634 = (asfloat(uint4(fxo_ssa_629_0.w, fxo_ssa_629_0.w, fxo_ssa_629_0.w, fxo_ssa_629_0.w)) * asfloat(uint4(fxo_ssa_601_0.x, fxo_ssa_608_0.y, fxo_ssa_615_0.z, fxo_ssa_601_0.x)));
        uint4 fxo_ssa_634_0 = asuint((fxo_precise_634));
        precise float4 fxo_precise_641 = (asfloat(uint4(fxo_ssa_416_0.y, fxo_ssa_416_0.z, fxo_ssa_416_0.y, fxo_ssa_416_0.y)) * float4(0.003921569f, 0.003921569f, 0.0f, 0.0f));
        uint4 fxo_ssa_641_0 = asuint((fxo_precise_641));
        uint4 fxo_tmp_ssa_s144 = asuint((asfloat(uint4(g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x, fxo_tmp_ssa_s69.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 1u]))));
        r0.xyz = fxo_tmp_ssa_s69.xyz;
        r0.w = fxo_ssa_182_0.w;
        r1.xyz = asuint(fxo_ssa_382_0).xyz;
        r1.w = fxo_tmp_ssa_s68.w;
        r2.x = asuint(fxo_tmp_ssa_s116).x;
        r2.y = fxo_tmp_ssa_s144.y;
        r2.z = fxo_ssa_416_0.z;
        r2.w = fxo_tmp_ssa_s144.w;
        r3.xyz = fxo_ssa_200_0.xyz;
        r3.w = fxo_ssa_294_0.w;
        r4.xyz = asuint(fxo_ssa_634_0).xyz;
        r4.w = fxo_ssa_370_0.w;
        r5.xy = asuint(fxo_ssa_641_0).xy;
        r5.z = fxo_ssa_615_0.z;
        r5.w = fxo_ssa_365_0.w;
        r6.x = fxo_tmp_ssa_s85.z;
        r6.y = fxo_tmp_ssa_s86.y;
        r6.z = fxo_tmp_ssa_s87.z;
        r6.w = fxo_tmp_ssa_s88.z;
        r7.xy = asuint(fxo_ssa_547_0).xy;
        r7.zw = fxo_ssa_554_0.zw;
        r8.xyz = asuint(fxo_ssa_586_0).xyz;
        r8.w = asuint(fxo_precise_515).w;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        o4.xyz = (asfloat(r7.xyzx)).xyz;
        precise float4 fxo_tmp_precise_s28 = (asfloat(r6) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        r6.xyzw = asuint(fxo_tmp_precise_s28).xyzw;
        o0.xyzw = (asfloat(r6)).xyzw;
        o4.w = (asfloat(r6.wwww)).w;
        uint4 fxo_tmp_ssa_s29 = ((uint4)((asuint(r2.wwww) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint4 fxo_tmp_expr_s30 = uint4(r2.w, r2.w, r2.w, r2.w);
        uint4 fxo_tmp_expr_s31 = (fxo_tmp_expr_s30 & (255u).xxxx);
        uint4 fxo_tmp_ssa_s32 = asuint((float4(uint4(fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x, fxo_tmp_expr_s31.x))));
        uint4 fxo_tmp_ssa_s33 = asuint((float4(uint4(fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.x, fxo_tmp_ssa_s29.y, fxo_tmp_ssa_s29.x))));
        precise float4 fxo_tmp_precise_s34 = mad(asfloat(uint4(fxo_tmp_ssa_s32.x, fxo_tmp_ssa_s33.y, fxo_tmp_ssa_s33.z, fxo_tmp_ssa_s32.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
        uint4 fxo_expr_12 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_expr_13 = uint4(fxo_expr_12.x, fxo_expr_12.y, fxo_expr_12.z, fxo_expr_12.x);
        float4 fxo_expr_14 = asfloat(fxo_expr_13);
        float4 fxo_expr_15 = dot(fxo_expr_14.xyz, asfloat(r5.xyzx).xyz).xxxx;
        uint4 fxo_expr_16 = asuint(dot(fxo_expr_14.xyz, asfloat(r3.xyzx).xyz).xxxx);
        uint4 fxo_expr_17 = asuint(dot(fxo_expr_14.xyz, asfloat(r4.xyzx).xyz).xxxx);
        uint4 fxo_expr_18 = uint4(asuint(fxo_expr_15).x, fxo_expr_16.y, fxo_expr_17.z, asuint(fxo_expr_15).x);
        float4 fxo_expr_19 = asfloat(fxo_expr_18);
        float4 fxo_expr_20 = dot(fxo_expr_19.xyz, fxo_expr_19.xyz).xxxx;
        uint4 fxo_ssa_453_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_20).x, asuint(fxo_expr_20).x, asuint(fxo_expr_20).x, asuint(fxo_expr_20).x)))));
        uint4 fxo_expr_21 = asuint(fxo_tmp_ssa_s35);
        uint4 fxo_expr_22 = uint4(fxo_expr_21.x, fxo_expr_21.y, fxo_expr_21.z, fxo_expr_21.x);
        uint4 fxo_expr_23 = asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r5.xyzx).xyz).xxxx);
        precise float4 fxo_precise_458 = (asfloat(uint4(fxo_ssa_453_0.x, fxo_ssa_453_0.x, fxo_ssa_453_0.x, fxo_ssa_453_0.x)) * asfloat(uint4(fxo_expr_23.x, asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r3.xyzx).xyz).xxxx).y, asuint(dot(asfloat(fxo_expr_22).xyz, asfloat(r4.xyzx).xyz).xxxx).z, fxo_expr_23.x)));
        o1.xyz = (fxo_precise_458).xyz;
        o2.w = ((0.0f).xxxx).w;
        uint4 fxo_tmp_ssa_s48 = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r5.xyzx).xyz).xxxx);
        r1.x = fxo_ssa_453_0.x;
        r2.xyz = asuint(fxo_tmp_ssa_s35).xyz;
        r5.x = fxo_tmp_ssa_s48.x;
        r5.y = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r3.xyzx).xyz).xxxx).y;
        r5.z = asuint(dot(asfloat(uint4(asuint(fxo_tmp_ssa_s35).x, asuint(fxo_tmp_ssa_s35).y, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).x)).xyz, asfloat(r4.xyzx).xyz).xxxx).z;
        r6.x = fxo_tmp_ssa_s32.x;
        r6.yz = fxo_tmp_ssa_s33.yz;
    }
    else {
        o2.xyz = (asfloat(r0.xzyx)).xyz;
        precise float4 fxo_tmp_precise_s145 = (asfloat(r2.wwww) * asfloat(r5.xxxx));
        uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
        precise float4 fxo_tmp_precise_s147 = (asfloat(r4.xyzx) * asfloat(uint4(asuint(fxo_tmp_ssa_s146).x, asuint(fxo_tmp_ssa_s146).x, asuint(fxo_tmp_ssa_s146).x, asuint(fxo_tmp_ssa_s146).x)));
        uint4 fxo_tmp_ssa_s148 = asuint((fxo_tmp_precise_s147));
        r0.xyz = asuint(fxo_tmp_ssa_s148).xyz;
        o1.xyz = (asfloat(r4.xyzx)).xyz;
        precise float4 fxo_tmp_precise_s149 = mad(asfloat(r7.xxxx), asfloat(r0.xyzx), asfloat(r1.xyzx));
        uint4 fxo_tmp_ssa_s150 = asuint((fxo_tmp_precise_s149));
        uint4 fxo_tmp_ssa_s151 = (r0.wwww >> ((24u).xxxx & 31u));
        uint4 fxo_tmp_ssa_s152 = asuint((float4(uint4(fxo_tmp_ssa_s151.w, fxo_tmp_ssa_s151.w, fxo_tmp_ssa_s151.w, fxo_tmp_ssa_s151.w))));
        precise float4 fxo_tmp_precise_s153 = (asfloat(uint4(fxo_tmp_ssa_s152.w, fxo_tmp_ssa_s152.w, fxo_tmp_ssa_s152.w, fxo_tmp_ssa_s152.w)) * (0.003921569f).xxxx);
        o6.w = (fxo_tmp_precise_s153).w;
        uint fxo_tmp_expr_s154 = (r0.wwww & (255u).xxxx).w;
        uint4 fxo_tmp_ssa_s155 = asuint((float4(uint4(fxo_tmp_expr_s154, fxo_tmp_expr_s154, fxo_tmp_expr_s154, fxo_tmp_expr_s154))));
        precise float4 fxo_tmp_precise_s156 = mad((-asfloat(uint4(fxo_tmp_ssa_s155.w, fxo_tmp_ssa_s155.w, fxo_tmp_ssa_s155.w, fxo_tmp_ssa_s155.w))), (0.003921569f).xxxx, (1.0f).xxxx);
        uint4 fxo_tmp_ssa_s157 = asuint((fxo_tmp_precise_s156));
        precise float4 fxo_tmp_precise_s158 = (asfloat(uint4(fxo_tmp_ssa_s155.w, fxo_tmp_ssa_s155.w, fxo_tmp_ssa_s155.w, fxo_tmp_ssa_s155.w)) * (0.003921569f).xxxx);
        uint4 fxo_tmp_ssa_s159 = asuint((fxo_tmp_precise_s158));
        r0.w = fxo_tmp_ssa_s155.w;
        r1.xyz = asuint(fxo_tmp_ssa_s150).xyz;
        r2.w = asuint(fxo_tmp_ssa_s157).w;
        r5.z = asuint(fxo_tmp_ssa_s159).z;
        o6.xyz = (asfloat(r5.xyzx)).xyz;
        precise float4 fxo_tmp_precise_s160 = (asfloat(r2.wwww) * asfloat(r7.yyyy));
        uint4 fxo_tmp_ssa_s161 = asuint((fxo_tmp_precise_s160));
        uint4 fxo_tmp_ssa_s162 = asuint((float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx));
        uint4 fxo_ssa_761_0 = asuint(((1.0f).xxxx));
        precise float4 fxo_precise_766 = (asfloat(uint4(asuint(fxo_tmp_ssa_s161).w, asuint(fxo_tmp_ssa_s161).w, asuint(fxo_tmp_ssa_s161).w, asuint(fxo_tmp_ssa_s161).w)) * asfloat(uint4(fxo_tmp_ssa_s162.x, fxo_ssa_761_0.y, fxo_tmp_ssa_s162.z, fxo_tmp_ssa_s162.x)));
        uint4 fxo_ssa_766_0 = asuint((fxo_precise_766));
        precise float4 fxo_precise_773 = mad(asfloat(uint4(asuint(fxo_ssa_766_0).x, asuint(fxo_ssa_766_0).y, asuint(fxo_ssa_766_0).z, asuint(fxo_ssa_766_0).x)), asfloat(r2.yyyy), asfloat(r1.xyzx));
        uint4 fxo_ssa_773_0 = asuint((fxo_precise_773));
        precise float4 fxo_precise_782 = (asfloat(uint4(asuint(fxo_ssa_773_0).y, asuint(fxo_ssa_773_0).y, asuint(fxo_ssa_773_0).y, asuint(fxo_ssa_773_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_790 = mad(asfloat(uint4(asuint(fxo_ssa_773_0).x, asuint(fxo_ssa_773_0).x, asuint(fxo_ssa_773_0).x, asuint(fxo_ssa_773_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_782);
        precise float4 fxo_precise_800 = mad(asfloat(uint4(asuint(fxo_ssa_773_0).z, asuint(fxo_ssa_773_0).z, asuint(fxo_ssa_773_0).z, asuint(fxo_ssa_773_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_790);
        r0.w = asuint(fxo_tmp_ssa_s161).w;
        r1.xyz = asuint(fxo_ssa_773_0).xyz;
        r4.x = fxo_tmp_ssa_s162.x;
        r4.y = fxo_ssa_761_0.y;
        r4.z = fxo_tmp_ssa_s162.z;
        r5.xyzw = asuint(fxo_precise_800).xyzw;
        o4.xyz = (asfloat(r1.xyzx)).xyz;
        precise float4 fxo_tmp_precise_s170 = (asfloat(r5) + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        r5.xyzw = asuint(fxo_tmp_precise_s170).xyzw;
        o0.xyzw = (asfloat(r5)).xyzw;
        o4.w = (asfloat(r5.wwww)).w;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        o2.xz = (asfloat(r1.zzwz)).xz;
        uint4 fxo_tmp_ssa_s49 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((64u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s50 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((80u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s51 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.yyyy).x].words[(asuint((96u).xxxx).x >> 2u) + 2u]))));
        uint4 fxo_tmp_ssa_s52 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(r1.y, r1.y, r1.y, r1.y)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_expr_s53 = uint4(fxo_tmp_ssa_s49.z, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s52.y);
        precise float4 fxo_tmp_expr_s54 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s53).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s55 = (asfloat(uint4(asuint(fxo_tmp_expr_s54).y, asuint(fxo_tmp_expr_s54).y, asuint(fxo_tmp_expr_s54).y, asuint(fxo_tmp_expr_s54).y)) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
        uint4 fxo_tmp_ssa_s56 = asuint((fxo_tmp_precise_s55));
        uint4 fxo_tmp_expr_s57 = uint4(fxo_tmp_ssa_s49.y, fxo_tmp_ssa_s50.y, fxo_tmp_ssa_s51.x, fxo_tmp_ssa_s52.x);
        precise float4 fxo_tmp_expr_s58 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s57).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s59 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s58).x, asuint(fxo_tmp_expr_s58).x, asuint(fxo_tmp_expr_s58).x, asuint(fxo_tmp_expr_s58).x)), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s56).x, asuint(fxo_tmp_ssa_s56).y, asuint(fxo_tmp_ssa_s56).z, asuint(fxo_tmp_ssa_s56).x)));
        uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
        uint4 fxo_tmp_expr_s61 = uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s50.z, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s52.z);
        precise float4 fxo_tmp_expr_s62 = dot(asfloat(r0).xyzw, asfloat(fxo_tmp_expr_s61).xyzw).xxxx;
        precise float4 fxo_tmp_precise_s63 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s62).x, asuint(fxo_tmp_expr_s62).x, asuint(fxo_tmp_expr_s62).x, asuint(fxo_tmp_expr_s62).x)), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(uint4(asuint(fxo_tmp_ssa_s60).x, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).x)));
        uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
        precise float4 fxo_tmp_precise_s65 = (asfloat(uint4(asuint(fxo_tmp_ssa_s64).x, asuint(fxo_tmp_ssa_s64).y, asuint(fxo_tmp_ssa_s64).z, asuint(fxo_tmp_ssa_s64).x)) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
        o5.xyz = (fxo_tmp_precise_s65).xyz;
        o5.w = ((1.0f).xxxx).w;
        o6.xyzw = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyzw;
        uint4 fxo_tmp_ssa_s66 = asuint(dot(asfloat(r0).xyzw, asfloat(uint4(fxo_tmp_ssa_s49.x, fxo_tmp_ssa_s50.z, fxo_tmp_ssa_s51.w, fxo_tmp_ssa_s52.z)).xyzw).xxxx);
        uint4 fxo_tmp_ssa_s67 = asuint(dot(asfloat(r0).xyzw, asfloat(uint4(fxo_tmp_ssa_s49.z, fxo_tmp_ssa_s50.x, fxo_tmp_ssa_s51.z, fxo_tmp_ssa_s52.y)).xyzw).xxxx);
        r0.xyz = asuint(fxo_tmp_ssa_s64).xyz;
        r1.x = fxo_tmp_ssa_s66.x;
        r1.y = fxo_tmp_ssa_s67.y;
        r1.zw = fxo_tmp_ssa_s51.zw;
        r2.x = fxo_tmp_ssa_s49.x;
        r2.y = fxo_tmp_ssa_s50.z;
        r2.z = fxo_tmp_ssa_s51.w;
        r2.w = fxo_tmp_ssa_s52.z;
        r3.xyz = asuint(fxo_tmp_ssa_s56).xyz;
        r3.w = fxo_tmp_ssa_s52.y;
        r4.x = fxo_tmp_ssa_s49.y;
        r4.y = fxo_tmp_ssa_s50.y;
        r4.z = fxo_tmp_ssa_s51.x;
        r4.w = fxo_tmp_ssa_s52.x;
        r5.xyz = fxo_tmp_ssa_s52.xyz;
    }
    else {
        o2.w = ((0.0f).xxxx).w;
        uint4 fxo_tmp_ssa_s171 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.wwww).x].words[(asuint((64u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((64u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((64u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((64u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s172 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.wwww).x].words[(asuint((80u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((80u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((80u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((80u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s173 = asuint((asfloat(uint4(g_instanceParams[asuint(r1.wwww).x].words[(asuint((96u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((96u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((96u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(r1.wwww).x].words[(asuint((96u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s174 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(r1.w, r1.w, r1.w, r1.w)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(r1.w, r1.w, r1.w, r1.w)).x].words[(asuint((112u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(r1.w, r1.w, r1.w, r1.w)).x].words[(asuint((112u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(r1.w, r1.w, r1.w, r1.w)).x].words[(asuint((112u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_expr_s175 = uint4(fxo_tmp_ssa_s171.y, fxo_tmp_ssa_s172.x, fxo_tmp_ssa_s173.x, fxo_tmp_ssa_s174.x);
        uint4 fxo_tmp_expr_s176 = asuint(dot(asfloat(r3).xyzw, asfloat(fxo_tmp_expr_s175).xyzw).xxxx);
        precise float4 fxo_tmp_precise_s177 = ((-asfloat(uint4(fxo_tmp_ssa_s174.x, fxo_tmp_ssa_s174.y, fxo_tmp_ssa_s174.z, fxo_tmp_ssa_s174.x))) + asfloat(uint4(fxo_tmp_expr_s176.x, asuint(dot(asfloat(r3).xyzw, asfloat(uint4(fxo_tmp_ssa_s171.x, fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s173.y, fxo_tmp_ssa_s174.y)).xyzw).xxxx).y, asuint(dot(asfloat(r3).xyzw, asfloat(uint4(fxo_tmp_ssa_s171.z, fxo_tmp_ssa_s172.y, fxo_tmp_ssa_s173.z, fxo_tmp_ssa_s174.z)).xyzw).xxxx).z, fxo_tmp_expr_s176.x)));
        uint4 fxo_tmp_ssa_s178 = asuint((fxo_tmp_precise_s177));
        uint4 fxo_tmp_expr_s179 = asuint(fxo_tmp_ssa_s178);
        uint4 fxo_tmp_expr_s180 = uint4(fxo_tmp_expr_s179.x, fxo_tmp_expr_s179.y, fxo_tmp_expr_s179.z, fxo_tmp_expr_s179.x);
        float4 fxo_expr_29 = asfloat(fxo_tmp_expr_s180);
        float4 fxo_expr_30 = dot(fxo_expr_29.xyz, fxo_expr_29.xyz).xxxx;
        uint4 fxo_ssa_968_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_30).w, asuint(fxo_expr_30).w, asuint(fxo_expr_30).w, asuint(fxo_expr_30).w)))));
        float4 fxo_expr_31 = asfloat(fxo_tmp_expr_s180);
        float4 fxo_expr_32 = dot(fxo_expr_31.xyz, fxo_expr_31.xyz).xxxx;
        uint4 fxo_ssa_973_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_32).w, asuint(fxo_expr_32).w, asuint(fxo_expr_32).w, asuint(fxo_expr_32).w)))));
        precise float4 fxo_precise_978 = (asfloat(uint4(fxo_ssa_968_0.w, fxo_ssa_968_0.w, fxo_ssa_968_0.w, fxo_ssa_968_0.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s178).x, asuint(fxo_tmp_ssa_s178).y, asuint(fxo_tmp_ssa_s178).z, asuint(fxo_tmp_ssa_s178).x)));
        uint4 fxo_ssa_978_0 = asuint((fxo_precise_978));
        precise float4 fxo_precise_985 = mad(asfloat(uint4(asuint(fxo_ssa_978_0).x, asuint(fxo_ssa_978_0).y, asuint(fxo_ssa_978_0).z, asuint(fxo_ssa_978_0).x)), asfloat(uint4(fxo_ssa_973_0.w, fxo_ssa_973_0.w, fxo_ssa_973_0.w, fxo_ssa_973_0.w)), asfloat(uint4(fxo_tmp_ssa_s174.x, fxo_tmp_ssa_s174.y, fxo_tmp_ssa_s174.z, fxo_tmp_ssa_s174.x)));
        uint4 fxo_ssa_985_0 = asuint((fxo_precise_985));
        uint4 fxo_tmp_expr_s189 = uint4(fxo_tmp_ssa_s174.x, fxo_tmp_ssa_s174.y, fxo_tmp_ssa_s174.z, fxo_tmp_ssa_s174.x);
        precise float4 fxo_tmp_expr_s190 = dot(asfloat(fxo_tmp_expr_s189).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_tmp_precise_s191 = mad(asfloat(r2.zzzz), (0.003921569f).xxxx, asfloat(uint4(asuint(fxo_tmp_expr_s190).w, asuint(fxo_tmp_expr_s190).w, asuint(fxo_tmp_expr_s190).w, asuint(fxo_tmp_expr_s190).w)));
        uint4 fxo_tmp_ssa_s192 = asuint((fxo_tmp_precise_s191));
        uint fxo_tmp_expr_s193 = asuint(fxo_tmp_ssa_s192).y;
        uint4 fxo_ssa_1013_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_985_0).x, asuint(fxo_ssa_985_0).y, asuint(fxo_ssa_985_0).z, asuint(fxo_ssa_985_0).x)).xyz, asfloat(uint4(fxo_tmp_expr_s193, fxo_tmp_expr_s193, fxo_tmp_expr_s193, fxo_tmp_expr_s193)).xyz).xxxx));
        precise float4 fxo_precise_1020 = (asfloat(uint4(fxo_ssa_1013_0.x, fxo_ssa_1013_0.x, asuint(fxo_tmp_ssa_s192).y, asuint(fxo_tmp_ssa_s192).y)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
        precise float4 fxo_precise_1028 = (fxo_precise_1020 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_1038_0 = asuint((frac(fxo_precise_1028)));
        precise float4 fxo_precise_1043 = mad(asfloat(fxo_ssa_1038_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_1058 = mad(fxo_precise_1043, asfloat(r2.xxxx), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_1070_0 = asuint((frac(fxo_precise_1058)));
        precise float4 fxo_precise_1075 = mad(asfloat(fxo_ssa_1070_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_1090 = (abs(fxo_precise_1075) * abs(fxo_precise_1075));
        precise float4 fxo_precise_1099 = mad((-abs(fxo_precise_1075)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_1115 = (fxo_precise_1099 * fxo_precise_1090);
        precise float4 fxo_precise_1122 = (fxo_precise_1115.yywy + fxo_precise_1115.xxzx);
        uint4 fxo_ssa_1122_0 = asuint((fxo_precise_1122));
        uint fxo_expr_36 = asuint(fxo_ssa_1122_0).z;
        precise float4 fxo_precise_1129 = (asfloat(uint4(r2.w, r2.w, r2.w, r2.w)) * asfloat(uint4(fxo_expr_36, fxo_expr_36, fxo_expr_36, fxo_expr_36)));
        uint4 fxo_ssa_1129_0 = asuint((fxo_precise_1129));
        uint fxo_expr_37 = asuint(fxo_ssa_1122_0).x;
        precise float4 fxo_precise_1136 = mad(asfloat(uint4(fxo_expr_37, fxo_expr_37, fxo_expr_37, fxo_expr_37)), asfloat(uint4(r0.x, r0.y, r0.z, r0.x)), asfloat(uint4(asuint(fxo_ssa_985_0).x, asuint(fxo_ssa_985_0).y, asuint(fxo_ssa_985_0).z, asuint(fxo_ssa_985_0).x)));
        uint4 fxo_ssa_1136_0 = asuint((fxo_precise_1136));
        uint fxo_expr_38 = asuint(fxo_ssa_1129_0).w;
        precise float4 fxo_precise_1145 = (asfloat(r4.xyzx) * asfloat(uint4(fxo_expr_38, fxo_expr_38, fxo_expr_38, fxo_expr_38)));
        uint4 fxo_ssa_1145_0 = asuint((fxo_precise_1145));
        precise float4 fxo_precise_1152 = mad(asfloat(uint4(asuint(fxo_ssa_1145_0).x, asuint(fxo_ssa_1145_0).y, asuint(fxo_ssa_1145_0).z, asuint(fxo_ssa_1145_0).x)), asfloat(uint4(r2.y, r2.y, r2.y, r2.y)), asfloat(uint4(asuint(fxo_ssa_1136_0).x, asuint(fxo_ssa_1136_0).y, asuint(fxo_ssa_1136_0).z, asuint(fxo_ssa_1136_0).x)));
        uint4 fxo_ssa_1152_0 = asuint((fxo_precise_1152));
        uint fxo_expr_39 = asuint(fxo_ssa_1152_0).y;
        precise float4 fxo_precise_1161 = (asfloat(uint4(fxo_expr_39, fxo_expr_39, fxo_expr_39, fxo_expr_39)) * float4(g_reprojectionMat[1][0], g_reprojectionMat[1][1], g_reprojectionMat[1][2], g_reprojectionMat[1][3]).xywx);
        uint4 fxo_ssa_1161_0 = asuint((fxo_precise_1161));
        uint fxo_expr_40 = asuint(fxo_ssa_1152_0).x;
        precise float4 fxo_precise_1169 = mad(asfloat(uint4(fxo_expr_40, fxo_expr_40, fxo_expr_40, fxo_expr_40)), float4(g_reprojectionMat[0][0], g_reprojectionMat[0][1], g_reprojectionMat[0][2], g_reprojectionMat[0][3]).xyxw, asfloat(uint4(asuint(fxo_ssa_1161_0).x, asuint(fxo_ssa_1161_0).y, asuint(fxo_ssa_1161_0).x, asuint(fxo_ssa_1161_0).z)));
        uint4 fxo_ssa_1169_0 = asuint((fxo_precise_1169));
        uint fxo_expr_41 = asuint(fxo_ssa_1152_0).z;
        precise float4 fxo_precise_1179 = mad(asfloat(uint4(fxo_expr_41, fxo_expr_41, fxo_expr_41, fxo_expr_41)), float4(g_reprojectionMat[2][0], g_reprojectionMat[2][1], g_reprojectionMat[2][2], g_reprojectionMat[2][3]).xywx, asfloat(uint4(asuint(fxo_ssa_1169_0).x, asuint(fxo_ssa_1169_0).y, asuint(fxo_ssa_1169_0).w, asuint(fxo_ssa_1169_0).x)));
        uint4 fxo_ssa_1179_0 = asuint((fxo_precise_1179));
        precise float4 fxo_precise_1189 = (asfloat(uint4(asuint(fxo_ssa_1179_0).x, asuint(fxo_ssa_1179_0).y, asuint(fxo_ssa_1179_0).z, asuint(fxo_ssa_1179_0).x)) + float4(g_reprojectionMat[3][0], g_reprojectionMat[3][1], g_reprojectionMat[3][2], g_reprojectionMat[3][3]).xywx);
        o5.xyz = (fxo_precise_1189).xyz;
        o5.w = ((1.0f).xxxx).w;
        uint4 fxo_tmp_ssa_s228 = asuint(dot(asfloat(r3).xyzw, asfloat(uint4(fxo_tmp_ssa_s171.y, fxo_tmp_ssa_s172.x, fxo_tmp_ssa_s173.x, fxo_tmp_ssa_s174.x)).xyzw).xxxx);
        uint4 fxo_tmp_ssa_s229 = asuint(dot(asfloat(r3).xyzw, asfloat(uint4(fxo_tmp_ssa_s171.x, fxo_tmp_ssa_s172.z, fxo_tmp_ssa_s173.y, fxo_tmp_ssa_s174.y)).xyzw).xxxx);
        uint4 fxo_tmp_ssa_s230 = asuint(dot(asfloat(r3).xyzw, asfloat(uint4(fxo_tmp_ssa_s171.z, fxo_tmp_ssa_s172.y, fxo_tmp_ssa_s173.z, fxo_tmp_ssa_s174.z)).xyzw).xxxx);
        r0.xyz = asuint(fxo_ssa_1179_0).xyz;
        r0.w = asuint(fxo_ssa_1169_0).w;
        r1.xyz = asuint(fxo_ssa_1161_0).xyz;
        r1.w = fxo_ssa_968_0.w;
        r2.x = asuint(fxo_ssa_1122_0).x;
        r2.z = asuint(fxo_ssa_1122_0).z;
        r3.xyzw = asuint(fxo_precise_1115).xyzw;
        r5.xyzw = asuint(fxo_precise_1090).xyzw;
        r6.x = fxo_tmp_ssa_s228.x;
        r6.y = fxo_tmp_ssa_s229.y;
        r6.z = fxo_tmp_ssa_s230.z;
        r6.w = fxo_tmp_ssa_s174.x;
        r7.x = fxo_tmp_ssa_s171.z;
        r7.y = fxo_tmp_ssa_s172.y;
        r7.z = fxo_tmp_ssa_s173.z;
        r7.w = fxo_tmp_ssa_s174.z;
        r8.xyz = fxo_tmp_ssa_s174.xyz;
    }
    output.sv_position0 = o0.xyzw;
    output.normal0 = o1.xyz;
    output.texcoord1 = asuint(o2.xyz);
    output.texcoord2 = asuint(o2.w);
    output.texcoord0 = o3.xy;
    output.texcoord4 = o4.xyzw;
    output.texcoord5 = o5.xyzw;
    output.texcoord7 = o6.xyzw;
    return output;
}

static const float2 fxo_table1_0_0_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_0_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_2_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_2_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_3_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_3_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_0_4_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_0_4_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_0_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_0_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_2_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_2_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_3_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_3_1[4] = {
    0.0, 1.0, 0.0, -1.0
};
static const float2 fxo_table1_1_4_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1_4_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform int VertexColorMode, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    if (WriteGBufferVelocity)
    {
        if (VertexColorMode == 0)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_0_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_0_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_1_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_1_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_2_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_2_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (value25.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float value27 = min(value26.x, input.texcoord7.w);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value28 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value28.y : value28.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value27);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_3_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_3_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = float4(input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z,
                0.0, 0.0);
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_0_4_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_0_4_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (VertexColorMode == 0)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_0_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_0_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 1)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_1_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_1_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 2)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_2_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_2_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (value25.w + input.texcoord7.x - 1.0 < 0.0)
            {
                discard;
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else if (VertexColorMode == 3)
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float value27 = min(value26.x, input.texcoord7.w);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value28 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value28.y : value28.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value27);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_3_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_3_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
        else
        {
            uint words = g_packedMaterialsBase[input.texcoord1.x].words[0];
            uint words1 = g_packedMaterialsBase[input.texcoord1.x].words[5];
            uint words2 = g_packedMaterialsBase[input.texcoord1.x].words[6];
            uint words3 = g_packedMaterialsBase[input.texcoord1.x].words[13];
            uint words4 = g_packedMaterialsBase[input.texcoord1.x].words[14];
            uint words5 = g_packedMaterialsBase[input.texcoord1.x].words[15];
            uint words6 = g_packedMaterialsBase[input.texcoord1.x].words[16];
            float2 value23 = frac(input.texcoord0);
            float value24 = float(int(words1 >> 16u));
            float4 textureAtlasBC1Sample1 = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(g_packedMaterialsBase[input.texcoord1.x].words[19]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[17]),
                asfloat(g_packedMaterialsBase[input.texcoord1.x].words[20]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[18]),
                float(int(g_packedMaterialsBase[input.texcoord1.x].words[7] >> 16u))));
            float sum2 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[11]) * value23.x
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[9]);
            float sum3 = asfloat(g_packedMaterialsBase[input.texcoord1.x].words[12]) * value23.y
                + asfloat(g_packedMaterialsBase[input.texcoord1.x].words[10]);
            float4 value25 = (words1 & 65535u) == 47u
                ? g_textureAtlasBC7.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24))
                : g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared, float3(sum2, sum3, value24));
            float3 product2 = (input8 ? 1.0 : -1.0) * input.normal0;
            float2 gradientX = ddx(input.texcoord0);
            float2 gradientY = ddy(input.texcoord0);
            float3 ratio1 = (gradientY.y * ddx(input.texcoord4.xyz) - ddy(input.texcoord4.xyz) * gradientX.y)
                / (gradientX.x * gradientY.y - gradientX.y * gradientY.x);
            float3 direction = normalize(ratio1 - product2 * dot(product2, ratio1));
            float3 sum7 = direction * product2.yzx - product2 * direction.yzx;
            float product3 = (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].words[62] != 0u ? 1.0 : 0.0);
            bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
            float textureAtlasBC3W, textureAtlasBC1Z;
            float2 textureAtlasBC1Xy;
            if (condition15.x)
            {
                float2 value21 = frac(input.texcoord0);
                float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = 0.0;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = textureAtlasBC1Sample.z;
                }
                textureAtlasBC1Xy = textureAtlasBC1Sample.xy;
            }
            else
            {
                float2 value22 = frac(input.texcoord0);
                float4 textureAtlasBC3Sample = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                    float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y
                    + asfloat(words4), float(int(words2 >> 16u))));
                textureAtlasBC3W = textureAtlasBC3Sample.w;
                if (AlphaTestEnable)
                {
                    textureAtlasBC1Z = 0.0;
                    textureAtlasBC1Xy = textureAtlasBC3Sample.xy;
                }
                else
                {
                    textureAtlasBC1Xy = float2(0.0, textureAtlasBC3Sample.y);
                }
            }
            float3 value26 = condition15.y ? textureAtlasBC1Sample1.xyz : float3(1.0, textureAtlasBC1Sample1.xy);
            float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
            float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
            float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
            float2 value27 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);
            output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
                (condition15.w ? value27.y : value27.x) * 0.003921569);
            output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5
                + 0.5, 1.0 - value26.x);
            output.sv_target2 = float4(lerp(value25.x, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[42]),
                product3), lerp(value25.y, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[43]), product3),
                lerp(value25.z, asfloat(g_packedMaterialsCold[input.texcoord1.y].words[44]), product3), 0.0);
            output.sv_target3 = 0.0;
            output.sv_target4 = 0.0;
            if (DitherTestEnable)
            {
                float2 product = input.sv_position0.xy * 8.0;
                float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
                    : float4(-8.0, -0.125, -8.0, -0.125);
                uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
                uint value2 = value1.x + (value1.y << 3u);
                float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
                bool condition = value2 == 61u;
                float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616
                    : condition ? 0.46153846 : value3;
                bool condition1 = value2 == 57u;
                float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154
                    : condition1 ? 0.4923077 : value4;
                bool condition2 = value2 == 53u;
                float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
                    : condition2 ? 0.7076923 : value5;
                bool condition3 = value2 == 49u;
                float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385
                    : condition3 ? 0.73846155 : value6;
                bool condition4 = value2 == 45u;
                float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308
                    : condition4 ? 0.2769231 : value7;
                bool condition5 = value2 == 41u;
                float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8
                    : condition5 ? 0.30769232 : value8;
                bool condition6 = value2 == 37u;
                float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
                    : condition6 ? 0.52307695 : value9;
                bool condition7 = value2 == 33u;
                float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
                    : condition7 ? 0.5538462 : value10;
                bool condition8 = value2 == 29u;
                float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308
                    : condition8 ? 0.47692308 : value11;
                bool condition9 = value2 == 25u;
                float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154
                    : condition9 ? 0.44615385 : value12;
                bool condition10 = value2 == 21u;
                float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
                    : condition10 ? 0.72307694 : value13;
                bool condition11 = value2 == 17u;
                float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2
                    : condition11 ? 0.6923077 : value14;
                bool condition12 = value2 == 13u;
                float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154
                    : condition12 ? 0.2923077 : value15;
                bool condition13 = value2 == 9u;
                float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617
                    : condition13 ? 0.26153848 : value16;
                bool condition14 = value2 == 5u;
                float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
                    : condition14 ? 0.53846157 : value17;
                if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18)
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (g_packedMaterialsHot[input.texcoord1.z].words[10] != 0u && g_visTunnelObjectsParams.enabled != 0)
            {
                float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
                    / g_visTunnelObjectsParams.workingDistance);
                float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
                    / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower)
                    * g_visTunnelObjectsParams.nearConeRadius + g_visTunnelObjectsParams.farConeRadius);
                float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
                float sum1 = ratio.y + 0.5;
                float value19 = max(factor,
                    max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
                    min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w,
                    g_visTunnelObjectsParams.screenSpaceFactor), 1.0)));
                float product1 = g_time.z * g_TAAParams2.y;
                uint value20 = uint(product1) & 3u;
                float2 tableValue = fxo_table1_1_4_0[value20];
                float dotProduct = dot(tableValue, input.sv_position0.xy);
                float dotProduct1 = dot(float2(fxo_table1_1_4_1[value20], tableValue.x), input.sv_position0.xy);
                if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403))
                    - 0.0001 < 0.0)
                {
                    discard;
                }
            }
            if (AlphaTestEnable)
            {
                if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u))
                    * 0.003921569 - 1e-08 < 0.0)
                {
                    discard;
                }
            }
        }
    }
    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
    }
    else {
        uint4 r6 = 0u;
        uint4 r7 = 0u;

        v0.x = asfloat(input.sv_vertexid0);
        v1.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s26 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
        uint4 fxo_tmp_ssa_s27 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s28 = asuint((asfloat(uint4(g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 1u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_expr_0 = (fxo_tmp_ssa_s26.zzzz + asuint(v0.xxxx));
        uint4 fxo_expr_1 = (fxo_tmp_ssa_s26.zzzz + asuint(v0.xxxx));
        uint4 fxo_ssa_120_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).z, asint(fxo_expr_1).z, asint(fxo_expr_1).z, asint(fxo_expr_1).z)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_131_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z) & (4294967292u).xxxx).w, (uint4(asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z) & (4294967292u).xxxx).w, (uint4(asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z) & (4294967292u).xxxx).w, (uint4(asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z, asint(fxo_expr_0).z) & (4294967292u).xxxx).w)).x)).xxxx));
        uint4 fxo_ssa_140_0 = (uint4(fxo_ssa_131_0.w, fxo_ssa_131_0.w, fxo_ssa_131_0.w, fxo_ssa_131_0.w) >> (uint4(fxo_ssa_120_0.z, fxo_ssa_120_0.z, fxo_ssa_120_0.z, fxo_ssa_120_0.z) & 31u));
        uint4 fxo_ssa_154_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u))) | ((asuint(uint4(fxo_ssa_140_0.z, fxo_ssa_140_0.z, fxo_ssa_140_0.z, fxo_ssa_140_0.z)) << (asuint((2u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u)))));
        uint4 fxo_ssa_172_0 = asuint((asfloat(g_globalColorBuffer.Load4(asuint(uint4(asint((uint4(fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z) + fxo_tmp_ssa_s26.yyyy)).z, asint((uint4(fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z) + fxo_tmp_ssa_s26.yyyy)).z, asint((uint4(fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z) + fxo_tmp_ssa_s26.yyyy)).z, asint((uint4(fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z, fxo_ssa_154_0.z) + fxo_tmp_ssa_s26.yyyy)).z)).x)).xxxx));
        uint fxo_expr_2 = fxo_ssa_140_0.z;
        uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
        uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
        uint4 fxo_ssa_190_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w) * (24u).xxxx) + fxo_tmp_ssa_s26.xxxx).w, ((uint4(fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w) * (24u).xxxx) + fxo_tmp_ssa_s26.xxxx).w, ((uint4(fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w) * (24u).xxxx) + fxo_tmp_ssa_s26.xxxx).w, ((uint4(fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w, fxo_expr_4.w) * (24u).xxxx) + fxo_tmp_ssa_s26.xxxx).w)).x)).xyzw));
        uint4 fxo_tmp_ssa_s18 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_ssa_s39 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s40 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s41 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s26.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s42 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w, fxo_tmp_ssa_s26.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_ssa_273_0 = asuint((dot(asfloat(uint4(fxo_ssa_190_0.x, fxo_ssa_190_0.y, fxo_ssa_190_0.z, fxo_tmp_ssa_s18.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s39.y, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s42.x)).xyzw).xxxx));
        uint4 fxo_ssa_305_0 = asuint((dot(asfloat(uint4(fxo_ssa_190_0.x, fxo_ssa_190_0.y, fxo_ssa_190_0.z, fxo_tmp_ssa_s18.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s39.x, fxo_tmp_ssa_s40.z, fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s42.y)).xyzw).xxxx));
        uint4 fxo_ssa_317_0 = asuint((dot(asfloat(uint4(fxo_ssa_190_0.x, fxo_ssa_190_0.y, fxo_ssa_190_0.z, fxo_tmp_ssa_s18.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s39.z, fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s41.z, fxo_tmp_ssa_s42.z)).xyzw).xxxx));
        precise float4 fxo_precise_324 = ((-asfloat(uint4(fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s42.x))) + asfloat(uint4(fxo_ssa_273_0.x, fxo_ssa_305_0.y, fxo_ssa_317_0.z, fxo_ssa_273_0.x)));
        uint4 fxo_ssa_324_0 = asuint((fxo_precise_324));
        uint4 fxo_expr_5 = asuint(fxo_ssa_324_0);
        uint4 fxo_expr_6 = uint4(fxo_expr_5.x, fxo_expr_5.y, fxo_expr_5.z, fxo_expr_5.x);
        float4 fxo_expr_7 = asfloat(fxo_expr_6);
        float4 fxo_expr_8 = dot(fxo_expr_7.xyz, fxo_expr_7.xyz).xxxx;
        uint4 fxo_ssa_339_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_8).w, asuint(fxo_expr_8).w, asuint(fxo_expr_8).w, asuint(fxo_expr_8).w)))));
        float4 fxo_expr_9 = asfloat(fxo_expr_6);
        float4 fxo_expr_10 = dot(fxo_expr_9.xyz, fxo_expr_9.xyz).xxxx;
        uint4 fxo_ssa_344_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_10).w, asuint(fxo_expr_10).w, asuint(fxo_expr_10).w, asuint(fxo_expr_10).w)))));
        precise float4 fxo_precise_349 = (asfloat(uint4(fxo_ssa_339_0.w, fxo_ssa_339_0.w, fxo_ssa_339_0.w, fxo_ssa_339_0.w)) * asfloat(uint4(asuint(fxo_ssa_324_0).x, asuint(fxo_ssa_324_0).y, asuint(fxo_ssa_324_0).z, asuint(fxo_ssa_324_0).x)));
        uint4 fxo_ssa_349_0 = asuint((fxo_precise_349));
        precise float4 fxo_precise_356 = mad(asfloat(uint4(asuint(fxo_ssa_349_0).x, asuint(fxo_ssa_349_0).y, asuint(fxo_ssa_349_0).z, asuint(fxo_ssa_349_0).x)), asfloat(uint4(fxo_ssa_344_0.w, fxo_ssa_344_0.w, fxo_ssa_344_0.w, fxo_ssa_344_0.w)), asfloat(uint4(fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s42.x)));
        uint4 fxo_ssa_356_0 = asuint((fxo_precise_356));
        uint4 fxo_ssa_375_0 = ((uint4)((asuint(uint4(fxo_ssa_172_0.z, fxo_ssa_172_0.z, fxo_ssa_172_0.z, fxo_ssa_172_0.z)) >> (asuint(uint4(16u, 8u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint fxo_expr_11 = fxo_ssa_172_0.z;
        uint4 fxo_expr_12 = uint4(fxo_expr_11, fxo_expr_11, fxo_expr_11, fxo_expr_11);
        uint4 fxo_expr_13 = (fxo_expr_12 & (255u).xxxx);
        uint4 fxo_ssa_397_0 = asuint((float4(uint4(fxo_expr_13.z, fxo_expr_13.z, fxo_expr_13.z, fxo_expr_13.z))));
        precise float4 fxo_precise_402 = mad((-asfloat(uint4(fxo_ssa_397_0.z, fxo_ssa_397_0.z, fxo_ssa_397_0.z, fxo_ssa_397_0.z))), (0.003921569f).xxxx, (1.0f).xxxx);
        uint4 fxo_ssa_402_0 = asuint((fxo_precise_402));
        uint4 fxo_ssa_412_0 = asuint((float4(uint4(fxo_ssa_375_0.x, fxo_ssa_375_0.y, fxo_ssa_375_0.x, fxo_ssa_375_0.x))));
        uint4 fxo_tmp_expr_s66 = uint4(fxo_tmp_ssa_s42.x, fxo_tmp_ssa_s42.y, fxo_tmp_ssa_s42.z, fxo_tmp_ssa_s42.x);
        precise float4 fxo_tmp_expr_s67 = dot(asfloat(fxo_tmp_expr_s66).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_precise_417 = mad(asfloat(uint4(fxo_ssa_412_0.y, fxo_ssa_412_0.y, fxo_ssa_412_0.y, fxo_ssa_412_0.y)), (0.003921569f).xxxx, asfloat(uint4(asuint(fxo_tmp_expr_s67).w, asuint(fxo_tmp_expr_s67).w, asuint(fxo_tmp_expr_s67).w, asuint(fxo_tmp_expr_s67).w)));
        uint4 fxo_ssa_417_0 = asuint((fxo_precise_417));
        precise float4 fxo_precise_426 = (asfloat(uint4(fxo_ssa_412_0.x, fxo_ssa_412_0.x, fxo_ssa_412_0.x, fxo_ssa_412_0.x)) * (0.003921569f).xxxx);
        uint4 fxo_ssa_426_0 = asuint((fxo_precise_426));
        precise float4 fxo_precise_433 = (asfloat(uint4(fxo_tmp_ssa_s28.y, fxo_tmp_ssa_s28.y, fxo_tmp_ssa_s28.y, fxo_tmp_ssa_s28.y)) * asfloat(uint4(asuint(fxo_ssa_426_0).w, asuint(fxo_ssa_426_0).w, asuint(fxo_ssa_426_0).w, asuint(fxo_ssa_426_0).w)));
        uint4 fxo_ssa_433_0 = asuint((fxo_precise_433));
        uint4 fxo_ssa_440_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_356_0).x, asuint(fxo_ssa_356_0).y, asuint(fxo_ssa_356_0).z, asuint(fxo_ssa_356_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y)).xyz).xxxx));
        precise float4 fxo_precise_447 = (asfloat(uint4(fxo_ssa_440_0.x, fxo_ssa_440_0.x, asuint(fxo_ssa_417_0).y, asuint(fxo_ssa_417_0).y)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
        precise float4 fxo_precise_455 = (fxo_precise_447 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_465_0 = asuint((frac(fxo_precise_455)));
        precise float4 fxo_precise_470 = mad(asfloat(fxo_ssa_465_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s79 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s80 = asuint((fxo_tmp_precise_s79));
        precise float4 fxo_precise_493 = mad(fxo_precise_470, asfloat(uint4(asuint(fxo_tmp_ssa_s80).w, asuint(fxo_tmp_ssa_s80).w, asuint(fxo_tmp_ssa_s80).w, asuint(fxo_tmp_ssa_s80).w)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_505_0 = asuint((frac(fxo_precise_493)));
        precise float4 fxo_precise_510 = mad(asfloat(fxo_ssa_505_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_525 = (abs(fxo_precise_510) * abs(fxo_precise_510));
        precise float4 fxo_precise_534 = mad((-abs(fxo_precise_510)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_550 = (fxo_precise_534 * fxo_precise_525);
        precise float4 fxo_precise_557 = (fxo_precise_550.ywyy + fxo_precise_550.xzxx);
        uint4 fxo_ssa_557_0 = asuint((fxo_precise_557));
        uint4 fxo_ssa_564_0 = ((uint4)((asuint(uint4(fxo_ssa_190_0.w, fxo_ssa_190_0.w, fxo_ssa_190_0.w, fxo_ssa_190_0.w)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint fxo_expr_16 = fxo_ssa_190_0.w;
        uint4 fxo_expr_17 = uint4(fxo_expr_16, fxo_expr_16, fxo_expr_16, fxo_expr_16);
        uint4 fxo_expr_18 = (fxo_expr_17 & (255u).xxxx);
        uint4 fxo_ssa_586_0 = asuint((float4(uint4(fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w, fxo_expr_18.w))));
        uint4 fxo_ssa_591_0 = asuint((float4(uint4(fxo_ssa_564_0.x, fxo_ssa_564_0.x, fxo_ssa_564_0.y, fxo_ssa_564_0.x))));
        precise float4 fxo_precise_596 = mad(asfloat(uint4(fxo_ssa_586_0.x, fxo_ssa_591_0.y, fxo_ssa_591_0.z, fxo_ssa_586_0.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_ssa_596_0 = asuint((fxo_precise_596));
        uint4 fxo_ssa_611_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_596_0).x, asuint(fxo_ssa_596_0).y, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s39.y, fxo_tmp_ssa_s40.x, fxo_tmp_ssa_s41.x, fxo_tmp_ssa_s39.y)).xyz).xxxx));
        uint4 fxo_ssa_618_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_596_0).x, asuint(fxo_ssa_596_0).y, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s39.x, fxo_tmp_ssa_s40.z, fxo_tmp_ssa_s41.y, fxo_tmp_ssa_s39.x)).xyz).xxxx));
        uint4 fxo_ssa_625_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_596_0).x, asuint(fxo_ssa_596_0).y, asuint(fxo_ssa_596_0).z, asuint(fxo_ssa_596_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s39.z, fxo_tmp_ssa_s40.y, fxo_tmp_ssa_s41.z, fxo_tmp_ssa_s39.z)).xyz).xxxx));
        uint4 fxo_expr_19 = uint4(fxo_ssa_611_0.x, fxo_ssa_618_0.y, fxo_ssa_625_0.z, fxo_ssa_611_0.x);
        float4 fxo_expr_20 = asfloat(fxo_expr_19);
        float4 fxo_expr_21 = dot(fxo_expr_20.xyz, fxo_expr_20.xyz).xxxx;
        uint4 fxo_ssa_639_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_21).w, asuint(fxo_expr_21).w, asuint(fxo_expr_21).w, asuint(fxo_expr_21).w)))));
        precise float4 fxo_precise_644 = (asfloat(uint4(fxo_ssa_639_0.w, fxo_ssa_639_0.w, fxo_ssa_639_0.w, fxo_ssa_639_0.w)) * asfloat(uint4(fxo_ssa_611_0.x, fxo_ssa_618_0.y, fxo_ssa_625_0.z, fxo_ssa_611_0.x)));
        uint4 fxo_ssa_644_0 = asuint((fxo_precise_644));
        precise float4 fxo_precise_651 = (asfloat(uint4(asuint(fxo_ssa_433_0).y, asuint(fxo_ssa_433_0).y, asuint(fxo_ssa_433_0).y, asuint(fxo_ssa_433_0).y)) * asfloat(uint4(asuint(fxo_ssa_644_0).x, asuint(fxo_ssa_644_0).y, asuint(fxo_ssa_644_0).z, asuint(fxo_ssa_644_0).x)));
        uint4 fxo_ssa_651_0 = asuint((fxo_precise_651));
        precise float4 fxo_precise_658 = mad(asfloat(uint4(asuint(fxo_ssa_557_0).x, asuint(fxo_ssa_557_0).x, asuint(fxo_ssa_557_0).x, asuint(fxo_ssa_557_0).x)), asfloat(uint4(asuint(fxo_ssa_651_0).x, asuint(fxo_ssa_651_0).y, asuint(fxo_ssa_651_0).z, asuint(fxo_ssa_651_0).x)), asfloat(uint4(asuint(fxo_ssa_356_0).x, asuint(fxo_ssa_356_0).y, asuint(fxo_ssa_356_0).z, asuint(fxo_ssa_356_0).x)));
        uint4 fxo_ssa_658_0 = asuint((fxo_precise_658));
        precise float4 fxo_precise_667 = (asfloat(uint4(asuint(fxo_ssa_402_0).z, asuint(fxo_ssa_402_0).z, asuint(fxo_ssa_402_0).z, asuint(fxo_ssa_402_0).z)) * asfloat(uint4(asuint(fxo_ssa_557_0).y, asuint(fxo_ssa_557_0).y, asuint(fxo_ssa_557_0).y, asuint(fxo_ssa_557_0).y)));
        uint4 fxo_ssa_667_0 = asuint((fxo_precise_667));
        precise float4 fxo_precise_674 = (asfloat(uint4(asuint(fxo_ssa_667_0).y, asuint(fxo_ssa_667_0).y, asuint(fxo_ssa_667_0).y, asuint(fxo_ssa_667_0).y)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
        uint4 fxo_ssa_674_0 = asuint((fxo_precise_674));
        precise float4 fxo_precise_682 = mad(asfloat(uint4(asuint(fxo_ssa_674_0).x, asuint(fxo_ssa_667_0).y, asuint(fxo_ssa_674_0).z, asuint(fxo_ssa_674_0).x)), asfloat(uint4(fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x, fxo_tmp_ssa_s28.x)), asfloat(uint4(asuint(fxo_ssa_658_0).x, asuint(fxo_ssa_658_0).y, asuint(fxo_ssa_658_0).z, asuint(fxo_ssa_658_0).x)));
        uint4 fxo_ssa_682_0 = asuint((fxo_precise_682));
        precise float4 fxo_precise_691 = (asfloat(uint4(asuint(fxo_ssa_682_0).y, asuint(fxo_ssa_682_0).y, asuint(fxo_ssa_682_0).y, asuint(fxo_ssa_682_0).y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        precise float4 fxo_precise_699 = mad(asfloat(uint4(asuint(fxo_ssa_682_0).x, asuint(fxo_ssa_682_0).x, asuint(fxo_ssa_682_0).x, asuint(fxo_ssa_682_0).x)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_691);
        precise float4 fxo_precise_709 = mad(asfloat(uint4(asuint(fxo_ssa_682_0).z, asuint(fxo_ssa_682_0).z, asuint(fxo_ssa_682_0).z, asuint(fxo_ssa_682_0).z)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_699);
        precise float4 fxo_precise_719 = (fxo_precise_709 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_precise_719).xyzw;
        r0.xyzw = asuint(fxo_precise_709).xyzw;
        r1.xyzw = asuint(fxo_precise_699).xyzw;
        r2.x = asuint(fxo_ssa_674_0).x;
        r2.y = asuint(fxo_ssa_667_0).y;
        r2.z = asuint(fxo_ssa_674_0).z;
        r2.w = fxo_ssa_190_0.w;
        r3.xyz = asuint(fxo_ssa_651_0).xyz;
        r3.w = asuint(fxo_precise_550).w;
        r4.x = fxo_tmp_ssa_s39.x;
        r4.y = fxo_tmp_ssa_s40.z;
        r4.z = fxo_tmp_ssa_s41.y;
        r4.w = fxo_tmp_ssa_s42.y;
        r5.x = fxo_ssa_611_0.x;
        r5.y = fxo_ssa_618_0.y;
        r5.z = fxo_ssa_625_0.z;
        r5.w = fxo_tmp_ssa_s42.x;
        r6.x = fxo_tmp_ssa_s39.z;
        r6.y = fxo_tmp_ssa_s40.y;
        r6.z = fxo_tmp_ssa_s41.z;
        r6.w = fxo_tmp_ssa_s42.z;
        r7.x = fxo_ssa_586_0.x;
        r7.yz = fxo_ssa_591_0.yz;
        r7.w = asuint(fxo_precise_525).w;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {

        v0.x = asfloat(input.sv_vertexid0);
        v1.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u]))));
        uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
        uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
        uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
        uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
        uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
        uint4 fxo_ssa_98_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_109_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).w, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).w, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).w, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).w)).x)).xxxx));
        uint4 fxo_ssa_118_0 = (uint4(fxo_ssa_109_0.w, fxo_ssa_109_0.w, fxo_ssa_109_0.w, fxo_ssa_109_0.w) >> (uint4(fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x, fxo_ssa_98_0.x) & 31u));
        uint fxo_expr_6 = fxo_ssa_118_0.x;
        uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
        uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
        uint4 fxo_ssa_141_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
        uint4 fxo_tmp_ssa_s14 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s15 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s16 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u]))));
        uint4 fxo_tmp_ssa_s17 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s18 = asuint(((1.0f).xxxx));
        uint4 fxo_ssa_219_0 = asuint((dot(asfloat(uint4(fxo_ssa_141_0.x, fxo_ssa_141_0.y, fxo_ssa_141_0.z, fxo_tmp_ssa_s18.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s14.z, fxo_tmp_ssa_s15.x, fxo_tmp_ssa_s16.y, fxo_tmp_ssa_s17.y)).xyzw).xxxx));
        precise float4 fxo_precise_226 = (asfloat(uint4(fxo_ssa_219_0.y, fxo_ssa_219_0.y, fxo_ssa_219_0.y, fxo_ssa_219_0.y)) * float4(g_jitteredViewProjMat[1][0], g_jitteredViewProjMat[1][1], g_jitteredViewProjMat[1][2], g_jitteredViewProjMat[1][3]));
        uint4 fxo_ssa_264_0 = asuint((dot(asfloat(uint4(fxo_ssa_141_0.x, fxo_ssa_141_0.y, fxo_ssa_141_0.z, fxo_tmp_ssa_s18.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s15.z, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s17.z)).xyzw).xxxx));
        uint4 fxo_ssa_271_0 = asuint((dot(asfloat(uint4(fxo_ssa_141_0.x, fxo_ssa_141_0.y, fxo_ssa_141_0.z, fxo_tmp_ssa_s18.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s15.y, fxo_tmp_ssa_s16.x, fxo_tmp_ssa_s17.x)).xyzw).xxxx));
        precise float4 fxo_precise_278 = mad(asfloat(uint4(fxo_ssa_271_0.y, fxo_ssa_271_0.y, fxo_ssa_271_0.y, fxo_ssa_271_0.y)), float4(g_jitteredViewProjMat[0][0], g_jitteredViewProjMat[0][1], g_jitteredViewProjMat[0][2], g_jitteredViewProjMat[0][3]), fxo_precise_226);
        precise float4 fxo_precise_288 = mad(asfloat(uint4(fxo_ssa_264_0.x, fxo_ssa_264_0.x, fxo_ssa_264_0.x, fxo_ssa_264_0.x)), float4(g_jitteredViewProjMat[2][0], g_jitteredViewProjMat[2][1], g_jitteredViewProjMat[2][2], g_jitteredViewProjMat[2][3]), fxo_precise_278);
        precise float4 fxo_precise_298 = (fxo_precise_288 + float4(g_jitteredViewProjMat[3][0], g_jitteredViewProjMat[3][1], g_jitteredViewProjMat[3][2], g_jitteredViewProjMat[3][3]));
        o0.xyzw = (fxo_precise_298).xyzw;
        r0.xyzw = asuint(fxo_precise_288).xyzw;
        r1.xyzw = asuint(fxo_precise_278).xyzw;
        r2.x = fxo_tmp_ssa_s14.x;
        r2.y = fxo_tmp_ssa_s15.z;
        r2.z = fxo_tmp_ssa_s16.w;
        r2.w = fxo_tmp_ssa_s17.z;
        r3.xyzw = asuint(fxo_precise_226).xyzw;
        r4.x = fxo_tmp_ssa_s14.y;
        r4.y = fxo_tmp_ssa_s15.y;
        r4.z = fxo_tmp_ssa_s16.x;
        r4.w = fxo_tmp_ssa_s17.x;
        r5.xyz = fxo_tmp_ssa_s17.xyz;
    }
    else {
    }
    output.sv_position0 = o0.xyzw;
    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;
    output.sv_target0 = g_edgeDrawerData;
    return output;
}

VS_OUTPUT_2 fxo_entry4(VS_INPUT input, uniform int ShadowAlgo, uniform int VertexColorMode)
{
    VS_OUTPUT_2 output;
    float4 v0 = 0;
    float4 v1 = 0;
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        if (ShadowAlgo == 3) {
            uint4 r6 = 0u;

            v0.x = asfloat(input.sv_vertexid0);
            v1.x = asfloat(input.sv_instanceid0);

            uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
            uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u]))));
            uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
            uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
            uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
            uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
            uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
            uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
            uint4 fxo_ssa_110_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
            uint4 fxo_ssa_121_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x)).x)).xxxx));
            uint4 fxo_ssa_130_0 = (uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x) >> (uint4(fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x) & 31u));
            uint fxo_expr_6 = fxo_ssa_130_0.x;
            uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
            uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
            uint4 fxo_ssa_153_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
            uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
            int4 fxo_expr_10 = (fxo_expr_9 * (24u).xxxx);
            uint fxo_tmp_expr_s16 = fxo_tmp_ssa_s2.y;
            uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16);
            int4 fxo_expr_13 = (fxo_expr_10 + fxo_tmp_expr_s17);
            o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x)).x)).xyxx).xy;
            uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
            uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s22 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
            r0.xyz = fxo_tmp_ssa_s23.xyz;
            r0.w = fxo_tmp_ssa_s3.w;
            r1.xyz = fxo_ssa_153_0.xyz;
            r1.w = fxo_tmp_ssa_s19.w;
            r2.xyz = fxo_tmp_ssa_s20.xyz;
            r3.x = fxo_tmp_ssa_s20.z;
            r3.y = fxo_tmp_ssa_s21.x;
            r3.z = fxo_tmp_ssa_s22.y;
            r4.xyz = fxo_tmp_ssa_s21.xyz;
            r5.xyz = fxo_tmp_ssa_s22.xyz;
            o3.x = (asfloat(r0.wwww)).x;
            r3.w = r0.yyyy.w;
            precise float4 fxo_expr_14 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
            precise float4 fxo_precise_259 = (asfloat(uint4(asuint(fxo_expr_14).y, asuint(fxo_expr_14).y, asuint(fxo_expr_14).y, asuint(fxo_expr_14).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
            precise float4 fxo_expr_15 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
            precise float4 fxo_precise_267 = (asfloat(uint4(asuint(fxo_expr_15).y, asuint(fxo_expr_15).y, asuint(fxo_expr_15).y, asuint(fxo_expr_15).y)) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
            uint4 fxo_ssa_267_0 = asuint((fxo_precise_267));
            uint4 fxo_tmp_ssa_s26 = asuint(dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx);
            r0.y = fxo_tmp_ssa_s26.y;
            r3.xyzw = asuint(fxo_precise_259).xyzw;
            r6.xyz = asuint(fxo_ssa_267_0).xyz;
            r4.x = r2.yyyy.x;
            r2.y = r4.zzzz.y;
            r4.z = r5.xxxx.z;
            r2.z = r5.zzzz.z;
            r4.w = r0.xxxx.w;
            r2.w = r0.zzzz.w;
            precise float4 fxo_expr_16 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
            precise float4 fxo_precise_319 = mad(asfloat(uint4(asuint(fxo_expr_16).y, asuint(fxo_expr_16).y, asuint(fxo_expr_16).y, asuint(fxo_expr_16).y)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r3));
            precise float4 fxo_expr_17 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
            precise float4 fxo_precise_329 = mad(asfloat(uint4(asuint(fxo_expr_17).y, asuint(fxo_expr_17).y, asuint(fxo_expr_17).y, asuint(fxo_expr_17).y)), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xxyz, asfloat(r6.xxyz));
            uint4 fxo_ssa_329_0 = asuint((fxo_precise_329));
            precise float4 fxo_expr_18 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
            precise float4 fxo_precise_339 = mad(asfloat(uint4(asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x, asuint(fxo_expr_18).x)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xxyz, asfloat(uint4(asuint(fxo_ssa_329_0).y, asuint(fxo_ssa_329_0).y, asuint(fxo_ssa_329_0).z, asuint(fxo_ssa_329_0).w)));
            uint4 fxo_ssa_339_0 = asuint((fxo_precise_339));
            precise float4 fxo_expr_19 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
            precise float4 fxo_precise_349 = mad(asfloat(uint4(asuint(fxo_expr_19).x, asuint(fxo_expr_19).x, asuint(fxo_expr_19).x, asuint(fxo_expr_19).x)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_precise_319);
            precise float4 fxo_precise_359 = (fxo_precise_349 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
            precise float4 fxo_precise_367 = (asfloat(uint4(asuint(fxo_ssa_339_0).y, asuint(fxo_ssa_339_0).z, asuint(fxo_ssa_339_0).w, asuint(fxo_ssa_339_0).y)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
            o2.xyz = (fxo_precise_367).xyz;
            uint4 fxo_tmp_ssa_s42 = asuint(dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx);
            r0.x = fxo_tmp_ssa_s42.x;
            r0.yzw = asuint(fxo_ssa_339_0).yzw;
            r1.xyzw = asuint(fxo_precise_359).xyzw;
        }
    }
    else {
        uint4 r6 = 0u;
        uint4 r7 = 0u;

        v0.x = asfloat(input.sv_vertexid0);
        v1.x = asfloat(input.sv_instanceid0);

        uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
        uint4 fxo_tmp_ssa_s43 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 3u]))));
        uint4 fxo_tmp_ssa_s44 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_expr_0 = (fxo_tmp_ssa_s43.zzzz + asuint(v0.xxxx));
        uint4 fxo_expr_1 = (fxo_tmp_ssa_s43.zzzz + asuint(v0.xxxx));
        uint4 fxo_ssa_121_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_1).y, asint(fxo_expr_1).y, asint(fxo_expr_1).y, asint(fxo_expr_1).y)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
        uint4 fxo_ssa_132_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y) & (4294967292u).xxxx).z, (uint4(asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y, asint(fxo_expr_0).y) & (4294967292u).xxxx).z)).x)).xxxx));
        uint4 fxo_ssa_141_0 = (uint4(fxo_ssa_132_0.z, fxo_ssa_132_0.z, fxo_ssa_132_0.z, fxo_ssa_132_0.z) >> (uint4(fxo_ssa_121_0.y, fxo_ssa_121_0.y, fxo_ssa_121_0.y, fxo_ssa_121_0.y) & 31u));
        uint4 fxo_ssa_155_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u))) | ((asuint(uint4(fxo_ssa_141_0.y, fxo_ssa_141_0.y, fxo_ssa_141_0.y, fxo_ssa_141_0.y)) << (asuint((2u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((2u).xxxx) & 31u)))));
        uint4 fxo_ssa_173_0 = asuint((asfloat(g_globalColorBuffer.Load4(asuint(uint4(asint((uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y) + fxo_tmp_ssa_s43.yyyy)).y, asint((uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y) + fxo_tmp_ssa_s43.yyyy)).y, asint((uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y) + fxo_tmp_ssa_s43.yyyy)).y, asint((uint4(fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y, fxo_ssa_155_0.y) + fxo_tmp_ssa_s43.yyyy)).y)).x)).xxxx));
        uint fxo_expr_2 = fxo_ssa_141_0.y;
        uint4 fxo_expr_3 = uint4(fxo_expr_2, fxo_expr_2, fxo_expr_2, fxo_expr_2);
        uint4 fxo_expr_4 = (fxo_expr_3 & (255u).xxxx);
        uint4 fxo_ssa_191_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + fxo_tmp_ssa_s43.xxxx).z, ((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + fxo_tmp_ssa_s43.xxxx).z, ((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + fxo_tmp_ssa_s43.xxxx).z, ((uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z) * (24u).xxxx) + fxo_tmp_ssa_s43.xxxx).z)).x)).xyzw));
        uint4 fxo_expr_5 = uint4(fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z, fxo_expr_4.z);
        int4 fxo_expr_6 = (fxo_expr_5 * (24u).xxxx);
        int4 fxo_expr_7 = (fxo_expr_6 + fxo_tmp_ssa_s43.xxxx);
        o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z) + (16u).xxxx)).z, asint((uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z) + (16u).xxxx)).z, asint((uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z) + (16u).xxxx)).z, asint((uint4(fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z, fxo_expr_7.z) + (16u).xxxx)).z)).x)).xyxx).xy;
        uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
        uint4 fxo_tmp_ssa_s58 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s59 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s60 = asuint((asfloat(uint4(g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(fxo_tmp_ssa_s43.xyzw.wwww).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_tmp_ssa_s61 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w, fxo_tmp_ssa_s43.w)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
        uint4 fxo_ssa_290_0 = asuint((dot(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_191_0.y, fxo_ssa_191_0.z, fxo_tmp_ssa_s19.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s61.x)).xyzw).xxxx));
        uint4 fxo_ssa_322_0 = asuint((dot(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_191_0.y, fxo_ssa_191_0.z, fxo_tmp_ssa_s19.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s58.x, fxo_tmp_ssa_s59.z, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s61.y)).xyzw).xxxx));
        uint4 fxo_ssa_334_0 = asuint((dot(asfloat(uint4(fxo_ssa_191_0.x, fxo_ssa_191_0.y, fxo_ssa_191_0.z, fxo_tmp_ssa_s19.w)).xyzw, asfloat(uint4(fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s59.y, fxo_tmp_ssa_s60.z, fxo_tmp_ssa_s61.z)).xyzw).xxxx));
        precise float4 fxo_precise_341 = ((-asfloat(uint4(fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.z, fxo_tmp_ssa_s61.x))) + asfloat(uint4(fxo_ssa_290_0.x, fxo_ssa_322_0.y, fxo_ssa_334_0.z, fxo_ssa_290_0.x)));
        uint4 fxo_ssa_341_0 = asuint((fxo_precise_341));
        uint4 fxo_expr_8 = asuint(fxo_ssa_341_0);
        uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.y, fxo_expr_8.z, fxo_expr_8.x);
        float4 fxo_expr_10 = asfloat(fxo_expr_9);
        float4 fxo_expr_11 = dot(fxo_expr_10.xyz, fxo_expr_10.xyz).xxxx;
        uint4 fxo_ssa_356_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z, asuint(fxo_expr_11).z)))));
        float4 fxo_expr_12 = asfloat(fxo_expr_9);
        float4 fxo_expr_13 = dot(fxo_expr_12.xyz, fxo_expr_12.xyz).xxxx;
        uint4 fxo_ssa_361_0 = asuint((sqrt(asfloat(uint4(asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z, asuint(fxo_expr_13).z)))));
        precise float4 fxo_precise_366 = (asfloat(uint4(fxo_ssa_356_0.w, fxo_ssa_356_0.w, fxo_ssa_356_0.w, fxo_ssa_356_0.w)) * asfloat(uint4(asuint(fxo_ssa_341_0).x, asuint(fxo_ssa_341_0).y, asuint(fxo_ssa_341_0).z, asuint(fxo_ssa_341_0).x)));
        uint4 fxo_ssa_366_0 = asuint((fxo_precise_366));
        precise float4 fxo_precise_373 = mad(asfloat(uint4(asuint(fxo_ssa_366_0).x, asuint(fxo_ssa_366_0).y, asuint(fxo_ssa_366_0).z, asuint(fxo_ssa_366_0).x)), asfloat(uint4(fxo_ssa_361_0.z, fxo_ssa_361_0.z, fxo_ssa_361_0.z, fxo_ssa_361_0.z)), asfloat(uint4(fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.z, fxo_tmp_ssa_s61.x)));
        uint4 fxo_ssa_373_0 = asuint((fxo_precise_373));
        uint4 fxo_ssa_392_0 = ((uint4)((asuint(uint4(fxo_ssa_173_0.y, fxo_ssa_173_0.y, fxo_ssa_173_0.y, fxo_ssa_173_0.y)) >> (asuint(uint4(16u, 8u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint fxo_expr_14 = fxo_ssa_173_0.y;
        uint4 fxo_expr_15 = uint4(fxo_expr_14, fxo_expr_14, fxo_expr_14, fxo_expr_14);
        uint4 fxo_expr_16 = (fxo_expr_15 & (255u).xxxx);
        uint4 fxo_ssa_414_0 = asuint((float4(uint4(fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y, fxo_expr_16.y))));
        precise float4 fxo_precise_419 = mad((-asfloat(uint4(fxo_ssa_414_0.y, fxo_ssa_414_0.y, fxo_ssa_414_0.y, fxo_ssa_414_0.y))), (0.003921569f).xxxx, (1.0f).xxxx);
        uint4 fxo_ssa_419_0 = asuint((fxo_precise_419));
        uint4 fxo_ssa_429_0 = asuint((float4(uint4(fxo_ssa_392_0.x, fxo_ssa_392_0.y, fxo_ssa_392_0.x, fxo_ssa_392_0.x))));
        uint4 fxo_tmp_expr_s85 = uint4(fxo_tmp_ssa_s61.x, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.z, fxo_tmp_ssa_s61.x);
        precise float4 fxo_tmp_expr_s86 = dot(asfloat(fxo_tmp_expr_s85).xyz, float4(1.0f, 1.0f, 1.0f, 0.0f).xyz).xxxx;
        precise float4 fxo_precise_434 = mad(asfloat(uint4(fxo_ssa_429_0.y, fxo_ssa_429_0.y, fxo_ssa_429_0.y, fxo_ssa_429_0.y)), (0.003921569f).xxxx, asfloat(uint4(asuint(fxo_tmp_expr_s86).z, asuint(fxo_tmp_expr_s86).z, asuint(fxo_tmp_expr_s86).z, asuint(fxo_tmp_expr_s86).z)));
        uint4 fxo_ssa_434_0 = asuint((fxo_precise_434));
        precise float4 fxo_precise_443 = (asfloat(uint4(fxo_ssa_429_0.x, fxo_ssa_429_0.x, fxo_ssa_429_0.x, fxo_ssa_429_0.x)) * (0.003921569f).xxxx);
        uint4 fxo_ssa_443_0 = asuint((fxo_precise_443));
        uint4 fxo_ssa_450_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_373_0).x, asuint(fxo_ssa_373_0).y, asuint(fxo_ssa_373_0).z, asuint(fxo_ssa_373_0).x)).xyz, asfloat(uint4(asuint(fxo_ssa_434_0).y, asuint(fxo_ssa_434_0).y, asuint(fxo_ssa_434_0).y, asuint(fxo_ssa_434_0).y)).xyz).xxxx));
        precise float4 fxo_precise_457 = (asfloat(uint4(fxo_ssa_450_0.x, fxo_ssa_450_0.x, asuint(fxo_ssa_434_0).y, asuint(fxo_ssa_434_0).y)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
        precise float4 fxo_precise_465 = (fxo_precise_457 * float4(1.975f, 0.793f, 0.375f, 0.193f));
        uint4 fxo_ssa_475_0 = asuint((frac(fxo_precise_465)));
        precise float4 fxo_precise_480 = mad(asfloat(fxo_ssa_475_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_tmp_precise_s96 = (float4(g_windParams.p1.x, g_windParams.p1.y, g_windParams.p1.z, g_windParams.p1.w).xxxx * (0.05f).xxxx);
        uint4 fxo_tmp_ssa_s97 = asuint((fxo_tmp_precise_s96));
        precise float4 fxo_precise_503 = mad(fxo_precise_480, asfloat(uint4(asuint(fxo_tmp_ssa_s97).w, asuint(fxo_tmp_ssa_s97).w, asuint(fxo_tmp_ssa_s97).w, asuint(fxo_tmp_ssa_s97).w)), float4(0.5f, 0.5f, 0.5f, 0.5f));
        uint4 fxo_ssa_515_0 = asuint((frac(fxo_precise_503)));
        precise float4 fxo_precise_520 = mad(asfloat(fxo_ssa_515_0), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(-1.0f, -1.0f, -1.0f, -1.0f));
        precise float4 fxo_precise_535 = (abs(fxo_precise_520) * abs(fxo_precise_520));
        precise float4 fxo_precise_544 = mad((-abs(fxo_precise_520)), float4(2.0f, 2.0f, 2.0f, 2.0f), float4(3.0f, 3.0f, 3.0f, 3.0f));
        precise float4 fxo_precise_560 = (fxo_precise_544 * fxo_precise_535);
        precise float4 fxo_precise_567 = (fxo_precise_560.ywyy + fxo_precise_560.xzxx);
        uint4 fxo_ssa_567_0 = asuint((fxo_precise_567));
        uint4 fxo_ssa_574_0 = ((uint4)((asuint(uint4(fxo_ssa_191_0.w, fxo_ssa_191_0.w, fxo_ssa_191_0.w, fxo_ssa_191_0.w)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
        uint fxo_expr_19 = fxo_ssa_191_0.w;
        uint4 fxo_expr_20 = uint4(fxo_expr_19, fxo_expr_19, fxo_expr_19, fxo_expr_19);
        uint4 fxo_expr_21 = (fxo_expr_20 & (255u).xxxx);
        uint4 fxo_ssa_596_0 = asuint((float4(uint4(fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w, fxo_expr_21.w))));
        uint4 fxo_ssa_601_0 = asuint((float4(uint4(fxo_ssa_574_0.x, fxo_ssa_574_0.x, fxo_ssa_574_0.y, fxo_ssa_574_0.x))));
        precise float4 fxo_precise_606 = mad(asfloat(uint4(fxo_ssa_596_0.x, fxo_ssa_601_0.y, fxo_ssa_601_0.z, fxo_ssa_596_0.x)), float4(0.007874016f, 0.007874016f, 0.007874016f, 0.0f), float4(-1.0f, -1.0f, -1.0f, 0.0f));
        uint4 fxo_ssa_606_0 = asuint((fxo_precise_606));
        uint4 fxo_ssa_621_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_606_0).x, asuint(fxo_ssa_606_0).y, asuint(fxo_ssa_606_0).z, asuint(fxo_ssa_606_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s58.y, fxo_tmp_ssa_s59.x, fxo_tmp_ssa_s60.x, fxo_tmp_ssa_s58.y)).xyz).xxxx));
        uint4 fxo_ssa_628_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_606_0).x, asuint(fxo_ssa_606_0).y, asuint(fxo_ssa_606_0).z, asuint(fxo_ssa_606_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s58.x, fxo_tmp_ssa_s59.z, fxo_tmp_ssa_s60.y, fxo_tmp_ssa_s58.x)).xyz).xxxx));
        uint4 fxo_ssa_635_0 = asuint((dot(asfloat(uint4(asuint(fxo_ssa_606_0).x, asuint(fxo_ssa_606_0).y, asuint(fxo_ssa_606_0).z, asuint(fxo_ssa_606_0).x)).xyz, asfloat(uint4(fxo_tmp_ssa_s58.z, fxo_tmp_ssa_s59.y, fxo_tmp_ssa_s60.z, fxo_tmp_ssa_s58.z)).xyz).xxxx));
        uint4 fxo_expr_22 = uint4(fxo_ssa_621_0.x, fxo_ssa_628_0.y, fxo_ssa_635_0.z, fxo_ssa_621_0.x);
        float4 fxo_expr_23 = asfloat(fxo_expr_22);
        float4 fxo_expr_24 = dot(fxo_expr_23.xyz, fxo_expr_23.xyz).xxxx;
        uint4 fxo_ssa_649_0 = asuint((rsqrt(asfloat(uint4(asuint(fxo_expr_24).w, asuint(fxo_expr_24).w, asuint(fxo_expr_24).w, asuint(fxo_expr_24).w)))));
        precise float4 fxo_precise_654 = (asfloat(uint4(fxo_ssa_649_0.w, fxo_ssa_649_0.w, fxo_ssa_649_0.w, fxo_ssa_649_0.w)) * asfloat(uint4(fxo_ssa_621_0.x, fxo_ssa_628_0.y, fxo_ssa_635_0.z, fxo_ssa_621_0.x)));
        uint4 fxo_ssa_654_0 = asuint((fxo_precise_654));
        uint4 fxo_tmp_ssa_s123 = asuint((asfloat(uint4(g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 0u], g_packedMaterialsBase[asuint(uint4(fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x, fxo_tmp_ssa_s44.x)).x].words[(asuint((4u).xxxx).x >> 2u) + 1u]))));
        r0.x = fxo_tmp_ssa_s44.x;
        r0.y = asuint(fxo_ssa_419_0).y;
        r0.z = asuint(fxo_ssa_443_0).z;
        r0.w = fxo_ssa_649_0.w;
        r1.xyz = asuint(fxo_ssa_373_0).xyz;
        r1.w = fxo_tmp_ssa_s43.w;
        r2.xy = asuint(fxo_ssa_567_0).xy;
        r2.zw = fxo_tmp_ssa_s123.zw;
        r3.xyz = asuint(fxo_ssa_654_0).xyz;
        r3.w = asuint(fxo_precise_560).w;
        r4.x = fxo_tmp_ssa_s58.x;
        r4.y = fxo_tmp_ssa_s59.z;
        r4.z = fxo_tmp_ssa_s60.y;
        r4.w = fxo_tmp_ssa_s61.y;
        r5.x = fxo_ssa_621_0.x;
        r5.y = fxo_ssa_628_0.y;
        r5.z = fxo_ssa_635_0.z;
        r5.w = fxo_tmp_ssa_s61.x;
        r6.x = fxo_tmp_ssa_s58.z;
        r6.y = fxo_tmp_ssa_s59.y;
        r6.z = fxo_tmp_ssa_s60.z;
        r6.w = fxo_tmp_ssa_s61.z;
        r7.x = fxo_ssa_596_0.x;
        r7.yz = fxo_ssa_601_0.yz;
        r7.w = asuint(fxo_precise_535).w;
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        if (ShadowAlgo == 0) {

            v0.x = asfloat(input.sv_vertexid0);
            v1.x = asfloat(input.sv_instanceid0);

            uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
            uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u]))));
            uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
            uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
            uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
            uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
            uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
            uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
            uint4 fxo_ssa_110_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
            uint4 fxo_ssa_121_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x)).x)).xxxx));
            uint4 fxo_ssa_130_0 = (uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x) >> (uint4(fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x) & 31u));
            uint fxo_expr_6 = fxo_ssa_130_0.x;
            uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
            uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
            uint4 fxo_ssa_153_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
            uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
            int4 fxo_expr_10 = (fxo_expr_9 * (24u).xxxx);
            uint fxo_tmp_expr_s16 = fxo_tmp_ssa_s2.y;
            uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16);
            int4 fxo_expr_13 = (fxo_expr_10 + fxo_tmp_expr_s17);
            o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x)).x)).xyxx).xy;
            uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
            uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s22 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
            r0.xyz = fxo_tmp_ssa_s23.xyz;
            r0.w = fxo_tmp_ssa_s3.w;
            r1.xyz = fxo_ssa_153_0.xyz;
            r1.w = fxo_tmp_ssa_s19.w;
            r2.xyz = fxo_tmp_ssa_s20.xyz;
            r3.x = fxo_tmp_ssa_s20.z;
            r3.y = fxo_tmp_ssa_s21.x;
            r3.z = fxo_tmp_ssa_s22.y;
            r4.xyz = fxo_tmp_ssa_s21.xyz;
            r5.xyz = fxo_tmp_ssa_s22.xyz;
            o3.x = (asfloat(r0.wwww)).x;
            r3.w = r0.yyyy.w;
            precise float4 fxo_tmp_expr_s24 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s25 = (asfloat(uint4(asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
            uint4 fxo_tmp_ssa_s26 = asuint(dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx);
            r0.y = fxo_tmp_ssa_s26.y;
            r3.xyzw = asuint(fxo_tmp_precise_s25).xyzw;
            r4.x = r2.yyyy.x;
            r2.y = r4.zzzz.y;
            r4.z = r5.xxxx.z;
            r2.z = r5.zzzz.z;
            r4.w = r0.xxxx.w;
            r2.w = r0.zzzz.w;
            precise float4 fxo_tmp_expr_s27 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s28 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r3));
            precise float4 fxo_tmp_expr_s29 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s28);
            precise float4 fxo_tmp_precise_s31 = (fxo_tmp_precise_s30 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
            precise float4 fxo_tmp_precise_s32 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
            uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
            precise float4 fxo_tmp_precise_s34 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x)), fxo_tmp_precise_s31.wwww, fxo_tmp_precise_s31.zzzz);
            o0.z = (fxo_tmp_precise_s34).z;
            r0.xyzw = asuint(fxo_tmp_precise_s31).xyzw;
            r1.x = asuint(fxo_tmp_ssa_s33).x;
            r1.yzw = asuint(fxo_tmp_precise_s28).yzw;
            o0.xyw = (asfloat(r0.xyxw)).xyw;
            o2.w = (asfloat(r0.zzzz)).w;
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {

            v0.x = asfloat(input.sv_vertexid0);
            v1.x = asfloat(input.sv_instanceid0);

            uint4 fxo_tmp_ssa_s1 = asuint((asfloat(g_hashCountsAndOffsetsSRV[asuint(asuint(float4(asfloat(g_currentHashOffset), asfloat(g_currentTask), asfloat(g_currentTaskCount), asfloat(g_currentTechnique)).xxxx)).x]).xxxx.xxxx));
            uint4 fxo_tmp_ssa_s2 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s3 = asuint((asfloat(uint4(g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 0u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 1u], g_visibleMeshlets[asuint(uint4(asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x, asint((uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x) + asuint(v1.xxxx))).x)).x].words[(asuint((8u).xxxx).x >> 2u) + 2u]))));
            uint fxo_expr_0 = fxo_tmp_ssa_s3.x;
            uint4 fxo_expr_1 = uint4(fxo_expr_0, fxo_expr_0, fxo_expr_0, fxo_expr_0);
            uint4 fxo_expr_2 = (fxo_expr_1 + asuint(v0.xxxx));
            uint fxo_expr_3 = fxo_tmp_ssa_s3.x;
            uint4 fxo_expr_4 = uint4(fxo_expr_3, fxo_expr_3, fxo_expr_3, fxo_expr_3);
            uint4 fxo_expr_5 = (fxo_expr_4 + asuint(v0.xxxx));
            uint4 fxo_ssa_110_0 = ((uint4)((asuint((0u).xxxx) & ~(((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u))) | ((asuint(uint4(asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x, asint(fxo_expr_5).x)) << (asuint((3u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((2u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((2u).xxxx), 32u) != 0u))) << (asuint((3u).xxxx) & 31u)))));
            uint4 fxo_ssa_121_0 = asuint((asfloat(g_meshletTriangles.Load4(asuint(uint4((uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x, (uint4(asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x, asint(fxo_expr_2).x) & (4294967292u).xxxx).x)).x)).xxxx));
            uint4 fxo_ssa_130_0 = (uint4(fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x, fxo_ssa_121_0.x) >> (uint4(fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x, fxo_ssa_110_0.x) & 31u));
            uint fxo_expr_6 = fxo_ssa_130_0.x;
            uint4 fxo_expr_7 = uint4(fxo_expr_6, fxo_expr_6, fxo_expr_6, fxo_expr_6);
            uint4 fxo_expr_8 = (fxo_expr_7 & (255u).xxxx);
            uint4 fxo_ssa_153_0 = asuint((asfloat(g_globalVertexBuffer.Load4(asuint(uint4(((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x, ((uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x) * (24u).xxxx) + uint4(fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y, fxo_tmp_ssa_s2.y)).x)).x)).xyzx));
            uint4 fxo_expr_9 = uint4(fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x, fxo_expr_8.x);
            int4 fxo_expr_10 = (fxo_expr_9 * (24u).xxxx);
            uint fxo_tmp_expr_s16 = fxo_tmp_ssa_s2.y;
            uint4 fxo_tmp_expr_s17 = uint4(fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16, fxo_tmp_expr_s16);
            int4 fxo_expr_13 = (fxo_expr_10 + fxo_tmp_expr_s17);
            o1.xy = (asfloat(g_globalVertexBuffer.Load4(asuint(uint4(asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x, asint((uint4(fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x, fxo_expr_13.x) + (16u).xxxx)).x)).x)).xyxx).xy;
            uint4 fxo_tmp_ssa_s19 = asuint(((1.0f).xxxx));
            uint4 fxo_tmp_ssa_s20 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((0u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s21 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((16u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s22 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((32u).xxxx).x >> 2u) + 0u]))));
            uint4 fxo_tmp_ssa_s23 = asuint((asfloat(uint4(g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 1u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 2u], g_instanceParams[asuint(uint4(fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z, fxo_tmp_ssa_s3.z)).x].words[(asuint((48u).xxxx).x >> 2u) + 0u]))));
            r0.xyz = fxo_tmp_ssa_s23.xyz;
            r0.w = fxo_tmp_ssa_s3.w;
            r1.xyz = fxo_ssa_153_0.xyz;
            r1.w = fxo_tmp_ssa_s19.w;
            r2.xyz = fxo_tmp_ssa_s20.xyz;
            r3.x = fxo_tmp_ssa_s20.z;
            r3.y = fxo_tmp_ssa_s21.x;
            r3.z = fxo_tmp_ssa_s22.y;
            r4.xyz = fxo_tmp_ssa_s21.xyz;
            r5.xyz = fxo_tmp_ssa_s22.xyz;
            o3.x = (asfloat(r0.wwww)).x;
            r3.w = r0.yyyy.w;
            precise float4 fxo_tmp_expr_s24 = dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s25 = (asfloat(uint4(asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y, asuint(fxo_tmp_expr_s24).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
            uint4 fxo_tmp_ssa_s26 = asuint(dot(asfloat(r1).xyzw, asfloat(r3).xyzw).xxxx);
            r0.y = fxo_tmp_ssa_s26.y;
            r3.xyzw = asuint(fxo_tmp_precise_s25).xyzw;
            r4.x = r2.yyyy.x;
            r2.y = r4.zzzz.y;
            r4.z = r5.xxxx.z;
            r2.z = r5.zzzz.z;
            r4.w = r0.xxxx.w;
            r2.w = r0.zzzz.w;
            precise float4 fxo_tmp_expr_s27 = dot(asfloat(r1).xyzw, asfloat(r4).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s28 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y, asuint(fxo_tmp_expr_s27).y)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), asfloat(r3));
            precise float4 fxo_tmp_expr_s29 = dot(asfloat(r1).xyzw, asfloat(r2).xyzw).xxxx;
            precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x, asuint(fxo_tmp_expr_s29).x)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s28);
            precise float4 fxo_tmp_precise_s31 = (fxo_tmp_precise_s30 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
            r0.xyzw = asuint(fxo_tmp_precise_s31).xyzw;
            r1.xyzw = asuint(fxo_tmp_precise_s28).xyzw;
            o0.xyzw = (asfloat(r0)).xyzw;
            o2.w = (asfloat(r0.zzzz)).w;
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
        }
        else {
            o0.xyzw = (asfloat(r1)).xyzw;
            o2.w = (asfloat(r1.zzzz)).w;
        }
    }
    else {
        o3.x = (asfloat(r0.xxxx)).x;
        precise float4 fxo_tmp_precise_s124 = (asfloat(r0.zzzz) * asfloat(r2.wwww));
        uint4 fxo_tmp_ssa_s125 = asuint((fxo_tmp_precise_s124));
        precise float4 fxo_tmp_precise_s126 = (asfloat(r3.xxyz) * asfloat(uint4(asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).x, asuint(fxo_tmp_ssa_s125).x)));
        uint4 fxo_tmp_ssa_s127 = asuint((fxo_tmp_precise_s126));
        precise float4 fxo_tmp_precise_s128 = mad(asfloat(r2.xxxx), asfloat(uint4(asuint(fxo_tmp_ssa_s127).x, asuint(fxo_tmp_ssa_s127).x, asuint(fxo_tmp_ssa_s127).z, asuint(fxo_tmp_ssa_s127).w)), asfloat(r1.xxyz));
        uint4 fxo_tmp_ssa_s129 = asuint((fxo_tmp_precise_s128));
        precise float4 fxo_tmp_precise_s130 = (asfloat(uint4(r0.y, r0.y, r0.y, r0.y)) * asfloat(r2.yyyy));
        uint4 fxo_tmp_ssa_s131 = asuint((fxo_tmp_precise_s130));
        precise float4 fxo_tmp_precise_s132 = (asfloat(uint4(asuint(fxo_tmp_ssa_s131).y, asuint(fxo_tmp_ssa_s131).y, asuint(fxo_tmp_ssa_s131).y, asuint(fxo_tmp_ssa_s131).y)) * float4(g_windParams.p0.x, g_windParams.p0.y, g_windParams.p0.z, g_windParams.p0.w).xxyx);
        uint4 fxo_tmp_ssa_s133 = asuint((fxo_tmp_precise_s132));
        precise float4 fxo_tmp_precise_s134 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s133).x, asuint(fxo_tmp_ssa_s131).y, asuint(fxo_tmp_ssa_s133).z, asuint(fxo_tmp_ssa_s133).x)), asfloat(r2.zzzz), asfloat(uint4(asuint(fxo_tmp_ssa_s129).x, asuint(fxo_tmp_ssa_s129).z, asuint(fxo_tmp_ssa_s129).w, asuint(fxo_tmp_ssa_s129).x)));
        uint4 fxo_tmp_ssa_s135 = asuint((fxo_tmp_precise_s134));
        precise float4 fxo_tmp_precise_s136 = (asfloat(uint4(asuint(fxo_tmp_ssa_s135).y, asuint(fxo_tmp_ssa_s135).y, asuint(fxo_tmp_ssa_s135).y, asuint(fxo_tmp_ssa_s135).y)) * float4(g_viewProjMat[1][0], g_viewProjMat[1][1], g_viewProjMat[1][2], g_viewProjMat[1][3]));
        precise float4 fxo_tmp_precise_s137 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s135).x, asuint(fxo_tmp_ssa_s135).x, asuint(fxo_tmp_ssa_s135).x, asuint(fxo_tmp_ssa_s135).x)), float4(g_viewProjMat[0][0], g_viewProjMat[0][1], g_viewProjMat[0][2], g_viewProjMat[0][3]), fxo_tmp_precise_s136);
        precise float4 fxo_tmp_precise_s138 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s135).z, asuint(fxo_tmp_ssa_s135).z, asuint(fxo_tmp_ssa_s135).z, asuint(fxo_tmp_ssa_s135).z)), float4(g_viewProjMat[2][0], g_viewProjMat[2][1], g_viewProjMat[2][2], g_viewProjMat[2][3]), fxo_tmp_precise_s137);
        precise float4 fxo_tmp_precise_s139 = (fxo_tmp_precise_s138 + float4(g_viewProjMat[3][0], g_viewProjMat[3][1], g_viewProjMat[3][2], g_viewProjMat[3][3]));
        if (ShadowAlgo == 0) {
            precise float4 fxo_tmp_precise_s32 = (float4(g_shadowAlgoParams.x, g_shadowAlgoParams.y, g_shadowAlgoParams.z, g_shadowAlgoParams.w).xxxx + (1e-04f).xxxx);
            uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
            precise float4 fxo_tmp_precise_s140 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).x)), fxo_tmp_precise_s139.wwww, fxo_tmp_precise_s139.zzzz);
            o0.z = (fxo_tmp_precise_s140).z;
            r0.xyzw = asuint(fxo_tmp_precise_s139).xyzw;
            r1.x = asuint(fxo_tmp_ssa_s33).x;
            r1.yzw = asuint(fxo_tmp_precise_s137).yzw;
            o0.xyw = (asfloat(r0.xyxw)).xyw;
            o2.w = (asfloat(r0.zzzz)).w;
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
        }
        else if (ShadowAlgo == 1 || ShadowAlgo == 2) {
            r0.xyzw = asuint(fxo_tmp_precise_s139).xyzw;
            r1.xyzw = asuint(fxo_tmp_precise_s137).xyzw;
            o0.xyzw = (asfloat(r0)).xyzw;
            o2.w = (asfloat(r0.zzzz)).w;
            o2.xyz = (float4(0.0f, 0.0f, 0.0f, 0.0f)).xyz;
        }
        else {
            r0.xyz = asuint(fxo_tmp_ssa_s135).xyz;
            r0.w = asuint(fxo_tmp_ssa_s129).w;
            r1.xyzw = asuint(fxo_tmp_precise_s139).xyzw;
            o0.xyzw = (asfloat(r1)).xyzw;
            o2.w = (asfloat(r1.zzzz)).w;
            precise float4 fxo_tmp_precise_s141 = (asfloat(r0.yyyy) * float4(g_asmIndexTexMat[1][0], g_asmIndexTexMat[1][1], g_asmIndexTexMat[1][2], g_asmIndexTexMat[1][3]).xyzx);
            uint4 fxo_tmp_ssa_s142 = asuint((fxo_tmp_precise_s141));
            precise float4 fxo_tmp_precise_s143 = mad(asfloat(r0.xxxx), float4(g_asmIndexTexMat[0][0], g_asmIndexTexMat[0][1], g_asmIndexTexMat[0][2], g_asmIndexTexMat[0][3]).xyxz, asfloat(uint4(asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).y, asuint(fxo_tmp_ssa_s142).x, asuint(fxo_tmp_ssa_s142).z)));
            uint4 fxo_tmp_ssa_s144 = asuint((fxo_tmp_precise_s143));
            precise float4 fxo_tmp_precise_s145 = mad(asfloat(uint4(r0.z, r0.z, r0.z, r0.z)), float4(g_asmIndexTexMat[2][0], g_asmIndexTexMat[2][1], g_asmIndexTexMat[2][2], g_asmIndexTexMat[2][3]).xyzx, asfloat(uint4(asuint(fxo_tmp_ssa_s144).x, asuint(fxo_tmp_ssa_s144).y, asuint(fxo_tmp_ssa_s144).w, asuint(fxo_tmp_ssa_s144).x)));
            uint4 fxo_tmp_ssa_s146 = asuint((fxo_tmp_precise_s145));
            precise float4 fxo_tmp_precise_s147 = (asfloat(uint4(asuint(fxo_tmp_ssa_s146).x, asuint(fxo_tmp_ssa_s146).y, asuint(fxo_tmp_ssa_s146).z, asuint(fxo_tmp_ssa_s146).x)) + float4(g_asmIndexTexMat[3][0], g_asmIndexTexMat[3][1], g_asmIndexTexMat[3][2], g_asmIndexTexMat[3][3]).xyzx);
            o2.xyz = (fxo_tmp_precise_s147).xyz;
            o3.y = ((0.0f).xxxx).y;
            r0.xyz = asuint(fxo_tmp_ssa_s146).xyz;
            r0.w = asuint(fxo_tmp_ssa_s144).w;
            r1.xyz = asuint(fxo_tmp_ssa_s142).xyz;
        }
    }
    if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3) {
        o3.y = ((0.0f).xxxx).y;
    }
    else {
        if (ShadowAlgo == 0 || ShadowAlgo == 1 || ShadowAlgo == 2) {
            o3.y = ((0.0f).xxxx).y;
        }
        else {
        }
    }
    output.sv_position0 = o0.xyzw;
    output.texcoord0 = o1.xy;
    output.texcoord1 = o2.xyzw;
    output.texcoord2 = asuint(o3.x);
    output.texcoord3 = asuint(o3.y);
    return output;
}

PS_OUTPUT_2 fxo_entry5(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
{
    PS_OUTPUT_2 output;
    if (ShadowAlgo <= 1)
    {
        output.sv_target0 = input.texcoord1.w;
    }
    else
    {
        output.sv_target0 = min(max(abs(ddy(input.texcoord1.w)), abs(ddx(input.texcoord1.w))), 1.0);
    }
    if (AlphaTestEnable)
    {
        uint words = g_packedMaterialsBase[input.texcoord2].words[0];
        uint words1 = g_packedMaterialsBase[input.texcoord2].words[6];
        uint words2 = g_packedMaterialsBase[input.texcoord2].words[13];
        uint words3 = g_packedMaterialsBase[input.texcoord2].words[14];
        uint words4 = g_packedMaterialsBase[input.texcoord2].words[15];
        uint words5 = g_packedMaterialsBase[input.texcoord2].words[16];
        bool condition = (words >> 3u & 1u) != 0u;
        float textureAtlasBC3X, textureAtlasBC1Z;
        if (condition)
        {
            float2 value = frac(input.texcoord0);
            textureAtlasBC3X = 0.0;
            textureAtlasBC1Z = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(words4) * value.x + asfloat(words2), asfloat(words5) * value.y + asfloat(words3),
                float(int(words1 >> 16u)))).z;
        }
        else
        {
            float2 value1 = frac(input.texcoord0);
            textureAtlasBC3X = g_textureAtlasBC3.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
                float3(asfloat(words4) * value1.x + asfloat(words2), asfloat(words5) * value1.y + asfloat(words3),
                float(int(words1 >> 16u)))).x;
            textureAtlasBC1Z = 0.0;
        }
        if ((condition ? textureAtlasBC1Z : textureAtlasBC3X) - float(int(words >> 16u)) * 0.003921569 - 1e-08 < 0.0)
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
            StencilRef = 128;
            StencilMask = 240;
            StencilWriteMask = 240;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = (g_writeGBufferVelocity) ? ALL : NONE;
            ColorWriteMask4 = (g_canWriteToEmissive) ? RED | GREEN | BLUE : NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry1(alphaTestEnable, ditherTestEnable, g_vertexColorMode, g_writeGBufferVelocity);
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
        VertexShader = compile vs_5 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry3();
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
        VertexShader = compile vs_5 fxo_entry4(g_shadowAlgo, g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry5(alphaTestEnable, g_shadowAlgo);
    }
}

