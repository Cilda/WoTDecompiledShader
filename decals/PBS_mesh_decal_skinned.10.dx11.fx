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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
float g_alphaMulNormal < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string name = "Normal Alpha"; string groupName = "Material Settings.Blend"; string control = "Slider"; > = 1.0;
float g_alphaMulAlbedo < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string name = "Albedo Alpha"; string groupName = "Material Settings.Blend"; string control = "Slider"; > = 1.0;
float g_alphaMulShading < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string name = "Shading Alpha"; string groupName = "Material Settings.Blend"; > = 1.0;
float g_distanceFade < bool exposed = true; float4 range = {0, 1, 0.01, 2}; int precision = 3; string name = "Distance Fade"; string groupName = "Material Settings.Shading"; >;
bool g_flipHor < bool exposed = true; string name = "U Flip"; string groupName = "Material Settings.Shading"; string control = "CheckBox"; >;
bool g_flipVert < bool exposed = true; string name = "V Flip"; string groupName = "Material Settings.Shading"; string control = "CheckBox"; >;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection int g_lodQuality : LodQuality = 5 : [0, 1, 2, 3, 4, 5];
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
selection bool alphaTestEnable < bool exposed = true; string name = "Enable"; string desc = "Whether an alpha test should be performed"; string groupName = "Material Settings.Alpha Test"; > = false : [true, false];
selection int g_vertexColorMode < bool exposed = true; string name = "Vertex color mode"; string desc = "Vertex color mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Disabled', 0);
('Vertex AO (a)', 1);
('Vertex blending (r) ', 2);
('Vertex blending and AO (r - blend, a - AO) ', 3); "; > = 0 : [0, 1, 2, 3];
selection bool g_doubleSided = false : [true, false];
selection int g_type < bool exposed = true; string name = "Normal Blend Mode"; string control = "ComboBox"; string values = "('Normal_replace',0);
('Normal_blend', 1); "; > = 0 : [0, 1];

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
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; >;

SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler albedoSmlSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler metallicGlossSmlSampler = sampler_state
{
    Texture = metallicGlossMap;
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

sampler normalSmlSampler = sampler_state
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
    float sum4 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum9 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum10 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float sum11 = dot(world.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world3.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum12 = dot(world1.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world4.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum13 = dot(world2.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world5.zxy, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum14 = dot(world.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world3.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum15 = dot(world1.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world4.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float sum16 = dot(world2.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.x
        + dot(world5.xyz, float3(sum7, sum8, sum9)) * input.blendweight0.y;
    float product = sum10 * (sum6 * sum9 - sum4 * sum8);
    float product1 = sum10 * (sum4 * sum7 - sum5 * sum9);
    float product2 = sum10 * (sum5 * sum8 - sum6 * sum7);
    float sum17 = dot(world.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world3.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float sum18 = dot(world1.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world4.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float sum19 = dot(world2.xyz, float3(product, product1, product2)) * input.blendweight0.x
        + dot(world5.xyz, float3(product, product1, product2)) * input.blendweight0.y;
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        int3 value3 = int3(input.blendindices0 * 255.0 + g_prevWorldOffset);
        int4 value4 = value3.xxyy + int4(1, 2, 1, 2);
        int2 value5 = value3.z + int2(1, 2);
        float sum20 = dot(g_world[value3.x], input.position0) * input.blendweight0.x
            + dot(g_world[value3.y], input.position0) * input.blendweight0.y;
        float sum21 = dot(g_world[value4.x], input.position0) * input.blendweight0.x
            + dot(g_world[value4.z], input.position0) * input.blendweight0.y;
        float sum22 = dot(g_world[value4.y], input.position0) * input.blendweight0.x
            + dot(g_world[value4.w], input.position0) * input.blendweight0.y;

        value6 = -mul(float4(float3(dot(g_world[value3.z], input.position0) * sum + sum20,
            dot(g_world[value5.x], input.position0) * sum + sum21, dot(g_world[value5.y], input.position0) * sum
            + sum22), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    float4 transformed = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewMat);

    output.sv_position0 = float4(dot(transformed,
        float4(g_jitteredProjMat[0].x, g_jitteredProjMat[1].x, g_jitteredProjMat[2].x, g_jitteredProjMat[3].x)),
        dot(transformed, float4(g_jitteredProjMat[0].y, g_jitteredProjMat[1].y, g_jitteredProjMat[2].y,
        g_jitteredProjMat[3].y)),
        dot(transformed, float4(g_jitteredProjMat[0].z, g_jitteredProjMat[1].z, g_jitteredProjMat[2].z + 0.0001,
        g_jitteredProjMat[3].z)),
        dot(transformed, float4(g_jitteredProjMat[0].w, g_jitteredProjMat[1].w, g_jitteredProjMat[2].w,
        g_jitteredProjMat[3].w)));
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dot(world6.zxy, float3(sum4, sum5, sum6)) * sum + sum11,
        dot(world7.zxy, float3(sum4, sum5, sum6)) * sum + sum12, dot(world8.zxy, float3(sum4, sum5, sum6)) * sum
        + sum13));
    output.texcoord2 = normalize(float3(dot(world6.xyz, float3(sum7, sum8, sum9)) * sum + sum14,
        dot(world7.xyz, float3(sum7, sum8, sum9)) * sum + sum15, dot(world8.xyz, float3(sum7, sum8, sum9)) * sum
        + sum16));
    output.texcoord3 = normalize(float3(dot(world6.xyz, float3(product, product1, product2)) * sum + sum17,
        dot(world7.xyz, float3(product, product1, product2)) * sum + sum18,
        dot(world8.xyz, float3(product, product1, product2)) * sum + sum19));
    output.texcoord4 = float4(sum1, sum2, sum3, mul(float4(float3(sum1, sum2, sum3), 1.0), g_jitteredViewProjMat).w);
    output.texcoord5 = float4(value6, 0.0);
    output.texcoord7 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform int LodQuality, uniform int Type, uniform int VertexColorMode)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float hierarchicalZMapX;

    if (LodQuality >= 3 || Type == 0)
    {
        hierarchicalZMapX = tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x;
    }
    else
    {
        hierarchicalZMapX = g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).x;
    }

    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0 / hierarchicalZMapX), 1.0),
        g_worldReconstructionMat);
    float sum = 1.0 - g_distanceFade;
    float2 sum1 = 1.0 - input.texcoord0;
    float value = g_flipHor ? sum1.x : input.texcoord0.x;
    float value1 = g_flipVert ? sum1.y : input.texcoord0.y;
    float4 diffuseMapSample = tex2D(albedoSmlSampler, float2(value, value1));
    float product1 = saturate((sum * 0.1 - length(input.texcoord4.xyz - transformed.xyz / transformed.w)) * 100.0)
        * diffuseMapSample.w;

    if (VertexColorMode >= 2)
    {
        product1 *= 1.0 - input.texcoord7.x;
    }

    float product2 = product1 * g_alphaMulShading;
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, float2(value, value1));
    float4 normalMapSample = tex2D(normalSmlSampler, float2(value, value1));
    float3 value2 = g_enableAO ? metallicGlossMapSample.xyz : float3(1.0, metallicGlossMapSample.xy);
    float value3;

    if (VertexColorMode == 0 || VertexColorMode == 2)
    {
        value3 = value2.x;
    }
    else
    {
        value3 = min(value2.x, input.texcoord7.w);
    }

    float sum2 = 1.0 - normalMapSample.y;
    float2 value4 = g_useNormalPackDXT1 ? normalMapSample.xz : normalMapSample.wx;
    float3 direction = normalize(float3((g_flipHor ? 1.0 - value4.x : value4.x) * 2.0 - 1.0,
        (g_flipVert ? sum2 : normalMapSample.y) * 2.0 - 1.0, value4.y * 2.0 - 1.0));

    output.sv_target0 = float4(value2.zy, 0.0, product2);
    output.sv_target2 = float4(diffuseMapSample.xyz, product1 * g_alphaMulAlbedo);
    output.sv_target3.yzw = float3(0.0, 0.0, product2);

    float sum3 = 1.0 - value3;
    float3 value5;
    float4 gBufferChannel1Sample;

    if (LodQuality <= 2 && Type == 1)
    {
        gBufferChannel1Sample = g_GBufferChannel1.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    }
    else
    {
        value5 = (input8 ? 1.0 : -1.0) * input.texcoord1;
    }

    if (LodQuality <= 2 && Type == 1)
    {
        value5 = normalize(gBufferChannel1Sample.xyz * 2.0 - 1.0);
    }

    output.sv_target1 = float4(normalize(direction.z * value5
        + (direction.x * input.texcoord2 + direction.y * input.texcoord3)) * 0.5 + 0.5, product1 * g_alphaMulNormal);

    if (LodQuality >= 3 || Type == 0)
    {
        output.sv_target3.x = max(sum3, 0.0);
    }
    else
    {
        output.sv_target3.x = max(gBufferChannel1Sample.w, sum3);
    }

    return output;
}

technique PostOpaque < int renderType = 0; int channelType = 2; bool skinned = true; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
            FillMode = SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 128;
            StencilWriteMask = 7;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = (g_lodQuality == 0 || g_lodQuality == 1 || g_lodQuality == 2) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = (g_lodQuality == 0 || g_lodQuality == 1 || g_lodQuality == 2) ? RED | ALPHA : NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_lodQuality, g_type, g_vertexColorMode);
    }
}

