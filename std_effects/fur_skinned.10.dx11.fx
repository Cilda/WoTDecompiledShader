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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_rootColor < bool exposed = true; string xyzName = "Root Color"; string groupName = "Material Settings.Shading"; string alphaMode = "None"; string xyzControl = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 1.0);
float4 g_tipColor < bool exposed = true; string xyzName = "Tip Color"; string groupName = "Material Settings.Shading"; string alphaMode = "None"; string xyzControl = "ColorPicker"; > = float4(0.5, 0.5, 0.5, 1.0);
float4 g_vertexAnimationParams < bool exposed = true; string xName = "Vertex Animation Branch Amplitude"; string yName = "Vertex Animation Leaf Amplitude"; string groupName = "Material Settings.Vertex Animation"; > = float4(0.1, 0.05, 0.0, 0.0);
float4 g_furParams < bool exposed = true; string xName = "Fur displacement Amplitude"; string zName = "Fur animation Phase"; string wName = "Fur combing Amplitude"; string groupName = "Material Settings.Fur"; string xyzwControl = "Slider"; float4 xyzwRange = {0, 3, 0.01, 2}; > = float4(0.8, 0.2, 0.7, 0.6);
float4 g_furParams2 < bool exposed = true; string xName = "fur tile"; string yName = "fur tip gloss"; string zName = "fur tip metallic"; string wName = "fur tip alpha"; string groupName = "Material Settings.Fur"; string xyzwControl = "Slider"; float4 xRange = {1, 32, 0.01, 2}; float4 yzwRange = {0, 1, 0.01, 2}; > = float4(5.0, 0.5, 0.9, 0.19);
bool g_enableTerrainBlending < bool exposed = true; string name = "Terrain Blending"; >;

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
selection bool ditherTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Dithering"; > = false : [true, false];
selection bool g_useFurAmplitudeTexture < bool exposed = true; string name = "Use Fur Amplitude Texture"; string desc = "If checked then <Fur displacement Amplitude> slider from <Fur settings>
will be scaled by the value from the corresponding texture"; string groupName = "Texture Maps"; > = true : [true, false];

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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D furMap < bool exposed = true; string name = "Fur Map"; string desc = "Fur Map"; string groupName = "Texture Maps"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; >;
Texture2D furDisplacementAmplitude < bool exposed = true; string name = "Fur Displacement Amplitude"; string groupName = "Texture Maps"; >;

