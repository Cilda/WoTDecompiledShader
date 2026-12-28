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

struct VisibleMeshlet
{
    uint vertexOffset;
    uint colorOffset;
    uint triangleOffset;
    uint instanceId;
    uint nonInstancedMaterialId;
    uint instancedMaterialHotId;
    uint instancedMaterialColdId;
    uint padding;
};

struct CamoRepaintMaterialParams
{
    float4 baseColor;
    float4 repaintColor1;
    float4 repaintColor2;
    float4 repaintColor3;
    float4 repaintMetallic;
    float4 repaintGloss;
    uint useNewWear;
    float repaintDetailFactor;
    float4 camoEmissionParams;
    float4 tintTiling;
    float4 glossCamo;
    float4 metallicCamo;
    float4 colorTint1;
    float4 colorTint2;
    float4 colorTint3;
    float4 colorTint4;
    float2 tintRotation;
    float camoNormalStrength;
    uint useNMCamoTex;
    uint useTintColor;
    float aging;
    uint textureAtlasIdxAndFormat[5];
    float4 textureAtlasOffsetAndRes[5];
};

struct GpuDecalsMaterialParams
{
    uint gpuDecalsBlockInfo;
};

struct PackedMaterialInstancedDataCold
{
    CamoRepaintMaterialParams camoRepaint;
    GpuDecalsMaterialParams gpuDecals;
};

struct DirtMaterialParams
{
    float4 tankSize;
    float4 dirtWetParams;
    float waterLevelWS;
};

struct EdgeDrawerMaterialParams
{
    uint usePreciseEdge;
};

struct VisibilityTunnelMaterialParams
{
    uint useVisibilityTunnel;
};

struct DissolveMaterialParams
{
    uint enableDissolve;
    float dissolveFactor;
};

