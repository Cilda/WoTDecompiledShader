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
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float4 g_filterColor < bool exposed = true; string xyzName = "Filter Color"; string groupName = "Material Settings.Shading"; string alphaMode = "Alpha"; string xyzControl = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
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
selection bool g_applyFog < bool exposed = true; string name = "Apply Fog"; string groupName = "Material Settings.Shading"; > = true : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared TextureCube g_PMREM : PMREM;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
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
    float product4 = (0.001 < abs(sum20) ? sum20 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product4)) * g_fogParamsView.x / product4;
    float dotProduct2 = dot(float3(sum19, sum20, sum21), float3(sum19, sum20, sum21));
    float product5 = dotProduct2 * rsqrt(dotProduct2);
    float factor = saturate(dot(normalize(float3(sum19, sum20, sum21)), -g_sunLight.m_dir));
    float blended = lerp(1.0 - min(exp2(-(ratio * max(product5 - g_fogParams.m_scatterStartEnabled.x, 0.0))), 1.0),
        1.0, value4);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value4);

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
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
    output.texcoord5 = float4((g_fogParams.m_colorEdgeFog.xyz * blended1 + blended
        * (pow(factor, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
        * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool ApplyFog)
{
    PS_OUTPUT output;
    float value;

    if (ApplyFog)
    {
        value = (1.0 - pow(saturate(1.0 - input.texcoord5.w), 0.25)) * g_ditherMultiplier;
    }
    else
    {
        value = g_ditherMultiplier;
    }

    output.sv_target0 = float4(value * g_ditherCoeff * 0.01 * (g_filterColor.xyz - 1.0) + 1.0, 1.0);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform bool ApplyFog)
{
    PS_OUTPUT output;
    float4 dirtAlbedoMapSample = tex2D(dirtAlbedoSampler, input.texcoord0);
    float4 glassMapSample = tex2D(glassSampler, input.texcoord0);
    float3 dirtAlbedoMapXyz;

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum = dirtAlbedoMapSample.xyz - 0.5;

        dirtAlbedoMapXyz = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum + 0.5, dirtAlbedoMapSample.xyz, min(abs(sum * 2.0), 1.0)),
            g_albedoParams.params.x);
    }
    else
    {
        dirtAlbedoMapXyz = dirtAlbedoMapSample.xyz;
    }

    float2 sum1 = tex2D(normalSampler, input.texcoord0).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(sum1, sqrt(1.0 - min(dot(sum1, sum1), 1.0))));
    float3 sum2 = direction.z * input.texcoord1 + (direction.x * input.texcoord2 + direction.y * input.texcoord3);
    float3 direction1 = normalize(sum2);
    float value2;

    if (g_asmParams.x != 0.0)
    {
        float3 transformed = mul(float4(input.texcoord4, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        bool condition = asmDistantIndexTextureSample.w != 0.0;
        float3 transformed1 = mul(float4(input.texcoord4, 1.0), g_asmIndexTexMat).xyz;
        float4 asmIndexTextureSample = tex2Dlod(g_asmIndexSampler, float4(transformed1.xy, 0.0, 0.0));
        bool condition1 = asmIndexTextureSample.w != 0.0;
        float4 value = condition1 ? asmIndexTextureSample : asmDistantIndexTextureSample;
        float3 value1 = condition1 ? transformed1 : transformed;
        float2 sum4 = floor(abs(value.w)) * g_asmParams.xy * value1.xy + value.xy;
        float sum5 = value.z + value1.z;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4, sum5);
        float3 sum6 = g_asmParams.xyx * float3(1.2, 0.0, -1.2) + sum4.xyx;
        float product = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.xy, sum5)
            * 0.110858;
        float3 sum7 = g_asmParams.xyy * float3(0.0, 1.2, -1.2) + sum4.xyy;
        float sum8 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xy, sum5)
            * 0.110858 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum6.zy,
            sum5) * 0.110858 + (asmDepthAtlasTextureSample * 0.120892 + product));
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xz, sum5);
        float3 sum9 = g_asmParams.xyx * float3(0.84, 0.84, -0.84) + sum4.xyx;
        float sum10 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.zy, sum5)
            * 0.11105 + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum5)
            * 0.11105 + (asmDepthAtlasTextureSample1 * 0.110858 + sum8));
        float sum11 = sum4.y - g_asmParams.y * 0.84;

        value2 = condition ? g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
            float2(sum9.x, sum11), sum5) * 0.11105
            + (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, float2(sum9.z, sum11),
            sum5) * 0.11105 + sum10) : 1.0;
    }
    else
    {
        value2 = 1.0;
    }

    float3 product1 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float3 direction2 = normalize(g_cameraPos.xyz - input.texcoord4);
    float3 direction3 = normalize(direction2 - g_sunLight.m_dir);
    float dotProduct = dot(-direction2, direction1);
    float dotProduct1 = dot(direction2, direction1);
    float dotProduct2 = dot(direction1, -g_sunLight.m_dir);
    float factor = saturate(dotProduct2);
    float factor1 = saturate(dot(direction1, direction3));
    float dotProduct3 = dot(-g_sunLight.m_dir, direction3);
    float sum12 = 1.0 - glassMapSample.y * glassMapSample.y;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum12, abs(dotProduct1)), 0.0, 0.0));
    float blended = lerp(envBRDFLutSample.y, envBRDFLutSample.x, 0.07);
    float sum13 = min(abs(dotProduct1) * 2.0, 1.0) * 0.5 + 0.5;
    float sum14 = sum12 * sum12 * g_PMREMSettings.x + g_PMREMSettings.y;
    float3 sum15 = direction1 * -(dotProduct * 2.0) - direction2 - sum2 * rsqrt(dot(sum2, sum2));
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, saturate(glassMapSample.y * 1.35) * sum15 + direction1,
        sum13 * max(sum14, 0.0));
    bool condition2 = 0.0 >= g_PMREMSettings.z;
    float factor2 = saturate(envBRDFLutSample.z - 0.01568);
    float3 product2 = (condition2 ? exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * 0.125
        : pMREMSample.xyz) * 0.98432;
    float value3 = max(sum12 * sum12 + max(0.3 - abs(glassMapSample.y) * 1.3, 0.0), 0.01597927);
    float value4 = min(value3 * value3, 1.0);
    float product3 = value4 * value4;
    float sum16 = (factor1 * product3 - factor1) * factor1 + 1.0;
    float ratio = product3 / (sum16 * sum16 * 3.1415925);
    float product4 = value4 * 0.5;
    float sum17 = 1.0 - value4 * 0.5;
    float ratio1 = 0.25 / ((abs(dotProduct1) * sum17 + product4) * (factor * sum17 + product4) + 1.1755e-38);
    float value5 = exp2(dotProduct3 * (dotProduct3 * -5.55473 - 6.98316));
    float3 sum18 = product2 * blended + factor
        * (value2 * (product1 * (ratio1 * ratio * (value5 * 0.9310976 + 0.068902396))));
    float3 power = pow(dirtAlbedoMapXyz, g_gammaCorrection.x);
    float3 sum20 = (power / (max(power.x, max(power.z, power.y)) + 0.004) - 1.0) * 0.00512 + 1.0;
    float4 envBRDFLutSample1 = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(0.9984, abs(dotProduct1)), 0.0, 0.0));
    float blended1 = lerp(envBRDFLutSample1.y, envBRDFLutSample1.x, 0.04);
    float dotProduct4 = dot(g_sh9[0].wyz, direction1);
    float dotProduct5 = dot(g_sh9[1].wyz, direction1);
    float dotProduct6 = dot(g_sh9[2].wyz, direction1);
    float4 product6 = direction1.yzzx * direction1.xyzz;
    float dotProduct7 = dot(g_sh9[3], product6);
    float dotProduct8 = dot(g_sh9[4], product6);
    float dotProduct9 = dot(g_sh9[5], product6);
    float3 product7 = g_sh9[6].xyz * (direction1.x * direction1.x - direction1.y * direction1.y);
    float4 pMREMSample1 = g_PMREM.SampleLevel(g_PMREMSml_shared, sum15 * 0.054 + direction1, sum13
        * max(g_PMREMSettings.x * 0.9968025 + g_PMREMSettings.y, 0.0));
    float product8 = pMREMSample1.w * 9.0;
    float factor3 = saturate(envBRDFLutSample1.z - 0.00512);
    float3 product9 = blended1
        * (sum20 * (condition2 ? exp2(product8) * (pMREMSample1.xyz * pMREMSample1.xyz) * 0.125 : pMREMSample1.xyz));
    float sum21 = abs(dotProduct1) * 0.5 + 0.5;
    float2 sum22 = factor * float2(0.5, 0.95) + float2(0.5, 0.05);
    float sum23 = dotProduct3 * dotProduct3 * 3.1120062 - 1.0;
    float sum24 = factor * -5.55473 - 6.98316;
    float product10 = abs(dotProduct1) * (abs(dotProduct1) * -5.55473 - 6.98316);
    float product11 = factor * ((sum23 * exp2(factor * sum24) + 1.0) * (sum23 * exp2(product10) + 1.0));
    float3 product12 = 0.25 / (sum21 * sum22.x + 1.1755e-38) * 0.3183099
        * ((1.0 - sum20 * 0.04) * value5 + sum20 * 0.04);
    float factor4 = saturate(dot(direction2, g_sunLight.m_dir));
    float product13 = factor4 * factor4 * 0.05 * saturate(-dotProduct2);
    float3 product14 = product1
        * ((product13 * 0.47746485 + (sum22.y - factor)) * 0.3183099
        + (power * (product11 * 0.31668016) + factor * product12)) * value2;
    float sum25 = product14.x
        + (power.x * max(product7.x + dotProduct7 + (dotProduct4 + g_sh9[0].x), 0.0001) * factor3 + product9.x);
    float sum26 = product14.y
        + (power.y * max(product7.y + dotProduct8 + (dotProduct5 + g_sh9[1].x), 0.0001) * factor3 + product9.y);
    float sum27 = product14.z
        + (power.z * max(product7.z + dotProduct9 + (dotProduct6 + g_sh9[2].x), 0.0001) * factor3 + product9.z);
    float power1 = pow(dirtAlbedoMapSample.w, g_gammaCorrection.x);
    float product15 = g_ditherCoeff * g_ditherMultiplier * 0.01;
    float value6;
    float3 product5, product16;

    if (ApplyFog)
    {
        float sum3 = 1.0 - input.texcoord5.w;
        float sum19 = 1.0 - sum3;

        product5 = sum19 * sum18;
        product16 = -sum18 * sum19;
        factor2 = lerp(factor2, 1.0, sum3);
        value6 = power1 * (product16.x + (sum25 * input.texcoord5.w + input.texcoord5.x)) + product5.x;
    }
    else
    {
        value6 = lerp(sum18.x, sum25, power1);
    }

    float value7;

    if (ApplyFog)
    {
        value7 = power1 * (product16.y + (sum26 * input.texcoord5.w + input.texcoord5.y)) + product5.y;
    }
    else
    {
        value7 = lerp(sum18.y, sum26, power1);
    }

    float value8;

    if (ApplyFog)
    {
        value8 = power1 * (product16.z + (sum27 * input.texcoord5.w + input.texcoord5.z)) + product5.z;
    }
    else
    {
        value8 = lerp(sum18.z, sum27, power1);
    }

    output.sv_target0 = float4(product15 * value6, product15 * value7, product15 * value8, product15
        * (factor2 * (1.0 - power1) - 1.0) + 1.0);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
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

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
    pass GlassDirtPass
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
            DepthFunc = GEQUAL;
            CullMode = (doubleSided) ? NONE : CCW;
            FillMode = SOLID;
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
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

