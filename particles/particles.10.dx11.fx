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

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float g_edgeDrawerData < bool exposedRuntime = true; >;
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float g_ditherMultiplier < bool exposed = true; > = 1.0;
float4 g_albedoConversions < bool exposed = true; string name = "Albedo conversion params"; string desc = "To convert albedo"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.95, 0.7, 0.3);
float4 g_glossConversions < bool exposed = true; string name = "Gloss conversion params"; string desc = "To convert gloss"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.05, 0.75, 0.5, 2.0);
float4 g_metallicConversions < bool exposed = true; string name = "Metallic conversion params"; string desc = "To convert metallic"; string groupName = "Material Settings.Conversion Params"; float4 range = {0, 10, 0.001, 3}; > = float4(0.02, 0.6, 2.0, 1.5);
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_colorRTDRRParams;
float g_color_multiplier : COLOR_MULTIPLIER = 1.0;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
int g_passMask = 16777215;
float mvEps = 1e-05;
float4 g_mul_color < bool exposed = true; string name = "Color"; string desc = "Color for mesh particles, particle system overrides this parameter in code"; string control = "ColorPicker"; string alphaMode = "Alpha"; > = float4(1.0, 1.0, 1.0, 1.0);
float4 g_lighting_params < bool exposed = true; string name = "Lighting params"; string desc = "Lighting parameters for mesh particles, particle system overrides this parameter in code"; > = float4(0.0, 0.0, 0.0, 1.0);

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];
selection bool g_meshParticlesZWriteEnable < bool exposed = true; string name = "Mesh particles ZWRITEENABLE"; string desc = "Enables mesh particles to write into Z-buffer"; > = false : [true, false];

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
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Buffer g_particlesContours;
Texture2D g_primaryParticleAtlas;
Texture2D g_lightmapsParticleAtlas;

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
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int OffscreenMode, uniform int ParticleQuality, uniform int ShGridQuality)
{
    VS_OUTPUT output;
    bool condition7;
    float value7, value16, factor2, blended2, blended3, blended4, value20, value10, value17;
    float2 sum6, value6;
    float3 value8, transformed, value9, transformed2;
    float4 value5, value11, value12, value13, value14, value15, product7;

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
            float3 sum = transformed - g_fogParams.m_centerPosition.xyz;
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
            float blended1;
            float2 sum1;
            float4 product4;

            if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                sum1 = transformed.xz * g_shGridSize.zw - g_shGridSize.xy;
                product4 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product4.w), 0.0);
                bool2 condition = sum1 < 0.0;
                bool condition1 = condition.y || condition.x;
                bool2 condition2 = 1.0 < sum1;

                blended1 = lerp(saturate((transformed.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition1
                    || condition2.y || condition2.x ? 1.0 : 0.0);
            }

            bool condition3;
            float value4;

            if (ParticleQuality == 4)
            {
                condition3 = 0.0 < g_asmParams.x;

                if (condition3)
                {
                    float3 transformed1 = mul(float4(transformed, 1.0), g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed1.xy, 0.0, 0.0));
                    float2 sum2 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed1.xy
                        + asmDistantIndexTextureSample.xy;
                    float sum3 = transformed1.z + asmDistantIndexTextureSample.z;
                    float4 sum4 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum2.xyxy;
                    float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4.xy, sum3);
                    float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4.zw, sum3);

                    value4 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        g_asmParams.xy * float2(0.0, 0.6) + sum2, sum3)
                        + (asmDepthAtlasTextureSample + asmDepthAtlasTextureSample1)) * 0.33333334;
                }
                else
                {
                    value4 = 0.0;
                }
            }

            value5 = mul(float4(transformed, 1.0), g_viewProjMat);

            if (ParticleQuality != 4)
            {
                value7 = 1.0;
            }
            else
            {
                value7 = condition3 ? value4 : 1.0;
            }

            value8 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
                value1 * 0.007874016 - 1.0), (float3x3)g_world));
            value9 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value3)
                * product2) * g_fogParams.m_scatterStartEnabled.y;
            value11 = g_mul_color;
            value12 = g_lighting_params;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value13 = g_sh9[0];
            }
            else
            {
                value13 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product4.x), 0.0), g_sh9[0],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value14 = g_sh9[1];
            }
            else
            {
                value14 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product4.y), 0.0), g_sh9[1],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value15 = g_sh9[2];
            }
            else
            {
                value15 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product4.z), 0.0), g_sh9[2],
                    blended1);
            }

            value6 = input.texcoord0;
            value10 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
        }
        else
        {
            value5 = -1.0;
            value7 = -1.0;
            value8 = -1.0;
            transformed = -1.0;
            value9 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value14 = -1.0;
            value15 = -1.0;
            value6 = -1.0;
            value10 = -1.0;
        }
    }
    else
    {
        transformed2 = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
        value16 = float(input.normal0 >> 8u & 255u);
        value17 = float(input.normal0 >> 16u & 255u);

        float4 factor1 = saturate((transformed2.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value18 = max(factor1.yw, factor1.xz);
        float3 sum5 = transformed2 - g_fogParams.m_centerPosition.xyz;
        float value19 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value18.y, value18.x)
            * saturate((g_fogParams.m_scatterStartEnabled.z - transformed2.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) : 0.0;
        float product5 = (0.001 < abs(sum5.y) ? sum5.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product5)) * g_fogParamsView.x / product5;
        float dotProduct1 = dot(sum5, sum5);
        float product6 = dotProduct1 * rsqrt(dotProduct1);

        factor2 = saturate(dot(normalize(sum5), -g_sunLight.m_dir));
        blended2 = lerp(1.0 - min(exp2(-(max(product6 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1)), 1.0),
            1.0, value19);
        blended3 = lerp(1.0 - min(exp2(-(max(product6 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)),
            1.0), 1.0, value19);

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            sum6 = transformed2.xz * g_shGridSize.zw - g_shGridSize.xy;

            bool2 condition4 = sum6 < 0.0;
            bool2 condition5 = 1.0 < sum6;
            bool condition6 = condition5.y || condition5.x || condition4.y || condition4.x;

            product7 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
            blended4 = lerp(saturate((transformed2.y
                - g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum6, product7.w), 0.0).w) * g_shGridFade), 1.0,
                condition6 ? 1.0 : 0.0);
        }

        if (ParticleQuality == 4)
        {
            condition7 = 0.0 < g_asmParams.x;

            if (condition7)
            {
                float3 transformed3 = mul(float4(transformed2, 1.0), g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed3.xy, 0.0, 0.0));
                float2 sum7 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed3.xy
                    + asmDistantIndexTextureSample1.xy;
                float sum8 = transformed3.z + asmDistantIndexTextureSample1.z;
                float4 sum9 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum7.xyxy;
                float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.xy, sum8);
                float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum9.zw, sum8);

                value20 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    g_asmParams.xy * float2(0.0, 0.6) + sum7, sum8)
                    + (asmDepthAtlasTextureSample2 + asmDepthAtlasTextureSample3)) * 0.33333334;
            }
            else
            {
                value20 = 0.0;
            }
        }

        output.sv_position0 = mul(float4(transformed2, 1.0), g_viewProjMat);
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
            output.texcoord5 = condition7 ? value20 : 1.0;
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord5 = value7;
        output.texcoord1 = value8;
    }
    else
    {
        output.texcoord1 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value16 * 0.007874016
            - 1.0, value17 * 0.007874016 - 1.0), (float3x3)g_world));
        output.texcoord2 = transformed2;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord2 = transformed;
        output.texcoord3 = float4(value9, value10);
    }
    else
    {
        output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended3 + blended2
            * (pow(factor2, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
            * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y);
        output.texcoord6 = g_mul_color;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord6 = value11;
        output.texcoord7 = value12;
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
            output.texcoord8 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum6, product7.x), 0.0), g_sh9[0],
                blended4);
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
            output.texcoord9 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum6, product7.y), 0.0), g_sh9[1],
                blended4);
            output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum6, product7.z), 0.0), g_sh9[2],
                blended4);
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
    float3 product5 = product.xyz * input.texcoord7.w;
    float sum4 = ((power1.x * max(dot(ShGridQuality != 3 ? input.texcoord8.wyz : g_sh9[0].wyz, input.texcoord1)
        + (ShGridQuality != 3 ? input.texcoord8.x : g_sh9[0].x), 0.0001) * factor2 + product4.x) * input.texcoord7.x
        + product5.x) * input.texcoord3.w + input.texcoord3.x;
    float sum5 = ((power1.y * max(dot(ShGridQuality != 3 ? input.texcoord9.wyz : g_sh9[1].wyz, input.texcoord1)
        + (ShGridQuality != 3 ? input.texcoord9.x : g_sh9[1].x), 0.0001) * factor2 + product4.y) * input.texcoord7.x
        + product5.y) * input.texcoord3.w + input.texcoord3.y;
    float sum6 = ((power1.z * max(dot(ShGridQuality != 3 ? input.texcoord10.wyz : g_sh9[2].wyz, input.texcoord1)
        + (ShGridQuality != 3 ? input.texcoord10.x : g_sh9[2].x), 0.0001) * factor2 + product4.z) * input.texcoord7.x
        + product5.z) * input.texcoord3.w + input.texcoord3.z;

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
    bool condition5;
    float value11, dotProduct1, dotProduct4, dotProduct5, dotProduct6, value20, value22, sum11, factor, blended2,
        blended3, blended4, value26, dotProduct2, dotProduct, value14, value21, sum12;
    float2 value10;
    float3 value12, value13;
    float4 value9, instancingStreamXyzw, instancingStreamXyzw1, value15, value16, value17, instancingStreamSample5,
        instancingStreamSample6, instancingStreamSample7, product7;
    int2 value25;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
            float4 instancingStreamSample = g_instancingStream.Load(value);
            int3 value1 = value + int3(1, 2, 3);
            float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
            float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
            float4 instancingStreamSample3 = g_instancingStream.Load(value1.z);

            dotProduct = dot(float4(input.position0.xyz, 1.0),
                float4(instancingStreamSample.x, instancingStreamSample1.x, instancingStreamSample2.x,
                instancingStreamSample3.x));
            dotProduct1 = dot(float4(input.position0.xyz, 1.0),
                float4(instancingStreamSample.y, instancingStreamSample1.y, instancingStreamSample2.y,
                instancingStreamSample3.y));
            dotProduct2 = dot(float4(input.position0.xyz, 1.0),
                float4(instancingStreamSample.z, instancingStreamSample1.z, instancingStreamSample2.z,
                instancingStreamSample3.z));

            float value2 = float(input.normal0 >> 8u & 255u);
            float value3 = float(input.normal0 >> 16u & 255u);
            float value4 = float(input.normal0 & 255u);
            int2 value5 = value + (g_instancingParams.z << 2) + int2(4, 5);
            float2 value6 = max(saturate((dotProduct2 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
                saturate((dotProduct - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
            float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w
                ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct1 * 0.001)
                * g_fogParams.m_scatterStartEnabled.w) * max(value6.y, value6.x) : 0.0;
            float sum = dotProduct - g_fogParams.m_centerPosition.x;
            float sum1 = dotProduct1 - g_fogParams.m_centerPosition.y;
            float sum2 = dotProduct2 - g_fogParams.m_centerPosition.z;
            float dotProduct3 = dot(float3(sum, sum1, sum2), float3(sum, sum1, sum2));
            float product = (0.001 < abs(sum1) ? sum1 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
            float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
            float product1 = dotProduct3 * rsqrt(dotProduct3);
            float3 product2 = pow(saturate(dot(normalize(float3(sum, sum1, sum2)), -g_sunLight.m_dir)),
                max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
            float product3 = max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio;
            float blended = lerp(1.0
                - min(exp2(-(ratio * max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
                value7);
            float sum3, blended1, sum4;
            float4 product4;

            if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                sum3 = dotProduct * g_shGridSize.z - g_shGridSize.x;
                sum4 = dotProduct2 * g_shGridSize.w - g_shGridSize.y;
                product4 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

                float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, sum4, product4.w), 0.0);
                bool condition = sum3 < 0.0;
                bool condition1 = sum4 < 0.0;
                bool condition2 = 1.0 < sum4 || 1.0 < sum3;

                blended1 = lerp(saturate((dotProduct1 - shGrid3DSample.w) * g_shGridFade), 1.0, condition2
                    || condition1 || condition ? 1.0 : 0.0);
            }

            bool condition3;
            float value8;

            if (ParticleQuality == 4)
            {
                condition3 = 0.0 < g_asmParams.x;

                if (condition3)
                {
                    float3 transformed = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0),
                        g_asmDistantIndexTexMat).xyz;
                    float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler,
                        float4(transformed.xy, 0.0, 0.0));
                    float2 sum5 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
                        + asmDistantIndexTextureSample.xy;
                    float sum6 = transformed.z + asmDistantIndexTextureSample.z;
                    float4 sum7 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum5.xyxy;
                    float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.xy, sum6);
                    float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum7.zw, sum6);

                    value8 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                        g_asmParams.xy * float2(0.0, 0.6) + sum5, sum6)
                        + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;
                }
                else
                {
                    value8 = 0.0;
                }
            }

            value9 = mul(float4(float3(dotProduct, dotProduct1, dotProduct2), 1.0), g_viewProjMat);

            if (ParticleQuality != 4)
            {
                value11 = 1.0;
            }
            else
            {
                value11 = condition3 ? value8 : 1.0;
            }

            value12 = normalize((value3 * 0.007874016 - 1.0) * instancingStreamSample2.xyz
                + ((value4 * 0.007874016 - 1.0) * instancingStreamSample.xyz + instancingStreamSample1.xyz
                * (value2 * 0.007874016 - 1.0)));
            value13 = (g_fogParams.m_colorEdgeFog.xyz * blended + lerp(1.0 - min(exp2(-product3), 1.0), 1.0, value7)
                * product2) * g_fogParams.m_scatterStartEnabled.y;
            instancingStreamXyzw = g_instancingStream.Load(value5.x);
            instancingStreamXyzw1 = g_instancingStream.Load(value5.y);

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value15 = g_sh9[0];
            }
            else
            {
                value15 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, sum4, product4.x), 0.0), g_sh9[0],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value16 = g_sh9[1];
            }
            else
            {
                value16 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, sum4, product4.y), 0.0), g_sh9[1],
                    blended1);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value17 = g_sh9[2];
            }
            else
            {
                value17 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum3, sum4, product4.z), 0.0), g_sh9[2],
                    blended1);
            }

            value10 = input.texcoord0;
            value14 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
        }
        else
        {
            value9 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            dotProduct1 = -1.0;
            value13 = -1.0;
            instancingStreamXyzw = -1.0;
            instancingStreamXyzw1 = -1.0;
            value15 = -1.0;
            value16 = -1.0;
            value17 = -1.0;
            value10 = -1.0;
            dotProduct2 = -1.0;
            dotProduct = -1.0;
            value14 = -1.0;
        }
    }
    else
    {
        int value18 = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
        int3 value19 = value18 + int3(1, 2, 3);
        float4 instancingStreamSample4 = g_instancingStream.Load(value19.z);

        instancingStreamSample5 = g_instancingStream.Load(value18);
        instancingStreamSample6 = g_instancingStream.Load(value19.x);
        instancingStreamSample7 = g_instancingStream.Load(value19.y);
        dotProduct4 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample5.y, instancingStreamSample6.y, instancingStreamSample7.y,
            instancingStreamSample4.y));
        dotProduct5 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample5.x, instancingStreamSample6.x, instancingStreamSample7.x,
            instancingStreamSample4.x));
        dotProduct6 = dot(float4(input.position0.xyz, 1.0),
            float4(instancingStreamSample5.z, instancingStreamSample6.z, instancingStreamSample7.z,
            instancingStreamSample4.z));
        value20 = float(input.normal0 >> 8u & 255u);
        value21 = float(input.normal0 >> 16u & 255u);
        value22 = float(input.normal0 & 255u);

        float sum8 = dotProduct5 - g_fogParams.m_centerPosition.x;
        float sum9 = dotProduct4 - g_fogParams.m_centerPosition.y;
        float sum10 = dotProduct6 - g_fogParams.m_centerPosition.z;
        float2 value23 = max(saturate((dotProduct6 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
            saturate((dotProduct5 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
        float value24 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - dotProduct4 * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value23.y, value23.x) : 0.0;
        float product5 = (0.001 < abs(sum9) ? sum9 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio1 = (1.0 - exp2(-product5)) * g_fogParamsView.x / product5;
        float dotProduct7 = dot(float3(sum8, sum9, sum10), float3(sum8, sum9, sum10));
        float product6 = dotProduct7 * rsqrt(dotProduct7);

        factor = saturate(dot(normalize(float3(sum8, sum9, sum10)), -g_sunLight.m_dir));
        blended2 = lerp(1.0 - min(exp2(-(max(product6 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio1)), 1.0),
            1.0, value24);
        blended3 = lerp(1.0 - min(exp2(-(max(product6 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio1)),
            1.0), 1.0, value24);
        value25 = value18 + (g_instancingParams.z << 2) + int2(4, 5);

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            sum11 = dotProduct5 * g_shGridSize.z - g_shGridSize.x;
            sum12 = dotProduct6 * g_shGridSize.w - g_shGridSize.y;

            bool condition4 = 1.0 < sum12 || 1.0 < sum11 || sum12 < 0.0 || sum11 < 0.0;

            product7 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
            blended4 = lerp(saturate((dotProduct4
                - g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, sum12, product7.w), 0.0).w) * g_shGridFade),
                1.0, condition4 ? 1.0 : 0.0);
        }

        if (ParticleQuality == 4)
        {
            condition5 = 0.0 < g_asmParams.x;

            if (condition5)
            {
                float3 transformed1 = mul(float4(float3(dotProduct5, dotProduct4, dotProduct6), 1.0),
                    g_asmDistantIndexTexMat).xyz;
                float4 asmDistantIndexTextureSample1 = tex2Dlod(g_asmDistantIndexSampler,
                    float4(transformed1.xy, 0.0, 0.0));
                float2 sum13 = floor(abs(asmDistantIndexTextureSample1.w)) * g_asmParams.xy * transformed1.xy
                    + asmDistantIndexTextureSample1.xy;
                float sum14 = transformed1.z + asmDistantIndexTextureSample1.z;
                float4 sum15 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum13.xyxy;
                float asmDepthAtlasTextureSample2 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum15.xy, sum14);
                float asmDepthAtlasTextureSample3 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum15.zw, sum14);

                value26 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared,
                    g_asmParams.xy * float2(0.0, 0.6) + sum13, sum14)
                    + (asmDepthAtlasTextureSample3 + asmDepthAtlasTextureSample2)) * 0.33333334;
            }
            else
            {
                value26 = 0.0;
            }
        }

        output.sv_position0 = mul(float4(float3(dotProduct5, dotProduct4, dotProduct6), 1.0), g_viewProjMat);
    }

    if (OffscreenMode == 1)
    {
        output.sv_position0 = value9;
        output.texcoord0 = value10;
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
            output.texcoord5 = condition5 ? value26 : 1.0;
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord5 = value11;
        output.texcoord1 = value12;
    }
    else
    {
        output.texcoord1 = normalize((value21 * 0.007874016 - 1.0) * instancingStreamSample7.xyz
            + ((value22 * 0.007874016 - 1.0) * instancingStreamSample5.xyz + instancingStreamSample6.xyz
            * (value20 * 0.007874016 - 1.0)));
        output.texcoord2 = float3(dotProduct5, dotProduct4, dotProduct6);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord2 = float3(dotProduct, dotProduct1, dotProduct2);
        output.texcoord3 = float4(value13, value14);
    }
    else
    {
        output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended3 + blended2
            * (pow(factor, max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz))
            * g_fogParams.m_scatterStartEnabled.y, 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y);
        output.texcoord6 = g_instancingStream.Load(value25.x);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord6 = instancingStreamXyzw;
        output.texcoord7 = instancingStreamXyzw1;
    }
    else
    {
        output.texcoord7 = g_instancingStream.Load(value25.y);

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord8 = g_sh9[0];
        }
        else
        {
            output.texcoord8 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, sum12, product7.x), 0.0),
                g_sh9[0], blended4);
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8 = value15;
        output.texcoord9 = value16;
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
            output.texcoord9 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, sum12, product7.y), 0.0),
                g_sh9[1], blended4);
            output.texcoord10 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum11, sum12, product7.z), 0.0),
                g_sh9[2], blended4);
        }

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.texcoord10 = g_sh9[2];
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord10 = value17;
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
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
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
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_meshParticlesZWriteEnable) ? READ_WRITE : READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 7;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = ALPHA;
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

