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
float4 g_fadeParams < bool exposed = true; >;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float4 g_detailInfluences < bool exposed = true; string xName = "Detail Albedo Influence"; string yName = "Detail Normal Influence"; string zName = "Detail Gloss Influence"; string groupName = "Detail Settings"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_detailRejectTiling < bool exposed = true; string xName = "Detail Gloss Reject"; string yName = "Detail Metal Reject"; string zName = "Detail Tiling U"; string wName = "Detail Tiling V"; string groupName = "Detail Settings"; > = float4(1.0, 1.0, 4.0, 4.0);
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 3, 4];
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
Texture2D texRandom;
Texture2DArray g_textureAtlasBC1;
Texture2DArray g_textureAtlasBC3;
Texture2DArray g_textureAtlasBC7;
Texture2DArray g_textureAtlasRGBA8;
Texture2D g_detailTexture;
Texture2D g_detailMap < bool exposed = true; string name = "Detail Map"; string groupName = "Detail Settings"; >;
Texture2D diffuseMap < bool exposed = true; string name = "Albedo Map"; string desc = "The albedo map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_AM.png;*_AM.tga;*_AM.dds;*_BAM.dds"; >;
Texture2D normalMap < bool exposed = true; string name = "Normal Map"; string desc = "The normal map for the material"; string groupName = "Texture Maps"; string autoValue = "{diffuseMap}_ANM;{diffuseMap}_NM"; string fileFilter = "*_ANM.png;*_ANM.tga;*_ANM.dds;*_BANM.dds;*_NM.tga"; >;
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; string autoValue = "{diffuseMap}_GMM"; >;
Texture2D diffuseMap2 < bool exposed = true; string name = "Diffuse Map2"; string desc = "The diffuse map2 for the material (alpha for blend)"; string groupName = "Texture Maps"; string fileFilter = "*_AM2.png;*_AM2.tga;*_AM2.dds"; >;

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

