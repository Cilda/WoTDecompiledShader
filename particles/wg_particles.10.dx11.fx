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

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];
float4 g_mul_color < bool exposed = true; string name = "Color"; string desc = "Color for mesh particles, particle system overrides this parameter in code"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_lighting_params < bool exposed = true; string name = "Lighting params"; string desc = "Lighting parameters for mesh particles, particle system overrides this parameter in code"; > = float4(0.0, 0.0, 0.0, 1.0);

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool g_meshParticlesZWriteEnable < bool exposed = true; string name = "Mesh particles ZWRITEENABLE"; string desc = "Enables mesh particles to write into Z-buffer"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;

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
SamplerState g_SH3DSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler diffuseSampler = sampler_state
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
        MipLODBias = (g_mipMapLodBias == 0) ? 0.0 : (g_mipMapLodBias == 1) ? -0.1 : -1.0;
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

sampler g_particlesScalerRTSampler = sampler_state
{
    Texture = g_particlesScalerRT;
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

float4 fxo_size_g_shGrid3D(uint level)
{
    float fxo_width, fxo_height, fxo_depth, fxo_levels;
    g_shGrid3D.GetDimensions(level, fxo_width, fxo_height, fxo_depth, fxo_levels);
    return float4(fxo_width, fxo_height, fxo_depth, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord5 : TEXCOORD5;
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 color0 : COLOR0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int OffscreenMode, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    bool condition5, condition9;
    float value8, value11, value17, blended3, value22, sum7, value18;
    float2 sum9, value7;
    float3 value9, transformed, transformed3, product10, value10;
    float4 value6, value12, value13, value14, value15, value16, product11;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;

            float value = float(input.normal0 >> 8u & 255u);
            float value1 = float(input.normal0 >> 16u & 255u);
            float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
            float2 value2 = max(factor.yw, factor.xz);
            float value3 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value2.y, value2.x) : 0.0;
            float3 sum = transformed - g_cameraPos.xyz;
            float dotProduct = dot(sum, sum);
            float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
            float product1 = dotProduct * rsqrt(dotProduct);
            float3 product2 = pow(saturate(dot(normalize(sum), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
            float blended = lerp(1.0
                - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
                value3);
            float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended
                + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value3) * product2) * g_fogParams.m_scatterStartEnabled.y;
            float sum1 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

            if (g_volumetricFogParams.fogEnabled != 0u)
            {
                float3 transformed1 = mul(float4(transformed, 1.0), g_jitteredViewProjMat).xyw;
                float2 factor1 = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
                float value4 = float(g_volumetricFogParams.fogTextureDepth);
                float sum2 = length(sum) / g_volumetricFogParams.fogDistance * value4
                    / g_volumetricFogParams.curveCConst + 1.0;
                float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor1, saturate(log2(sum2) * g_volumetricFogParams.curvePConst * 1.0000002 / value4)), 0.0);

                product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
                sum1 *= volumetricFogTextureSample.w;
            }

            bool condition = 0.0 != g_localFogForwardEnable.x;
            float blended1;
            float2 sum3;
            float4 product5;

            if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                sum3 = transformed.xz * g_shGridSize.zw - g_shGridSize.xy;
                product5 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.w), 0.0);
                bool2 condition1 = sum3 < 0.0;
                bool condition2 = condition1.y || condition1.x;
                bool2 condition3 = 1.0 < sum3;

                blended1 = lerp(saturate((transformed.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition2
                    || condition3.y || condition3.x ? 1.0 : 0.0);
            }

            bool condition4;
            float value5;

            if (ParticleQuality == 4)
            {
                condition4 = 0.0 < g_asmParams.x;

                if (condition4)
                {
                    float3 transformed2 = mul(float4(transformed, 1.0), g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed2.xy, 0.0, 0.0));
                    float2 sum4 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed2.xy
                        + asmDistantIndexTextureSample.xy;
                    float sum5 = transformed2.z + asmDistantIndexTextureSample.z;
                    float4 factor2 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum4.xyxy);
                    float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor2.xy, sum5);
                    float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor2.zw, sum5);

                    value5 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        saturate(g_asmParams.xy * float2(0.0, 0.6) + sum4), sum5)
                        + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
                }
                else
                {
                    value5 = 0.0;
                }
            }

            value6 = mul(float4(transformed, 1.0), g_viewProjMat);

            if (ParticleQuality != 4)
            {
                value8 = 1.0;
            }
            else
            {
                value8 = condition4 ? value5 : 1.0;
            }

            value9 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
                value1 * 0.007874016 - 1.0), (float3x3)g_world));
            value11 = condition ? sum1 * g_localFogForwardParams.w : sum1;
            value12 = g_mul_color;
            value13 = g_lighting_params;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value14 = g_sh9[0];
            }
            else
            {
                value14 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.x), 0.0), g_sh9[0],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value15 = g_sh9[1];
            }
            else
            {
                value15 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.y), 0.0), g_sh9[1],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value16 = g_sh9[2];
            }
            else
            {
                value16 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, product5.z), 0.0), g_sh9[2],
                    blended1);
            }

            value7 = input.texcoord0;
            value10 = condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product4;
        }
        else
        {
            value6 = -1.0;
            value8 = -1.0;
            value9 = -1.0;
            transformed = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = -1.0;
            value16 = -1.0;
            value7 = -1.0;
            value10 = -1.0;
        }
    }
    else
    {
        transformed3 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        value17 = float(input.normal0 >> 8u & 255u);
        value18 = float(input.normal0 >> 16u & 255u);

        float4 factor3 = saturate((transformed3.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value19 = max(factor3.yw, factor3.xz);
        float value20 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - transformed3.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value19.y, value19.x) : 0.0;
        float3 sum6 = transformed3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum6, sum6);
        float product6 = (0.001 < abs(sum6.y) ? sum6.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product6)) * g_fogParamsView.x / product6;
        float product7 = dotProduct1 * rsqrt(dotProduct1);
        float3 product8 = pow(saturate(dot(normalize(sum6), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product9 = max(product7 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
        float blended2 = lerp(1.0
            - min(exp2(-(max(product7 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0,
            value20);

        product10 = (g_fogParams.m_colorEdgeFog.xyz * blended2 + lerp(1.0 - min(exp2(-product9), 1.0), 1.0, value20)
            * product8) * g_fogParams.m_scatterStartEnabled.y;
        sum7 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed4 = mul(float4(transformed3, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor4 = saturate(transformed4.xy / transformed4.z * float2(0.5, -0.5) + 0.5);
            float value21 = float(g_volumetricFogParams.fogTextureDepth);
            float sum8 = length(sum6) / g_volumetricFogParams.fogDistance * value21 / g_volumetricFogParams.curveCConst
                + 1.0;
            float4 volumetricFogTextureSample1 = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor4, saturate(log2(sum8) * g_volumetricFogParams.curvePConst * 1.0000002 / value21)), 0.0);

            product10 = product10 * volumetricFogTextureSample1.w + volumetricFogTextureSample1.xyz;
            sum7 *= volumetricFogTextureSample1.w;
        }

        condition5 = 0.0 != g_localFogForwardEnable.x;

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            sum9 = transformed3.xz * g_shGridSize.zw - g_shGridSize.xy;
            product11 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

            float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product11.w), 0.0);
            bool2 condition6 = sum9 < 0.0;
            bool condition7 = condition6.y || condition6.x;
            bool2 condition8 = 1.0 < sum9;

            blended3 = lerp(saturate((transformed3.y - shGrid3DSample1.w) * g_shGridFade), 1.0, condition7
                || condition8.y || condition8.x ? 1.0 : 0.0);
        }

        if (ParticleQuality == 4)
        {
            condition9 = 0.0 < g_asmParams.x;

            if (condition9)
            {
                float3 transformed5 = mul(float4(transformed3, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed5.xy, 0.0, 0.0));
                float2 sum10 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed5.xy
                    + asmDistantIndexTextureSample1.xy;
                float sum11 = transformed5.z + asmDistantIndexTextureSample1.z;
                float4 factor5 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.xy, sum11);
                float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor5.zw, sum11);

                value22 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                    + (asmDepthAtlasTextureSample2 + asmDepthAtlasTextureSample3)) * 0.33333334;
            }
            else
            {
                value22 = 0.0;
            }
        }

        output.sv_position0 = mul(float4(transformed3, 1.0), g_viewProjMat);
    }

    if (OffscreenMode == 1)
    {
        output.sv_position0 = value6;
        output.texcoord0 = value7;
    }
    else
    {
        output.texcoord0 = input.texcoord0;

        if (ParticleQuality != 4)
        {
            output.texcoord5 = 1.0;
        }
        else
        {
            output.texcoord5 = condition9 ? value22 : 1.0;
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord5 = value8;
        output.texcoord1 = value9;
    }
    else
    {
        output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value17 * 0.007874016
            - 1.0, value18 * 0.007874016 - 1.0), (float3x3)g_world));
        output.texcoord2 = transformed3;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord2 = transformed;
        output.texcoord3 = float4(value10, value11);
    }
    else
    {
        output.texcoord3 = float4(condition5 ? product10 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product10, condition5 ? sum7 * g_localFogForwardParams.w : sum7);
        output.texcoord6 = g_mul_color;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord6 = value12;
        output.texcoord7 = value13;
    }
    else
    {
        output.texcoord7 = g_lighting_params;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord8 = g_sh9[0];
        }
        else
        {
            output.texcoord8 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product11.x), 0.0), g_sh9[0],
                blended3);
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8 = value14;
        output.texcoord9 = value15;
    }
    else
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord9 = g_sh9[1];
        }
        else
        {
            output.texcoord9 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product11.y), 0.0), g_sh9[1],
                blended3);
            output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum9, product11.z), 0.0),
                g_sh9[2], blended3);
        }

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord10 = g_sh9[2];
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord10 = value16;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool AlphaTestEnable, uniform int OffscreenMode,
    uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float4 diffuseMapSample = tex2D(diffuseSampler, input.texcoord0);
    float4 product = diffuseMapSample * input.texcoord6;
    float power = pow(g_glossConversions.x, 0.625);
    float sum = 1.0 - power * power;
    float3 direction = normalize(g_cameraPos.xyz - input.texcoord2);
    float dotProduct = dot(direction, input.texcoord1);
    float dotProduct1 = dot(-g_sunLight.m_dir, normalize(direction - g_sunLight.m_dir));
    float sum1 = (sum * sum + max(0.3 - power * 1.3, 0.0)) * (dotProduct1 * dotProduct1) * 2.5 - 1.0;
    float factor = saturate(dot(input.texcoord1, -g_sunLight.m_dir));
    float sum2 = factor * -5.55473 - 6.98316;
    float product1 = abs(dotProduct) * (abs(dotProduct) * -5.55473 - 6.98316);
    float factor1 = saturate(g_metallicConversions.x);
    float product2 = (sum1 * exp2(factor * sum2) + 1.0) * (sum1 * exp2(product1) + 1.0) * 0.3183099;
    float product3 = pow(saturate((diffuseMapSample.z * input.texcoord6.z + (product.y + product.x))
        * g_metallicConversions.w), g_glossConversions.w) * pow(factor1, 0.45);
    float value = min(product3 * product3 * 3.2, 1.0);
    float factor2 = saturate(tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum, abs(dotProduct)), 0.0, 0.0)).z - value);
    float3 sum3 = g_albedoConversions.y * pow(product.xyz, g_albedoConversions.z) + g_albedoConversions.x;
    float3 power1 = pow(max(lerp(sum3, dot(sum3, float3(0.2125, 0.7154, 0.0721)), -g_albedoConversions.w), 0.0),
        g_gammaCorrection.x);
    float3 product4 = factor * ((1.0 - value) * product2) * power1 * (g_HDRParams.y * g_sunLight.m_color.xyz)
        * input.texcoord5;
    float dotProduct2 = dot(ShGridQuality != 3 ? input.texcoord8.wyz : g_sh9[0].wyz, input.texcoord1);
    float dotProduct3 = dot(ShGridQuality != 3 ? input.texcoord9.wyz : g_sh9[1].wyz, input.texcoord1);
    float dotProduct4 = dot(ShGridQuality != 3 ? input.texcoord10.wyz : g_sh9[2].wyz, input.texcoord1);
    float3 product5 = product.xyz * input.texcoord7.w;
    float sum4 = ((power1.x * (max(dotProduct2 + (ShGridQuality != 3 ? input.texcoord8.x : g_sh9[0].x), 0.0001)
        * g_sunLight.m_ambientTint.x) * factor2 + product4.x) * input.texcoord7.x + product5.x) * input.texcoord3.w
        + input.texcoord3.x;
    float sum5 = ((power1.y * (max(dotProduct3 + (ShGridQuality != 3 ? input.texcoord9.x : g_sh9[1].x), 0.0001)
        * g_sunLight.m_ambientTint.y) * factor2 + product4.y) * input.texcoord7.x + product5.y) * input.texcoord3.w
        + input.texcoord3.y;
    float sum6 = ((power1.z * (max(dotProduct4 + (ShGridQuality != 3 ? input.texcoord10.x : g_sh9[2].x), 0.0001)
        * g_sunLight.m_ambientTint.z) * factor2 + product4.z) * input.texcoord7.x + product5.z) * input.texcoord3.w
        + input.texcoord3.z;

    if (OffscreenMode != 1)
    {
        output.sv_target0.xyz = float3(sum4, sum5, sum6);
    }
    else
    {
        output.sv_target0.xyz = float3(product.w * sum4, product.w * sum5, product.w * sum6);
    }

    output.sv_target0.w = product.w;
    output.sv_target1 = product.w;

    if (AlphaTestEnable)
    {
        if (product.w - float(alphaReference) * 0.003921569 < 0.0)
        {
            discard;
        }
    }

    if (OffscreenMode == 1)
    {
        if (product.w < 0.001)
        {
            discard;
        }
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT_1 input, uniform int OffscreenMode, uniform int ParticleQuality,
    uniform int ShGridQuality)
{
    VS_OUTPUT output;
    bool condition5, condition9;
    float value7, dotProduct, value10, dotProduct4, dotProduct5, dotProduct6, sum13, sum20, blended3, value20,
        dotProduct1, dotProduct2, sum18, sum12, sum21, sum14;
    float2 value6;
    float3 value8, product10, value9;
    float4 value5, value11, value12, value13, value14, value15, instancingStream3, instancingStream4,
        instancingStream5, product11;
    uint value16;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            uint value = uint(input.texcoord4);
            float4 instancingStream = g_instancingStream[value][0];

            dotProduct = dot(instancingStream, float4(input.position0.xyz, 1.0));

            float4 instancingStream1 = g_instancingStream[value][1];

            dotProduct1 = dot(instancingStream1, float4(input.position0.xyz, 1.0));

            float4 instancingStream2 = g_instancingStream[value][2];

            dotProduct2 = dot(instancingStream2, float4(input.position0.xyz, 1.0));

            float sum = float(input.normal0 & 255u) * 0.007874016 - 1.0;
            float sum1 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
            float sum2 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
            float2 value1 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
                saturate((dotProduct - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
            float value2 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct1 * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value1.y, value1.x) : 0.0;
            float sum3 = dotProduct - g_cameraPos.x;
            float sum4 = dotProduct1 - g_cameraPos.y;
            float sum5 = dotProduct2 - g_cameraPos.z;
            float dotProduct3 = dot(float3(sum3, sum4, sum5), float3(sum3, sum4, sum5));
            float product = (0.001 < abs(sum4) ? sum4 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
            float product1 = dotProduct3 * rsqrt(dotProduct3);
            float3 product2 = pow(saturate(dot(normalize(float3(sum3, sum4, sum5)), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
            float blended = lerp(1.0
                - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
                value2);
            float3 product4 = (g_fogParams.m_colorEdgeFog.xyz * blended
                + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value2) * product2) * g_fogParams.m_scatterStartEnabled.y;
            float sum6 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;

            if (g_volumetricFogParams.fogEnabled != 0u)
            {
                float3 transformed = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0),
                    g_jitteredViewProjMat).xyw;
                float2 factor = saturate(transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5);
                float value3 = float(g_volumetricFogParams.fogTextureDepth);
                float sum7 = value3 * (length(float3(sum3, sum4, sum5)) / g_volumetricFogParams.fogDistance)
                    / g_volumetricFogParams.curveCConst + 1.0;
                float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor, saturate(log2(sum7) * g_volumetricFogParams.curvePConst * 1.0000002 / value3)), 0.0);

                product4 = product4 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
                sum6 *= volumetricFogTextureSample.w;
            }

            bool condition = 0.0 != g_localFogForwardEnable.x;
            float sum9, blended1, sum8;
            float4 product5;

            if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                sum8 = dotProduct * g_shGridSize.z - g_shGridSize.x;
                sum9 = dotProduct2 * g_shGridSize.w - g_shGridSize.y;
                product5 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum8, sum9, product5.w), 0.0);
                bool condition1 = sum9 < 0.0 || sum8 < 0.0;
                bool condition2 = 1.0 < sum8;
                bool condition3 = 1.0 < sum9;

                blended1 = lerp(saturate((dotProduct1 - shGrid3DSample.w) * g_shGridFade), 1.0, condition3
                    || condition2 || condition1 ? 1.0 : 0.0);
            }

            bool condition4;
            float value4;

            if (ParticleQuality == 4)
            {
                condition4 = 0.0 < g_asmParams.x;

                if (condition4)
                {
                    float3 transformed1 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0),
                        g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed1.xy, 0.0, 0.0));
                    float2 sum10 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed1.xy
                        + asmDistantIndexTextureSample.xy;
                    float sum11 = transformed1.z + asmDistantIndexTextureSample.z;
                    float4 factor1 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum10.xyxy);
                    float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.xy, sum11);
                    float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor1.zw, sum11);

                    value4 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        saturate(g_asmParams.xy * float2(0.0, 0.6) + sum10), sum11)
                        + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;
                }
                else
                {
                    value4 = 0.0;
                }
            }

            value5 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_viewProjMat);

            if (ParticleQuality != 4)
            {
                value7 = 1.0;
            }
            else
            {
                value7 = condition4 ? value4 : 1.0;
            }

            value8 = normalize(float3(dot(instancingStream.xyz, float3(sum, sum1, sum2)),
                dot(instancingStream1.xyz, float3(sum, sum1, sum2)),
                dot(instancingStream2.xyz, float3(sum, sum1, sum2))));
            value10 = condition ? sum6 * g_localFogForwardParams.w : sum6;
            value11 = g_meshParticlesInstancingStream[value].mulColor;
            value12 = g_meshParticlesInstancingStream[value].lightingParams;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value13 = g_sh9[0];
            }
            else
            {
                value13 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum8, sum9, product5.x), 0.0), g_sh9[0],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value14 = g_sh9[1];
            }
            else
            {
                value14 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum8, sum9, product5.y), 0.0), g_sh9[1],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value15 = g_sh9[2];
            }
            else
            {
                value15 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum8, sum9, product5.z), 0.0), g_sh9[2],
                    blended1);
            }

            value6 = input.texcoord0;
            value9 = condition ? product4 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product4;
        }
        else
        {
            value5 = -1.0;
            value7 = -1.0;
            value8 = -1.0;
            dotProduct = -1.0;
            value10 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = -1.0;
            value6 = -1.0;
            dotProduct1 = -1.0;
            dotProduct2 = -1.0;
            value9 = -1.0;
        }
    }
    else
    {
        value16 = uint(input.texcoord4);
        instancingStream3 = g_instancingStream[value16][0];
        dotProduct4 = dot(instancingStream3, float4(input.position0.xyz, 1.0));
        instancingStream4 = g_instancingStream[value16][1];
        dotProduct5 = dot(instancingStream4, float4(input.position0.xyz, 1.0));
        instancingStream5 = g_instancingStream[value16][2];
        dotProduct6 = dot(instancingStream5, float4(input.position0.xyz, 1.0));
        sum12 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
        sum13 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
        sum14 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;

        float2 value17 = max(saturate((dotProduct6 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
            saturate((dotProduct4 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
        float value18 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct5 * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value17.y, value17.x) : 0.0;
        float sum15 = dotProduct4 - g_cameraPos.x;
        float sum16 = dotProduct5 - g_cameraPos.y;
        float sum17 = dotProduct6 - g_cameraPos.z;
        float dotProduct7 = dot(float3(sum15, sum16, sum17), float3(sum15, sum16, sum17));
        float product6 = (0.001 < abs(sum16) ? sum16 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product6)) * g_fogParamsView.x / product6;
        float product7 = dotProduct7 * rsqrt(dotProduct7);
        float3 product8 = pow(saturate(dot(normalize(float3(sum15, sum16, sum17)), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        float product9 = max(product7 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1;
        float blended2 = lerp(1.0
            - min(exp2(-(max(product7 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)), 1.0), 1.0,
            value18);

        product10 = (g_fogParams.m_colorEdgeFog.xyz * blended2 + lerp(1.0 - min(exp2(-product9), 1.0), 1.0, value18)
            * product8) * g_fogParams.m_scatterStartEnabled.y;
        sum18 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed2 = mul(float4(float3(dotProduct4, dotProduct5, dotProduct6), 1.0),
                g_jitteredViewProjMat).xyw;
            float2 factor2 = saturate(transformed2.xy / transformed2.z * float2(0.5, -0.5) + 0.5);
            float value19 = float(g_volumetricFogParams.fogTextureDepth);
            float sum19 = value19 * (length(float3(sum15, sum16, sum17)) / g_volumetricFogParams.fogDistance)
                / g_volumetricFogParams.curveCConst + 1.0;
            float4 volumetricFogTextureSample1 = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor2, saturate(log2(sum19) * g_volumetricFogParams.curvePConst * 1.0000002 / value19)), 0.0);

            product10 = product10 * volumetricFogTextureSample1.w + volumetricFogTextureSample1.xyz;
            sum18 *= volumetricFogTextureSample1.w;
        }

        condition5 = 0.0 != g_localFogForwardEnable.x;

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            sum20 = dotProduct4 * g_shGridSize.z - g_shGridSize.x;
            sum21 = dotProduct6 * g_shGridSize.w - g_shGridSize.y;
            product11 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

            float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, sum21, product11.w), 0.0);
            bool condition6 = sum21 < 0.0 || sum20 < 0.0;
            bool condition7 = 1.0 < sum20;
            bool condition8 = 1.0 < sum21;

            blended3 = lerp(saturate((dotProduct5 - shGrid3DSample1.w) * g_shGridFade), 1.0, condition8 || condition7
                || condition6 ? 1.0 : 0.0);
        }

        if (ParticleQuality == 4)
        {
            condition9 = 0.0 < g_asmParams.x;

            if (condition9)
            {
                float3 transformed3 = mul(float4(float3(dotProduct4, dotProduct5, dotProduct6), 1.0),
                    g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed3.xy, 0.0, 0.0));
                float2 sum22 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed3.xy
                    + asmDistantIndexTextureSample1.xy;
                float sum23 = transformed3.z + asmDistantIndexTextureSample1.z;
                float4 factor3 = saturate(g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum22.xyxy);
                float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.xy, sum23);
                float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, factor3.zw, sum23);

                value20 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    saturate(g_asmParams.xy * float2(0.0, 0.6) + sum22), sum23)
                    + (asmDepthAtlasTextureSample3 + asmDepthAtlasTextureSample2)) * 0.33333334;
            }
            else
            {
                value20 = 0.0;
            }
        }

        output.sv_position0 = mul(float4(float3(dotProduct4, dotProduct5, dotProduct6), 1.0), g_viewProjMat);
    }

    if (OffscreenMode == 1)
    {
        output.sv_position0 = value5;
        output.texcoord0 = value6;
    }
    else
    {
        output.texcoord0 = input.texcoord0;

        if (ParticleQuality != 4)
        {
            output.texcoord5 = 1.0;
        }
        else
        {
            output.texcoord5 = condition9 ? value20 : 1.0;
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord5 = value7;
        output.texcoord1 = value8;
    }
    else
    {
        output.texcoord1 = normalize(float3(dot(instancingStream3.xyz, float3(sum12, sum13, sum14)),
            dot(instancingStream4.xyz, float3(sum12, sum13, sum14)),
            dot(instancingStream5.xyz, float3(sum12, sum13, sum14))));
        output.texcoord2 = float3(dotProduct4, dotProduct5, dotProduct6);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord2 = float3(dotProduct, dotProduct1, dotProduct2);
        output.texcoord3 = float4(value9, value10);
    }
    else
    {
        output.texcoord3 = float4(condition5 ? product10 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product10, condition5 ? sum18 * g_localFogForwardParams.w : sum18);
        output.texcoord6 = g_meshParticlesInstancingStream[value16].mulColor;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord6 = value11;
        output.texcoord7 = value12;
    }
    else
    {
        output.texcoord7 = g_meshParticlesInstancingStream[value16].lightingParams;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord8 = g_sh9[0];
        }
        else
        {
            output.texcoord8 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, sum21, product11.x), 0.0),
                g_sh9[0], blended3);
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8 = value13;
        output.texcoord9 = value14;
    }
    else
    {
        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord9 = g_sh9[1];
        }
        else
        {
            output.texcoord9 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, sum21, product11.y), 0.0),
                g_sh9[1], blended3);
            output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum20, sum21, product11.z), 0.0),
                g_sh9[2], blended3);
        }

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord10 = g_sh9[2];
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord10 = value15;
    }

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = (g_offscreenMode == 1) ? ONE : SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_offscreenMode, g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_offscreenMode, g_shGridQuality);
    }
}

technique ColorTransparentInstanced < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = true; bool dualUV = false; >
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = (g_offscreenMode == 1) ? ONE : SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_offscreenMode, g_particleQuality, g_shGridQuality);
        PixelShader = compile ps_4_0 fxo_entry1(alphaTestEnable, g_offscreenMode, g_shGridQuality);
    }
}