struct PackedMaterialInstancedDataHot
{
    DirtMaterialParams dirt;
    EdgeDrawerMaterialParams edgeDrawer;
    VisibilityTunnelMaterialParams visTunnel;
    DissolveMaterialParams dissolve;
};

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
StructuredBuffer<PackedMaterialInstancedDataCold> g_packedMaterialsCold;
StructuredBuffer<PackedMaterialInstancedDataHot> g_packedMaterialsHot;
StructuredBuffer g_visibleSubMeshesSRV;
StructuredBuffer<VisibleMeshlet> g_visibleMeshlets;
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
    uint value = g_hashCountsAndOffsetsSRV[g_currentHashOffset] + input.sv_instanceid0;
    uint instanceId = g_visibleMeshlets[value].instanceId;
    uint nonInstancedMaterialId = g_visibleMeshlets[value].nonInstancedMaterialId;
    uint value1 = g_visibleMeshlets[value].triangleOffset + input.sv_vertexid0;
    uint value2 = g_meshletTriangles.Load(value1 & 0xfffffffcu) >> (((value1 & 3u) << 3) | 0u);
    uint value3 = (value2 & 255u) * 24u + g_visibleMeshlets[value].vertexOffset;
    uint4 globalVertexBufferSample = g_globalVertexBuffer.Load4(value3);
    uint words = g_instanceParams[instanceId].words[12];
    uint words1 = g_instanceParams[instanceId].words[13];
    uint words2 = g_instanceParams[instanceId].words[14];
    uint words3 = g_instanceParams[instanceId].words[2];
    uint words4 = g_instanceParams[instanceId].words[0];
    uint words5 = g_instanceParams[instanceId].words[1];
    uint words6 = g_instanceParams[instanceId].words[5];
    uint words7 = g_instanceParams[instanceId].words[4];
    uint words8 = g_instanceParams[instanceId].words[6];
    uint words9 = g_instanceParams[instanceId].words[8];
    uint words10 = g_instanceParams[instanceId].words[9];
    uint words11 = g_instanceParams[instanceId].words[10];
    float dotProduct = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(words5), asfloat(words6), asfloat(words10), asfloat(words1)));
    float dotProduct1 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(words4), asfloat(words7), asfloat(words9), asfloat(words)));
    float dotProduct2 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(words3), asfloat(words8), asfloat(words11), asfloat(words2)));
    float sum9 = float(globalVertexBufferSample.w & 255u) * 0.007874016 - 1.0;
    float2 sum10 = float2(globalVertexBufferSample.w >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(float3(dot(float3(sum9, sum10),
        float3(asfloat(words4), asfloat(words7), asfloat(words9))),
        dot(float3(sum9, sum10), float3(asfloat(words5), asfloat(words6), asfloat(words10))),
        dot(float3(sum9, sum10), float3(asfloat(words3), asfloat(words8), asfloat(words11)))));
    uint words13 = g_instanceParams[instanceId].words[28];
    uint words14 = g_instanceParams[instanceId].words[29];
    uint words15 = g_instanceParams[instanceId].words[30];
    float dotProduct4 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[17]), asfloat(g_instanceParams[instanceId].words[21]),
        asfloat(g_instanceParams[instanceId].words[25]), asfloat(words14)));
    float dotProduct5 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[18]), asfloat(g_instanceParams[instanceId].words[22]),
        asfloat(g_instanceParams[instanceId].words[26]), asfloat(words15)));
    float dotProduct6 = dot(float4(asfloat(globalVertexBufferSample.xyz), 1.0),
        float4(asfloat(g_instanceParams[instanceId].words[16]), asfloat(g_instanceParams[instanceId].words[20]),
        asfloat(g_instanceParams[instanceId].words[24]), asfloat(words13)));

    output.normal0 = direction;
    output.texcoord1 = uint3(nonInstancedMaterialId, g_visibleMeshlets[value].instancedMaterialColdId,
        g_visibleMeshlets[value].instancedMaterialHotId);
    output.texcoord2 = 0u;
    output.texcoord0 = asfloat(g_globalVertexBuffer.Load2(value3 + 16u));
    output.texcoord5.w = 1.0;

    float value5, sum13, product13, sum20, sum14, sum21, sum22, sum12;
    float2 product5, product12;
    float3 product16;
    float4 transformed, transformed1;
    uint globalColorBufferSample;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        globalColorBufferSample = g_globalColorBuffer.Load((((value2 & 255u) << 2) | 0u)
            + g_visibleMeshlets[value].colorOffset);

        float sum = dotProduct1 - asfloat(words);
        float sum1 = dotProduct - asfloat(words1);
        float sum2 = dotProduct2 - asfloat(words2);
        float3 product = normalize(float3(sum, sum1, sum2)) * length(float3(sum, sum1, sum2));
        float sum3 = product.x + asfloat(words);
        float sum4 = product.y + asfloat(words1);
        float sum5 = product.z + asfloat(words2);
        float2 value4 = float2(globalColorBufferSample >> uint2(16u, 8u) & 255u);
        float product1 = value4.y * 0.003921569;
        float sum6 = product1 + dot(float3(asfloat(words), asfloat(words1), asfloat(words2)), float3(1.0, 1.0, 1.0));
        float dotProduct3 = dot(float3(sum3, sum4, sum5), sum6.xxx);
        float product2 = g_windParams.p1.x * 0.05;
        float2 sum7 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product2 + 0.5) * 2.0
            - 1.0;
        float2 sum8 = frac((frac((sum6 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product2 + 0.5) * 2.0 - 1.0;
        float2 product3 = (3.0 - abs(sum7) * 2.0) * (abs(sum7) * abs(sum7));
        float2 product4 = (3.0 - abs(sum8) * 2.0) * (abs(sum8) * abs(sum8));

        product5 = value4 * 0.003921569;

        uint words12 = g_packedMaterialsBase[nonInstancedMaterialId].words[1];
        float3 product6 = direction * (asfloat(g_packedMaterialsBase[nonInstancedMaterialId].words[2]) * product5.x);
        float3 product7 = (product3.y + product3.x) * product6;

        value5 = float(globalColorBufferSample & 255u);

        float sum11 = 1.0 - value5 * 0.003921569;
        float product8 = sum11 * (product4.y + product4.x);

        sum13 = product8 * asfloat(words12) + (product7.y + sum4);

        float2 product9 = product8 * g_windParams.p0.xy * asfloat(words12);

        sum12 = product9.x + (product7.x + sum3);
        sum14 = product9.y + (product7.z + sum5);
        transformed1 = mul(float4(float3(sum12, sum13, sum14), 1.0), g_jitteredViewProjMat);

        float sum15 = dotProduct4 - asfloat(words14);
        float sum16 = dotProduct5 - asfloat(words15);
        float sum17 = product1 + dot(float3(asfloat(words13), asfloat(words14), asfloat(words15)),
            float3(1.0, 1.0, 1.0));
        float2 sum18 = frac((frac((sum17 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product2 + 0.5) * 2.0 - 1.0;
        float2 product10 = (3.0 - abs(sum18) * 2.0) * (abs(sum18) * abs(sum18));
        float product11 = sum11 * (product10.y + product10.x);

        product13 = product11 * asfloat(words12);
        product12 = g_windParams.p0.xy * product11 * asfloat(words12);

        float sum19 = dotProduct6 - asfloat(words13);
        float3 product14 = normalize(float3(sum19, sum15, sum16)) * length(float3(sum19, sum15, sum16));

        sum20 = product14.x + asfloat(words13);
        sum21 = product14.y + asfloat(words14);
        sum22 = product14.z + asfloat(words15);

        float dotProduct7 = dot(float3(sum20, sum21, sum22), sum17.xxx);
        float2 sum23 = frac((frac((dotProduct7 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product2 + 0.5) * 2.0
            - 1.0;
        float2 product15 = (3.0 - abs(sum23) * 2.0) * (abs(sum23) * abs(sum23));

        product16 = (product15.y + product15.x) * product6;
    }
    else
    {
        transformed = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat);
        output.sv_position0 = transformed;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.sv_position0 = transformed1;
        output.texcoord4 = float4(sum12, sum13, sum14, transformed1.w);
    }
    else
    {
        output.texcoord4 = float4(dotProduct1, dotProduct, dotProduct2, transformed.w);
        output.texcoord5.xyz = mul(float4(float3(dotProduct6, dotProduct4, dotProduct5), 1.0), g_reprojectionMat).xyw;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.texcoord5.xyz = mul(float4(float3(product12.x + (product16.x + sum20), product13
            + (product16.y + sum21), product12.y + (product16.z + sum22)), 1.0), g_reprojectionMat).xyw;
        output.texcoord7 = float4(product5, value5 * 0.003921569, float(globalColorBufferSample >> 24u) * 0.003921569);
    }
    else
    {
        output.texcoord7 = 0.0;
    }

    return output;
}

static const float2 fxo_table1_0[4] = {
    float2(1.0, 0.0), float2(0.0, -1.0), float2(-1.0, 0.0), float2(0.0, 1.0)
};
static const float fxo_table1_1[4] = {
    0.0, 1.0, 0.0, -1.0
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform int VertexColorMode, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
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
    bool4 condition15 = (words >> uint4(3u, 12u, 1u, 2u) & 1u) != 0u;
    float textureAtlasBC3W, textureAtlasBC1Z;
    float2 textureAtlasBC1Xy;

    if (condition15.x)
    {
        float2 value21 = frac(input.texcoord0);
        float4 textureAtlasBC1Sample = g_textureAtlasBC1.Sample(SS_FILTER_ANISOTROPIC_ADDRESS_CLAMP_shared,
            float3(asfloat(words5) * value21.x + asfloat(words3), asfloat(words6) * value21.y + asfloat(words4),
            float(int(words2 >> 16u))));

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
            float3(asfloat(words5) * value22.x + asfloat(words3), asfloat(words6) * value22.y + asfloat(words4),
            float(int(words2 >> 16u))));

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
    float value27;

    if (VertexColorMode != 3)
    {
        value27 = value26.x;
    }
    else
    {
        value27 = min(value26.x, input.texcoord7.w);
    }

    float sum4 = (condition15.x ? textureAtlasBC1Xy.x : textureAtlasBC3W) * 2.0 - 1.0;
    float sum5 = textureAtlasBC1Xy.y * 2.0 - 1.0;
    float sum6 = 1.0 - min(dot(float2(sum4, sum5), float2(sum4, sum5)), 1.0);
    float2 value28 = condition15.z ? float2(5.0, 133.0) : float2(4.0, 132.0);

    output.sv_target0 = float4(value26.zy, (words >> 4u & 1u) != 0u ? textureAtlasBC1Sample1.z : 0.0,
        (condition15.w ? value28.y : value28.x) * 0.003921569);
    output.sv_target2 = float4(lerp(value25.xyz, g_packedMaterialsCold[input.texcoord1.y].camoRepaint.colorTint1.xyz,
        (1.0 - value25.w) * (g_packedMaterialsCold[input.texcoord1.y].camoRepaint.useTintColor != 0u ? 1.0 : 0.0)),
        0.0);

    if (WriteGBufferVelocity)
    {
        output.sv_target3.xy = input.sv_position0.xy * g_TAAParams.zw - input.texcoord5.xy / input.texcoord5.z;
    }
    else
    {
        output.sv_target3.xy = 0.0;
    }

    output.sv_target3.zw = 0.0;
    output.sv_target4 = 0.0;
    output.sv_target1 = float4(normalize(sqrt(sum6) * product2 + (sum4 * direction + sum5 * sum7.yzx)) * 0.5 + 0.5, 1.0
        - value27);

    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 8.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(8.0, 0.125, 8.0, 0.125)
            : float4(-8.0, -0.125, -8.0, -0.125);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 3u);
        float value3 = value2 == 62u ? 0.83076924 : 0.33846155;
        bool condition = value2 == 61u;
        float value4 = value2 == 58u ? 0.86153847 : value2 == 59u ? 0.36923078 : value2 == 60u ? 0.95384616 : condition
            ? 0.46153846 : value3;
        bool condition1 = value2 == 57u;
        float value5 = value2 == 54u ? 0.092307694 : value2 == 55u ? 0.5846154 : value2 == 56u ? 0.9846154 : condition1
            ? 0.4923077 : value4;
        bool condition2 = value2 == 53u;
        float value6 = value2 == 50u ? 0.12307692 : value2 == 51u ? 0.61538464 : value2 == 52u ? 0.21538462
            : condition2 ? 0.7076923 : value5;
        bool condition3 = value2 == 49u;
        float value7 = value2 == 46u ? 0.8923077 : value2 == 47u ? 0.4 : value2 == 48u ? 0.24615385 : condition3
            ? 0.73846155 : value6;
        bool condition4 = value2 == 45u;
        float value8 = value2 == 42u ? 0.9230769 : value2 == 43u ? 0.43076923 : value2 == 44u ? 0.7692308 : condition4
            ? 0.2769231 : value7;
        bool condition5 = value2 == 41u;
        float value9 = value2 == 38u ? 0.15384616 : value2 == 39u ? 0.64615387 : value2 == 40u ? 0.8 : condition5
            ? 0.30769232 : value8;
        bool condition6 = value2 == 37u;
        float value10 = value2 == 34u ? 0.18461539 : value2 == 35u ? 0.6769231 : value2 == 36u ? 0.03076923
            : condition6 ? 0.52307695 : value9;
        bool condition7 = value2 == 33u;
        float value11 = value2 == 30u ? 0.84615386 : value2 == 31u ? 0.35384616 : value2 == 32u ? 0.06153846
            : condition7 ? 0.5538462 : value10;
        bool condition8 = value2 == 29u;
        float value12 = value2 == 26u ? 0.8153846 : value2 == 27u ? 0.32307693 : value2 == 28u ? 0.9692308 : condition8
            ? 0.47692308 : value11;
        bool condition9 = value2 == 25u;
        float value13 = value2 == 22u ? 0.10769231 : value2 == 23u ? 0.6 : value2 == 24u ? 0.93846154 : condition9
            ? 0.44615385 : value12;
        bool condition10 = value2 == 21u;
        float value14 = value2 == 18u ? 0.07692308 : value2 == 19u ? 0.5692308 : value2 == 20u ? 0.23076923
            : condition10 ? 0.72307694 : value13;
        bool condition11 = value2 == 17u;
        float value15 = value2 == 14u ? 0.9076923 : value2 == 15u ? 0.41538462 : value2 == 16u ? 0.2 : condition11
            ? 0.6923077 : value14;
        bool condition12 = value2 == 13u;
        float value16 = value2 == 10u ? 0.8769231 : value2 == 11u ? 0.3846154 : value2 == 12u ? 0.7846154 : condition12
            ? 0.2923077 : value15;
        bool condition13 = value2 == 9u;
        float value17 = value2 == 6u ? 0.16923077 : value2 == 7u ? 0.6615385 : value2 == 8u ? 0.75384617 : condition13
            ? 0.26153848 : value16;
        bool condition14 = value2 == 5u;
        float value18 = value2 == 2u ? 0.13846155 : value2 == 3u ? 0.63076925 : value2 == 4u ? 0.046153847
            : condition14 ? 0.53846157 : value17;

        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.015384615 : value2 == 1u ? 0.50769234 : value18) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (g_packedMaterialsHot[input.texcoord1.z].visTunnel.useVisibilityTunnel != 0u
        && g_visTunnelObjectsParams.enabled != 0)
    {
        float factor = saturate(length(input.texcoord4.xyz - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelObjectsParams.workingDistance);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - factor, g_visTunnelObjectsParams.opacityPower) * g_visTunnelObjectsParams.nearConeRadius
            + g_visTunnelObjectsParams.farConeRadius);
        float sum = min(g_screen.w * g_screen.x, g_visTunnelObjectsParams.maxAspectRatio) * ratio.x + 0.5;
        float sum1 = ratio.y + 0.5;
        float value19 = max(factor,
            max(max(g_visTunnelObjectsParams.minimumFade, 0.1),
            min(pow(tex2D(g_visTunnelObjectsSampler, float2(sum, sum1)).w, g_visTunnelObjectsParams.screenSpaceFactor),
            1.0)));
        float product1 = g_time.z * g_TAAParams2.y;
        uint value20 = uint(product1) & 3u;
        float2 tableValue = fxo_table1_0[value20];
        float dotProduct = dot(tableValue, input.sv_position0.xy);
        float dotProduct1 = dot(float2(fxo_table1_1[value20], tableValue.x), input.sv_position0.xy);

        if (value19 - frac(product1 * 0.41421357 + (dotProduct * 0.7548777 + dotProduct1 * 0.5698403)) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (VertexColorMode == 2)
    {
        if (value25.w + input.texcoord7.x - 1.0 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        if (min(condition15.x ? textureAtlasBC1Z : textureAtlasBC1Xy.x, 1.0) - float(int(words >> 16u)) * 0.003921569
            - 1e-08 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;
    uint value = g_hashCountsAndOffsetsSRV[g_currentHashOffset] + input.sv_instanceid0;
    uint instanceId = g_visibleMeshlets[value].instanceId;
    uint value1 = g_visibleMeshlets[value].triangleOffset + input.sv_vertexid0;
    uint value2 = g_meshletTriangles.Load(value1 & 0xfffffffcu) >> (((value1 & 3u) << 3) | 0u);
    uint value3 = (value2 & 255u) * 24u + g_visibleMeshlets[value].vertexOffset;
    uint words1 = g_instanceParams[instanceId].words[2];
    uint words2 = g_instanceParams[instanceId].words[0];
    uint words3 = g_instanceParams[instanceId].words[1];
    uint words4 = g_instanceParams[instanceId].words[5];
    uint words5 = g_instanceParams[instanceId].words[4];
    uint words6 = g_instanceParams[instanceId].words[6];
    uint words7 = g_instanceParams[instanceId].words[8];
    uint words8 = g_instanceParams[instanceId].words[9];
    uint words9 = g_instanceParams[instanceId].words[10];
    uint words10 = g_instanceParams[instanceId].words[12];
    uint words11 = g_instanceParams[instanceId].words[13];
    uint words12 = g_instanceParams[instanceId].words[14];
    float sum2, product, product1, sum4, product3;
    float2 product4, sum5;
    uint nonInstancedMaterialId, words;
    uint3 globalVertexBufferXyz;
    uint4 globalVertexBufferSample;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        nonInstancedMaterialId = g_visibleMeshlets[value].nonInstancedMaterialId;
        words = g_packedMaterialsBase[nonInstancedMaterialId].words[1];

        uint globalColorBufferSample = g_globalColorBuffer.Load((((value2 & 255u) << 2) | 0u)
            + g_visibleMeshlets[value].colorOffset);

        globalVertexBufferSample = g_globalVertexBuffer.Load4(value3);

        float2 value4 = float2(globalColorBufferSample >> uint2(16u, 8u) & 255u);

        sum2 = value4.y * 0.003921569
            + dot(float3(asfloat(words10), asfloat(words11), asfloat(words12)), float3(1.0, 1.0, 1.0));
        product = value4.x * 0.003921569;
        product1 = g_windParams.p1.x * 0.05;

        float2 sum3 = frac((frac((sum2 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product1 + 0.5) * 2.0 - 1.0;
        float2 product2 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));

        sum4 = float(globalVertexBufferSample.w & 255u) * 0.007874016 - 1.0;
        sum5 = float2(globalVertexBufferSample.w >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
        product3 = (1.0 - float(globalColorBufferSample & 255u) * 0.003921569) * (product2.y + product2.x);
        product4 = product3 * g_windParams.p0.xy * asfloat(words);
    }
    else
    {
        globalVertexBufferXyz = g_globalVertexBuffer.Load3(value3);
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        globalVertexBufferXyz = globalVertexBufferSample.xyz;
    }

    float dotProduct = dot(float4(asfloat(globalVertexBufferXyz), 1.0),
        float4(asfloat(words3), asfloat(words4), asfloat(words8), asfloat(words11)));
    float dotProduct1 = dot(float4(asfloat(globalVertexBufferXyz), 1.0),
        float4(asfloat(words1), asfloat(words6), asfloat(words9), asfloat(words12)));
    float dotProduct2 = dot(float4(asfloat(globalVertexBufferXyz), 1.0),
        float4(asfloat(words2), asfloat(words5), asfloat(words7), asfloat(words10)));

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float sum = dotProduct - asfloat(words11);
        float sum1 = dotProduct1 - asfloat(words12);
        float sum6 = dotProduct2 - asfloat(words10);
        float3 product5 = normalize(float3(sum6, sum, sum1)) * length(float3(sum6, sum, sum1));
        float sum7 = product5.x + asfloat(words10);
        float sum8 = product5.y + asfloat(words11);
        float sum9 = product5.z + asfloat(words12);
        float dotProduct3 = dot(float3(sum7, sum8, sum9), sum2.xxx);
        float2 sum10 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product1 + 0.5) * 2.0
            - 1.0;
        float2 product6 = (3.0 - abs(sum10) * 2.0) * (abs(sum10) * abs(sum10));

        if (VertexColorMode == 1)
        {
            product6 = product6.yx;
        }

        float3 product7 = (product6.x + product6.y)
            * (asfloat(g_packedMaterialsBase[nonInstancedMaterialId].words[2]) * product
            * normalize(float3(dot(float3(sum4, sum5), float3(asfloat(words2), asfloat(words5), asfloat(words7))),
            dot(float3(sum4, sum5), float3(asfloat(words3), asfloat(words4), asfloat(words8))),
            dot(float3(sum4, sum5), float3(asfloat(words1), asfloat(words6), asfloat(words9))))));

        output.sv_position0 = mul(float4(float3(product4.x + (product7.x + sum7), product3 * asfloat(words)
            + (product7.y + sum8), product4.y + (product7.z + sum9)), 1.0), g_jitteredViewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_jitteredViewProjMat);
    }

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
    uint value = g_hashCountsAndOffsetsSRV[g_currentHashOffset] + input.sv_instanceid0;
    uint instanceId = g_visibleMeshlets[value].instanceId;
    uint nonInstancedMaterialId = g_visibleMeshlets[value].nonInstancedMaterialId;
    uint value1 = g_visibleMeshlets[value].triangleOffset + input.sv_vertexid0;
    uint value2 = g_meshletTriangles.Load(value1 & 0xfffffffcu) >> (((value1 & 3u) << 3) | 0u);
    uint value3 = (value2 & 255u) * 24u + g_visibleMeshlets[value].vertexOffset;
    uint words = g_instanceParams[instanceId].words[2];
    uint words1 = g_instanceParams[instanceId].words[0];
    uint words2 = g_instanceParams[instanceId].words[1];
    uint words3 = g_instanceParams[instanceId].words[5];
    uint words4 = g_instanceParams[instanceId].words[4];
    uint words5 = g_instanceParams[instanceId].words[6];
    uint words6 = g_instanceParams[instanceId].words[8];
    uint words7 = g_instanceParams[instanceId].words[9];
    uint words8 = g_instanceParams[instanceId].words[10];
    uint words9 = g_instanceParams[instanceId].words[12];
    uint words10 = g_instanceParams[instanceId].words[13];
    uint words11 = g_instanceParams[instanceId].words[14];

    output.texcoord0 = asfloat(g_globalVertexBuffer.Load2(value3 + 16u));
    output.texcoord2 = nonInstancedMaterialId;
    output.texcoord3 = 0u;

    float sum2, product, product1, product3, sum4;
    float2 sum5, product4;
    uint words12;
    uint3 globalVertexBufferXyz;
    uint4 globalVertexBufferSample;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        uint globalColorBufferSample = g_globalColorBuffer.Load((((value2 & 255u) << 2) | 0u)
            + g_visibleMeshlets[value].colorOffset);

        globalVertexBufferSample = g_globalVertexBuffer.Load4(value3);

        float2 value4 = float2(globalColorBufferSample >> uint2(16u, 8u) & 255u);

        sum2 = value4.y * 0.003921569
            + dot(float3(asfloat(words9), asfloat(words10), asfloat(words11)), float3(1.0, 1.0, 1.0));
        product = value4.x * 0.003921569;
        product1 = g_windParams.p1.x * 0.05;

        float2 sum3 = frac((frac((sum2 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product1 + 0.5) * 2.0 - 1.0;
        float2 product2 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));

        sum4 = float(globalVertexBufferSample.w & 255u) * 0.007874016 - 1.0;
        sum5 = float2(globalVertexBufferSample.w >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0;
        words12 = g_packedMaterialsBase[nonInstancedMaterialId].words[1];
        product3 = (1.0 - float(globalColorBufferSample & 255u) * 0.003921569) * (product2.y + product2.x);
        product4 = product3 * g_windParams.p0.xy * asfloat(words12);
    }
    else
    {
        globalVertexBufferXyz = g_globalVertexBuffer.Load3(value3);
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        globalVertexBufferXyz = globalVertexBufferSample.xyz;
    }

    float dotProduct = dot(float4(asfloat(globalVertexBufferXyz), 1.0),
        float4(asfloat(words2), asfloat(words3), asfloat(words7), asfloat(words10)));
    float dotProduct1 = dot(float4(asfloat(globalVertexBufferXyz), 1.0),
        float4(asfloat(words), asfloat(words5), asfloat(words8), asfloat(words11)));
    float dotProduct2 = dot(float4(asfloat(globalVertexBufferXyz), 1.0),
        float4(asfloat(words1), asfloat(words4), asfloat(words6), asfloat(words9)));
    float sum13, sum12, sum11;
    float2 value5;
    float4 transformed, transformed1;

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        float sum = dotProduct - asfloat(words10);
        float sum1 = dotProduct1 - asfloat(words11);
        float sum6 = dotProduct2 - asfloat(words9);
        float3 product5 = normalize(float3(sum6, sum, sum1)) * length(float3(sum6, sum, sum1));
        float sum7 = product5.x + asfloat(words9);
        float sum8 = product5.y + asfloat(words10);
        float sum9 = product5.z + asfloat(words11);
        float dotProduct3 = dot(float3(sum7, sum8, sum9), sum2.xxx);
        float2 sum10 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product1 + 0.5) * 2.0
            - 1.0;
        float2 product6 = (3.0 - abs(sum10) * 2.0) * (abs(sum10) * abs(sum10));

        if (VertexColorMode == 1)
        {
            product6 = product6.yx;
        }

        float3 product7 = (product6.x + product6.y)
            * (normalize(float3(dot(float3(sum4, sum5), float3(asfloat(words1), asfloat(words4), asfloat(words6))),
            dot(float3(sum4, sum5), float3(asfloat(words2), asfloat(words3), asfloat(words7))),
            dot(float3(sum4, sum5), float3(asfloat(words), asfloat(words5), asfloat(words8)))))
            * (product * asfloat(g_packedMaterialsBase[nonInstancedMaterialId].words[2])));

        sum11 = product4.x + (product7.x + sum7);
        sum12 = product3 * asfloat(words12) + (product7.y + sum8);
        sum13 = product4.y + (product7.z + sum9);
        transformed = mul(float4(float3(sum11, sum12, sum13), 1.0), g_viewProjMat);
    }
    else
    {
        transformed1 = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_viewProjMat);

        if (ShadowAlgo == 0)
        {
            value5 = transformed1.zw;
        }
    }

    if (ShadowAlgo == 0)
    {
        if (VertexColorMode == 1 || VertexColorMode == 4)
        {
            value5 = transformed.zw;
        }

        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * value5.y + value5.x;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.sv_position0.z = transformed1.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.sv_position0.xyw = transformed.xyw;
    }
    else
    {
        output.sv_position0.xyw = transformed1.xyw;
    }

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else if (VertexColorMode == 0 || VertexColorMode == 2 || VertexColorMode == 3)
    {
        output.texcoord1.xyz = mul(float4(float3(dotProduct2, dotProduct, dotProduct1), 1.0), g_asmIndexTexMat).xyz;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum11, sum12, sum13), 1.0), g_asmIndexTexMat).xyz;
    }

    if (VertexColorMode == 1 || VertexColorMode == 4)
    {
        output.texcoord1.w = transformed.z;
    }
    else
    {
        output.texcoord1.w = transformed1.z;
    }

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

