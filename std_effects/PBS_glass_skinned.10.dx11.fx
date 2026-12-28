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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_filterColor < bool exposed = true; string xyzName = "Filter Color"; string groupName = "Material Settings.Shading"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_reflectionMultiplier < bool exposed = true; string Name = "Reflection Multiplier"; string groupName = "Material Settings.Reflection"; string Control = "Slider"; float4 Range = {0, 30, 0.01, 2}; > = 1.0;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool g_applyFog < bool exposed = true; string name = "Apply Fog"; string groupName = "Material Settings.Shading"; > = true : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_GBufferChannel4 : GBufferChannel4;
shared TextureCube g_PMREM : PMREM;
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
Texture2D dirtAlbedoMap < bool exposed = true; string name = "Dirt albedo Map"; string desc = "The dirt albedo map for the material"; string groupName = "Texture Maps"; >;
Texture2D glassMap < bool exposed = true; string name = "Glass Map"; string desc = "The glass map for the material"; string groupName = "Texture Maps"; >;

SamplerComparisonState SS_ASMDEPTHATLASSAMPLERLINEAR_shared {
        AddressU = BORDER;
        AddressV = BORDER;
        AddressW = BORDER;
        MinFilter = POINT;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
        BorderColor = 0;
        ComparisonFunc = LEQUAL;
};
SamplerState SS_FILTER_LINEAR_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler dirtAlbedoSampler = sampler_state
{
    Texture = dirtAlbedoMap;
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

sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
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

sampler g_asmDistantIndexSampler = sampler_state
{
    Texture = g_asmDistantIndexTexture;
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

sampler glassSampler = sampler_state
{
    Texture = glassMap;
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

sampler normalSampler = sampler_state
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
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

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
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

VS_OUTPUT fxo_entry0(VS_INPUT input)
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
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float sum22 = sum1 - g_cameraPos.x;
    float sum23 = sum2 - g_cameraPos.y;
    float sum24 = sum3 - g_cameraPos.z;
    float dotProduct = dot(float3(sum22, sum23, sum24), float3(sum22, sum23, sum24));
    float product = (0.001 < abs(sum23) ? sum23 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float product1 = dotProduct * rsqrt(dotProduct);
    float3 product2 = pow(saturate(dot(normalize(float3(sum22, sum23, sum24)), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
    float blended = lerp(1.0
        - min(exp2(-(ratio * max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0, value4);
    float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value4)
        * product2) * g_fogParams.m_scatterStartEnabled.y;
    float sum25 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat).xyw;
        float2 factor = saturate(transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5);
        float value5 = float(g_volumetricFogParams.fogTextureDepth);
        float sum26 = value5 * (length(float3(sum22, sum23, sum24)) / g_volumetricFogParams.fogDistance)
            / g_volumetricFogParams.curveCConst + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor, saturate(log2(sum26) * g_volumetricFogParams.curvePConst * 1.0000002 / value5)), 0.0);

        product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum25 *= volumetricFogTextureSample.w;
    }

    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(world6.xyz, float3(sum4, sum5, sum6)) * sum + sum7,
        dot(world7.xyz, float3(sum4, sum5, sum6)) * sum + sum8, dot(world8.xyz, float3(sum4, sum5, sum6)) * sum
        + sum9));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum10, sum11, sum12)) * sum + sum13,
        dot(world7.xyz, float3(sum10, sum11, sum12)) * sum + sum14, dot(world8.xyz, float3(sum10, sum11, sum12)) * sum
        + sum15));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(sum16, sum17, sum18)) * sum + sum19,
        dot(world7.xyz, float3(sum16, sum17, sum18)) * sum + sum20, dot(world8.xyz, float3(sum16, sum17, sum18)) * sum
        + sum21));
    output.texcoord4 = float3(sum1, sum2, sum3);
    output.texcoord5 = float4(condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product4, condition ? sum25 * g_localFogForwardParams.w : sum25);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool ApplyFog)
{
    PS_OUTPUT output;

    if (ApplyFog)
    {
        output.sv_target0.xyz = lerp(g_filterColor.xyz, 1.0, pow(saturate(1.0 - input.texcoord5.w), 0.25));
    }
    else
    {
        output.sv_target0.xyz = g_filterColor.xyz;
    }

    output.sv_target0.w = 1.0;

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool ApplyFog)
{
    PS_OUTPUT output;
    float4 glassMapSample = tex2D(glassSampler, input.texcoord0);
    float2 sum = tex2D(normalSampler, input.texcoord0).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(sum, sqrt(1.0 - min(dot(sum, sum), 1.0))));
    float3 sum1 = direction.z * input.texcoord1 + (direction.x * input.texcoord2 + direction.y * input.texcoord3);
    float value = rsqrt(dot(sum1, sum1));
    float3 direction1 = normalize(sum1);
    float value3;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value1 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value2 = condition1 ? transformed1 : transformed;
        float2 sum3 = floor(abs(value1.w)) * g_asmParams.xy * value2.xy + value1.xy;
        float sum4 = value1.z + value2.z;
        float sum5 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4,
            int2(-1, 1)) + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4);
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(1, -1));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3, sum4, int2(-1, -1));

        value3 = condition ? (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum3,
            sum4, int2(1, 1)) + (asmDepthAtlasTextureSample1 + (asmDepthAtlasTextureSample + sum5))) * 0.2 : 1.0;
    }
    else
    {
        value3 = 1.0;
    }

    float3 product = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction2 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
    float dotProduct = dot(-direction2, direction1);
    float3 sum6 = direction1 * -(dotProduct * 2.0) - direction2;
    float dotProduct1 = dot(direction2, direction1);
    float factor = saturate(dot(direction1, -g_sunLight.m_dir));
    float factor1 = saturate(dot(direction1, direction3));
    float dotProduct2 = dot(-g_sunLight.m_dir, direction3);
    float sum7 = 1.0 - glassMapSample.y * glassMapSample.y;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum7, abs(dotProduct1)), 0.0, 0.0));
    float sum8 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float value4 = max(sum7 * sum7 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(glassMapSample.y * 1.35)
        * (sum6 - sum1 * value) + direction1, sum8 * value4);
    float factor2 = saturate(envBRDFLutSample.z - 0.01568);
    float3 product1 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, 0.07)
        * (exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz)) * g_reflectionMultiplier;
    float sum9 = sum7 * sum7 + max(0.3 - abs(glassMapSample.y) * 1.3, 0.0);
    float value5 = max(sum9, 0.01597927);
    float product2 = sum9 * sum9;
    float product3 = value5 * value5;
    float product4 = product3 * product3;
    float sum10 = (factor1 * product4 - factor1) * factor1 + 1.0;
    float ratio = product4 / (sum10 * sum10 * 3.1415925);
    float product5 = product2 * 0.5;
    float sum11 = 1.0 - product2 * 0.5;
    float ratio1 = 0.25 / ((abs(dotProduct1) * sum11 + product5) * (factor * sum11 + product5) + 1.1755e-38);
    float value6 = exp2(dotProduct2 * (dotProduct2 * -5.55473 - 6.98316));
    float3 sum12 = product1 * 0.12304 + factor
        * (value3 * (product * (ratio1 * ratio * (value6 * 0.9310976 + 0.068902396))));

    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (ApplyFog)
    {
        float sum2 = 1.0 - input.texcoord5.w;

        output.sv_target0 = float4(sum12 * (1.0 - sum2), lerp(factor2, 1.0, sum2));
    }
    else
    {
        output.sv_target0 = float4(sum12, factor2);
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool ApplyFog)
{
    PS_OUTPUT output;
    float2 sum = tex2D(normalSampler, input.texcoord0).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(sum, sqrt(1.0 - min(dot(sum, sum), 1.0))));
    float3 sum1 = direction.z * input.texcoord1 + (direction.x * input.texcoord2 + direction.y * input.texcoord3);
    float value = rsqrt(dot(sum1, sum1));
    float3 direction1 = normalize(sum1);
    float value3;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value1 = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value2 = condition1 ? transformed1 : transformed;
        float2 sum2 = floor(abs(value1.w)) * g_asmParams.xy * value2.xy + value1.xy;
        float sum3 = value1.z + value2.z;
        float sum4 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2, sum3)
            + g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2, sum3, int2(-1, 1));
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2, sum3, int2(1, -1));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2, sum3, int2(-1, -1));

        value3 = condition ? (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum2,
            sum3, int2(1, 1)) + (sum4 + asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.2 : 1.0;
    }
    else
    {
        value3 = 1.0;
    }

    float3 product = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction2 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
    float dotProduct = dot(-direction2, direction1);
    float3 sum5 = direction1 * -(dotProduct * 2.0) - direction2;
    float dotProduct1 = dot(direction2, direction1);
    float dotProduct2 = dot(direction1, -g_sunLight.m_dir);
    float factor = saturate(dotProduct2);
    float factor1 = saturate(dot(direction1, direction3));
    float dotProduct3 = dot(-g_sunLight.m_dir, direction3);
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(0.9984, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, 0.04);
    float dotProduct4 = dot(g_sh9[0].wyz, direction1);
    float dotProduct5 = dot(g_sh9[1].wyz, direction1);
    float dotProduct6 = dot(g_sh9[2].wyz, direction1);
    float4 product1 = direction1.yzzx * direction1.xyzz;
    float3 product2 = g_sh9[6].xyz * (direction1.x * direction1.x - direction1.y * direction1.y);
    float sum7 = product2.x + dot(g_sh9[3], product1);
    float sum8 = product2.y + dot(g_sh9[4], product1);
    float sum9 = product2.z + dot(g_sh9[5], product1);
    float sum10 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, (sum5 - sum1 * value) * 0.054 + direction1, sum10
        * max(g_PMREMMipsNumber.x * 0.9968025 + g_PMREMMipsNumber.y, 0.0));
    float factor2 = saturate(envBRDFLutSample.z - 0.00512);
    float sum11 = factor1 * factor1 * 1.4010532 + 1.0;
    float2 sum12 = factor * float2(0.22523338, 0.95) + float2(0.7747666, 0.05);
    float value4 = exp2(dotProduct3 * (dotProduct3 * -5.55473 - 6.98316));
    float sum13 = dotProduct3 * dotProduct3 * 3.1120062 - 1.0;
    float product5 = abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316);
    float product6 = factor * (factor * -5.55473 - 6.98316);
    float product7 = 2.4010532 / (sum11 * sum11 * 3.1415925)
        * (0.25 / ((abs(dotProduct1) * 0.22523338 + 0.7747666) * sum12.x + 1.1755e-38));
    float factor3 = saturate(dot(direction2, g_sunLight.m_dir));
    float sum14 = factor3 * factor3 * 0.05 * saturate(-dotProduct2) * 0.47746485 + (sum12.y - factor);
    float product8 = factor * ((sum13 * exp2(product6) + 1.0) * (sum13 * exp2(product5) + 1.0)) * 0.31668016;
    float4 power = pow(tex2D(dirtAlbedoSampler, input.texcoord0), g_gammaCorrection.x);
    float3 sum6 = (power.xyz / (power.x + 0.004) - 1.0) * 0.00512 + 1.0;
    float3 product3 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * sum6 * blended * 0.125;
    float3 product4 = sum6 * 0.04;
    float3 product9 = product
        * (sum14 * 0.3183099 + (power.xyz * product8 + factor
        * (product7 * ((1.0 - sum6 * 0.04) * value4 + product4)))) * value3;
    float sum15 = product9.x
        + (power.x * (max(sum7 + (dotProduct4 + g_sh9[0].x), 0.0001) * g_sunLight.m_ambientTint.x) * factor2
        + product3.x);
    float sum16 = product9.y
        + (power.y * (max(sum8 + (dotProduct5 + g_sh9[1].x), 0.0001) * g_sunLight.m_ambientTint.y) * factor2
        + product3.y);
    float sum17 = product9.z
        + (power.z * (max(sum9 + (dotProduct6 + g_sh9[2].x), 0.0001) * g_sunLight.m_ambientTint.z) * factor2
        + product3.z);

    if (ApplyFog)
    {
        output.sv_target0.xyz = float3(sum15 * input.texcoord5.w + input.texcoord5.x, sum16 * input.texcoord5.w
            + input.texcoord5.y, sum17 * input.texcoord5.w + input.texcoord5.z);
    }
    else
    {
        output.sv_target0.xyz = float3(sum15, sum16, sum17);
    }

    output.sv_target0.w = power.w;

    if (AlphaTestEnable)
    {
        if (1.0 - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT input)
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
        1.0), g_viewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = true; bool instanced = false; bool dualUV = false; >
{
    pass MulPass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = DEST_COLOR;
            DestBlend = ZERO;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_applyFog);
    }
    pass AdditivePass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(alphaTestEnable, g_applyFog);
    }
    pass AlphaBlendPass
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(alphaTestEnable, g_applyFog);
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