sampler albedoSmlSampler = sampler_state
{
    Texture = diffuseMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler furSmlSampler = sampler_state
{
    Texture = furMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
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

sampler metallicGlossSmlSampler = sampler_state
{
    Texture = metallicGlossMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler normalSmlSampler = sampler_state
{
    Texture = normalMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

uint4 fxo_size_furDisplacementAmplitude_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    furDisplacementAmplitude.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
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
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = sum * g_furParams.x * -0.002;
    float product1 = sum1 * g_furParams.x * -0.002;
    float product2 = sum2 * g_furParams.x * -0.002;
    float sum6 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum10 = dot(world.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum11 = dot(world1.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum12 = dot(world2.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum13 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum16 = dot(world.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum17 = dot(world1.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum18 = dot(world2.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum19 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum20 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum21 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum22 = dot(world.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum23 = dot(world1.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum24 = dot(world2.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;

    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum, sum1, sum2)) * sum6 + sum10,
        dot(world7.xyz, float3(sum, sum1, sum2)) * sum6 + sum11, dot(world8.xyz, float3(sum, sum1, sum2)) * sum6
        + sum12));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum13, sum14, sum15)) * sum6 + sum16,
        dot(world7.xyz, float3(sum13, sum14, sum15)) * sum6 + sum17, dot(world8.xyz, float3(sum13, sum14, sum15))
        * sum6 + sum18));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum19, sum20, sum21)) * sum6 + sum22,
        dot(world7.xyz, float3(sum19, sum20, sum21)) * sum6 + sum23, dot(world8.xyz, float3(sum19, sum20, sum21))
        * sum6 + sum24));
    output.texcoord0 = input.texcoord0;
    output.texcoord7 = 0.0;

    float4 furDisplacementAmplitudeSample;

    if (UseFurAmplitudeTexture)
    {
        furDisplacementAmplitudeSample = furDisplacementAmplitude.Load(int3(int2(float2(fxo_size_furDisplacementAmplitude_uint(0u).xy) * input.texcoord0), 0));
        product *= furDisplacementAmplitudeSample.x;
    }

    float sum3 = product + input.position0.x;

    if (UseFurAmplitudeTexture)
    {
        product1 *= furDisplacementAmplitudeSample.y;
    }

    float sum4 = product1 + input.position0.y;

    if (UseFurAmplitudeTexture)
    {
        product2 *= furDisplacementAmplitudeSample.z;
    }

    float sum5 = product2 + input.position0.z;
    float sum7 = dot(world6, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum8 = dot(world7, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world1, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(world8, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world2, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum25 = dot(g_world[value3.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value3.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum26 = dot(g_world[value4.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.z], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum27 = dot(g_world[value4.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.w], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum25,
            dot(g_world[value5.x], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum26,
            dot(g_world[value5.y], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum27), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord4 = float4(sum7, sum8, sum9, transformed.w);
    output.texcoord5 = float4(value6, 0.0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float4 furMapSample = tex2D(furSmlSampler, input.texcoord0 * g_furParams2.x);
    float2 sum = furMapSample.xz * 2.0 - 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float sum1 = 1.0 - normalMapSample.x;
    float3 sum2 = sum.x * input.texcoord2 + sum.y * input.texcoord3;
    float3 product1 = tex2D(albedoSmlSampler, input.texcoord0).xyz * g_rootColor.xyz;

    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum, sum), 1.0)) * input.texcoord1 + sum2) * 0.5 + 0.5,
        sum1);
    output.sv_target2 = float4(product1 * 2.0, 0.011764707);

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

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world, input.position0) * input.blendweight0.x + dot(world3, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world1, input.position0) * input.blendweight0.x + dot(world4, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world2, input.position0) * input.blendweight0.x + dot(world5, input.position0) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat);
    float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum7 = dot(world.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum8 = dot(world1.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum9 = dot(world2.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum10 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum12 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum13 = dot(world.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum14 = dot(world1.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum15 = dot(world2.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum10, sum11, sum12)) * input.blendweight0.y;
    float sum16 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum17 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum18 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum19 = dot(world.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.y;
    float sum20 = dot(world1.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.y;
    float sum21 = dot(world2.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum16, sum17, sum18)) * input.blendweight0.y;
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum22 = dot(g_world[value3.x], input.position0) * input.blendweight0.x
            + dot(g_world[value3.y], input.position0) * input.blendweight0.y;
        float sum23 = dot(g_world[value4.x], input.position0) * input.blendweight0.x
            + dot(g_world[value4.z], input.position0) * input.blendweight0.y;
        float sum24 = dot(g_world[value4.y], input.position0) * input.blendweight0.x
            + dot(g_world[value4.w], input.position0) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], input.position0) * sum + sum22,
            dot(g_world[value5.x], input.position0) * sum + sum23, dot(g_world[value5.y], input.position0) * sum
            + sum24), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world7.xyz, float3(sum4, sum5, sum6)) * sum + sum8, dot(world8.xyz, float3(sum4, sum5, sum6)) * sum
        + sum9));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum10, sum11, sum12)) * sum + sum13,
        dot(world7.xyz, float3(sum10, sum11, sum12)) * sum + sum14, dot(world8.xyz, float3(sum10, sum11, sum12)) * sum
        + sum15));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum16, sum17, sum18)) * sum + sum19,
        dot(world7.xyz, float3(sum16, sum17, sum18)) * sum + sum20, dot(world8.xyz, float3(sum16, sum17, sum18)) * sum
        + sum21));
    output.texcoord0 = input.texcoord0;
    output.texcoord4 = float4(sum1, sum2, sum3, transformed.w);
    output.texcoord5 = float4(value6, 0.0);
    output.texcoord7 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.16666667)
        * 0.05 + product2);
    float sum1 = 0.16666667 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.16666667) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.16666667) * tex2D(albedoSmlSampler, input.texcoord0).xyz;

    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);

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

    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;

        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = sum * g_furParams.x * 0.002;
    float product1 = sum1 * g_furParams.x * 0.002;
    float product2 = sum2 * g_furParams.x * 0.002;
    float sum6 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum10 = dot(world.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum11 = dot(world1.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum12 = dot(world2.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum13 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum16 = dot(world.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum17 = dot(world1.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum18 = dot(world2.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum19 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum20 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum21 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum22 = dot(world.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum23 = dot(world1.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum24 = dot(world2.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;

    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum, sum1, sum2)) * sum6 + sum10,
        dot(world7.xyz, float3(sum, sum1, sum2)) * sum6 + sum11, dot(world8.xyz, float3(sum, sum1, sum2)) * sum6
        + sum12));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum13, sum14, sum15)) * sum6 + sum16,
        dot(world7.xyz, float3(sum13, sum14, sum15)) * sum6 + sum17, dot(world8.xyz, float3(sum13, sum14, sum15))
        * sum6 + sum18));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum19, sum20, sum21)) * sum6 + sum22,
        dot(world7.xyz, float3(sum19, sum20, sum21)) * sum6 + sum23, dot(world8.xyz, float3(sum19, sum20, sum21))
        * sum6 + sum24));
    output.texcoord0 = input.texcoord0;
    output.texcoord7 = 0.0;

    float4 furDisplacementAmplitudeSample;

    if (UseFurAmplitudeTexture)
    {
        furDisplacementAmplitudeSample = furDisplacementAmplitude.Load(int3(int2(float2(fxo_size_furDisplacementAmplitude_uint(0u).xy) * input.texcoord0), 0));
        product *= furDisplacementAmplitudeSample.x;
    }

    float sum3 = product + input.position0.x;

    if (UseFurAmplitudeTexture)
    {
        product1 *= furDisplacementAmplitudeSample.y;
    }

    float sum4 = product1 + input.position0.y;

    if (UseFurAmplitudeTexture)
    {
        product2 *= furDisplacementAmplitudeSample.z;
    }

    float sum5 = product2 + input.position0.z;
    float sum7 = dot(world6, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum8 = dot(world7, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world1, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(world8, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world2, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum25 = dot(g_world[value3.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value3.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum26 = dot(g_world[value4.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.z], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum27 = dot(g_world[value4.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.w], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum25,
            dot(g_world[value5.x], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum26,
            dot(g_world[value5.y], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum27), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord4 = float4(sum7, sum8, sum9, transformed.w);
    output.texcoord5 = float4(value6, 0.0);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.33333334)
        * 0.05 + product2);
    float sum1 = 0.33333334 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.33333334) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.33333334) * tex2D(albedoSmlSampler, input.texcoord0).xyz;

    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);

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

    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;

        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }

    return output;
}

VS_OUTPUT fxo_entry6(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = sum * g_furParams.x * 0.004;
    float product1 = sum1 * g_furParams.x * 0.004;
    float product2 = sum2 * g_furParams.x * 0.004;
    float sum6 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum10 = dot(world.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum11 = dot(world1.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum12 = dot(world2.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum13 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum16 = dot(world.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum17 = dot(world1.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum18 = dot(world2.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum19 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum20 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum21 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum22 = dot(world.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum23 = dot(world1.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum24 = dot(world2.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;

    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum, sum1, sum2)) * sum6 + sum10,
        dot(world7.xyz, float3(sum, sum1, sum2)) * sum6 + sum11, dot(world8.xyz, float3(sum, sum1, sum2)) * sum6
        + sum12));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum13, sum14, sum15)) * sum6 + sum16,
        dot(world7.xyz, float3(sum13, sum14, sum15)) * sum6 + sum17, dot(world8.xyz, float3(sum13, sum14, sum15))
        * sum6 + sum18));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum19, sum20, sum21)) * sum6 + sum22,
        dot(world7.xyz, float3(sum19, sum20, sum21)) * sum6 + sum23, dot(world8.xyz, float3(sum19, sum20, sum21))
        * sum6 + sum24));
    output.texcoord0 = input.texcoord0;
    output.texcoord7 = 0.0;

    float4 furDisplacementAmplitudeSample;

    if (UseFurAmplitudeTexture)
    {
        furDisplacementAmplitudeSample = furDisplacementAmplitude.Load(int3(int2(float2(fxo_size_furDisplacementAmplitude_uint(0u).xy) * input.texcoord0), 0));
        product *= furDisplacementAmplitudeSample.x;
    }

    float sum3 = product + input.position0.x;

    if (UseFurAmplitudeTexture)
    {
        product1 *= furDisplacementAmplitudeSample.y;
    }

    float sum4 = product1 + input.position0.y;

    if (UseFurAmplitudeTexture)
    {
        product2 *= furDisplacementAmplitudeSample.z;
    }

    float sum5 = product2 + input.position0.z;
    float sum7 = dot(world6, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum8 = dot(world7, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world1, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(world8, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world2, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum25 = dot(g_world[value3.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value3.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum26 = dot(g_world[value4.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.z], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum27 = dot(g_world[value4.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.w], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum25,
            dot(g_world[value5.x], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum26,
            dot(g_world[value5.y], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum27), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord4 = float4(sum7, sum8, sum9, transformed.w);
    output.texcoord5 = float4(value6, 0.0);

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, (normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * sum * 0.5 * 0.05
        + product2);
    float sum1 = 0.5 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.5) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.5) * tex2D(albedoSmlSampler, input.texcoord0).xyz;

    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);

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

    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;

        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }

    return output;
}

VS_OUTPUT fxo_entry8(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = sum * g_furParams.x * 0.006;
    float product1 = sum1 * g_furParams.x * 0.006;
    float product2 = sum2 * g_furParams.x * 0.006;
    float sum6 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum10 = dot(world.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum11 = dot(world1.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum12 = dot(world2.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum13 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum16 = dot(world.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum17 = dot(world1.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum18 = dot(world2.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum19 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum20 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum21 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum22 = dot(world.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum23 = dot(world1.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum24 = dot(world2.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;

    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum, sum1, sum2)) * sum6 + sum10,
        dot(world7.xyz, float3(sum, sum1, sum2)) * sum6 + sum11, dot(world8.xyz, float3(sum, sum1, sum2)) * sum6
        + sum12));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum13, sum14, sum15)) * sum6 + sum16,
        dot(world7.xyz, float3(sum13, sum14, sum15)) * sum6 + sum17, dot(world8.xyz, float3(sum13, sum14, sum15))
        * sum6 + sum18));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum19, sum20, sum21)) * sum6 + sum22,
        dot(world7.xyz, float3(sum19, sum20, sum21)) * sum6 + sum23, dot(world8.xyz, float3(sum19, sum20, sum21))
        * sum6 + sum24));
    output.texcoord0 = input.texcoord0;
    output.texcoord7 = 0.0;

    float4 furDisplacementAmplitudeSample;

    if (UseFurAmplitudeTexture)
    {
        furDisplacementAmplitudeSample = furDisplacementAmplitude.Load(int3(int2(float2(fxo_size_furDisplacementAmplitude_uint(0u).xy) * input.texcoord0), 0));
        product *= furDisplacementAmplitudeSample.x;
    }

    float sum3 = product + input.position0.x;

    if (UseFurAmplitudeTexture)
    {
        product1 *= furDisplacementAmplitudeSample.y;
    }

    float sum4 = product1 + input.position0.y;

    if (UseFurAmplitudeTexture)
    {
        product2 *= furDisplacementAmplitudeSample.z;
    }

    float sum5 = product2 + input.position0.z;
    float sum7 = dot(world6, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum8 = dot(world7, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world1, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(world8, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world2, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum25 = dot(g_world[value3.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value3.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum26 = dot(g_world[value4.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.z], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum27 = dot(g_world[value4.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.w], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum25,
            dot(g_world[value5.x], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum26,
            dot(g_world[value5.y], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum27), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord4 = float4(sum7, sum8, sum9, transformed.w);
    output.texcoord5 = float4(value6, 0.0);

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.6666667)
        * 0.05 + product2);
    float sum1 = 0.6666667 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.6666667) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.6666667) * tex2D(albedoSmlSampler, input.texcoord0).xyz;

    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);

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

    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;

        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }

    return output;
}

VS_OUTPUT fxo_entry10(VS_INPUT input, uniform bool UseFurAmplitudeTexture)
{
    VS_OUTPUT output;
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = sum * g_furParams.x * 0.008;
    float product1 = sum1 * g_furParams.x * 0.008;
    float product2 = sum2 * g_furParams.x * 0.008;
    float sum6 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    int2 value2 = value.z + int2(1, 2);
    float4 world = g_world[value.x];
    float4 world1 = g_world[value1.x];
    float4 world2 = g_world[value1.y];
    float4 world3 = g_world[value.y];
    float4 world4 = g_world[value1.z];
    float4 world5 = g_world[value1.w];
    float4 world6 = g_world[value.z];
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum10 = dot(world.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum11 = dot(world1.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum12 = dot(world2.xyz, float3(sum, sum1, sum2)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum, sum1, sum2)) * input.blendweight0.y;
    float sum13 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum16 = dot(world.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum17 = dot(world1.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum18 = dot(world2.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum13, sum14, sum15)) * input.blendweight0.y;
    float sum19 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum20 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum21 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum22 = dot(world.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum23 = dot(world1.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;
    float sum24 = dot(world2.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum19, sum20, sum21)) * input.blendweight0.y;

    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum, sum1, sum2)) * sum6 + sum10,
        dot(world7.xyz, float3(sum, sum1, sum2)) * sum6 + sum11, dot(world8.xyz, float3(sum, sum1, sum2)) * sum6
        + sum12));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum13, sum14, sum15)) * sum6 + sum16,
        dot(world7.xyz, float3(sum13, sum14, sum15)) * sum6 + sum17, dot(world8.xyz, float3(sum13, sum14, sum15))
        * sum6 + sum18));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum19, sum20, sum21)) * sum6 + sum22,
        dot(world7.xyz, float3(sum19, sum20, sum21)) * sum6 + sum23, dot(world8.xyz, float3(sum19, sum20, sum21))
        * sum6 + sum24));
    output.texcoord0 = input.texcoord0;
    output.texcoord7 = 0.0;

    float4 furDisplacementAmplitudeSample;

    if (UseFurAmplitudeTexture)
    {
        furDisplacementAmplitudeSample = furDisplacementAmplitude.Load(int3(int2(float2(fxo_size_furDisplacementAmplitude_uint(0u).xy) * input.texcoord0), 0));
        product *= furDisplacementAmplitudeSample.x;
    }

    float sum3 = product + input.position0.x;

    if (UseFurAmplitudeTexture)
    {
        product1 *= furDisplacementAmplitudeSample.y;
    }

    float sum4 = product1 + input.position0.y;

    if (UseFurAmplitudeTexture)
    {
        product2 *= furDisplacementAmplitudeSample.z;
    }

    float sum5 = product2 + input.position0.z;
    float sum7 = dot(world6, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world3, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum8 = dot(world7, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world1, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world4, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float sum9 = dot(world8, float4(sum3, sum4, sum5, input.position0.w)) * sum6
        + (dot(world2, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
        + dot(world5, float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum7, sum8, sum9), 1.0), g_jitteredViewProjMat);
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum25 = dot(g_world[value3.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value3.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum26 = dot(g_world[value4.x], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.z], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;
        float sum27 = dot(g_world[value4.y], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.x
            + dot(g_world[value4.w], float4(sum3, sum4, sum5, input.position0.w)) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum25,
            dot(g_world[value5.x], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum26,
            dot(g_world[value5.y], float4(sum3, sum4, sum5, input.position0.w)) * sum6 + sum27), 1.0),
            g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    output.sv_position0 = transformed;
    output.texcoord4 = float4(sum7, sum8, sum9, transformed.w);
    output.texcoord5 = float4(value6, 0.0);

    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable, uniform bool WriteGBufferVelocity)
{
    PS_OUTPUT output;
    float2 product2 = input.texcoord0 * g_furParams2.x;
    float sum = sin(tex2D(furSmlSampler, product2).x * g_furParams.z * 6.283185 + g_time.x * 2.0) * 0.2 + 1.0;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0);
    float4 furMapSample = tex2D(furSmlSampler, sum * ((normalMapSample.wy * 2.0 - 1.0) * g_furParams.w * 0.8333333)
        * 0.05 + product2);
    float sum1 = 0.8333333 - g_furParams2.w;
    float factor = saturate((furMapSample.y - sum1) / (saturate(g_furParams2.w + 0.8333333) - sum1));
    float2 value19 = applyOverlay ? float2(134.0, 198.0) : float2(6.0, 70.0);
    float value20 = g_enableTerrainBlending ? value19.y : value19.x;
    float2 sum2 = furMapSample.xz * 2.0 - 1.0;
    float sum3 = 1.0 - normalMapSample.x;
    float3 sum4 = sum2.x * input.texcoord2 + sum2.y * input.texcoord3;
    float3 product3 = lerp(g_rootColor.xyz, g_tipColor.xyz, 0.8333333) * tex2D(albedoSmlSampler, input.texcoord0).xyz;

    output.sv_target0 = float4(lerp(tex2D(metallicGlossSmlSampler, input.texcoord0).xy, g_furParams2.zy,
        furMapSample.y), normalMapSample.z, (0.0 < input.texcoord5.w ? value20 + 32.0 : value20) * 0.003921569);
    output.sv_target1 = float4(normalize(sqrt(1.0 - min(dot(sum2, sum2), 1.0)) * input.texcoord1 + sum4) * 0.5 + 0.5,
        sum3);
    output.sv_target2 = float4(product3 * 2.0, 0.011764707);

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

    if (WriteGBufferVelocity)
    {
        float product1 = (input.sv_position0.y * 2.0 + input.sv_position0.x + g_TAAParams2.x - 1.5) * 0.2;

        if ((frac(product1) * 5.0 + frac(dot(float2(2.4084506, 3.2535212), input.sv_position0.xy))) * 0.16666667
            + factor - 1.0 < 0.0)
        {
            discard;
        }
    }
    else if (factor - 0.5 < 0.0)
    {
        discard;
    }

    return output;
}

VS_OUTPUT_1 fxo_entry12(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y;
    float sum1 = dot(g_world[value1.x], input.position0) * input.blendweight0.x
        + dot(g_world[value1.z], input.position0) * input.blendweight0.y;
    float sum2 = dot(g_world[value1.y], input.position0) * input.blendweight0.x
        + dot(g_world[value1.w], input.position0) * input.blendweight0.y;
    float sum3 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);

    output.sv_position0 = mul(float4(float3(dot(g_world[value.z], input.position0) * sum3 + sum,
        dot(g_world[value2.x], input.position0) * sum3 + sum1, dot(g_world[value2.y], input.position0) * sum3 + sum2),
        1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry13(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

VS_OUTPUT_2 fxo_entry14(VS_INPUT_1 input, uniform int ShadowAlgo)
{
    VS_OUTPUT_2 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);
    float sum1 = dot(g_world[value.z], input.position0) * sum
        + (dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y);
    float sum2 = dot(g_world[value2.x], input.position0) * sum
        + (dot(g_world[value1.x], input.position0) * input.blendweight0.x + dot(g_world[value1.z], input.position0)
        * input.blendweight0.y);
    float sum3 = dot(g_world[value2.y], input.position0) * sum
        + (dot(g_world[value1.y], input.position0) * input.blendweight0.x + dot(g_world[value1.w], input.position0)
        * input.blendweight0.y);
    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);

    if (ShadowAlgo == 0)
    {
        output.sv_position0.z = (g_shadowAlgoParams.x + 0.0001) * transformed.w + transformed.z;
    }
    else
    {
        output.sv_position0.z = transformed.z;
    }

    output.sv_position0.xyw = transformed.xyw;
    output.texcoord0 = input.texcoord0;

    if (ShadowAlgo != 3)
    {
        output.texcoord1.xyz = 0.0;
    }
    else
    {
        output.texcoord1.xyz = mul(float4(float3(sum1, sum2, sum3), 1.0), g_asmIndexTexMat).xyz;
    }

    output.texcoord1.w = transformed.z;

    return output;
}

PS_OUTPUT_2 fxo_entry15(VS_OUTPUT_2 input, uniform bool AlphaTestEnable, uniform int ShadowAlgo)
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
        if (tex2D(normalSmlSampler, input.texcoord0).x - float(alphaReference) * 0.003921569 - 1e-08 < 0.0)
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

technique Color < int renderType = 0; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main1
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
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main2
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
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry4(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry5(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main3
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
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry6(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry7(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main4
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
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry8(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry9(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
    pass Main5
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
            CullMode = NONE;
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
        VertexShader = compile vs_4_0 fxo_entry10(g_useFurAmplitudeTexture);
        PixelShader = compile ps_4_0 fxo_entry11(alphaTestEnable, ditherTestEnable, g_writeGBufferVelocity);
    }
}

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry12();
        PixelShader = compile ps_4_0 fxo_entry13();
    }
}

technique Shadow < int renderType = 1; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
        VertexShader = compile vs_4_0 fxo_entry14(g_shadowAlgo);
        PixelShader = compile ps_4_0 fxo_entry15(alphaTestEnable, g_shadowAlgo);
    }
}

