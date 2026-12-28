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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_emissionParams < bool exposed = true; string xName = "Deferred Emission Power"; string groupName = "Emission Settings"; string control = "Slider"; float4 xRange = {0, 10, 0.1, 2}; >;
bool g_useNormalPackDXT1 < bool exposed = true; string name = "Use Normal Map DXT1"; string groupName = "Material Settings.Params"; >;
bool g_enableAO < bool exposed = true; string name = "Use AO"; string desc = "Use baked AO: r - baked AO, g - gloss, b - metallic"; string groupName = "Material Settings.Params"; >;
float g_alphaMulNormal < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string name = "Normal Alpha"; string groupName = "Material Settings.Blend"; string control = "Slider"; > = 1.0;
float g_alphaMulAlbedo < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string name = "Albedo Alpha"; string groupName = "Material Settings.Blend"; string control = "Slider"; > = 1.0;
float g_alphaMulShading < bool exposed = true; float4 range = {0, 1, 0.01, 2}; string name = "Shading Alpha"; string groupName = "Material Settings.Blend"; > = 1.0;
float g_distanceFade < bool exposed = true; float4 range = {0, 1, 0.01, 2}; int precision = 3; string name = "Distance Fade"; string groupName = "Material Settings.Shading"; >;
bool g_flipHor < bool exposed = true; string name = "U Flip"; string groupName = "Material Settings.Shading"; string control = "CheckBox"; >;
bool g_flipVert < bool exposed = true; string name = "V Flip"; string groupName = "Material Settings.Shading"; string control = "CheckBox"; >;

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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Address Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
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
Texture2D metallicGlossMap < bool exposed = true; string name = "Metallic and Gloss Map"; string desc = "The metallic and gloss map for the material"; string groupName = "Texture Maps"; string fileFilter = "*_GMM.png;*_GMM.tga;*_GMM.dds;*_BGMM.dds"; >;
Texture2D g_emissionTexture < bool exposed = true; string name = "Emission Map"; string groupName = "Emission Settings"; >;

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
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
    };
};