sampler diffuseSampler2Sampler = sampler_state
{
    Texture = diffuseMap2;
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

sampler smpRandomSampler = sampler_state
{
    Texture = texRandom;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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
    float4 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float2 texcoord6 : TEXCOORD6;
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
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float3 direction = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    float value2 = float(input.tangent0 >> 8u & 255u);
    float value3 = float(input.tangent0 >> 16u & 255u);
    float value4 = float(input.binormal0 >> 8u & 255u);
    float value5 = float(input.binormal0 >> 16u & 255u);
    bool condition = 0.0 != g_fogParams.m_colorEdgeFog.w;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;

    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = direction;
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value4 * 0.007874016
        - 1.0, value5 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord6 = input.texcoord0 * g_fadeParams.w;

    float sum6;
    float2 sum5;
    float3 transformed1;

    if (VertexColorMode == 4)
    {
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum1 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum, sum1.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum2 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum3 = frac((frac((sum1 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum2) * 2.0) * (abs(sum2) * abs(sum2));
        float2 product2 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        float3 sum4 = (product1.y + product1.x) * (direction * (input.color0.x * g_vertexAnimationParams.y)) + sum;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);

        sum6 = product3 * g_vertexAnimationParams.x + sum4.y;
        sum5 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum4.xz;
    }
    else
    {
        transformed1 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        sum6 = transformed1.y;
        sum5 = transformed1.xz;
    }

    float4 factor = saturate((sum5.xyxy - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float value7 = max(value6.y, value6.x);
    float sum8 = sum6 - g_cameraPos.y;
    float2 sum7 = sum5 - g_cameraPos.xz;
    float dotProduct1 = dot(float3(sum7.x, sum8, sum7.y), float3(sum7.x, sum8, sum7.y));
    float product4 = (0.001 < abs(sum8) ? sum8 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float product5 = (1.0 - exp2(-product4)) * g_fogParamsView.x;
    float value8 = min(exp2(-(max(dotProduct1 * rsqrt(dotProduct1) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
        * (product5 / product4))), 1.0);

    if (VertexColorMode != 4)
    {
        output.sv_position0 = mul(float4(transformed1, 1.0), g_viewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(float3(sum5.x, sum6, sum5.y), 1.0), g_viewProjMat);
        output.texcoord4 = float3(sum5.x, sum6, sum5.y);
    }

    if (VertexColorMode != 4)
    {
        output.texcoord4 = transformed1;
    }

    float blended = lerp(1.0 - value8, 1.0, condition ? value7
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum6 * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0);
    float sum9 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product6 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;

    output.texcoord5 = float4(condition1 ? product6 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product6, condition1 ? sum9 * g_localFogForwardParams.w : sum9);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, bool input8 : SV_IsFrontFace, uniform bool AlphaTestEnable,
    uniform bool DitherTestEnable)
{
    PS_OUTPUT output;
    float4 normalMapSample = tex2D(normalSmlSampler, input.texcoord0.xy);
    float sum1 = (g_useNormalPackDXT1 ? normalMapSample.x : normalMapSample.w) * 2.0 - 1.0;
    float sum2 = normalMapSample.y * 2.0 - 1.0;
    float3 sum3 = sum1 * input.texcoord2 + sum2 * input.texcoord3;
    float dotProduct = dot(float2(sum1, sum2), float2(sum1, sum2));
    float3 direction = normalize(sqrt(1.0 - min(dotProduct, 1.0)) * ((input8 ? 1.0 : -1.0) * input.texcoord1.yzx)
        + sum3.yzx);
    float4 diffuseMapSample = tex2D(albedoSmlSampler, input.texcoord0.xy);
    float3 sum4 = diffuseMapSample.xyz * 2.0;
    float4 diffuseMap2Sample = tex2D(diffuseSampler2Sampler, input.texcoord0.zw);
    float3 sum5 = (1.0 - diffuseMapSample.w) * (g_useTintColor ? 1.0 : 0.0)
        * (g_tintColor.xyz - sum4 * diffuseMap2Sample.xyz) + sum4 * diffuseMap2Sample.xyz;
    float4 metallicGlossMapSample = tex2D(metallicGlossSmlSampler, input.texcoord0.xy);
    float2 value7 = g_enableAO ? metallicGlossMapSample.xz : float2(1.0, metallicGlossMapSample.y);
    float3 blended = lerp(sum5, sum5 * value7.y / (max(sum5.x, 0.05) + 0.01), value7.y);
    float product1 = max(dot(g_sh9[2], float4(1.0, direction)), 0.0001) * blended.z;
    float3 product2 = saturate(dot(-g_sunLight.m_dir.yzx, direction)) * blended * g_sunLight.m_color.xyz;
    float sum6 = product2.x + max(dot(g_sh9[0], float4(1.0, direction)), 0.0001) * blended.x;
    float sum7 = product2.y + max(dot(g_sh9[1], float4(1.0, direction)), 0.0001) * blended.y;

    output.sv_target0 = float4(value7.x * sum6 * input.texcoord5.w + input.texcoord5.x, value7.x * sum7
        * input.texcoord5.w + input.texcoord5.y, value7.x * (product2.z + product1) * input.texcoord5.w
        + input.texcoord5.z, 0.0);

    if (DitherTestEnable)
    {
        float2 product = input.sv_position0.xy * 4.0;
        float4 value = product.yyxx >= -product.yyxx ? float4(4.0, 0.25, 4.0, 0.25) : float4(-4.0, -0.25, -4.0, -0.25);
        uint2 value1 = uint2(frac(value.yw * input.sv_position0.yx) * value.xz);
        uint value2 = value1.x + (value1.y << 2u);
        float value3 = value2 == 14u ? 0.8235294 : 0.3529412;
        bool condition = value2 == 13u;
        float value4 = value2 == 10u ? 0.11764706 : value2 == 11u ? 0.5882353 : value2 == 12u ? 0.9411765 : condition
            ? 0.47058824 : value3;
        bool condition1 = value2 == 9u;
        float value5 = value2 == 6u ? 0.88235295 : value2 == 7u ? 0.4117647 : value2 == 8u ? 0.23529412 : condition1
            ? 0.7058824 : value4;
        bool condition2 = value2 == 5u;
        float value6 = value2 == 2u ? 0.1764706 : value2 == 3u ? 0.64705884 : value2 == 4u ? 0.7647059 : condition2
            ? 0.29411766 : value5;

        if (g_ditherCoeff * 0.01 - (value2 == 0u ? 0.05882353 : value2 == 1u ? 0.5294118 : value6) - 0.0001 < 0.0)
        {
            discard;
        }
    }

    if (AlphaTestEnable)
    {
        float sum = tex2D(smpRandomSampler, input.texcoord6).x + g_fadeParams.z;

        if ((g_useNormalPackDXT1 ? normalMapSample.z : normalMapSample.x) * saturate(sum) - float(alphaReference)
            * 0.003921569 - 1e-08 < 0.0)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int VertexColorMode)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][1];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][0];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum9 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum10 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum11 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float3 direction = normalize(float3(dot(instancingStream1.xyz, float3(sum9, sum10, sum11)),
        dot(instancingStream.xyz, float3(sum9, sum10, sum11)), dot(instancingStream2.xyz, float3(sum9, sum10, sum11))));
    float sum12 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum13 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum14 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum15 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum16 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum17 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    bool condition = 0.0 != g_fogParams.m_colorEdgeFog.w;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;

    output.texcoord0 = float4(input.texcoord0, input.texcoord1);
    output.texcoord1 = direction;
    output.texcoord2 = normalize(float3(dot(instancingStream1.xyz, float3(sum12, sum13, sum14)),
        dot(instancingStream.xyz, float3(sum12, sum13, sum14)),
        dot(instancingStream2.xyz, float3(sum12, sum13, sum14))));
    output.texcoord3 = normalize(float3(dot(instancingStream1.xyz, float3(sum15, sum16, sum17)),
        dot(instancingStream.xyz, float3(sum15, sum16, sum17)),
        dot(instancingStream2.xyz, float3(sum15, sum16, sum17))));
    output.texcoord6 = input.texcoord0 * g_fadeParams.w;

    if (VertexColorMode == 4)
    {
        float sum = dotProduct1 - instancingStream1.w;
        float sum1 = dotProduct - instancingStream.w;
        float sum2 = dotProduct2 - instancingStream2.w;
        float3 product = normalize(float3(sum, sum1, sum2)) * length(float3(sum, sum1, sum2));
        float sum3 = product.x + instancingStream1.w;
        float sum4 = product.y + instancingStream.w;
        float sum5 = product.z + instancingStream2.w;
        float sum6 = dot(float3(instancingStream1.w, instancingStream.w, instancingStream2.w), float3(1.0, 1.0, 1.0))
            + input.color0.y;
        float dotProduct3 = dot(float3(sum3, sum4, sum5), sum6.xxx);
        float product1 = g_windParams.p1.x * 0.05;
        float2 sum7 = frac((frac((dotProduct3 + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product1 + 0.5) * 2.0
            - 1.0;
        float2 sum8 = frac((frac((sum6 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product1 + 0.5) * 2.0 - 1.0;
        float2 product2 = (3.0 - abs(sum7) * 2.0) * (abs(sum7) * abs(sum7));
        float2 product3 = (3.0 - abs(sum8) * 2.0) * (abs(sum8) * abs(sum8));
        float3 product4 = (product2.y + product2.x) * (direction * (input.color0.x * g_vertexAnimationParams.y));
        float product5 = (product3.y + product3.x) * saturate(1.0 - input.color0.z);

        dotProduct = product5 * g_vertexAnimationParams.x + (product4.y + sum4);

        float2 product6 = product5 * g_windParams.p0.xy * g_vertexAnimationParams.x;

        dotProduct1 = product6.x + (product4.x + sum3);
        dotProduct2 = product6.y + (product4.z + sum5);
    }

    float sum18 = dotProduct1 - g_cameraPos.x;
    float sum19 = dotProduct - g_cameraPos.y;
    float sum20 = dotProduct2 - g_cameraPos.z;
    float2 value1 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((dotProduct1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float value2 = max(value1.y, value1.x);
    float dotProduct4 = dot(float3(sum18, sum19, sum20), float3(sum18, sum19, sum20));
    float product7 = (0.001 < abs(sum19) ? sum19 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float product8 = (1.0 - exp2(-product7)) * g_fogParamsView.x;
    float value3 = min(exp2(-(max(dotProduct4 * rsqrt(dotProduct4) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0)
        * (product8 / product7))), 1.0);

    output.sv_position0 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_viewProjMat);
    output.texcoord4 = float3(dotProduct1, dotProduct, dotProduct2);

    float blended = lerp(1.0 - value3, 1.0, condition
        ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * value2 : 0.0);
    float sum21 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product9 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;

    output.texcoord5 = float4(condition1 ? product9 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product9, condition1 ? sum21 * g_localFogForwardParams.w : sum21);

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input, uniform int VertexColorMode)
{
    VS_OUTPUT_1 output;

    if (VertexColorMode == 4)
    {
        float2 value = float2(input.normal0 >> uint2(8u, 16u) & 255u);
        float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
        float3 sum1 = normalize(transformed) * length(transformed) + g_world[3].xyz;
        float sum2 = dot(g_world[3].xyz, float3(1.0, 1.0, 1.0)) + input.color0.y;
        float dotProduct = dot(sum1, sum2.xxx);
        float product = g_windParams.p1.x * 0.05;
        float2 sum3 = frac((frac((dotProduct + g_time.x) * float2(1.975, 0.793)) * 2.0 - 1.0) * product + 0.5) * 2.0
            - 1.0;
        float2 sum4 = frac((frac((sum2 + g_time.x) * float2(0.375, 0.193)) * 2.0 - 1.0) * product + 0.5) * 2.0 - 1.0;
        float2 product1 = (3.0 - abs(sum3) * 2.0) * (abs(sum3) * abs(sum3));
        float2 product2 = (3.0 - abs(sum4) * 2.0) * (abs(sum4) * abs(sum4));
        float3 sum5 = (product1.y + product1.x)
            * (normalize(mul(float3(sum, value * 0.007874016 - 1.0), (float3x3)g_world))
            * (input.color0.x * g_vertexAnimationParams.y)) + sum1;
        float product3 = saturate(1.0 - input.color0.z) * (product2.y + product2.x);
        float2 sum6 = product3 * g_windParams.p0.xy * g_vertexAnimationParams.x + sum5.xz;

        output.sv_position0 = mul(float4(float3(sum6.x, product3 * g_vertexAnimationParams.x + sum5.y, sum6.y), 1.0),
            g_viewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_world).xyz, 1.0), g_viewProjMat);
    }

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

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
        VertexShader = compile vs_4_0 fxo_entry0(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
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
        VertexShader = compile vs_4_0 fxo_entry2(g_vertexColorMode);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, ditherTestEnable);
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
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 4) ? EQUAL : DISABLE;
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
        VertexShader = compile vs_5 fxo_entry3(g_vertexColorMode);
        PixelShader = compile ps_5 fxo_entry4();
    }
}