sampler g_emissionTextureSampler = sampler_state
{
    Texture = g_emissionTexture;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool ReverseDepthEnable)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float value2 = float(input.tangent0 >> 8u & 255u);
    float value3 = float(input.tangent0 >> 16u & 255u);
    float value4 = float(input.binormal0 >> 8u & 255u);
    float value5 = float(input.binormal0 >> 16u & 255u);
    float3 value6;

    if (g_writeGBufferVelocityBranch)
    {
        value6 = mul(float4(mul(float4(input.position0.xyz, 1.0), g_prevWorld).xyz, 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value6 = 0.0;
    }

    float4 transformed1 = mul(float4(transformed, 1.0), g_viewMat);

    output.sv_position0 = float4(dot(transformed1,
        float4(g_jitteredProjMat[0].x, g_jitteredProjMat[1].x, g_jitteredProjMat[2].x, g_jitteredProjMat[3].x)),
        dot(transformed1, float4(g_jitteredProjMat[0].y, g_jitteredProjMat[1].y, g_jitteredProjMat[2].y,
        g_jitteredProjMat[3].y)),
        dot(transformed1, float4(g_jitteredProjMat[0].z, g_jitteredProjMat[1].z, g_jitteredProjMat[2].z
        + (ReverseDepthEnable ? 0.0001 : -0.0001), g_jitteredProjMat[3].z)),
        dot(transformed1, float4(g_jitteredProjMat[0].w, g_jitteredProjMat[1].w, g_jitteredProjMat[2].w,
        g_jitteredProjMat[3].w)));
    output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord2 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord3 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value4 * 0.007874016
        - 1.0, value5 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord0 = input.texcoord0;
    output.texcoord4 = float4(transformed, mul(float4(transformed, 1.0), g_jitteredViewProjMat).w);
    output.texcoord5 = float4(value6, 0.0);
    output.texcoord7 = input.color0;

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

    float sum = 1.0 - g_distanceFade;
    float2 sum1 = 1.0 - input.texcoord0;
    float value = g_flipHor ? sum1.x : input.texcoord0.x;
    float value1 = g_flipVert ? sum1.y : input.texcoord0.y;
    float4 diffuseMapSample = tex2D(albedoSmlSampler, float2(value, value1));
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
    float4 emissionTextureSample = tex2D(g_emissionTextureSampler, input.texcoord0);

    output.sv_target4 = float4(emissionTextureSample.xyz * g_emissionParams.x, emissionTextureSample.w);

    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0 / abs(hierarchicalZMapX)),
        1.0), g_worldReconstructionMat);
    float product1 = saturate((sum * 0.1 - length(input.texcoord4.xyz - transformed.xyz / transformed.w)) * 100.0)
        * diffuseMapSample.w;

    if (VertexColorMode >= 2)
    {
        product1 *= 1.0 - input.texcoord7.x;
    }

    float product2 = product1 * g_alphaMulShading;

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

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform bool ReverseDepthEnable)
{
    VS_OUTPUT output;
    uint value = uint(input.texcoord4);
    float4 instancingStream = g_instancingStream[value][0];
    float dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));
    float4 instancingStream1 = g_instancingStream[value][1];
    float dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));
    float4 instancingStream2 = g_instancingStream[value][2];
    float dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));
    float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.binormal0 & 255u) * 0.007874016 - 1.0;
    float sum7 = float(input.binormal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum8 = float(input.binormal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float3 value1;

    if (g_writeGBufferVelocityBranch)
    {
        value1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_reprojectionMat).xyw;
    }
    else
    {
        value1 = 0.0;
    }

    float4 transformed = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_viewMat);

    output.sv_position0 = float4(dot(transformed,
        float4(g_jitteredProjMat[0].x, g_jitteredProjMat[1].x, g_jitteredProjMat[2].x, g_jitteredProjMat[3].x)),
        dot(transformed, float4(g_jitteredProjMat[0].y, g_jitteredProjMat[1].y, g_jitteredProjMat[2].y,
        g_jitteredProjMat[3].y)),
        dot(transformed, float4(g_jitteredProjMat[0].z, g_jitteredProjMat[1].z, g_jitteredProjMat[2].z
        + (ReverseDepthEnable ? 0.0001 : -0.0001), g_jitteredProjMat[3].z)),
        dot(transformed, float4(g_jitteredProjMat[0].w, g_jitteredProjMat[1].w, g_jitteredProjMat[2].w,
        g_jitteredProjMat[3].w)));
    output.texcoord1 = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1, sum2)),
        dot(instancingStream1.xyz, float3(sum, sum1, sum2)), dot(instancingStream2.xyz, float3(sum, sum1, sum2))));
    output.texcoord2 = normalize(float3(dot(instancingStream.xyz, float3(sum3, sum4, sum5)),
        dot(instancingStream1.xyz, float3(sum3, sum4, sum5)), dot(instancingStream2.xyz, float3(sum3, sum4, sum5))));
    output.texcoord3 = normalize(float3(dot(instancingStream.xyz, float3(sum6, sum7, sum8)),
        dot(instancingStream1.xyz, float3(sum6, sum7, sum8)), dot(instancingStream2.xyz, float3(sum6, sum7, sum8))));
    output.texcoord0 = input.texcoord0;
    output.texcoord4 = float4(dotProduct, dotProduct1, dotProduct2,
        mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_jitteredViewProjMat).w);
    output.texcoord5 = float4(value1, 0.5 == g_instancingStream[value][3].w ? 1.0 : 0.0);
    output.texcoord7 = input.color0;

    return output;
}

technique PostOpaque < int renderType = 0; int channelType = 2; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 128;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = (g_lodQuality == 0 || g_lodQuality == 1 || g_lodQuality == 2) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = (g_lodQuality == 0 || g_lodQuality == 1 || g_lodQuality == 2) ? RED | ALPHA : NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_reverseDepthEnable);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_lodQuality, g_type, g_vertexColorMode);
    }
}

technique PostOpaqueInstanced < int renderType = 0; int channelType = 2; bool skinned = false; bool instanced = true; bool dualUV = false; >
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = (g_doubleSided) ? NONE : CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
            StencilFunc = LESS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 128;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN;
            ColorWriteMask1 = (g_lodQuality == 0 || g_lodQuality == 1 || g_lodQuality == 2) ? ALL : RED | GREEN | BLUE;
            ColorWriteMask2 = RED | GREEN | BLUE;
            ColorWriteMask3 = (g_lodQuality == 0 || g_lodQuality == 1 || g_lodQuality == 2) ? RED | ALPHA : NONE;
            ColorWriteMask4 = RED | GREEN | BLUE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_reverseDepthEnable);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_lodQuality, g_type, g_vertexColorMode);
    }
}

