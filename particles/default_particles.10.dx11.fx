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
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float4 g_colorRTDRRParams;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float g_color_multiplier : COLOR_MULTIPLIER = 1.0;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
int g_passMask = 16777215;
float mvEps = 1e-05;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
shared selection bool g_enableClusteredShading : EnableClusteredShading = false : [true, false];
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
selection int g_cloudsShadowMode < bool exposed = true; > = 0 : [0, 1, 2];
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_particleDebugMode = 0 : [0, 1, 2, 3, 4];
selection bool g_tracer = false : [false, true];
selection bool g_isScreenSpace = false : [false, true];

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
shared Texture3D<uint4> g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer<uint> g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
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
SamplerState SS_ATLAS_SAMPLER_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = (g_tracer) ? -16.0 : (g_offscreenMode == 1) ? -1.0 : 0.0;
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

sampler g_cloudsShadowMap0SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap0;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_cloudsShadowMap1SmlSampler = sampler_state
{
    Texture = g_cloudsShadowMap1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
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

float4 fxo_size_g_cloudsShadowMap0(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_cloudsShadowMap0.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

float4 fxo_size_g_cloudsShadowMap1(uint level)
{
    float fxo_width, fxo_height, fxo_levels;
    g_cloudsShadowMap1.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return float4(fxo_width, fxo_height, 0.0, fxo_levels);
}

uint4 fxo_size_g_lightmapsParticleAtlas_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    g_lightmapsParticleAtlas.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

uint4 fxo_size_g_primaryParticleAtlas_uint(uint level)
{
    uint fxo_width, fxo_height, fxo_levels;
    g_primaryParticleAtlas.GetDimensions(level, fxo_width, fxo_height, fxo_levels);
    return uint4(fxo_width, fxo_height, 0u, fxo_levels);
}

float4 fxo_size_g_shGrid3D(uint level)
{
    float fxo_width, fxo_height, fxo_depth, fxo_levels;
    g_shGrid3D.GetDimensions(level, fxo_width, fxo_height, fxo_depth, fxo_levels);
    return float4(fxo_width, fxo_height, fxo_depth, fxo_levels);
}

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    nointerpolation float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 color0 : COLOR0;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    nointerpolation float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    nointerpolation float3 texcoord9 : TEXCOORD9;
    float4 texcoord10 : TEXCOORD10;
    float4 normal0 : NORMAL0;
    float4 binormal0 : BINORMAL0;
    float4 tangent0 : TANGENT0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 position1 : POSITION1;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float3 normal0 : NORMAL0;
    float4 binormal0 : BINORMAL0;
    float4 tangent0 : TANGENT0;
    uint sv_vertexid0 : SV_VertexID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool IsScreenSpace, uniform int OffscreenMode,
    uniform int ParticleQuality, uniform bool Tracer)
{
    VS_OUTPUT output;
    bool condition5;
    float value16, value20, value26, value29, value35, value11, value52, value55, value56, value59, value57, value58,
        value17, value14, value27, value30, value33, value36, value15, value53, value54, value31, value12, value13;
    float2 value22, value23, value28, value32, value25, value34, value49, value50, value48, value7;
    float3 value24, sum17, sum36, sum37, value21;
    float4 value18, value19, value37, value38, value39, value40, particlesContoursSample1;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w)
                + input.sv_vertexid0));
            int value = int(input.texcoord0.w);
            float3 sum = input.binormal0.xyz * particlesContoursSample.y
                + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
            bool condition = 0.0 < input.texcoord8.x;
            float3 direction = normalize(input.normal0);
            float3 direction1 = normalize(input.binormal0.xyz);
            bool condition2 = value != 0;
            bool condition1;
            float3 sum1;

            if (!IsScreenSpace)
            {
                float value1;

                if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
                {
                    value1 = input.texcoord1.y;
                }
                else
                {
                    value1 = input.texcoord1.y - input.texcoord1.x;
                }

                sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * value1 + input.position0.xyz;
            }
            else
            {
                condition1 = value == 2;
            }

            float2 value8, value9;

            if (!condition2)
            {
                float3 product = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
                float2 value2;
                float4 transformed, transformed1;

                if (IsScreenSpace)
                {
                    transformed = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
                }
                else
                {
                    transformed1 = mul(float4(sum1, 1.0), g_viewProjMat);
                    value2 = transformed1.xy;
                }

                if (IsScreenSpace)
                {
                    value2 = transformed.xy;
                }

                direction = mul(direction, (float3x3)g_invViewMat);
                direction1 = mul(direction1, (float3x3)g_invViewMat);

                if (IsScreenSpace)
                {
                    value8 = float2(product.z + transformed.z, transformed.w);
                }
                else
                {
                    value9 = float2(product.z + transformed1.z, transformed1.w);
                }

                value7 = float2(product.x * g_aspect_ratio + value2.x, product.y + value2.y);
            }
            else
            {
                float4 value4, value6;

                if (IsScreenSpace)
                {
                    if (condition1)
                    {
                        bool condition3 = input.texcoord0.x < 0.0;
                        int value3 = 0.0 < input.texcoord0.x ? 1 : 0;
                        float product1 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                            * float(value3 + (condition3 ? -1 : 0));
                        float3 sum2 = input.position0.xyz - g_cameraPos.xyz;
                        float dotProduct = dot(sum2, float3(product1, input.texcoord0.yz));
                        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;
                        float3 direction2 = normalize(float3(sum3.y, sum2.x - dotProduct * product1, sum3.x));
                        float2 product2 = input.texcoord0.yz * direction2.xy;
                        float sum5 = direction2.x * product1 - product2.y;
                        float2 product3 = direction2.yz * input.texcoord0.yz;
                        float sum4 = product3.y - product2.x;
                        float sum6 = product3.x - product1 * direction2.z;
                        float product4 = sum.y * product1;
                        float2 product5 = sum.y * input.texcoord0.yz;

                        direction = normalize(float3(product1, input.texcoord0.yz));
                        direction1 = normalize(float3(sum4, sum5, sum6));
                        value4 = mul(float4(float3(sum4 * sum.x + product4 + input.position0.x, sum5 * sum.x
                            + product5.x + input.position0.y, sum6 * sum.x + product5.y + input.position0.z), 1.0),
                            g_viewProjMat);
                    }
                    else
                    {
                        value4 = mul(float4(sum * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                    }
                }
                else if (value == 2)
                {
                    bool condition4 = input.texcoord0.x < 0.0;
                    int value5 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product6 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value5 + (condition4 ? -1 : 0));
                    float3 sum7 = sum1 - g_cameraPos.xyz;
                    float dotProduct1 = dot(sum7, float3(product6, input.texcoord0.yz));
                    float2 sum8 = sum7.yz - dotProduct1 * input.texcoord0.yz;
                    float3 direction3 = normalize(float3(sum8.y, sum7.x - dotProduct1 * product6, sum8.x));
                    float2 product7 = input.texcoord0.yz * direction3.xy;
                    float sum10 = direction3.x * product6 - product7.y;
                    float2 product8 = direction3.yz * input.texcoord0.yz;
                    float sum9 = product8.y - product7.x;
                    float sum11 = product8.x - product6 * direction3.z;
                    float product9 = sum.y * product6;
                    float2 product10 = sum.y * input.texcoord0.yz;

                    direction = normalize(float3(product6, input.texcoord0.yz));
                    direction1 = normalize(float3(sum9, sum10, sum11));
                    value6 = mul(float4(float3(sum1.x + (sum9 * sum.x + product9), sum1.y
                        + (sum10 * sum.x + product10.x), sum1.z + (sum11 * sum.x + product10.y)), 1.0), g_viewProjMat);
                }
                else
                {
                    value6 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
                }

                if (IsScreenSpace)
                {
                    value8 = value4.zw;
                }
                else
                {
                    value9 = value6.zw;
                    value7 = value6.xy;
                }

                if (IsScreenSpace)
                {
                    value7 = value4.xy;
                }
            }

            float value10;

            if (!IsScreenSpace)
            {
                value10 = value9.y;
            }
            else
            {
                value10 = value8.y;
            }

            if (condition)
            {
                float3 sum12 = direction * direction1.yzx - direction.yzx * direction1;

                value11 = dot(direction, -g_sunLight.m_dir);
                value12 = dot(direction1, -g_sunLight.m_dir);
                value13 = dot(dot(sum12.yzx, -g_cameraDir) < 0.0 ? -sum12.yzx : sum12.yzx, -g_sunLight.m_dir);
            }
            else
            {
                value11 = 0.0;
                value12 = 0.0;
                value13 = 0.0;
            }

            if (IsScreenSpace)
            {
                if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
                {
                    sum1 = input.position0.xyz;
                }

                if (condition1)
                {
                    float dotProduct2 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum13 = 1.0 - abs(dotProduct2);
                    float factor = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum13 / (abs(dotProduct2) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * input.color0.w;
                    value15 = (value8.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                }
                else
                {
                    float dotProduct3 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum14 = 1.0 - abs(dotProduct3);
                    float factor1 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum14 / (abs(dotProduct3) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * input.color0.w;
                    value15 = 1.0;
                }
            }
            else if (!condition2)
            {
                float factor2 = saturate((value9.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01));

                value16 = value9.x - value9.y * (0.0001 >= factor2 ? 1.0 : 0.0);
                value14 = factor2 * input.color0.w;
                value15 = 1.0;
            }
            else
            {
                if (value == 2)
                {
                    float dotProduct4 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum15 = 1.0 - abs(dotProduct4);
                    float factor3 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum15 / (abs(dotProduct4) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor3 * 2.0) * (factor3 * factor3)) * input.color0.w;
                    value15 = (value9.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                }
                else
                {
                    float dotProduct5 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum16 = 1.0 - abs(dotProduct5);
                    float factor4 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum16 / (abs(dotProduct5) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor4 * 2.0) * (factor4 * factor4)) * input.color0.w;
                    value15 = 1.0;
                }

                value16 = value9.x;
            }

            if (IsScreenSpace)
            {
                value16 = value8.x;
            }

            sum17 = value10 * g_invViewProjMat[3].xyz + mul(float3(value7, value16), (float3x3)g_invViewProjMat);

            float3 sum18;

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                sum18 = sum17 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1);
            }

            value18 = input.tangent0.xyxy * particlesContoursSample.xyxy + input.texcoord6;
            value19 = input.tangent0.zwzw * particlesContoursSample.xyxy + input.texcoord7;
            value20 = condition ? 1.0 : 0.0;

            if (IsScreenSpace || ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value22 = 0.0;

                if (IsScreenSpace || ParticleQuality >= 2)
                {
                    value23 = 0.0;
                }
            }

            value24 = input.color0.xyz * g_color_multiplier;
            value26 = saturate(input.texcoord2.z);

            if (ParticleQuality == 5 || IsScreenSpace && ParticleQuality <= 1)
            {
                value28 = 0.0;
            }
            else if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                value28 = sum18.xz;
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value29 = 1.0;
            }
            else
            {
                value29 = sum18.y;
            }

            value32 = input.texcoord3.yz * g_PSLightMult.m_PsDirLightMultDeferred;
            value35 = input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred;
            value37 = input.texcoord5;
            value38 = g_sh9[0];
            value39 = g_sh9[1];
            value40 = g_sh9[2];

            if (!IsScreenSpace)
            {
                value17 = value9.y;
            }
            else
            {
                value17 = value8.y;
                value16 = value8.x;
            }

            value21 = input.texcoord8.yzw;
            value25 = input.texcoord2.xy;
            value27 = input.binormal0.w;

            if (!IsScreenSpace)
            {
                value30 = value9.y;
            }
            else
            {
                value30 = value8.y;
            }

            value33 = input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred;
            value36 = input.texcoord1.x;
            value34 = input.texcoord4.xz;
            value31 = input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred;
        }
        else
        {
            value18 = -1.0;
            value19 = -1.0;
            value20 = -1.0;

            if (IsScreenSpace || ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value22 = -1.0;

                if (IsScreenSpace || ParticleQuality >= 2)
                {
                    value23 = -1.0;
                }
            }

            value24 = -1.0;
            value26 = -1.0;

            if (IsScreenSpace || ParticleQuality >= 2)
            {
                value28 = -1.0;
            }

            value29 = -1.0;
            value32 = -1.0;
            value35 = -1.0;
            sum17 = -1.0;
            value11 = -1.0;
            value37 = -1.0;
            value38 = -1.0;
            value39 = -1.0;
            value40 = -1.0;
            value17 = -1.0;
            value16 = -1.0;
            value21 = -1.0;
            value14 = -1.0;
            value25 = -1.0;
            value27 = -1.0;
            value30 = -1.0;
            value33 = -1.0;
            value36 = -1.0;
            value34 = -1.0;
            value15 = -1.0;
            value31 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value7 = -1.0;
        }
    }
    else
    {
        particlesContoursSample1 = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));

        int value41 = int(input.texcoord0.w);
        float3 sum19 = input.binormal0.xyz * particlesContoursSample1.y
            + (input.normal0 * particlesContoursSample1.x + input.position1.xyz);

        condition5 = 0.0 < input.texcoord8.x;

        float3 direction4 = normalize(input.normal0);
        float3 direction5 = normalize(input.binormal0.xyz);
        bool condition7 = value41 != 0;
        bool condition6;
        float3 sum20;

        if (!IsScreenSpace)
        {
            float value42;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value42 = input.texcoord1.y;
            }
            else
            {
                value42 = input.texcoord1.y - input.texcoord1.x;
            }

            sum20 = normalize(input.position0.xyz - g_cameraPos.xyz) * value42 + input.position0.xyz;
        }
        else
        {
            condition6 = value41 == 2;
        }

        if (!condition7)
        {
            float3 product11 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum19;
            float2 value43;
            float4 transformed2, transformed3;

            if (IsScreenSpace)
            {
                transformed2 = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
            }
            else
            {
                transformed3 = mul(float4(sum20, 1.0), g_viewProjMat);
                value43 = transformed3.xy;
            }

            if (IsScreenSpace)
            {
                value43 = transformed2.xy;
            }

            direction4 = mul(direction4, (float3x3)g_invViewMat);
            direction5 = mul(direction5, (float3x3)g_invViewMat);

            if (IsScreenSpace)
            {
                value49 = float2(product11.z + transformed2.z, transformed2.w);
            }
            else
            {
                value50 = float2(product11.z + transformed3.z, transformed3.w);
            }

            value48 = float2(product11.x * g_aspect_ratio + value43.x, product11.y + value43.y);
        }
        else
        {
            float4 value45, value47;

            if (IsScreenSpace)
            {
                if (condition6)
                {
                    bool condition8 = input.texcoord0.x < 0.0;
                    int value44 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product12 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value44 + (condition8 ? -1 : 0));
                    float3 sum21 = input.position0.xyz - g_cameraPos.xyz;
                    float dotProduct6 = dot(sum21, float3(product12, input.texcoord0.yz));
                    float2 sum22 = sum21.yz - dotProduct6 * input.texcoord0.yz;
                    float3 direction6 = normalize(float3(sum22.y, sum21.x - dotProduct6 * product12, sum22.x));
                    float2 product13 = input.texcoord0.yz * direction6.xy;
                    float sum24 = direction6.x * product12 - product13.y;
                    float2 product14 = direction6.yz * input.texcoord0.yz;
                    float sum23 = product14.y - product13.x;
                    float sum25 = product14.x - product12 * direction6.z;
                    float product15 = sum19.y * product12;
                    float2 product16 = sum19.y * input.texcoord0.yz;

                    direction4 = normalize(float3(product12, input.texcoord0.yz));
                    direction5 = normalize(float3(sum23, sum24, sum25));
                    value45 = mul(float4(float3(sum23 * sum19.x + product15 + input.position0.x, sum24 * sum19.x
                        + product16.x + input.position0.y, sum25 * sum19.x + product16.y + input.position0.z), 1.0),
                        g_viewProjMat);
                }
                else
                {
                    value45 = mul(float4(sum19 * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                }
            }
            else if (value41 == 2)
            {
                bool condition9 = input.texcoord0.x < 0.0;
                int value46 = 0.0 < input.texcoord0.x ? 1 : 0;
                float product17 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                    * float(value46 + (condition9 ? -1 : 0));
                float3 sum26 = sum20 - g_cameraPos.xyz;
                float dotProduct7 = dot(sum26, float3(product17, input.texcoord0.yz));
                float2 sum27 = sum26.yz - dotProduct7 * input.texcoord0.yz;
                float3 direction7 = normalize(float3(sum27.y, sum26.x - dotProduct7 * product17, sum27.x));
                float2 product18 = input.texcoord0.yz * direction7.xy;
                float sum29 = direction7.x * product17 - product18.y;
                float2 product19 = direction7.yz * input.texcoord0.yz;
                float sum28 = product19.y - product18.x;
                float sum30 = product19.x - product17 * direction7.z;
                float product20 = sum19.y * product17;
                float2 product21 = sum19.y * input.texcoord0.yz;

                direction4 = normalize(float3(product17, input.texcoord0.yz));
                direction5 = normalize(float3(sum28, sum29, sum30));
                value47 = mul(float4(float3(sum20.x + (sum28 * sum19.x + product20), sum20.y
                    + (sum29 * sum19.x + product21.x), sum20.z + (sum30 * sum19.x + product21.y)), 1.0), g_viewProjMat);
            }
            else
            {
                value47 = mul(float4(sum19 * abs(input.texcoord0.x) + sum20, 1.0), g_viewProjMat);
            }

            if (IsScreenSpace)
            {
                value49 = value45.zw;
            }
            else
            {
                value50 = value47.zw;
                value48 = value47.xy;
            }

            if (IsScreenSpace)
            {
                value48 = value45.xy;
            }
        }

        float value51;

        if (!IsScreenSpace)
        {
            value51 = value50.y;
        }
        else
        {
            value51 = value49.y;
        }

        if (condition5)
        {
            float3 sum31 = direction4 * direction5.yzx - direction4.yzx * direction5;

            value52 = dot(direction4, -g_sunLight.m_dir);
            value53 = dot(direction5, -g_sunLight.m_dir);
            value54 = dot(dot(sum31.yzx, -g_cameraDir) < 0.0 ? -sum31.yzx : sum31.yzx, -g_sunLight.m_dir);
        }
        else
        {
            value52 = 0.0;
            value53 = 0.0;
            value54 = 0.0;
        }

        if (IsScreenSpace)
        {
            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                sum20 = input.position0.xyz;
            }

            if (condition6)
            {
                float dotProduct8 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum32 = 1.0 - abs(dotProduct8);
                float factor5 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum32 / (abs(dotProduct8) + 0.001) - input.texcoord2.w * 0.66));

                value55 = (1.0 - (3.0 - factor5 * 2.0) * (factor5 * factor5)) * input.color0.w;
                value56 = (value49.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
            }
            else
            {
                float dotProduct9 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum33 = 1.0 - abs(dotProduct9);
                float factor6 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum33 / (abs(dotProduct9) + 0.001) - input.texcoord2.w * 0.66));

                value55 = (1.0 - (3.0 - factor6 * 2.0) * (factor6 * factor6)) * input.color0.w;
                value56 = 1.0;
            }
        }
        else if (!condition7)
        {
            float factor7 = saturate((value50.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                / (input.texcoord1.w - input.texcoord1.z + 0.01));

            value59 = value50.x - value50.y * (0.0001 >= factor7 ? 1.0 : 0.0);
            value57 = factor7 * input.color0.w;
            value58 = 1.0;
        }
        else
        {
            if (value41 == 2)
            {
                float dotProduct10 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum34 = 1.0 - abs(dotProduct10);
                float factor8 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum34 / (abs(dotProduct10) + 0.001) - input.texcoord2.w * 0.66));

                value57 = (1.0 - (3.0 - factor8 * 2.0) * (factor8 * factor8)) * input.color0.w;
                value58 = (value50.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
            }
            else
            {
                float dotProduct11 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum35 = 1.0 - abs(dotProduct11);
                float factor9 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum35 / (abs(dotProduct11) + 0.001) - input.texcoord2.w * 0.66));

                value57 = (1.0 - (3.0 - factor9 * 2.0) * (factor9 * factor9)) * input.color0.w;
                value58 = 1.0;
            }

            value59 = value50.x;
        }

        if (IsScreenSpace)
        {
            value59 = value49.x;
        }

        sum36 = value51 * g_invViewProjMat[3].xyz + mul(float3(value48, value59), (float3x3)g_invViewProjMat);

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum37 = sum36 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum20);
        }
    }

    float value61, value62, blended;
    float3 product24;

    if (!IsScreenSpace && ParticleQuality != 5)
    {
        float4 factor10 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value60 = max(factor10.yw, factor10.xz);

        value61 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value60.y, value60.x) : 0.0;

        float3 sum38 = input.position0.xyz - g_fogParams.m_centerPosition.xyz;
        float dotProduct12 = dot(sum38, sum38);
        float product22 = (0.001 < abs(sum38.y) ? sum38.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product22)) * g_fogParamsView.x / product22;
        float product23 = dotProduct12 * rsqrt(dotProduct12);

        product24 = pow(saturate(dot(normalize(sum38), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        value62 = exp2(-(max(product23 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio));
        blended = lerp(1.0 - min(exp2(-(ratio * max(product23 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
            1.0), 1.0, value61);
    }

    if (OffscreenMode != 1)
    {
        output.sv_position0.xy = value48;
    }
    else
    {
        output.sv_position0.xy = value7;
        output.sv_position0.zw = float2(value16, value17);
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.sv_position0.zw = float2(value59, value50.y);
    }
    else if (OffscreenMode != 1)
    {
        output.sv_position0.zw = value49;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord0 = input.tangent0.xyxy * particlesContoursSample1.xyxy + input.texcoord6;
    }
    else
    {
        output.texcoord0 = value18;
        output.texcoord1 = value19;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord1 = input.tangent0.zwzw * particlesContoursSample1.xyxy + input.texcoord7;
        output.texcoord2 = float4(condition5 ? 1.0 : 0.0, input.texcoord8.yzw);
    }
    else
    {
        output.texcoord2 = float4(value20, value21);
    }

    if (OffscreenMode != 1 && (IsScreenSpace || ParticleQuality == 5))
    {
        output.texcoord3 = 0.0;
    }
    else
    {
        if (!IsScreenSpace && ParticleQuality != 5)
        {
            output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended
                + lerp(1.0 - min(value62, 1.0), 1.0, value61) * product24) * g_fogParams.m_scatterStartEnabled.y, 1.0
                - blended * g_fogParams.m_scatterStartEnabled.y);
        }
        else
        {
            output.texcoord3 = float4(value22, value23);
        }

        if (OffscreenMode == 1)
        {
            output.color0.xyz = value24;
        }
    }

    if (OffscreenMode != 1)
    {
        output.color0.xyz = input.color0.xyz * g_color_multiplier;

        if (!IsScreenSpace)
        {
            output.color0.w = value57;
        }
    }
    else
    {
        output.color0.w = value14;
    }

    if (IsScreenSpace && OffscreenMode != 1)
    {
        output.color0.w = value55;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord4 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.binormal0.w);
    }
    else
    {
        output.texcoord4 = float4(value25, value26, value27);
        output.texcoord5.y = value29;
    }

    if (OffscreenMode != 1 && (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1))
    {
        output.texcoord5.y = 1.0;
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord5.y = sum37.y;
        output.texcoord5.xz = sum37.xz;
    }

    if (OffscreenMode != 1 && (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1))
    {
        output.texcoord5.xz = 0.0;
    }
    else if (OffscreenMode == 1)
    {
        if (IsScreenSpace || ParticleQuality >= 2)
        {
            output.texcoord5.xz = value28;
        }
        else
        {
            output.texcoord5.xz = value22;
        }

        output.texcoord5.w = value30;
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.texcoord5.w = value50.y;
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord5.w = value49.y;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord6 = float4(input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred, input.texcoord3.yz
            * g_PSLightMult.m_PsDirLightMultDeferred, input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred);
    }
    else
    {
        output.texcoord6 = float4(value31, value32, value33);
        output.texcoord7 = float4(value34.x, value35, value34.y, value36);
    }

    if (OffscreenMode != 1)
    {
        output.texcoord7 = float4(input.texcoord4.x, input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred,
            input.texcoord4.z, input.texcoord1.x);
        output.texcoord8.xyz = sum36;
    }
    else
    {
        output.texcoord8.xyz = sum17;
        output.texcoord8.w = value15;
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.texcoord8.w = value58;
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord8.w = value56;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord9 = float3(value52, value53, value54);
    }
    else
    {
        output.texcoord9 = float3(value11, value12, value13);
        output.texcoord10 = value37;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord10 = input.texcoord5;
        output.normal0 = g_sh9[0];
    }
    else
    {
        output.normal0 = value38;
        output.binormal0 = value39;
    }

    if (OffscreenMode != 1)
    {
        output.binormal0 = g_sh9[1];
        output.tangent0 = g_sh9[2];
    }
    else
    {
        output.tangent0 = value40;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform bool IsScreenSpace,
    uniform int OffscreenMode, uniform int ParticleDebugMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float value8, product, value6, value7;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);

        product = primaryParticleAtlasSample.w * input.color0.w;

        float value = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasSample), 0.625), 1.0);
        float sum = input.texcoord6.z - pow(product, input.texcoord6.y) + 1.0;
        bool3 condition = 0.0 < input.texcoord9;
        float3 product1 = input.texcoord9 * input.texcoord9;
        float2 product2 = (condition.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz)
            * product1.xy;
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition.z ? value : sum) * product1.z + (product2.y + product2.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasSample.x), input.texcoord2.w),
            0.0);
        float3 product4 = primaryParticleAtlasSample1.w * primaryParticleAtlasSample1.xyz * input.texcoord6.w;

        value8 = (product3.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x * value) * input.color0.z + product4.z;
        value6 = (product3.x + max(input.normal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.x + product4.x;
        value7 = (product3.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.y
            + product4.y;
    }
    else
    {
        float4 product5 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy) * input.color0;
        float3 product6 = product5.xyz * product5.xyz;
        float3 product7 = (input.texcoord6.z + input.texcoord6.y) * (g_HDRParams.y * g_sunLight.m_color.xyz);
        float sum1 = product7.x + max(input.normal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum2 = product7.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum3 = product7.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (EnableClusteredShading)
        {
            float3 direction = normalize(input.texcoord5.xyz);
            float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float sum5 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterUVSize.xy),
                int(uint(log2(sum5) * 3.2295854)), 0));
            uint value1 = localLightsFrustumSample.x & 0x3ffffu;
            uint value2 = localLightsFrustumSample.x >> 18u & 127u;
            uint value3 = localLightsFrustumSample.x >> 25u;
            float3 value4 = 0.0;

            [loop]
            for (uint index = 0u; index < value2; index++)
            {
                uint lightIndexList = g_lightIndexList[value1 + index];
                float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength = length(sum6);
                float3 direction1 = normalize(sum6);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product8 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum6, sum6);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum7 = position * vectorLength - position * colour;

                value4 += saturate(vectorLength < product8 ? ratio : sum7) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value5 = value1 + value2;
            uint index1 = 0u;

            [loop]
            while (index1 < value3)
            {
                uint lightIndexList1 = g_lightIndexList[value5 + index1];
                float3 sum8 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct = dot(sum8, sum8);
                float vectorLength1 = length(sum8);
                float3 direction2 = normalize(sum8);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product9 = 0.0 * orientation.yz;
                float2 product10 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product11 = orientation1 * 0.0;
                float sum9 = product11 + (product10.y - orientation.x);
                float sum10 = orientation1 + (product10.x - product9.x);
                float sum11 = product11 + (orientation.y - product9.y);
                float product12 = sum10 * orientation.x;
                float product13 = sum11 * orientation.y;
                float sum12 = orientation.y * sum10 - sum9 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength1 < 0.6666667 * attenuation ? 1.0 / dotProduct : attenuation1
                    * vectorLength1 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum13 = dot(float3(-(sum12 * 2.0 + 0.0), -((orientation.z * sum11 - product12) * 2.0 + 0.0),
                    -((orientation.x * sum9 - product13) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum14 = 1.0 - attenuation2;

                index1 += 1u;
                value4 += factor * saturate(sum13 / sum14) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }

            sum1 += value4.x;
            sum2 += value4.y;
            sum3 += value4.z;
        }

        value8 = sum3 * product6.z;
        product = product5.w;
        value6 = sum1 * product6.x;
        value7 = sum2 * product6.y;
    }

    float product14 = saturate(input.texcoord8.w) * product;
    float factor1;

    if (ParticleTransparencyMode == 0)
    {
        if (product14 < 0.006)
        {
            discard;
        }

        factor1 = saturate(product14 * input.texcoord4.x);

        if (!IsScreenSpace && OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (product14 < input.texcoord4.y)
        {
            discard;
        }

        output.sv_target0 = float4(value6, value7, value8, product14);
    }

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0 = float4(value6 * product14, value7 * product14, value8 * product14, factor1);
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product14;
    }
    else
    {
        output.sv_target1 = factor1;
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform bool IsScreenSpace, uniform int OffscreenMode, uniform bool Tracer)
{
    VS_OUTPUT output;
    bool condition5;
    float value15, value19, value24, value32, value10, value48, value51, value52, value53, value55, value54, value16,
        value14, value25, value27, value30, value33, value13, value49, value50, value28, value11, value12;
    float2 value29, value23, value31, value45, value46, value44, value6;
    float3 value22, value26, sum17, sum19, sum35, value20;
    float4 value17, value18, value21, value34, value35, value36, value37, particlesContoursSample1;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w)
                + input.sv_vertexid0));
            int value = int(input.texcoord0.w);
            float3 sum = input.binormal0.xyz * particlesContoursSample.y
                + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
            bool condition = 0.0 < input.texcoord8.x;
            float3 direction = normalize(input.normal0);
            float3 direction1 = normalize(input.binormal0.xyz);
            bool condition2 = value != 0;
            bool condition1;
            float3 sum1;

            if (IsScreenSpace)
            {
                condition1 = value == 2;
            }
            else
            {
                sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * (input.texcoord1.y - input.texcoord1.x)
                    + input.position0.xyz;
            }

            if (IsScreenSpace)
            {
                sum1 = input.position0.xyz;
            }

            float2 value7, value8;

            if (!condition2)
            {
                float3 product = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
                float2 value1;
                float4 transformed, transformed1;

                if (IsScreenSpace)
                {
                    transformed = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
                }
                else
                {
                    transformed1 = mul(float4(sum1, 1.0), g_viewProjMat);
                    value1 = transformed1.xy;
                }

                if (IsScreenSpace)
                {
                    value1 = transformed.xy;
                }

                direction = mul(direction, (float3x3)g_invViewMat);
                direction1 = mul(direction1, (float3x3)g_invViewMat);

                if (IsScreenSpace)
                {
                    value7 = float2(product.z + transformed.z, transformed.w);
                }
                else
                {
                    value8 = float2(product.z + transformed1.z, transformed1.w);
                }

                value6 = float2(product.x * g_aspect_ratio + value1.x, product.y + value1.y);
            }
            else
            {
                float4 value3, value5;

                if (IsScreenSpace)
                {
                    if (condition1)
                    {
                        bool condition3 = input.texcoord0.x < 0.0;
                        int value2 = 0.0 < input.texcoord0.x ? 1 : 0;
                        float product1 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                            * float(value2 + (condition3 ? -1 : 0));
                        float3 sum2 = input.position0.xyz - g_cameraPos.xyz;
                        float dotProduct = dot(sum2, float3(product1, input.texcoord0.yz));
                        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;
                        float3 direction2 = normalize(float3(sum3.y, sum2.x - dotProduct * product1, sum3.x));
                        float2 product2 = input.texcoord0.yz * direction2.xy;
                        float sum5 = direction2.x * product1 - product2.y;
                        float2 product3 = direction2.yz * input.texcoord0.yz;
                        float sum4 = product3.y - product2.x;
                        float sum6 = product3.x - product1 * direction2.z;
                        float product4 = sum.y * product1;
                        float2 product5 = sum.y * input.texcoord0.yz;

                        direction = normalize(float3(product1, input.texcoord0.yz));
                        direction1 = normalize(float3(sum4, sum5, sum6));
                        value3 = mul(float4(float3(sum4 * sum.x + product4 + input.position0.x, sum5 * sum.x
                            + product5.x + input.position0.y, sum6 * sum.x + product5.y + input.position0.z), 1.0),
                            g_viewProjMat);
                    }
                    else
                    {
                        value3 = mul(float4(sum * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                    }
                }
                else if (value == 2)
                {
                    bool condition4 = input.texcoord0.x < 0.0;
                    int value4 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product6 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value4 + (condition4 ? -1 : 0));
                    float3 sum7 = sum1 - g_cameraPos.xyz;
                    float dotProduct1 = dot(sum7, float3(product6, input.texcoord0.yz));
                    float2 sum8 = sum7.yz - dotProduct1 * input.texcoord0.yz;
                    float3 direction3 = normalize(float3(sum8.y, sum7.x - dotProduct1 * product6, sum8.x));
                    float2 product7 = input.texcoord0.yz * direction3.xy;
                    float sum10 = direction3.x * product6 - product7.y;
                    float2 product8 = direction3.yz * input.texcoord0.yz;
                    float sum9 = product8.y - product7.x;
                    float sum11 = product8.x - product6 * direction3.z;
                    float product9 = sum.y * product6;
                    float2 product10 = sum.y * input.texcoord0.yz;

                    direction = normalize(float3(product6, input.texcoord0.yz));
                    direction1 = normalize(float3(sum9, sum10, sum11));
                    value5 = mul(float4(float3(sum1.x + (sum9 * sum.x + product9), sum1.y
                        + (sum10 * sum.x + product10.x), sum1.z + (sum11 * sum.x + product10.y)), 1.0), g_viewProjMat);
                }
                else
                {
                    value5 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
                }

                if (IsScreenSpace)
                {
                    value7 = value3.zw;
                }
                else
                {
                    value8 = value5.zw;
                    value6 = value5.xy;
                }

                if (IsScreenSpace)
                {
                    value6 = value3.xy;
                }
            }

            float value9;

            if (!IsScreenSpace)
            {
                value9 = value8.y;
            }
            else
            {
                value9 = value7.y;
            }

            if (condition)
            {
                float3 sum12 = direction * direction1.yzx - direction.yzx * direction1;

                value10 = dot(direction, -g_sunLight.m_dir);
                value11 = dot(direction1, -g_sunLight.m_dir);
                value12 = dot(dot(sum12.yzx, -g_cameraDir) < 0.0 ? -sum12.yzx : sum12.yzx, -g_sunLight.m_dir);
            }
            else
            {
                value10 = 0.0;
                value11 = 0.0;
                value12 = 0.0;
            }

            if (IsScreenSpace)
            {
                if (condition1)
                {
                    float dotProduct2 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum13 = 1.0 - abs(dotProduct2);
                    float factor = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum13 / (abs(dotProduct2) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = (value7.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                    value14 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * input.color0.w;
                }
                else
                {
                    float dotProduct3 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum14 = 1.0 - abs(dotProduct3);
                    float factor1 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum14 / (abs(dotProduct3) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = 1.0;
                    value14 = (1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * input.color0.w;
                }
            }
            else if (!condition2)
            {
                float factor2 = saturate((value8.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01));

                value13 = 1.0;
                value15 = value8.x - value8.y * (0.0001 >= factor2 ? 1.0 : 0.0);
                value14 = factor2 * input.color0.w;
            }
            else
            {
                if (value == 2)
                {
                    float dotProduct4 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum15 = 1.0 - abs(dotProduct4);
                    float factor3 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum15 / (abs(dotProduct4) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = (value8.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                    value14 = (1.0 - (3.0 - factor3 * 2.0) * (factor3 * factor3)) * input.color0.w;
                }
                else
                {
                    float dotProduct5 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum16 = 1.0 - abs(dotProduct5);
                    float factor4 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum16 / (abs(dotProduct5) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = 1.0;
                    value14 = (1.0 - (3.0 - factor4 * 2.0) * (factor4 * factor4)) * input.color0.w;
                }

                value15 = value8.x;
            }

            if (IsScreenSpace)
            {
                value15 = value7.x;
            }

            sum17 = value9 * g_invViewProjMat[3].xyz + mul(float3(value6, value15), (float3x3)g_invViewProjMat);
            value17 = input.tangent0.xyxy * particlesContoursSample.xyxy + input.texcoord6;
            value18 = input.tangent0.zwzw * particlesContoursSample.xyxy + input.texcoord7;
            value19 = condition ? 1.0 : 0.0;

            if (IsScreenSpace)
            {
                value21 = 0.0;
            }

            value22 = input.color0.xyz * g_color_multiplier;
            value24 = saturate(input.texcoord2.z);
            value26 = sum17 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1);
            value29 = input.texcoord3.yz * g_PSLightMult.m_PsDirLightMultDeferred;
            value32 = input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred;
            value34 = input.texcoord5;
            value35 = g_sh9[0];
            value36 = g_sh9[1];
            value37 = g_sh9[2];

            if (!IsScreenSpace)
            {
                value16 = value8.y;
            }
            else
            {
                value16 = value7.y;
                value15 = value7.x;
            }

            value20 = input.texcoord8.yzw;
            value23 = input.texcoord2.xy;
            value25 = input.binormal0.w;

            if (!IsScreenSpace)
            {
                value27 = value8.y;
            }
            else
            {
                value27 = value7.y;
            }

            value30 = input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred;
            value33 = input.texcoord1.x;
            value31 = input.texcoord4.xz;
            value28 = input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred;
        }
        else
        {
            value17 = -1.0;
            value18 = -1.0;
            value19 = -1.0;

            if (IsScreenSpace)
            {
                value21 = -1.0;
            }

            value22 = -1.0;
            value24 = -1.0;
            value26 = -1.0;
            value29 = -1.0;
            value32 = -1.0;
            sum17 = -1.0;
            value10 = -1.0;
            value34 = -1.0;
            value35 = -1.0;
            value36 = -1.0;
            value37 = -1.0;
            value16 = -1.0;
            value15 = -1.0;
            value20 = -1.0;
            value14 = -1.0;
            value23 = -1.0;
            value25 = -1.0;
            value27 = -1.0;
            value30 = -1.0;
            value33 = -1.0;
            value31 = -1.0;
            value13 = -1.0;
            value28 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value6 = -1.0;
        }
    }
    else
    {
        particlesContoursSample1 = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));

        int value38 = int(input.texcoord0.w);
        float3 sum18 = input.binormal0.xyz * particlesContoursSample1.y
            + (input.normal0 * particlesContoursSample1.x + input.position1.xyz);

        condition5 = 0.0 < input.texcoord8.x;

        float3 direction4 = normalize(input.normal0);
        float3 direction5 = normalize(input.binormal0.xyz);
        bool condition7 = value38 != 0;
        bool condition6;

        if (IsScreenSpace)
        {
            condition6 = value38 == 2;
        }
        else
        {
            sum19 = normalize(input.position0.xyz - g_cameraPos.xyz) * (input.texcoord1.y - input.texcoord1.x)
                + input.position0.xyz;
        }

        if (IsScreenSpace)
        {
            sum19 = input.position0.xyz;
        }

        if (!condition7)
        {
            float3 product11 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum18;
            float2 value39;
            float4 transformed2, transformed3;

            if (IsScreenSpace)
            {
                transformed2 = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
            }
            else
            {
                transformed3 = mul(float4(sum19, 1.0), g_viewProjMat);
                value39 = transformed3.xy;
            }

            if (IsScreenSpace)
            {
                value39 = transformed2.xy;
            }

            direction4 = mul(direction4, (float3x3)g_invViewMat);
            direction5 = mul(direction5, (float3x3)g_invViewMat);

            if (IsScreenSpace)
            {
                value45 = float2(product11.z + transformed2.z, transformed2.w);
            }
            else
            {
                value46 = float2(product11.z + transformed3.z, transformed3.w);
            }

            value44 = float2(product11.x * g_aspect_ratio + value39.x, product11.y + value39.y);
        }
        else
        {
            float4 value41, value43;

            if (IsScreenSpace)
            {
                if (condition6)
                {
                    bool condition8 = input.texcoord0.x < 0.0;
                    int value40 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product12 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value40 + (condition8 ? -1 : 0));
                    float3 sum20 = input.position0.xyz - g_cameraPos.xyz;
                    float dotProduct6 = dot(sum20, float3(product12, input.texcoord0.yz));
                    float2 sum21 = sum20.yz - dotProduct6 * input.texcoord0.yz;
                    float3 direction6 = normalize(float3(sum21.y, sum20.x - dotProduct6 * product12, sum21.x));
                    float2 product13 = input.texcoord0.yz * direction6.xy;
                    float sum23 = direction6.x * product12 - product13.y;
                    float2 product14 = direction6.yz * input.texcoord0.yz;
                    float sum22 = product14.y - product13.x;
                    float sum24 = product14.x - product12 * direction6.z;
                    float product15 = sum18.y * product12;
                    float2 product16 = sum18.y * input.texcoord0.yz;

                    direction4 = normalize(float3(product12, input.texcoord0.yz));
                    direction5 = normalize(float3(sum22, sum23, sum24));
                    value41 = mul(float4(float3(sum22 * sum18.x + product15 + input.position0.x, sum23 * sum18.x
                        + product16.x + input.position0.y, sum24 * sum18.x + product16.y + input.position0.z), 1.0),
                        g_viewProjMat);
                }
                else
                {
                    value41 = mul(float4(sum18 * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                }
            }
            else if (value38 == 2)
            {
                bool condition9 = input.texcoord0.x < 0.0;
                int value42 = 0.0 < input.texcoord0.x ? 1 : 0;
                float product17 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                    * float(value42 + (condition9 ? -1 : 0));
                float3 sum25 = sum19 - g_cameraPos.xyz;
                float dotProduct7 = dot(sum25, float3(product17, input.texcoord0.yz));
                float2 sum26 = sum25.yz - dotProduct7 * input.texcoord0.yz;
                float3 direction7 = normalize(float3(sum26.y, sum25.x - dotProduct7 * product17, sum26.x));
                float2 product18 = input.texcoord0.yz * direction7.xy;
                float sum28 = direction7.x * product17 - product18.y;
                float2 product19 = direction7.yz * input.texcoord0.yz;
                float sum27 = product19.y - product18.x;
                float sum29 = product19.x - product17 * direction7.z;
                float product20 = sum18.y * product17;
                float2 product21 = sum18.y * input.texcoord0.yz;

                direction4 = normalize(float3(product17, input.texcoord0.yz));
                direction5 = normalize(float3(sum27, sum28, sum29));
                value43 = mul(float4(float3(sum19.x + (sum27 * sum18.x + product20), sum19.y
                    + (sum28 * sum18.x + product21.x), sum19.z + (sum29 * sum18.x + product21.y)), 1.0), g_viewProjMat);
            }
            else
            {
                value43 = mul(float4(sum18 * abs(input.texcoord0.x) + sum19, 1.0), g_viewProjMat);
            }

            if (IsScreenSpace)
            {
                value45 = value41.zw;
            }
            else
            {
                value46 = value43.zw;
                value44 = value43.xy;
            }

            if (IsScreenSpace)
            {
                value44 = value41.xy;
            }
        }

        float value47;

        if (!IsScreenSpace)
        {
            value47 = value46.y;
        }
        else
        {
            value47 = value45.y;
        }

        if (condition5)
        {
            float3 sum30 = direction4 * direction5.yzx - direction4.yzx * direction5;

            value48 = dot(direction4, -g_sunLight.m_dir);
            value49 = dot(direction5, -g_sunLight.m_dir);
            value50 = dot(dot(sum30.yzx, -g_cameraDir) < 0.0 ? -sum30.yzx : sum30.yzx, -g_sunLight.m_dir);
        }
        else
        {
            value48 = 0.0;
            value49 = 0.0;
            value50 = 0.0;
        }

        if (IsScreenSpace)
        {
            if (condition6)
            {
                float dotProduct8 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum31 = 1.0 - abs(dotProduct8);
                float factor5 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum31 / (abs(dotProduct8) + 0.001) - input.texcoord2.w * 0.66));

                value51 = (value45.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
                value52 = (1.0 - (3.0 - factor5 * 2.0) * (factor5 * factor5)) * input.color0.w;
            }
            else
            {
                float dotProduct9 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum32 = 1.0 - abs(dotProduct9);
                float factor6 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum32 / (abs(dotProduct9) + 0.001) - input.texcoord2.w * 0.66));

                value51 = 1.0;
                value52 = (1.0 - (3.0 - factor6 * 2.0) * (factor6 * factor6)) * input.color0.w;
            }
        }
        else if (!condition7)
        {
            float factor7 = saturate((value46.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                / (input.texcoord1.w - input.texcoord1.z + 0.01));

            value53 = 1.0;
            value55 = value46.x - value46.y * (0.0001 >= factor7 ? 1.0 : 0.0);
            value54 = factor7 * input.color0.w;
        }
        else
        {
            if (value38 == 2)
            {
                float dotProduct10 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum33 = 1.0 - abs(dotProduct10);
                float factor8 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum33 / (abs(dotProduct10) + 0.001) - input.texcoord2.w * 0.66));

                value53 = (value46.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
                value54 = (1.0 - (3.0 - factor8 * 2.0) * (factor8 * factor8)) * input.color0.w;
            }
            else
            {
                float dotProduct11 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum34 = 1.0 - abs(dotProduct11);
                float factor9 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum34 / (abs(dotProduct11) + 0.001) - input.texcoord2.w * 0.66));

                value53 = 1.0;
                value54 = (1.0 - (3.0 - factor9 * 2.0) * (factor9 * factor9)) * input.color0.w;
            }

            value55 = value46.x;
        }

        if (IsScreenSpace)
        {
            value55 = value45.x;
        }

        sum35 = value47 * g_invViewProjMat[3].xyz + mul(float3(value44, value55), (float3x3)g_invViewProjMat);
    }

    float value57, value58, blended;
    float3 product24;

    if (!IsScreenSpace)
    {
        float4 factor10 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value56 = max(factor10.yw, factor10.xz);

        value57 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value56.y, value56.x) : 0.0;

        float3 sum36 = input.position0.xyz - g_fogParams.m_centerPosition.xyz;
        float dotProduct12 = dot(sum36, sum36);
        float product22 = (0.001 < abs(sum36.y) ? sum36.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product22)) * g_fogParamsView.x / product22;
        float product23 = dotProduct12 * rsqrt(dotProduct12);

        product24 = pow(saturate(dot(normalize(sum36), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        value58 = exp2(-(max(product23 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio));
        blended = lerp(1.0 - min(exp2(-(ratio * max(product23 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
            1.0), 1.0, value57);
    }

    if (OffscreenMode != 1)
    {
        output.sv_position0.xy = value44;
    }
    else
    {
        output.sv_position0.xy = value6;
        output.sv_position0.zw = float2(value15, value16);
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.sv_position0.zw = float2(value55, value46.y);
    }
    else if (OffscreenMode != 1)
    {
        output.sv_position0.zw = value45;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord0 = input.tangent0.xyxy * particlesContoursSample1.xyxy + input.texcoord6;
    }
    else
    {
        output.texcoord0 = value17;
        output.texcoord1 = value18;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord1 = input.tangent0.zwzw * particlesContoursSample1.xyxy + input.texcoord7;
        output.texcoord2 = float4(condition5 ? 1.0 : 0.0, input.texcoord8.yzw);
    }
    else
    {
        output.texcoord2 = float4(value19, value20);
    }

    if (!IsScreenSpace)
    {
        output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended
            + lerp(1.0 - min(value58, 1.0), 1.0, value57) * product24) * g_fogParams.m_scatterStartEnabled.y, 1.0
            - blended * g_fogParams.m_scatterStartEnabled.y);
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord3 = 0.0;
    }
    else
    {
        output.texcoord3 = value21;
    }

    if (OffscreenMode == 1)
    {
        output.color0.xyz = value22;
    }
    else
    {
        output.color0.xyz = input.color0.xyz * g_color_multiplier;

        if (!IsScreenSpace)
        {
            output.color0.w = value54;
        }
    }

    if (OffscreenMode == 1)
    {
        output.color0.w = value14;
    }
    else
    {
        if (IsScreenSpace)
        {
            output.color0.w = value52;
        }

        output.texcoord4 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.binormal0.w);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord4 = float4(value23, value24, value25);
        output.texcoord5.xyz = value26;
    }
    else
    {
        output.texcoord5.xyz = sum35 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum19);

        if (!IsScreenSpace)
        {
            output.texcoord5.w = value46.y;
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord5.w = value27;
    }
    else
    {
        if (IsScreenSpace)
        {
            output.texcoord5.w = value45.y;
        }

        output.texcoord6 = float4(input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred, input.texcoord3.yz
            * g_PSLightMult.m_PsDirLightMultDeferred, input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord6 = float4(value28, value29, value30);
        output.texcoord7 = float4(value31.x, value32, value31.y, value33);
    }
    else
    {
        output.texcoord7 = float4(input.texcoord4.x, input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred,
            input.texcoord4.z, input.texcoord1.x);
        output.texcoord8.xyz = sum35;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8.xyz = sum17;
        output.texcoord8.w = value13;
    }
    else
    {
        if (!IsScreenSpace)
        {
            output.texcoord8.w = value53;
        }
        else
        {
            output.texcoord8.w = value51;
        }

        output.texcoord9 = float3(value48, value49, value50);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord9 = float3(value10, value11, value12);
        output.texcoord10 = value34;
    }
    else
    {
        output.texcoord10 = input.texcoord5;
        output.normal0 = g_sh9[0];
    }

    if (OffscreenMode == 1)
    {
        output.normal0 = value35;
        output.binormal0 = value36;
    }
    else
    {
        output.binormal0 = g_sh9[1];
        output.tangent0 = g_sh9[2];
    }

    if (OffscreenMode == 1)
    {
        output.tangent0 = value37;
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform bool IsScreenSpace,
    uniform int OffscreenMode, uniform int ParticleDebugMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float value8, product, value6, value7;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);

        product = primaryParticleAtlasSample.w * input.color0.w;

        float value = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasSample), 0.625), 1.0);
        float sum = input.texcoord6.z - pow(product, input.texcoord6.y) + 1.0;
        bool3 condition = 0.0 < input.texcoord9;
        float3 product1 = input.texcoord9 * input.texcoord9;
        float2 product2 = (condition.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz)
            * product1.xy;
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition.z ? value : sum) * product1.z + (product2.y + product2.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasSample.x), input.texcoord2.w),
            0.0);
        float3 product4 = primaryParticleAtlasSample1.w * primaryParticleAtlasSample1.xyz * input.texcoord6.w;

        value8 = (product3.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x * value) * input.color0.z + product4.z;
        value6 = (product3.x + max(input.normal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.x + product4.x;
        value7 = (product3.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.y
            + product4.y;
    }
    else
    {
        float4 product5 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy) * input.color0;
        float3 product6 = product5.xyz * product5.xyz;
        float3 product7 = (input.texcoord6.z + input.texcoord6.y) * (g_HDRParams.y * g_sunLight.m_color.xyz);
        float sum1 = product7.x + max(input.normal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum2 = product7.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum3 = product7.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (EnableClusteredShading)
        {
            float3 direction = normalize(input.texcoord5.xyz);
            float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float sum5 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterUVSize.xy),
                int(uint(log2(sum5) * 3.2295854)), 0));
            uint value1 = localLightsFrustumSample.x & 0x3ffffu;
            uint value2 = localLightsFrustumSample.x >> 25u;
            uint value3 = localLightsFrustumSample.x >> 18u & 127u;
            float3 value4 = 0.0;

            [loop]
            for (uint index = 0u; index < value3; index++)
            {
                uint lightIndexList = g_lightIndexList[value1 + index];
                float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength = length(sum6);
                float3 direction1 = normalize(sum6);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product8 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum6, sum6);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum7 = position * vectorLength - position * colour;

                value4 += saturate(vectorLength < product8 ? ratio : sum7) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value5 = value1 + value3;
            uint index1 = 0u;

            [loop]
            while (index1 < value2)
            {
                uint lightIndexList1 = g_lightIndexList[value5 + index1];
                float3 sum8 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct = dot(sum8, sum8);
                float vectorLength1 = length(sum8);
                float3 direction2 = normalize(sum8);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product9 = 0.0 * orientation.yz;
                float2 product10 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product11 = orientation1 * 0.0;
                float sum9 = product11 + (product10.y - orientation.x);
                float sum10 = orientation1 + (product10.x - product9.x);
                float sum11 = product11 + (orientation.y - product9.y);
                float product12 = sum10 * orientation.x;
                float product13 = sum11 * orientation.y;
                float sum12 = orientation.y * sum10 - sum9 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength1 < 0.6666667 * attenuation ? 1.0 / dotProduct : attenuation1
                    * vectorLength1 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum13 = dot(float3(-(sum12 * 2.0 + 0.0), -((orientation.z * sum11 - product12) * 2.0 + 0.0),
                    -((orientation.x * sum9 - product13) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum14 = 1.0 - attenuation2;

                index1 += 1u;
                value4 += factor * saturate(sum13 / sum14) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }

            sum1 += value4.x;
            sum2 += value4.y;
            sum3 += value4.z;
        }

        value8 = sum3 * product6.z;
        product = product5.w;
        value6 = sum1 * product6.x;
        value7 = sum2 * product6.y;
    }

    float product14 = saturate(input.texcoord8.w) * product;
    float factor1;

    if (ParticleTransparencyMode == 0)
    {
        if (product14 < 0.006)
        {
            discard;
        }

        factor1 = saturate(product14 * input.texcoord4.x);

        if (!IsScreenSpace && OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (product14 < input.texcoord4.y)
        {
            discard;
        }

        output.sv_target0 = float4(value6, value7, value8, product14);
    }

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0 = float4(value6 * product14, value7 * product14, value8 * product14, factor1);
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product14;
    }
    else
    {
        output.sv_target1 = factor1;
    }

    return output;
}

VS_OUTPUT fxo_entry4(VS_INPUT input, uniform bool IsScreenSpace, uniform int OffscreenMode, uniform bool Tracer)
{
    VS_OUTPUT output;
    bool condition5;
    float value15, value19, value24, value32, value10, value48, value51, value52, value53, value55, value54, value16,
        value14, value25, value27, value30, value33, value13, value49, value50, value28, value11, value12;
    float2 value29, value23, value31, value45, value46, value44, value6;
    float3 value22, value26, sum17, sum19, sum35, value20;
    float4 value17, value18, value21, value34, value35, value36, value37, particlesContoursSample1;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w)
                + input.sv_vertexid0));
            int value = int(input.texcoord0.w);
            float3 sum = input.binormal0.xyz * particlesContoursSample.y
                + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
            bool condition = 0.0 < input.texcoord8.x;
            float3 direction = normalize(input.normal0);
            float3 direction1 = normalize(input.binormal0.xyz);
            bool condition2 = value != 0;
            bool condition1;
            float3 sum1;

            if (IsScreenSpace)
            {
                condition1 = value == 2;
            }
            else
            {
                sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * (input.texcoord1.y - input.texcoord1.x)
                    + input.position0.xyz;
            }

            if (IsScreenSpace)
            {
                sum1 = input.position0.xyz;
            }

            float2 value7, value8;

            if (!condition2)
            {
                float3 product = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
                float2 value1;
                float4 transformed, transformed1;

                if (IsScreenSpace)
                {
                    transformed = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
                }
                else
                {
                    transformed1 = mul(float4(sum1, 1.0), g_viewProjMat);
                    value1 = transformed1.xy;
                }

                if (IsScreenSpace)
                {
                    value1 = transformed.xy;
                }

                direction = mul(direction, (float3x3)g_invViewMat);
                direction1 = mul(direction1, (float3x3)g_invViewMat);

                if (IsScreenSpace)
                {
                    value7 = float2(product.z + transformed.z, transformed.w);
                }
                else
                {
                    value8 = float2(product.z + transformed1.z, transformed1.w);
                }

                value6 = float2(product.x * g_aspect_ratio + value1.x, product.y + value1.y);
            }
            else
            {
                float4 value3, value5;

                if (IsScreenSpace)
                {
                    if (condition1)
                    {
                        bool condition3 = input.texcoord0.x < 0.0;
                        int value2 = 0.0 < input.texcoord0.x ? 1 : 0;
                        float product1 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                            * float(value2 + (condition3 ? -1 : 0));
                        float3 sum2 = input.position0.xyz - g_cameraPos.xyz;
                        float dotProduct = dot(sum2, float3(product1, input.texcoord0.yz));
                        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;
                        float3 direction2 = normalize(float3(sum3.y, sum2.x - dotProduct * product1, sum3.x));
                        float2 product2 = input.texcoord0.yz * direction2.xy;
                        float sum5 = direction2.x * product1 - product2.y;
                        float2 product3 = direction2.yz * input.texcoord0.yz;
                        float sum4 = product3.y - product2.x;
                        float sum6 = product3.x - product1 * direction2.z;
                        float product4 = sum.y * product1;
                        float2 product5 = sum.y * input.texcoord0.yz;

                        direction = normalize(float3(product1, input.texcoord0.yz));
                        direction1 = normalize(float3(sum4, sum5, sum6));
                        value3 = mul(float4(float3(sum4 * sum.x + product4 + input.position0.x, sum5 * sum.x
                            + product5.x + input.position0.y, sum6 * sum.x + product5.y + input.position0.z), 1.0),
                            g_viewProjMat);
                    }
                    else
                    {
                        value3 = mul(float4(sum * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                    }
                }
                else if (value == 2)
                {
                    bool condition4 = input.texcoord0.x < 0.0;
                    int value4 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product6 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value4 + (condition4 ? -1 : 0));
                    float3 sum7 = sum1 - g_cameraPos.xyz;
                    float dotProduct1 = dot(sum7, float3(product6, input.texcoord0.yz));
                    float2 sum8 = sum7.yz - dotProduct1 * input.texcoord0.yz;
                    float3 direction3 = normalize(float3(sum8.y, sum7.x - dotProduct1 * product6, sum8.x));
                    float2 product7 = input.texcoord0.yz * direction3.xy;
                    float sum10 = direction3.x * product6 - product7.y;
                    float2 product8 = direction3.yz * input.texcoord0.yz;
                    float sum9 = product8.y - product7.x;
                    float sum11 = product8.x - product6 * direction3.z;
                    float product9 = sum.y * product6;
                    float2 product10 = sum.y * input.texcoord0.yz;

                    direction = normalize(float3(product6, input.texcoord0.yz));
                    direction1 = normalize(float3(sum9, sum10, sum11));
                    value5 = mul(float4(float3(sum1.x + (sum9 * sum.x + product9), sum1.y
                        + (sum10 * sum.x + product10.x), sum1.z + (sum11 * sum.x + product10.y)), 1.0), g_viewProjMat);
                }
                else
                {
                    value5 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
                }

                if (IsScreenSpace)
                {
                    value7 = value3.zw;
                }
                else
                {
                    value8 = value5.zw;
                    value6 = value5.xy;
                }

                if (IsScreenSpace)
                {
                    value6 = value3.xy;
                }
            }

            float value9;

            if (!IsScreenSpace)
            {
                value9 = value8.y;
            }
            else
            {
                value9 = value7.y;
            }

            if (condition)
            {
                float3 sum12 = direction * direction1.yzx - direction.yzx * direction1;

                value10 = dot(direction, -g_sunLight.m_dir);
                value11 = dot(direction1, -g_sunLight.m_dir);
                value12 = dot(dot(sum12.yzx, -g_cameraDir) < 0.0 ? -sum12.yzx : sum12.yzx, -g_sunLight.m_dir);
            }
            else
            {
                value10 = 0.0;
                value11 = 0.0;
                value12 = 0.0;
            }

            if (IsScreenSpace)
            {
                if (condition1)
                {
                    float dotProduct2 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum13 = 1.0 - abs(dotProduct2);
                    float factor = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum13 / (abs(dotProduct2) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = (value7.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                    value14 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * input.color0.w;
                }
                else
                {
                    float dotProduct3 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum14 = 1.0 - abs(dotProduct3);
                    float factor1 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum14 / (abs(dotProduct3) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = 1.0;
                    value14 = (1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * input.color0.w;
                }
            }
            else if (!condition2)
            {
                float factor2 = saturate((value8.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01));

                value13 = 1.0;
                value15 = value8.x - value8.y * (0.0001 >= factor2 ? 1.0 : 0.0);
                value14 = factor2 * input.color0.w;
            }
            else
            {
                if (value == 2)
                {
                    float dotProduct4 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum15 = 1.0 - abs(dotProduct4);
                    float factor3 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum15 / (abs(dotProduct4) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = (value8.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                    value14 = (1.0 - (3.0 - factor3 * 2.0) * (factor3 * factor3)) * input.color0.w;
                }
                else
                {
                    float dotProduct5 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum16 = 1.0 - abs(dotProduct5);
                    float factor4 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum16 / (abs(dotProduct5) + 0.001) - input.texcoord2.w * 0.66));

                    value13 = 1.0;
                    value14 = (1.0 - (3.0 - factor4 * 2.0) * (factor4 * factor4)) * input.color0.w;
                }

                value15 = value8.x;
            }

            if (IsScreenSpace)
            {
                value15 = value7.x;
            }

            sum17 = value9 * g_invViewProjMat[3].xyz + mul(float3(value6, value15), (float3x3)g_invViewProjMat);
            value17 = input.tangent0.xyxy * particlesContoursSample.xyxy + input.texcoord6;
            value18 = input.tangent0.zwzw * particlesContoursSample.xyxy + input.texcoord7;
            value19 = condition ? 1.0 : 0.0;

            if (IsScreenSpace)
            {
                value21 = 0.0;
            }

            value22 = input.color0.xyz * g_color_multiplier;
            value24 = saturate(input.texcoord2.z);
            value26 = sum17 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1);
            value29 = input.texcoord3.yz * g_PSLightMult.m_PsDirLightMultDeferred;
            value32 = input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred;
            value34 = input.texcoord5;
            value35 = g_sh9[0];
            value36 = g_sh9[1];
            value37 = g_sh9[2];

            if (!IsScreenSpace)
            {
                value16 = value8.y;
            }
            else
            {
                value16 = value7.y;
                value15 = value7.x;
            }

            value20 = input.texcoord8.yzw;
            value23 = input.texcoord2.xy;
            value25 = input.binormal0.w;

            if (!IsScreenSpace)
            {
                value27 = value8.y;
            }
            else
            {
                value27 = value7.y;
            }

            value30 = input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred;
            value33 = input.texcoord1.x;
            value31 = input.texcoord4.xz;
            value28 = input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred;
        }
        else
        {
            value17 = -1.0;
            value18 = -1.0;
            value19 = -1.0;

            if (IsScreenSpace)
            {
                value21 = -1.0;
            }

            value22 = -1.0;
            value24 = -1.0;
            value26 = -1.0;
            value29 = -1.0;
            value32 = -1.0;
            sum17 = -1.0;
            value10 = -1.0;
            value34 = -1.0;
            value35 = -1.0;
            value36 = -1.0;
            value37 = -1.0;
            value16 = -1.0;
            value15 = -1.0;
            value20 = -1.0;
            value14 = -1.0;
            value23 = -1.0;
            value25 = -1.0;
            value27 = -1.0;
            value30 = -1.0;
            value33 = -1.0;
            value31 = -1.0;
            value13 = -1.0;
            value28 = -1.0;
            value11 = -1.0;
            value12 = -1.0;
            value6 = -1.0;
        }
    }
    else
    {
        particlesContoursSample1 = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));

        int value38 = int(input.texcoord0.w);
        float3 sum18 = input.binormal0.xyz * particlesContoursSample1.y
            + (input.normal0 * particlesContoursSample1.x + input.position1.xyz);

        condition5 = 0.0 < input.texcoord8.x;

        float3 direction4 = normalize(input.normal0);
        float3 direction5 = normalize(input.binormal0.xyz);
        bool condition7 = value38 != 0;
        bool condition6;

        if (IsScreenSpace)
        {
            condition6 = value38 == 2;
        }
        else
        {
            sum19 = normalize(input.position0.xyz - g_cameraPos.xyz) * (input.texcoord1.y - input.texcoord1.x)
                + input.position0.xyz;
        }

        if (IsScreenSpace)
        {
            sum19 = input.position0.xyz;
        }

        if (!condition7)
        {
            float3 product11 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum18;
            float2 value39;
            float4 transformed2, transformed3;

            if (IsScreenSpace)
            {
                transformed2 = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
            }
            else
            {
                transformed3 = mul(float4(sum19, 1.0), g_viewProjMat);
                value39 = transformed3.xy;
            }

            if (IsScreenSpace)
            {
                value39 = transformed2.xy;
            }

            direction4 = mul(direction4, (float3x3)g_invViewMat);
            direction5 = mul(direction5, (float3x3)g_invViewMat);

            if (IsScreenSpace)
            {
                value45 = float2(product11.z + transformed2.z, transformed2.w);
            }
            else
            {
                value46 = float2(product11.z + transformed3.z, transformed3.w);
            }

            value44 = float2(product11.x * g_aspect_ratio + value39.x, product11.y + value39.y);
        }
        else
        {
            float4 value41, value43;

            if (IsScreenSpace)
            {
                if (condition6)
                {
                    bool condition8 = input.texcoord0.x < 0.0;
                    int value40 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product12 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value40 + (condition8 ? -1 : 0));
                    float3 sum20 = input.position0.xyz - g_cameraPos.xyz;
                    float dotProduct6 = dot(sum20, float3(product12, input.texcoord0.yz));
                    float2 sum21 = sum20.yz - dotProduct6 * input.texcoord0.yz;
                    float3 direction6 = normalize(float3(sum21.y, sum20.x - dotProduct6 * product12, sum21.x));
                    float2 product13 = input.texcoord0.yz * direction6.xy;
                    float sum23 = direction6.x * product12 - product13.y;
                    float2 product14 = direction6.yz * input.texcoord0.yz;
                    float sum22 = product14.y - product13.x;
                    float sum24 = product14.x - product12 * direction6.z;
                    float product15 = sum18.y * product12;
                    float2 product16 = sum18.y * input.texcoord0.yz;

                    direction4 = normalize(float3(product12, input.texcoord0.yz));
                    direction5 = normalize(float3(sum22, sum23, sum24));
                    value41 = mul(float4(float3(sum22 * sum18.x + product15 + input.position0.x, sum23 * sum18.x
                        + product16.x + input.position0.y, sum24 * sum18.x + product16.y + input.position0.z), 1.0),
                        g_viewProjMat);
                }
                else
                {
                    value41 = mul(float4(sum18 * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                }
            }
            else if (value38 == 2)
            {
                bool condition9 = input.texcoord0.x < 0.0;
                int value42 = 0.0 < input.texcoord0.x ? 1 : 0;
                float product17 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                    * float(value42 + (condition9 ? -1 : 0));
                float3 sum25 = sum19 - g_cameraPos.xyz;
                float dotProduct7 = dot(sum25, float3(product17, input.texcoord0.yz));
                float2 sum26 = sum25.yz - dotProduct7 * input.texcoord0.yz;
                float3 direction7 = normalize(float3(sum26.y, sum25.x - dotProduct7 * product17, sum26.x));
                float2 product18 = input.texcoord0.yz * direction7.xy;
                float sum28 = direction7.x * product17 - product18.y;
                float2 product19 = direction7.yz * input.texcoord0.yz;
                float sum27 = product19.y - product18.x;
                float sum29 = product19.x - product17 * direction7.z;
                float product20 = sum18.y * product17;
                float2 product21 = sum18.y * input.texcoord0.yz;

                direction4 = normalize(float3(product17, input.texcoord0.yz));
                direction5 = normalize(float3(sum27, sum28, sum29));
                value43 = mul(float4(float3(sum19.x + (sum27 * sum18.x + product20), sum19.y
                    + (sum28 * sum18.x + product21.x), sum19.z + (sum29 * sum18.x + product21.y)), 1.0), g_viewProjMat);
            }
            else
            {
                value43 = mul(float4(sum18 * abs(input.texcoord0.x) + sum19, 1.0), g_viewProjMat);
            }

            if (IsScreenSpace)
            {
                value45 = value41.zw;
            }
            else
            {
                value46 = value43.zw;
                value44 = value43.xy;
            }

            if (IsScreenSpace)
            {
                value44 = value41.xy;
            }
        }

        float value47;

        if (!IsScreenSpace)
        {
            value47 = value46.y;
        }
        else
        {
            value47 = value45.y;
        }

        if (condition5)
        {
            float3 sum30 = direction4 * direction5.yzx - direction4.yzx * direction5;

            value48 = dot(direction4, -g_sunLight.m_dir);
            value49 = dot(direction5, -g_sunLight.m_dir);
            value50 = dot(dot(sum30.yzx, -g_cameraDir) < 0.0 ? -sum30.yzx : sum30.yzx, -g_sunLight.m_dir);
        }
        else
        {
            value48 = 0.0;
            value49 = 0.0;
            value50 = 0.0;
        }

        if (IsScreenSpace)
        {
            if (condition6)
            {
                float dotProduct8 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum31 = 1.0 - abs(dotProduct8);
                float factor5 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum31 / (abs(dotProduct8) + 0.001) - input.texcoord2.w * 0.66));

                value51 = (value45.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
                value52 = (1.0 - (3.0 - factor5 * 2.0) * (factor5 * factor5)) * input.color0.w;
            }
            else
            {
                float dotProduct9 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum32 = 1.0 - abs(dotProduct9);
                float factor6 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum32 / (abs(dotProduct9) + 0.001) - input.texcoord2.w * 0.66));

                value51 = 1.0;
                value52 = (1.0 - (3.0 - factor6 * 2.0) * (factor6 * factor6)) * input.color0.w;
            }
        }
        else if (!condition7)
        {
            float factor7 = saturate((value46.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                / (input.texcoord1.w - input.texcoord1.z + 0.01));

            value53 = 1.0;
            value55 = value46.x - value46.y * (0.0001 >= factor7 ? 1.0 : 0.0);
            value54 = factor7 * input.color0.w;
        }
        else
        {
            if (value38 == 2)
            {
                float dotProduct10 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum33 = 1.0 - abs(dotProduct10);
                float factor8 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum33 / (abs(dotProduct10) + 0.001) - input.texcoord2.w * 0.66));

                value53 = (value46.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
                value54 = (1.0 - (3.0 - factor8 * 2.0) * (factor8 * factor8)) * input.color0.w;
            }
            else
            {
                float dotProduct11 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum34 = 1.0 - abs(dotProduct11);
                float factor9 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum34 / (abs(dotProduct11) + 0.001) - input.texcoord2.w * 0.66));

                value53 = 1.0;
                value54 = (1.0 - (3.0 - factor9 * 2.0) * (factor9 * factor9)) * input.color0.w;
            }

            value55 = value46.x;
        }

        if (IsScreenSpace)
        {
            value55 = value45.x;
        }

        sum35 = value47 * g_invViewProjMat[3].xyz + mul(float3(value44, value55), (float3x3)g_invViewProjMat);
    }

    float value57, value58, blended;
    float3 product24;

    if (!IsScreenSpace)
    {
        float4 factor10 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value56 = max(factor10.yw, factor10.xz);

        value57 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value56.y, value56.x) : 0.0;

        float3 sum36 = input.position0.xyz - g_fogParams.m_centerPosition.xyz;
        float dotProduct12 = dot(sum36, sum36);
        float product22 = (0.001 < abs(sum36.y) ? sum36.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product22)) * g_fogParamsView.x / product22;
        float product23 = dotProduct12 * rsqrt(dotProduct12);

        product24 = pow(saturate(dot(normalize(sum36), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        value58 = exp2(-(max(product23 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio));
        blended = lerp(1.0 - min(exp2(-(ratio * max(product23 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
            1.0), 1.0, value57);
    }

    if (OffscreenMode != 1)
    {
        output.sv_position0.xy = value44;
    }
    else
    {
        output.sv_position0.xy = value6;
        output.sv_position0.zw = float2(value15, value16);
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.sv_position0.zw = float2(value55, value46.y);
    }
    else if (OffscreenMode != 1)
    {
        output.sv_position0.zw = value45;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord0 = input.tangent0.xyxy * particlesContoursSample1.xyxy + input.texcoord6;
    }
    else
    {
        output.texcoord0 = value17;
        output.texcoord1 = value18;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord1 = input.tangent0.zwzw * particlesContoursSample1.xyxy + input.texcoord7;
        output.texcoord2 = float4(condition5 ? 1.0 : 0.0, input.texcoord8.yzw);
    }
    else
    {
        output.texcoord2 = float4(value19, value20);
    }

    if (!IsScreenSpace)
    {
        output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended
            + lerp(1.0 - min(value58, 1.0), 1.0, value57) * product24) * g_fogParams.m_scatterStartEnabled.y, 1.0
            - blended * g_fogParams.m_scatterStartEnabled.y);
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord3 = 0.0;
    }
    else
    {
        output.texcoord3 = value21;
    }

    if (OffscreenMode == 1)
    {
        output.color0.xyz = value22;
    }
    else
    {
        output.color0.xyz = input.color0.xyz * g_color_multiplier;

        if (!IsScreenSpace)
        {
            output.color0.w = value54;
        }
    }

    if (OffscreenMode == 1)
    {
        output.color0.w = value14;
    }
    else
    {
        if (IsScreenSpace)
        {
            output.color0.w = value52;
        }

        output.texcoord4 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.binormal0.w);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord4 = float4(value23, value24, value25);
        output.texcoord5.xyz = value26;
    }
    else
    {
        output.texcoord5.xyz = sum35 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum19);

        if (!IsScreenSpace)
        {
            output.texcoord5.w = value46.y;
        }
    }

    if (OffscreenMode == 1)
    {
        output.texcoord5.w = value27;
    }
    else
    {
        if (IsScreenSpace)
        {
            output.texcoord5.w = value45.y;
        }

        output.texcoord6 = float4(input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred, input.texcoord3.yz
            * g_PSLightMult.m_PsDirLightMultDeferred, input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord6 = float4(value28, value29, value30);
        output.texcoord7 = float4(value31.x, value32, value31.y, value33);
    }
    else
    {
        output.texcoord7 = float4(input.texcoord4.x, input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred,
            input.texcoord4.z, input.texcoord1.x);
        output.texcoord8.xyz = sum35;
    }

    if (OffscreenMode == 1)
    {
        output.texcoord8.xyz = sum17;
        output.texcoord8.w = value13;
    }
    else
    {
        if (!IsScreenSpace)
        {
            output.texcoord8.w = value53;
        }
        else
        {
            output.texcoord8.w = value51;
        }

        output.texcoord9 = float3(value48, value49, value50);
    }

    if (OffscreenMode == 1)
    {
        output.texcoord9 = float3(value10, value11, value12);
        output.texcoord10 = value34;
    }
    else
    {
        output.texcoord10 = input.texcoord5;
        output.normal0 = g_sh9[0];
    }

    if (OffscreenMode == 1)
    {
        output.normal0 = value35;
        output.binormal0 = value36;
    }
    else
    {
        output.binormal0 = g_sh9[1];
        output.tangent0 = g_sh9[2];
    }

    if (OffscreenMode == 1)
    {
        output.tangent0 = value37;
    }

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform bool IsScreenSpace, uniform int OffscreenMode,
    uniform int ParticleDebugMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float value1, product, value2, value3;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);

        product = primaryParticleAtlasSample.w * input.color0.w;

        float value = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasSample), 0.625), 1.0);
        float sum = input.texcoord6.z - pow(product, input.texcoord6.y) + 1.0;
        bool3 condition = 0.0 < input.texcoord9;
        float3 product1 = input.texcoord9 * input.texcoord9;
        float2 product2 = (condition.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz)
            * product1.xy;
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition.z ? value : sum) * product1.z + (product2.y + product2.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasSample.x), input.texcoord2.w),
            0.0);
        float3 product4 = primaryParticleAtlasSample1.w * primaryParticleAtlasSample1.xyz * input.texcoord6.w;

        value1 = (product3.x + max(input.normal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.x + product4.x;
        value2 = (product3.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.y
            + product4.y;
        value3 = (product3.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x * value) * input.color0.z + product4.z;
    }
    else
    {
        float4 product5 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy) * input.color0;
        float3 product6 = product5.xyz * product5.xyz;
        float3 product7 = (input.texcoord6.z + input.texcoord6.y) * (g_HDRParams.y * g_sunLight.m_color.xyz);

        value1 = product6.x * (product7.x + max(input.normal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w);
        product = product5.w;
        value2 = product6.y * (product7.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w);
        value3 = product6.z * (product7.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w);
    }

    float product8 = saturate(input.texcoord8.w) * product;
    float factor;

    if (ParticleTransparencyMode == 0)
    {
        if (product8 < 0.006)
        {
            discard;
        }

        factor = saturate(product8 * input.texcoord4.x);

        if (!IsScreenSpace && OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (product8 < input.texcoord4.y)
        {
            discard;
        }

        output.sv_target0 = float4(value1, value2, value3, product8);
    }

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0 = float4(value1 * product8, value2 * product8, value3 * product8, factor);
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product8;
    }
    else
    {
        output.sv_target1 = factor;
    }

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform bool IsScreenSpace,
    uniform int OffscreenMode, uniform int ParticleDebugMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float value8, product, value6, value7;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);

        product = primaryParticleAtlasSample.w * input.color0.w;

        float value = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasSample), 0.625), 1.0);
        float sum = input.texcoord6.z - pow(product, input.texcoord6.y) + 1.0;
        bool3 condition = 0.0 < input.texcoord9;
        float3 product1 = input.texcoord9 * input.texcoord9;
        float2 product2 = (condition.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz)
            * product1.xy;
        float3 product3 = g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition.z ? value : sum) * product1.z + (product2.y + product2.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasSample.x), input.texcoord2.w),
            0.0);
        float3 product4 = primaryParticleAtlasSample1.w * primaryParticleAtlasSample1.xyz * input.texcoord6.w;

        value8 = (product3.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x * value) * input.color0.z + product4.z;
        value6 = (product3.x + max(input.normal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.x + product4.x;
        value7 = (product3.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x * value) * input.color0.y
            + product4.y;
    }
    else
    {
        float4 product5 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy) * input.color0;
        float3 product6 = product5.xyz * product5.xyz;
        float3 product7 = (input.texcoord6.z + input.texcoord6.y) * (g_HDRParams.y * g_sunLight.m_color.xyz);
        float sum1 = product7.x + max(input.normal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum2 = product7.y + max(input.binormal0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum3 = product7.z + max(input.tangent0.x, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (EnableClusteredShading)
        {
            float3 direction = normalize(input.texcoord5.xyz);
            float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum4 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float sum5 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum4 * g_clusterUVSize.xy),
                int(uint(log2(sum5) * 3.2295854)), 0));
            uint value1 = localLightsFrustumSample.x & 0x3ffffu;
            uint value2 = localLightsFrustumSample.x >> 25u;
            uint value3 = localLightsFrustumSample.x >> 18u & 127u;
            float3 value4 = 0.0;

            [loop]
            for (uint index = 0u; index < value3; index++)
            {
                uint lightIndexList = g_lightIndexList[value1 + index];
                float3 sum6 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength = length(sum6);
                float3 direction1 = normalize(sum6);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product8 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum6, sum6);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum7 = position * vectorLength - position * colour;

                value4 += saturate(vectorLength < product8 ? ratio : sum7) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value5 = value1 + value3;
            uint index1 = 0u;

            [loop]
            while (index1 < value2)
            {
                uint lightIndexList1 = g_lightIndexList[value5 + index1];
                float3 sum8 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct = dot(sum8, sum8);
                float vectorLength1 = length(sum8);
                float3 direction2 = normalize(sum8);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product9 = 0.0 * orientation.yz;
                float2 product10 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product11 = orientation1 * 0.0;
                float sum9 = product11 + (product10.y - orientation.x);
                float sum10 = orientation1 + (product10.x - product9.x);
                float sum11 = product11 + (orientation.y - product9.y);
                float product12 = sum10 * orientation.x;
                float product13 = sum11 * orientation.y;
                float sum12 = orientation.y * sum10 - sum9 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength1 < 0.6666667 * attenuation ? 1.0 / dotProduct : attenuation1
                    * vectorLength1 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum13 = dot(float3(-(sum12 * 2.0 + 0.0), -((orientation.z * sum11 - product12) * 2.0 + 0.0),
                    -((orientation.x * sum9 - product13) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum14 = 1.0 - attenuation2;

                index1 += 1u;
                value4 += factor * saturate(sum13 / sum14) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }

            sum1 += value4.x;
            sum2 += value4.y;
            sum3 += value4.z;
        }

        value8 = sum3 * product6.z;
        product = product5.w;
        value6 = sum1 * product6.x;
        value7 = sum2 * product6.y;
    }

    float product14 = saturate(input.texcoord8.w) * product;
    float factor1;

    if (ParticleTransparencyMode == 0)
    {
        if (product14 < 0.006)
        {
            discard;
        }

        factor1 = saturate(product14 * input.texcoord4.x);

        if (!IsScreenSpace && OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
            }
        }
    }
    else
    {
        if (product14 < input.texcoord4.y)
        {
            discard;
        }

        output.sv_target0 = float4(value6, value7, value8, product14);
    }

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0 = float4(value6 * product14, value7 * product14, value8 * product14, factor1);
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product14;
    }
    else
    {
        output.sv_target1 = factor1;
    }

    return output;
}

VS_OUTPUT fxo_entry7(VS_INPUT input, uniform bool IsScreenSpace, uniform int OffscreenMode,
    uniform int ParticleQuality, uniform int ShGridQuality, uniform bool Tracer)
{
    VS_OUTPUT output;
    bool condition8;
    float value16, value17, value20, value14, value26, value30, value35, value15, value11, value52, value55, value56,
        value59, value57, value58, blended1, value27, value29, value33, value36, value53, value54, value31, value12,
        value13;
    float2 value22, value23, value28, value32, sum39, value25, value34, value49, value50, value48, value7;
    float3 sum37, sum38, value21, value24, sum17;
    float4 value18, value19, value37, value38, value39, value40, particlesContoursSample1, product23;

    if (OffscreenMode == 1)
    {
        if (!(0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x))
        {
            float4 particlesContoursSample = g_particlesContours.Load(int(asuint(input.position0.w)
                + input.sv_vertexid0));
            int value = int(input.texcoord0.w);
            float3 sum = input.binormal0.xyz * particlesContoursSample.y
                + (input.normal0 * particlesContoursSample.x + input.position1.xyz);
            bool condition = 0.0 < input.texcoord8.x;
            float3 direction = normalize(input.normal0);
            float3 direction1 = normalize(input.binormal0.xyz);
            bool condition2 = value != 0;
            bool condition1;
            float3 sum1;

            if (!IsScreenSpace)
            {
                float value1;

                if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
                {
                    value1 = input.texcoord1.y;
                }
                else
                {
                    value1 = input.texcoord1.y - input.texcoord1.x;
                }

                sum1 = normalize(input.position0.xyz - g_cameraPos.xyz) * value1 + input.position0.xyz;
            }
            else
            {
                condition1 = value == 2;
            }

            float2 value8, value9;

            if (!condition2)
            {
                float3 product = abs(input.texcoord0.x) / g_lodCameraPos.w * sum;
                float2 value2;
                float4 transformed, transformed1;

                if (IsScreenSpace)
                {
                    transformed = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
                }
                else
                {
                    transformed1 = mul(float4(sum1, 1.0), g_viewProjMat);
                    value2 = transformed1.xy;
                }

                if (IsScreenSpace)
                {
                    value2 = transformed.xy;
                }

                direction = mul(direction, (float3x3)g_invViewMat);
                direction1 = mul(direction1, (float3x3)g_invViewMat);

                if (IsScreenSpace)
                {
                    value8 = float2(product.z + transformed.z, transformed.w);
                }
                else
                {
                    value9 = float2(product.z + transformed1.z, transformed1.w);
                }

                value7 = float2(product.x * g_aspect_ratio + value2.x, product.y + value2.y);
            }
            else
            {
                float4 value4, value6;

                if (IsScreenSpace)
                {
                    if (condition1)
                    {
                        bool condition3 = input.texcoord0.x < 0.0;
                        int value3 = 0.0 < input.texcoord0.x ? 1 : 0;
                        float product1 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                            * float(value3 + (condition3 ? -1 : 0));
                        float3 sum2 = input.position0.xyz - g_cameraPos.xyz;
                        float dotProduct = dot(sum2, float3(product1, input.texcoord0.yz));
                        float2 sum3 = sum2.yz - dotProduct * input.texcoord0.yz;
                        float3 direction2 = normalize(float3(sum3.y, sum2.x - dotProduct * product1, sum3.x));
                        float2 product2 = input.texcoord0.yz * direction2.xy;
                        float sum5 = direction2.x * product1 - product2.y;
                        float2 product3 = direction2.yz * input.texcoord0.yz;
                        float sum4 = product3.y - product2.x;
                        float sum6 = product3.x - product1 * direction2.z;
                        float product4 = sum.y * product1;
                        float2 product5 = sum.y * input.texcoord0.yz;

                        direction = normalize(float3(product1, input.texcoord0.yz));
                        direction1 = normalize(float3(sum4, sum5, sum6));
                        value4 = mul(float4(float3(sum4 * sum.x + product4 + input.position0.x, sum5 * sum.x
                            + product5.x + input.position0.y, sum6 * sum.x + product5.y + input.position0.z), 1.0),
                            g_viewProjMat);
                    }
                    else
                    {
                        value4 = mul(float4(sum * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                    }
                }
                else if (value == 2)
                {
                    bool condition4 = input.texcoord0.x < 0.0;
                    int value5 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product6 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value5 + (condition4 ? -1 : 0));
                    float3 sum7 = sum1 - g_cameraPos.xyz;
                    float dotProduct1 = dot(sum7, float3(product6, input.texcoord0.yz));
                    float2 sum8 = sum7.yz - dotProduct1 * input.texcoord0.yz;
                    float3 direction3 = normalize(float3(sum8.y, sum7.x - dotProduct1 * product6, sum8.x));
                    float2 product7 = input.texcoord0.yz * direction3.xy;
                    float sum10 = direction3.x * product6 - product7.y;
                    float2 product8 = direction3.yz * input.texcoord0.yz;
                    float sum9 = product8.y - product7.x;
                    float sum11 = product8.x - product6 * direction3.z;
                    float product9 = sum.y * product6;
                    float2 product10 = sum.y * input.texcoord0.yz;

                    direction = normalize(float3(product6, input.texcoord0.yz));
                    direction1 = normalize(float3(sum9, sum10, sum11));
                    value6 = mul(float4(float3(sum1.x + (sum9 * sum.x + product9), sum1.y
                        + (sum10 * sum.x + product10.x), sum1.z + (sum11 * sum.x + product10.y)), 1.0), g_viewProjMat);
                }
                else
                {
                    value6 = mul(float4(sum * abs(input.texcoord0.x) + sum1, 1.0), g_viewProjMat);
                }

                if (IsScreenSpace)
                {
                    value8 = value4.zw;
                }
                else
                {
                    value9 = value6.zw;
                    value7 = value6.xy;
                }

                if (IsScreenSpace)
                {
                    value7 = value4.xy;
                }
            }

            float value10;

            if (!IsScreenSpace)
            {
                value10 = value9.y;
            }
            else
            {
                value10 = value8.y;
            }

            if (condition)
            {
                float3 sum12 = direction * direction1.yzx - direction.yzx * direction1;

                value11 = dot(direction, -g_sunLight.m_dir);
                value12 = dot(direction1, -g_sunLight.m_dir);
                value13 = dot(dot(sum12.yzx, -g_cameraDir) < 0.0 ? -sum12.yzx : sum12.yzx, -g_sunLight.m_dir);
            }
            else
            {
                value11 = 0.0;
                value12 = 0.0;
                value13 = 0.0;
            }

            if (IsScreenSpace && (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4))
            {
                sum1 = input.position0.xyz;
            }

            float4 product11;

            if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                product11 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
            }

            if (IsScreenSpace)
            {
                if (condition1)
                {
                    float dotProduct2 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum13 = 1.0 - abs(dotProduct2);
                    float factor = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum13 / (abs(dotProduct2) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor * 2.0) * (factor * factor)) * input.color0.w;
                    value15 = (value8.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                }
                else
                {
                    float dotProduct3 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum14 = 1.0 - abs(dotProduct3);
                    float factor1 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum14 / (abs(dotProduct3) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor1 * 2.0) * (factor1 * factor1)) * input.color0.w;
                    value15 = 1.0;
                }
            }
            else if (!condition2)
            {
                float factor2 = saturate((value9.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01));

                value16 = value9.x - value9.y * (0.0001 >= factor2 ? 1.0 : 0.0);
                value14 = factor2 * input.color0.w;
                value15 = 1.0;
            }
            else
            {
                if (value == 2)
                {
                    float dotProduct4 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum15 = 1.0 - abs(dotProduct4);
                    float factor3 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum15 / (abs(dotProduct4) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor3 * 2.0) * (factor3 * factor3)) * input.color0.w;
                    value15 = (value9.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                        / (input.texcoord1.w - input.texcoord1.z + 0.01);
                }
                else
                {
                    float dotProduct5 = dot(direction.yzx * direction1.zxy - direction.zxy * direction1.yzx,
                        normalize(g_cameraPos.xyz - input.position0.xyz));
                    float sum16 = 1.0 - abs(dotProduct5);
                    float factor4 = saturate(1.0 / (input.texcoord2.w * 0.66)
                        * (sum16 / (abs(dotProduct5) + 0.001) - input.texcoord2.w * 0.66));

                    value14 = (1.0 - (3.0 - factor4 * 2.0) * (factor4 * factor4)) * input.color0.w;
                    value15 = 1.0;
                }

                value16 = value9.x;
            }

            if (IsScreenSpace)
            {
                value16 = value8.x;
            }

            sum17 = value10 * g_invViewProjMat[3].xyz + mul(float3(value7, value16), (float3x3)g_invViewProjMat);

            float blended;
            float2 sum19;
            float3 sum18;

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                sum18 = sum17 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum1);

                if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
                {
                    sum19 = sum17.xz * g_shGridSize.zw - g_shGridSize.xy;

                    float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum19, product11.w), 0.0);
                    bool2 condition5 = sum19 < 0.0;
                    bool2 condition6 = 1.0 < sum19;
                    bool condition7 = condition6.y || condition6.x;

                    blended = lerp(saturate((sum17.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition7
                        || condition5.y || condition5.x ? 1.0 : 0.0);
                }
            }

            if (!IsScreenSpace)
            {
                value17 = value9.y;
            }
            else
            {
                value17 = value8.y;
            }

            value18 = input.tangent0.xyxy * particlesContoursSample.xyxy + input.texcoord6;
            value19 = input.tangent0.zwzw * particlesContoursSample.xyxy + input.texcoord7;
            value20 = condition ? 1.0 : 0.0;

            if (IsScreenSpace || ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value22 = 0.0;

                if (IsScreenSpace || ParticleQuality >= 2)
                {
                    value23 = 0.0;
                }
            }

            value26 = saturate(input.texcoord2.z);

            if (ParticleQuality == 5 || IsScreenSpace && ParticleQuality <= 1)
            {
                value28 = 0.0;
            }
            else if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                value28 = sum18.xz;
            }

            if (!IsScreenSpace)
            {
                value30 = value9.y;
            }
            else
            {
                value30 = value8.y;
            }

            value32 = input.texcoord3.yz * g_PSLightMult.m_PsDirLightMultDeferred;
            value35 = input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred;
            value37 = input.texcoord5;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value38 = g_sh9[0];
            }
            else
            {
                value38 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum19, product11.x), 0.0), g_sh9[0],
                    blended);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value39 = g_sh9[1];
            }
            else
            {
                value39 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum19, product11.y), 0.0), g_sh9[1],
                    blended);
            }

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
                || ShGridQuality == 3)
            {
                value40 = g_sh9[2];
            }
            else
            {
                value40 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum19, product11.z), 0.0), g_sh9[2],
                    blended);
            }

            if (IsScreenSpace)
            {
                value16 = value8.x;
            }

            value21 = input.texcoord8.yzw;
            value24 = input.color0.xyz * g_color_multiplier;
            value25 = input.texcoord2.xy;
            value27 = input.binormal0.w;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value29 = 1.0;
            }
            else
            {
                value29 = sum18.y;
            }

            value33 = input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred;
            value36 = input.texcoord1.x;
            value34 = input.texcoord4.xz;
            value31 = input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred;
        }
        else
        {
            value17 = -1.0;
            value18 = -1.0;
            value19 = -1.0;
            value20 = -1.0;

            if (IsScreenSpace || ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value22 = -1.0;

                if (IsScreenSpace || ParticleQuality >= 2)
                {
                    value23 = -1.0;
                }
            }

            value14 = -1.0;
            value26 = -1.0;

            if (IsScreenSpace || ParticleQuality >= 2)
            {
                value28 = -1.0;
            }

            value30 = -1.0;
            value32 = -1.0;
            value35 = -1.0;
            value15 = -1.0;
            value11 = -1.0;
            value37 = -1.0;
            value38 = -1.0;
            value39 = -1.0;
            value40 = -1.0;
            value16 = -1.0;
            value21 = -1.0;
            value24 = -1.0;
            value25 = -1.0;
            value27 = -1.0;
            value29 = -1.0;
            value33 = -1.0;
            value36 = -1.0;
            value34 = -1.0;
            sum17 = -1.0;
            value31 = -1.0;
            value12 = -1.0;
            value13 = -1.0;
            value7 = -1.0;
        }
    }
    else
    {
        particlesContoursSample1 = g_particlesContours.Load(int(asuint(input.position0.w) + input.sv_vertexid0));

        int value41 = int(input.texcoord0.w);
        float3 sum20 = input.binormal0.xyz * particlesContoursSample1.y
            + (input.normal0 * particlesContoursSample1.x + input.position1.xyz);

        condition8 = 0.0 < input.texcoord8.x;

        float3 direction4 = normalize(input.normal0);
        float3 direction5 = normalize(input.binormal0.xyz);
        bool condition10 = value41 != 0;
        bool condition9;
        float3 sum21;

        if (!IsScreenSpace)
        {
            float value42;

            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                value42 = input.texcoord1.y;
            }
            else
            {
                value42 = input.texcoord1.y - input.texcoord1.x;
            }

            sum21 = normalize(input.position0.xyz - g_cameraPos.xyz) * value42 + input.position0.xyz;
        }
        else
        {
            condition9 = value41 == 2;
        }

        if (!condition10)
        {
            float3 product12 = abs(input.texcoord0.x) / g_lodCameraPos.w * sum20;
            float2 value43;
            float4 transformed2, transformed3;

            if (IsScreenSpace)
            {
                transformed2 = mul(float4(input.position0.xyz, 1.0), g_viewProjMat);
            }
            else
            {
                transformed3 = mul(float4(sum21, 1.0), g_viewProjMat);
                value43 = transformed3.xy;
            }

            if (IsScreenSpace)
            {
                value43 = transformed2.xy;
            }

            direction4 = mul(direction4, (float3x3)g_invViewMat);
            direction5 = mul(direction5, (float3x3)g_invViewMat);

            if (IsScreenSpace)
            {
                value49 = float2(product12.z + transformed2.z, transformed2.w);
            }
            else
            {
                value50 = float2(product12.z + transformed3.z, transformed3.w);
            }

            value48 = float2(product12.x * g_aspect_ratio + value43.x, product12.y + value43.y);
        }
        else
        {
            float4 value45, value47;

            if (IsScreenSpace)
            {
                if (condition9)
                {
                    bool condition11 = input.texcoord0.x < 0.0;
                    int value44 = 0.0 < input.texcoord0.x ? 1 : 0;
                    float product13 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                        * float(value44 + (condition11 ? -1 : 0));
                    float3 sum22 = input.position0.xyz - g_cameraPos.xyz;
                    float dotProduct6 = dot(sum22, float3(product13, input.texcoord0.yz));
                    float2 sum23 = sum22.yz - dotProduct6 * input.texcoord0.yz;
                    float3 direction6 = normalize(float3(sum23.y, sum22.x - dotProduct6 * product13, sum23.x));
                    float2 product14 = input.texcoord0.yz * direction6.xy;
                    float sum25 = direction6.x * product13 - product14.y;
                    float2 product15 = direction6.yz * input.texcoord0.yz;
                    float sum24 = product15.y - product14.x;
                    float sum26 = product15.x - product13 * direction6.z;
                    float product16 = sum20.y * product13;
                    float2 product17 = sum20.y * input.texcoord0.yz;

                    direction4 = normalize(float3(product13, input.texcoord0.yz));
                    direction5 = normalize(float3(sum24, sum25, sum26));
                    value45 = mul(float4(float3(sum24 * sum20.x + product16 + input.position0.x, sum25 * sum20.x
                        + product17.x + input.position0.y, sum26 * sum20.x + product17.y + input.position0.z), 1.0),
                        g_viewProjMat);
                }
                else
                {
                    value45 = mul(float4(sum20 * abs(input.texcoord0.x) + input.position0.xyz, 1.0), g_viewProjMat);
                }
            }
            else if (value41 == 2)
            {
                bool condition12 = input.texcoord0.x < 0.0;
                int value46 = 0.0 < input.texcoord0.x ? 1 : 0;
                float product18 = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
                    * float(value46 + (condition12 ? -1 : 0));
                float3 sum27 = sum21 - g_cameraPos.xyz;
                float dotProduct7 = dot(sum27, float3(product18, input.texcoord0.yz));
                float2 sum28 = sum27.yz - dotProduct7 * input.texcoord0.yz;
                float3 direction7 = normalize(float3(sum28.y, sum27.x - dotProduct7 * product18, sum28.x));
                float2 product19 = input.texcoord0.yz * direction7.xy;
                float sum30 = direction7.x * product18 - product19.y;
                float2 product20 = direction7.yz * input.texcoord0.yz;
                float sum29 = product20.y - product19.x;
                float sum31 = product20.x - product18 * direction7.z;
                float product21 = sum20.y * product18;
                float2 product22 = sum20.y * input.texcoord0.yz;

                direction4 = normalize(float3(product18, input.texcoord0.yz));
                direction5 = normalize(float3(sum29, sum30, sum31));
                value47 = mul(float4(float3(sum21.x + (sum29 * sum20.x + product21), sum21.y
                    + (sum30 * sum20.x + product22.x), sum21.z + (sum31 * sum20.x + product22.y)), 1.0), g_viewProjMat);
            }
            else
            {
                value47 = mul(float4(sum20 * abs(input.texcoord0.x) + sum21, 1.0), g_viewProjMat);
            }

            if (IsScreenSpace)
            {
                value49 = value45.zw;
            }
            else
            {
                value50 = value47.zw;
                value48 = value47.xy;
            }

            if (IsScreenSpace)
            {
                value48 = value45.xy;
            }
        }

        float value51;

        if (!IsScreenSpace)
        {
            value51 = value50.y;
        }
        else
        {
            value51 = value49.y;
        }

        if (condition8)
        {
            float3 sum32 = direction4 * direction5.yzx - direction4.yzx * direction5;

            value52 = dot(direction4, -g_sunLight.m_dir);
            value53 = dot(direction5, -g_sunLight.m_dir);
            value54 = dot(dot(sum32.yzx, -g_cameraDir) < 0.0 ? -sum32.yzx : sum32.yzx, -g_sunLight.m_dir);
        }
        else
        {
            value52 = 0.0;
            value53 = 0.0;
            value54 = 0.0;
        }

        if (IsScreenSpace && (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4))
        {
            sum21 = input.position0.xyz;
        }

        if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
        {
            product23 = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);
        }

        if (IsScreenSpace)
        {
            if (condition9)
            {
                float dotProduct8 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum33 = 1.0 - abs(dotProduct8);
                float factor5 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum33 / (abs(dotProduct8) + 0.001) - input.texcoord2.w * 0.66));

                value55 = (1.0 - (3.0 - factor5 * 2.0) * (factor5 * factor5)) * input.color0.w;
                value56 = (value49.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
            }
            else
            {
                float dotProduct9 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum34 = 1.0 - abs(dotProduct9);
                float factor6 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum34 / (abs(dotProduct9) + 0.001) - input.texcoord2.w * 0.66));

                value55 = (1.0 - (3.0 - factor6 * 2.0) * (factor6 * factor6)) * input.color0.w;
                value56 = 1.0;
            }
        }
        else if (!condition10)
        {
            float factor7 = saturate((value50.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                / (input.texcoord1.w - input.texcoord1.z + 0.01));

            value59 = value50.x - value50.y * (0.0001 >= factor7 ? 1.0 : 0.0);
            value57 = factor7 * input.color0.w;
            value58 = 1.0;
        }
        else
        {
            if (value41 == 2)
            {
                float dotProduct10 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum35 = 1.0 - abs(dotProduct10);
                float factor8 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum35 / (abs(dotProduct10) + 0.001) - input.texcoord2.w * 0.66));

                value57 = (1.0 - (3.0 - factor8 * 2.0) * (factor8 * factor8)) * input.color0.w;
                value58 = (value50.y * min(max(g_cameraPos.w, 0.125), 1.0) - input.texcoord1.z)
                    / (input.texcoord1.w - input.texcoord1.z + 0.01);
            }
            else
            {
                float dotProduct11 = dot(direction4.yzx * direction5.zxy - direction4.zxy * direction5.yzx,
                    normalize(g_cameraPos.xyz - input.position0.xyz));
                float sum36 = 1.0 - abs(dotProduct11);
                float factor9 = saturate(1.0 / (input.texcoord2.w * 0.66)
                    * (sum36 / (abs(dotProduct11) + 0.001) - input.texcoord2.w * 0.66));

                value57 = (1.0 - (3.0 - factor9 * 2.0) * (factor9 * factor9)) * input.color0.w;
                value58 = 1.0;
            }

            value59 = value50.x;
        }

        if (IsScreenSpace)
        {
            value59 = value49.x;
        }

        sum37 = value51 * g_invViewProjMat[3].xyz + mul(float3(value48, value59), (float3x3)g_invViewProjMat);

        if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            sum38 = sum37 - (g_cameraDir * (abs(input.texcoord0.x) * input.texcoord4.x) + sum21);

            if ((ParticleQuality == 3 || ParticleQuality == 4) && ShGridQuality != 3)
            {
                sum39 = sum37.xz * g_shGridSize.zw - g_shGridSize.xy;

                float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum39, product23.w), 0.0);
                bool2 condition13 = sum39 < 0.0;
                bool2 condition14 = 1.0 < sum39;
                bool condition15 = condition14.y || condition14.x;

                blended1 = lerp(saturate((sum37.y - shGrid3DSample1.w) * g_shGridFade), 1.0, condition15
                    || condition13.y || condition13.x ? 1.0 : 0.0);
            }
        }
    }

    float value61, value62, blended2;
    float3 product26;

    if (!IsScreenSpace && ParticleQuality != 5)
    {
        float4 factor10 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value60 = max(factor10.yw, factor10.xz);

        value61 = 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * max(value60.y, value60.x) : 0.0;

        float3 sum40 = input.position0.xyz - g_fogParams.m_centerPosition.xyz;
        float dotProduct12 = dot(sum40, sum40);
        float product24 = (0.001 < abs(sum40.y) ? sum40.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float ratio = (1.0 - exp2(-product24)) * g_fogParamsView.x / product24;
        float product25 = dotProduct12 * rsqrt(dotProduct12);

        product26 = pow(saturate(dot(normalize(sum40), -g_sunLight.m_dir)),
            max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
        value62 = exp2(-(max(product25 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio));
        blended2 = lerp(1.0 - min(exp2(-(ratio * max(product25 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))),
            1.0), 1.0, value61);
    }

    if (OffscreenMode != 1)
    {
        output.sv_position0.xy = value48;
    }
    else
    {
        output.sv_position0.xy = value7;
        output.sv_position0.zw = float2(value16, value17);
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.sv_position0.zw = float2(value59, value50.y);
    }
    else if (OffscreenMode != 1)
    {
        output.sv_position0.zw = value49;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord0 = input.tangent0.xyxy * particlesContoursSample1.xyxy + input.texcoord6;
    }
    else
    {
        output.texcoord0 = value18;
        output.texcoord1 = value19;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord1 = input.tangent0.zwzw * particlesContoursSample1.xyxy + input.texcoord7;
        output.texcoord2 = float4(condition8 ? 1.0 : 0.0, input.texcoord8.yzw);
    }
    else
    {
        output.texcoord2 = float4(value20, value21);
    }

    if (OffscreenMode != 1 && (IsScreenSpace || ParticleQuality == 5))
    {
        output.texcoord3 = 0.0;
    }
    else
    {
        if (!IsScreenSpace && ParticleQuality != 5)
        {
            output.texcoord3 = float4((g_fogParams.m_colorEdgeFog.xyz * blended2
                + lerp(1.0 - min(value62, 1.0), 1.0, value61) * product26) * g_fogParams.m_scatterStartEnabled.y, 1.0
                - blended2 * g_fogParams.m_scatterStartEnabled.y);
        }
        else
        {
            output.texcoord3 = float4(value22, value23);
        }

        if (OffscreenMode == 1)
        {
            output.color0.xyz = value24;
        }
    }

    if (OffscreenMode != 1)
    {
        output.color0.xyz = input.color0.xyz * g_color_multiplier;

        if (!IsScreenSpace)
        {
            output.color0.w = value57;
        }
    }
    else
    {
        output.color0.w = value14;
    }

    if (IsScreenSpace && OffscreenMode != 1)
    {
        output.color0.w = value55;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord4 = float4(input.texcoord2.xy, saturate(input.texcoord2.z), input.binormal0.w);
    }
    else
    {
        output.texcoord4 = float4(value25, value26, value27);
        output.texcoord5.y = value29;
    }

    if (OffscreenMode != 1 && (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1))
    {
        output.texcoord5.y = 1.0;
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord5.y = sum38.y;
        output.texcoord5.xz = sum38.xz;
    }

    if (OffscreenMode != 1 && (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1))
    {
        output.texcoord5.xz = 0.0;
    }
    else if (OffscreenMode == 1)
    {
        if (IsScreenSpace || ParticleQuality >= 2)
        {
            output.texcoord5.xz = value28;
        }
        else
        {
            output.texcoord5.xz = value22;
        }

        output.texcoord5.w = value30;
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.texcoord5.w = value50.y;
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord5.w = value49.y;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord6 = float4(input.texcoord3.x * g_PSLightMult.m_PsIndirLightMultDeferred, input.texcoord3.yz
            * g_PSLightMult.m_PsDirLightMultDeferred, input.texcoord3.w * g_PSLightMult.m_PsIllumMultDeferred);
    }
    else
    {
        output.texcoord6 = float4(value31, value32, value33);
        output.texcoord7 = float4(value34.x, value35, value34.y, value36);
    }

    if (OffscreenMode != 1)
    {
        output.texcoord7 = float4(input.texcoord4.x, input.texcoord4.y * g_PSLightMult.m_PsDirLightMultDeferred,
            input.texcoord4.z, input.texcoord1.x);
        output.texcoord8.xyz = sum37;
    }
    else
    {
        output.texcoord8.xyz = sum17;
        output.texcoord8.w = value15;
    }

    if (!IsScreenSpace && OffscreenMode != 1)
    {
        output.texcoord8.w = value58;
    }
    else if (OffscreenMode != 1)
    {
        output.texcoord8.w = value56;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord9 = float3(value52, value53, value54);
    }
    else
    {
        output.texcoord9 = float3(value11, value12, value13);
        output.texcoord10 = value37;
    }

    if (OffscreenMode != 1)
    {
        output.texcoord10 = input.texcoord5;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1 || ParticleQuality == 2
            || ShGridQuality == 3)
        {
            output.normal0 = g_sh9[0];
        }
        else
        {
            output.normal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum39, product23.x), 0.0), g_sh9[0],
                blended1);
        }
    }
    else
    {
        output.normal0 = value38;
        output.binormal0 = value39;
    }

    if (ParticleQuality == 5 && OffscreenMode != 1 || ShGridQuality == 3 && OffscreenMode != 1 || OffscreenMode != 1
        && ParticleQuality <= 2)
    {
        output.binormal0 = g_sh9[1];
    }
    else if (OffscreenMode != 1)
    {
        output.binormal0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum39, product23.y), 0.0), g_sh9[1],
            blended1);
        output.tangent0 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum39, product23.z), 0.0), g_sh9[2],
            blended1);
    }

    if (ParticleQuality == 5 && OffscreenMode != 1 || ShGridQuality == 3 && OffscreenMode != 1 || OffscreenMode != 1
        && ParticleQuality <= 2)
    {
        output.tangent0 = g_sh9[2];
    }
    else if (OffscreenMode == 1)
    {
        output.tangent0 = value40;
    }

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input, uniform bool EnableClusteredShading, uniform bool IsScreenSpace,
    uniform int OffscreenMode, uniform int ParticleQuality, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float sum17;
    float2 product24;
    float3 direction;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord5.xyz);

        if (!IsScreenSpace && ParticleTransparencyMode == 0)
        {
            sum17 = input.texcoord7.w * 2.0;
            product24 = input.sv_position0.xy * g_screen.zw;
        }
    }

    float product2, value14, product21, product22, product20;

    if (0.0 < input.texcoord2.x)
    {
        float value;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value = input.normal0.x;
        }
        else
        {
            value = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value1;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value1 = input.binormal0.x;
        }
        else
        {
            value1 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float value2;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value2 = input.tangent0.x;
        }
        else
        {
            value2 = dot(input.tangent0, float4(1.0, direction.yzx));
        }

        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        bool3 condition1 = 0.0 < input.texcoord9;
        float3 product3 = input.texcoord9 * input.texcoord9;
        float3 product5 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float2 primaryParticleAtlasXw;
        float4 lightmapsParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            bool condition = abs(input.texcoord4.w) < mvEps;

            if (condition)
            {
                lightmapsParticleAtlasXyzw = lerp(lightmapsParticleAtlasSample,
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw), input.texcoord4.z);
            }
            else
            {
                lightmapsParticleAtlasXyzw = 0.0;
            }

            if (!condition)
            {
                float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
                    input.texcoord0.xy);
                float2 product = input.texcoord4.w / float2(fxo_size_g_lightmapsParticleAtlas_uint(0u).xy)
                    * (primaryParticleAtlasSample.yz * 2.0 - 1.0);
                float2 sum = product * input.texcoord4.z + input.texcoord1.xy;

                lightmapsParticleAtlasXyzw = lerp(g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum),
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw - product
                    * (1.0 - input.texcoord4.z)), input.texcoord4.z);
            }

            if (condition)
            {
                primaryParticleAtlasXw = lerp(primaryParticleAtlasSample1.xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw).xw, input.texcoord4.z);
            }
            else
            {
                primaryParticleAtlasXw = 0.0;
            }

            if (!condition)
            {
                float2 product1 = (primaryParticleAtlasSample1.yz * 2.0 - 1.0)
                    * (input.texcoord4.w / float2(fxo_size_g_primaryParticleAtlas_uint(0u).xy));
                float2 sum1 = product1 * input.texcoord4.z + input.texcoord0.xy;

                primaryParticleAtlasXw = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum1).xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw - product1
                    * (1.0 - input.texcoord4.z)).xw, input.texcoord4.z);
            }
        }
        else
        {
            lightmapsParticleAtlasXyzw = lightmapsParticleAtlasSample;
            primaryParticleAtlasXw = primaryParticleAtlasSample1.xw;
        }

        product2 = primaryParticleAtlasXw.y * input.color0.w;

        float value3 = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasXyzw), 0.625), 1.0);
        float sum2 = ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1
            && (EnableClusteredShading || IsScreenSpace || OffscreenMode != 2 || ParticleTransparencyMode == 0))
            ? input.texcoord6.z : 1.0) - pow(product2, input.texcoord6.y);
        float2 value4;

        if (ParticleQuality == 5 || ParticleQuality == 0)
        {
            value4 = condition1.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz;
        }
        else
        {
            value4 = condition1.xy ? lightmapsParticleAtlasXyzw.xw : lightmapsParticleAtlasXyzw.yz;
        }

        float2 product4 = value4 * product3.xy;
        float3 product6 = product5
            * saturate((condition1.z ? value3 : sum2
            + ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1
            && (EnableClusteredShading || IsScreenSpace || OffscreenMode != 2 || ParticleTransparencyMode == 0)) ? 1.0
            : input.texcoord6.z)) * product3.z + (product4.y + product4.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample2 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasXw.x), input.texcoord2.w), 0.0);
        float3 product7 = primaryParticleAtlasSample2.w * primaryParticleAtlasSample2.xyz * input.texcoord6.w;

        value14 = product2;
        product21 = (product6.y + max(value1, 0.0001) * input.texcoord6.x * value3) * input.color0.y + product7.y;
        product22 = (product6.z + max(value2, 0.0001) * input.texcoord6.x * value3) * input.color0.z + product7.z;
        product20 = (product6.x + max(value, 0.0001) * input.texcoord6.x * value3) * input.color0.x + product7.x;
    }
    else
    {
        float4 primaryParticleAtlasSample3 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        float3 product11 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float value6;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value6 = input.normal0.x;
        }
        else
        {
            value6 = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value7;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value7 = input.binormal0.x;
        }
        else
        {
            value7 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float dotProduct3, value8;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value8 = input.tangent0.x;
        }
        else
        {
            value8 = dot(input.tangent0, float4(1.0, direction.yzx));

            if (ParticleQuality == 4)
            {
                float dotProduct = dot(direction, -g_cameraDir);

                dotProduct3 = dot(normalize(g_cameraDir * (dotProduct * 2.0) + direction), -g_sunLight.m_dir);
            }
        }

        float dotProduct1, product10;
        float3 product19;
        float4 primaryParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            primaryParticleAtlasXyzw = lerp(primaryParticleAtlasSample3,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw), input.texcoord4.z);

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                dotProduct1 = dot(direction, -g_sunLight.m_dir);
                product10 = dotProduct1 * -1.0;

                if (ParticleQuality == 4)
                {
                    product19 = pow(saturate(dotProduct3), input.texcoord10.z + 0.0001)
                        * saturate(input.texcoord10.x - primaryParticleAtlasXyzw.w) * input.texcoord10.y * product11;
                }
            }
        }

        float3 value12;

        if (EnableClusteredShading)
        {
            if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
            {
                direction = normalize(input.texcoord5.xyz);
            }

            float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum6 = transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5;
            float sum7 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum6 * g_clusterUVSize.xy),
                int(uint(log2(sum7) * 3.2295854)), 0));
            uint value9 = localLightsFrustumSample.x & 0x3ffffu;
            uint value10 = localLightsFrustumSample.x >> 18u & 127u;
            uint value11 = localLightsFrustumSample.x >> 25u;

            value12 = 0.0;

            [loop]
            for (uint index = 0u; index < value10; index++)
            {
                uint lightIndexList = g_lightIndexList[value9 + index];
                float3 sum8 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength = length(sum8);
                float3 direction1 = normalize(sum8);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product13 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum8, sum8);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum9 = position * vectorLength - position * colour;

                value12 += saturate(vectorLength < product13 ? ratio : sum9) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value13 = value9 + value10;
            uint index1 = 0u;

            [loop]
            while (index1 < value11)
            {
                uint lightIndexList1 = g_lightIndexList[value13 + index1];
                float3 sum10 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct2 = dot(sum10, sum10);
                float vectorLength1 = length(sum10);
                float3 direction2 = normalize(sum10);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product14 = 0.0 * orientation.yz;
                float2 product15 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product16 = orientation1 * 0.0;
                float sum11 = product16 + (product15.y - orientation.x);
                float sum12 = orientation1 + (product15.x - product14.x);
                float sum13 = product16 + (orientation.y - product14.y);
                float product17 = sum12 * orientation.x;
                float product18 = sum13 * orientation.y;
                float sum14 = orientation.y * sum12 - sum11 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength1 < 0.6666667 * attenuation ? 1.0 / dotProduct2 : attenuation1
                    * vectorLength1 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum15 = dot(float3(-(sum14 * 2.0 + 0.0), -((orientation.z * sum13 - product17) * 2.0 + 0.0),
                    -((orientation.x * sum11 - product18) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum16 = 1.0 - attenuation2;

                index1 += 1u;
                value12 += factor * saturate(sum15 / sum16) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }
        }

        if (ParticleQuality == 5 || ParticleQuality == 0)
        {
            primaryParticleAtlasXyzw = primaryParticleAtlasSample3;
        }

        float4 product8 = primaryParticleAtlasXyzw * input.color0;
        float3 product9 = product8.xyz * product8.xyz;
        float value5;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value5 = input.texcoord6.z + input.texcoord6.y;
        }
        else
        {
            value5 = saturate(dotProduct1) * input.texcoord7.y
                + (input.texcoord6.y * (1.0 - pow(saturate(product10), input.texcoord7.z + 0.0001))
                + input.texcoord6.z);
        }

        float3 product12 = value5 * product11;
        float sum3 = product12.x + max(value6, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum4 = product12.y + max(value7, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum5 = product12.z + max(value8, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (EnableClusteredShading)
        {
            sum3 += value12.x;
            sum4 += value12.y;
            sum5 += value12.z;
        }

        if (ParticleQuality == 4)
        {
            sum3 += product19.x;
            sum4 += product19.y;
            sum5 += product19.z;

            if (!IsScreenSpace && ParticleTransparencyMode == 0)
            {
                product2 = primaryParticleAtlasXyzw.w;
            }
        }

        value14 = product8.w;
        product21 = sum4 * product9.y;
        product22 = sum5 * product9.z;
        product20 = sum3 * product9.x;
    }

    float product23 = saturate(input.texcoord8.w) * value14;

    if (ParticleTransparencyMode == 0)
    {
        if (product23 < 0.006)
        {
            discard;
        }

        if (!IsScreenSpace && OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
            }
        }
    }
    else if (product23 < input.texcoord4.y)
    {
        discard;
    }

    float factor1;
    float3 value16;

    if (ParticleTransparencyMode == 0)
    {
        if (!IsScreenSpace)
        {
            float value15;

            if (ParticleQuality == 2 || ParticleQuality == 3)
            {
                value15 = input.texcoord5.w;
            }
            else if (ParticleQuality == 4)
            {
                value15 = (1.0 - product2) * input.texcoord7.w + input.texcoord5.w;
            }

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                product23 *= saturate(rcp(sum17)
                    * (tex2Dlod(g_hierarchicalZMapSampler, float4(product24, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x
                    * g_farNearPlane.x - value15));
            }
        }

        product20 *= product23;
        product21 *= product23;
        product22 *= product23;
        factor1 = saturate(product23 * input.texcoord4.x);

        if (!IsScreenSpace && ParticleQuality != 5)
        {
            value16 = factor1 * input.texcoord3.xyz;
        }
    }
    else if (!IsScreenSpace && ParticleQuality != 5)
    {
        value16 = input.texcoord3.xyz;
    }

    if (!IsScreenSpace && ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product20 * input.texcoord3.w + value16.x, product21 * input.texcoord3.w
            + value16.y, product22 * input.texcoord3.w + value16.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product20, product21, product22);
    }

    if (ParticleTransparencyMode == 1)
    {
        output.sv_target0.w = product23;
    }
    else
    {
        output.sv_target0.w = factor1;
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product23;
    }
    else
    {
        output.sv_target1 = factor1;
    }

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input, uniform int CloudsShadowMode, uniform bool EnableClusteredShading,
    uniform bool IsScreenSpace, uniform int OffscreenMode, uniform int ParticleTransparencyMode,
    uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float3 direction = normalize(input.texcoord5.xyz);
    bool condition3 = 0.0 < g_asmParams.x;
    float3 sum;

    if (CloudsShadowMode != 0)
    {
        sum = input.texcoord8.xyz - g_cameraPos.xyz;
    }

    float blended;
    float2 sum1;
    float4 product, blended1, blended2;

    if (ShGridQuality != 3)
    {
        sum1 = input.texcoord8.xz * g_shGridSize.zw - g_shGridSize.xy;
        product = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.w), 0.0);
        bool2 condition = sum1 < 0.0;
        bool condition1 = condition.y || condition.x;
        bool2 condition2 = 1.0 < sum1;

        blended = lerp(saturate((input.texcoord8.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition2.y
            || condition2.x || condition1 ? 1.0 : 0.0);
        blended1 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.x), 0.0), g_sh9[0], blended);
        blended2 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.z), 0.0), g_sh9[2], blended);
    }
    else
    {
        blended1 = input.normal0;
    }

    float4 value;

    if (ShGridQuality != 3)
    {
        value = blended1;
    }
    else
    {
        value = input.tangent0;
    }

    float4 value1;

    if (ShGridQuality != 3)
    {
        value1 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.y), 0.0), g_sh9[1], blended);
    }
    else
    {
        value1 = input.binormal0;
        blended2 = input.tangent0;
    }

    float4 value2;

    if (ShGridQuality != 3)
    {
        value2 = blended2;
    }
    else
    {
        value2 = input.normal0;
    }

    float product1;

    if (condition3)
    {
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        float2 sum2 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
            + asmDistantIndexTextureSample.xy;
        float sum3 = transformed.z + asmDistantIndexTextureSample.z;
        float4 sum4 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum2.xyxy;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4.xy, sum3);
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4.zw, sum3);

        product1 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, g_asmParams.xy
            * float2(0.0, 0.6) + sum2, sum3) + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;

        if (CloudsShadowMode != 0)
        {
            float2 transformed1 = mul(float4(input.texcoord8.xyz, 1.0), g_cloudsShadowProjMat0).xy;
            float vectorLength = length(sum);
            float product2 = vectorLength
                * (length(float3(g_cloudsShadowProjMat0[0].x, g_cloudsShadowProjMat0[1].x,
                g_cloudsShadowProjMat0[2].x)) * fxo_size_g_cloudsShadowMap0(0u).x / g_viewPort.w);
            float product4 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                float4(transformed1, 0.0, max(log2(product2 * g_cameraPos.w * 10.0), 0.0))).w * g_cloudsShadowParams.x;
            float product3, value3;
            float2 transformed2;

            if (CloudsShadowMode == 2)
            {
                transformed2 = mul(float4(input.texcoord8.xyz, 1.0), g_cloudsShadowProjMat1).xy;

                float vectorLength1 = length(float3(g_cloudsShadowProjMat1[0].x, g_cloudsShadowProjMat1[1].x,
                    g_cloudsShadowProjMat1[2].x));

                product3 = vectorLength * (vectorLength1 * fxo_size_g_cloudsShadowMap1(0u).x / g_viewPort.w)
                    * g_cameraPos.w * 10.0;
            }
            else
            {
                value3 = saturate(product4);
            }

            if (CloudsShadowMode == 2)
            {
                value3 = saturate(product4
                    + tex2Dlod(g_cloudsShadowMap1SmlSampler, float4(transformed2, 0.0, max(log2(product3), 0.0))).w
                    * g_cloudsShadowParams.y);
            }

            product1 *= 1.0 - value3;
        }
    }
    else
    {
        product1 = 0.0;
    }

    float value4 = condition3 ? product1 : 1.0;
    float product5 = value4 * input.texcoord7.y;
    float2 product6 = value4 * input.texcoord6.yz;
    float product9, value18, value16, value17, value15;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        bool condition4 = abs(input.texcoord4.w) < mvEps;
        float4 value5;

        if (condition4)
        {
            value5 = lerp(lightmapsParticleAtlasSample,
                g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw), input.texcoord4.z);
        }
        else
        {
            value5 = 0.0;
        }

        if (!condition4)
        {
            float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
                input.texcoord0.xy);
            float2 product7 = input.texcoord4.w / float2(fxo_size_g_lightmapsParticleAtlas_uint(0u).xy)
                * (primaryParticleAtlasSample.yz * 2.0 - 1.0);
            float2 sum5 = product7 * input.texcoord4.z + input.texcoord1.xy;

            value5 = lerp(g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum5),
                g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw - product7
                * (1.0 - input.texcoord4.z)), input.texcoord4.z);
        }

        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        float2 value6;

        if (condition4)
        {
            value6 = lerp(primaryParticleAtlasSample1.xw,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw).xw, input.texcoord4.z);
        }
        else
        {
            value6 = 0.0;
        }

        if (!condition4)
        {
            float2 product8 = (primaryParticleAtlasSample1.yz * 2.0 - 1.0)
                * (input.texcoord4.w / float2(fxo_size_g_primaryParticleAtlas_uint(0u).xy));
            float2 sum6 = product8 * input.texcoord4.z + input.texcoord0.xy;

            value6 = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum6).xw,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw - product8
                * (1.0 - input.texcoord4.z)).xw, input.texcoord4.z);
        }

        product9 = value6.y * input.color0.w;

        float value7 = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), value5), 0.625), 1.0);
        float sum7 = input.texcoord6.z * value4 - pow(product9, product6.x) + 1.0;
        bool3 condition5 = 0.0 < input.texcoord9;
        float3 product10 = input.texcoord9 * input.texcoord9;
        float2 product11 = (condition5.xy ? value5.xw : value5.yz) * product10.xy;
        float3 product12 = product5
            * (g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition5.z ? value7 : sum7) * product10.z + (product11.y + product11.x))) * 0.5;
        float4 primaryParticleAtlasSample2 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - value6.x), input.texcoord2.w), 0.0);
        float3 product13 = primaryParticleAtlasSample2.w * primaryParticleAtlasSample2.xyz * input.texcoord6.w;

        value18 = product9;
        value16 = (product12.y + max(dot(value1, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x * value7)
            * input.color0.y + product13.y;
        value17 = (product12.z + max(dot(blended2, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x * value7)
            * input.color0.z + product13.z;
        value15 = (product12.x + max(dot(blended1, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x * value7)
            * input.color0.x + product13.x;
    }
    else
    {
        float dotProduct = dot(direction, -g_cameraDir);
        float3 value8;

        if (CloudsShadowMode == 0)
        {
            value8 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
        }
        else
        {
            value8 = normalize(sum);
        }

        float2 sum8 = input.texcoord10.zw + 0.0001;
        float4 blended3 = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy),
            g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw), input.texcoord4.z);
        float4 product14 = blended3 * input.color0;
        float3 product15 = product14.xyz * product14.xyz;
        float dotProduct1 = dot(direction, -g_sunLight.m_dir);
        float product16 = dotProduct1 * -1.0;
        float3 product17 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float product18 = max(dot(value, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x;
        float product19 = max(dot(value2, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x;
        float value9;

        if (ShGridQuality != 3)
        {
            value9 = product18;
        }
        else
        {
            value9 = product19;
            product19 = product18;
        }

        float3 product20 = (saturate(dotProduct1) * product5
            + (product6.x * (1.0 - pow(saturate(product16), input.texcoord7.z + 0.0001)) + product6.y)) * product17;
        float sum9 = product20.x + value9 + input.texcoord6.w;
        float sum10 = product20.y + max(dot(value1, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x
            + input.texcoord6.w;
        float sum11 = product20.z + product19 + input.texcoord6.w;
        float power = pow(saturate(dot(normalize(g_cameraDir * (dotProduct * 2.0) + direction), -g_sunLight.m_dir)),
            sum8.x);
        float factor1 = saturate(input.texcoord10.x - blended3.w);
        float3 product27 = value4 * (pow(saturate(dot(value8, -g_sunLight.m_dir)), sum8.y) * input.texcoord10.y)
            * (power * factor1) * product17;

        if (EnableClusteredShading)
        {
            float3 transformed3 = mul(float4(input.texcoord8.xyz, 1.0), g_jitteredViewProjMat).xyw;
            float2 sum12 = transformed3.xy / transformed3.z * float2(0.5, -0.5) + 0.5;
            float sum13 = input.texcoord5.w * 0.06 + 1.0;
            uint4 localLightsFrustumSample = g_localLightsFrustum.Load(int4(int2(sum12 * g_clusterUVSize.xy),
                int(uint(log2(sum13) * 3.2295854)), 0));
            uint value10 = localLightsFrustumSample.x & 0x3ffffu;
            uint value11 = localLightsFrustumSample.x >> 18u & 127u;
            uint value12 = localLightsFrustumSample.x >> 25u;
            uint index = 0u;
            float3 value13 = 0.0;

            [loop]
            while (index < value11)
            {
                uint lightIndexList = g_lightIndexList[value10 + index];
                float3 sum14 = g_globalOmniLights[lightIndexList].position.xyz - input.texcoord8.xyz;
                float vectorLength2 = length(sum14);
                float3 direction1 = normalize(sum14);
                float colour = g_globalOmniLights[lightIndexList].colour.w;
                float product21 = 0.6666667 * colour;
                float ratio = 1.0 / dot(sum14, sum14);
                float position = g_globalOmniLights[lightIndexList].position.w;
                float sum15 = position * vectorLength2 - position * colour;

                index += 1u;
                value13 += saturate(vectorLength2 < product21 ? ratio : sum15) * max(dot(direction, direction1), 0.0)
                    * g_globalOmniLights[lightIndexList].colour.xyz;
            }

            uint value14 = value10 + value11;

            [loop]
            for (uint index1 = 0u; index1 < value12; index1++)
            {
                uint lightIndexList1 = g_lightIndexList[value14 + index1];
                float3 sum16 = g_globalSpotLights[lightIndexList1].position.xyz - input.texcoord8.xyz;
                float dotProduct2 = dot(sum16, sum16);
                float vectorLength3 = length(sum16);
                float3 direction2 = normalize(sum16);
                float3 orientation = g_globalSpotLights[lightIndexList1].orientation.xyz;
                float2 product22 = 0.0 * orientation.yz;
                float2 product23 = orientation.xz * 0.0;
                float orientation1 = g_globalSpotLights[lightIndexList1].orientation.w;
                float product24 = orientation1 * 0.0;
                float sum17 = product24 + (product23.y - orientation.x);
                float sum18 = orientation1 + (product23.x - product22.x);
                float sum19 = product24 + (orientation.y - product22.y);
                float product25 = sum18 * orientation.x;
                float product26 = sum19 * orientation.y;
                float sum20 = orientation.y * sum18 - sum17 * orientation.z;
                float attenuation = g_globalSpotLights[lightIndexList1].attenuation.y;
                float attenuation1 = g_globalSpotLights[lightIndexList1].attenuation.x;
                float factor = saturate(vectorLength3 < 0.6666667 * attenuation ? 1.0 / dotProduct2 : attenuation1
                    * vectorLength3 - attenuation * attenuation1);
                float attenuation2 = g_globalSpotLights[lightIndexList1].attenuation.z;
                float sum21 = dot(float3(-(sum20 * 2.0 + 0.0), -((orientation.z * sum19 - product25) * 2.0 + 0.0),
                    -((orientation.x * sum17 - product26) * 2.0 + 1.0)), direction2) - attenuation2;
                float sum22 = 1.0 - attenuation2;

                value13 += factor * saturate(sum21 / sum22) * max(dot(direction, direction2), 0.0)
                    * g_globalSpotLights[lightIndexList1].colour.xyz;
            }

            sum9 += value13.x;
            sum10 += value13.y;
            sum11 += value13.z;
        }

        if (!IsScreenSpace && ParticleTransparencyMode == 0)
        {
            product9 = blended3.w;
        }

        value18 = product14.w;
        value16 = (product27.y + sum10) * product15.y;
        value17 = (product27.z + sum11) * product15.z;
        value15 = (product27.x + sum9) * product15.x;
    }

    float product28 = saturate(input.texcoord8.w) * value18;
    float factor2;

    if (ParticleTransparencyMode == 0)
    {
        if (product28 < 0.006)
        {
            discard;
        }

        if (!IsScreenSpace)
        {
            if (OffscreenMode == 1)
            {
                if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
                {
                    if (-1 != 0)
                    {
                        discard;
                    }
                }
            }

            float sum23 = (1.0 - product9) * input.texcoord7.w + input.texcoord5.w;
            float sum24 = input.texcoord7.w * 2.0;
            float2 product29 = input.sv_position0.xy * g_screen.zw;

            product28 *= saturate(rcp(sum24)
                * (tex2Dlod(g_hierarchicalZMapSampler, float4(product29, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x
                * g_farNearPlane.x - sum23));
        }

        factor2 = saturate(product28 * input.texcoord4.x);
    }
    else if (product28 < input.texcoord4.y)
    {
        discard;
    }

    if (!IsScreenSpace)
    {
        float3 value19;

        if (ParticleTransparencyMode == 0)
        {
            value15 *= product28;
            value16 *= product28;
            value17 *= product28;
            value19 = factor2 * input.texcoord3.xyz;
        }
        else
        {
            value19 = input.texcoord3.xyz;
        }

        output.sv_target0.xyz = float3(value15 * input.texcoord3.w + value19.x, value16 * input.texcoord3.w
            + value19.y, value17 * input.texcoord3.w + value19.z);
    }
    else if (ParticleTransparencyMode == 0)
    {
        output.sv_target0.xyz = float3(value15 * product28, value16 * product28, value17 * product28);
    }
    else
    {
        output.sv_target0.xyz = float3(value15, value16, value17);
    }

    if (ParticleTransparencyMode == 1)
    {
        output.sv_target0.w = product28;
    }
    else
    {
        output.sv_target0.w = factor2;
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product28;
    }
    else
    {
        output.sv_target1 = factor2;
    }

    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT input, uniform int CloudsShadowMode, uniform bool IsScreenSpace,
    uniform int OffscreenMode, uniform int ParticleTransparencyMode, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float3 direction = normalize(input.texcoord5.xyz);
    bool condition3 = 0.0 < g_asmParams.x;
    float3 sum;

    if (CloudsShadowMode != 0)
    {
        sum = input.texcoord8.xyz - g_cameraPos.xyz;
    }

    float blended;
    float2 sum1;
    float4 product, blended1, blended2;

    if (ShGridQuality != 3)
    {
        sum1 = input.texcoord8.xz * g_shGridSize.zw - g_shGridSize.xy;
        product = 1.0 / fxo_size_g_shGrid3D(0u).z * float4(0.5, 1.5, 2.5, 6.5);

        float4 shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.w), 0.0);
        bool2 condition = sum1 < 0.0;
        bool2 condition1 = 1.0 < sum1;
        bool condition2 = condition1.y || condition1.x;

        blended = lerp(saturate((input.texcoord8.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition2 || condition.y
            || condition.x ? 1.0 : 0.0);
        blended1 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.x), 0.0), g_sh9[0], blended);
        blended2 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.z), 0.0), g_sh9[2], blended);
    }
    else
    {
        blended1 = input.normal0;
    }

    float4 value;

    if (ShGridQuality != 3)
    {
        value = blended1;
    }
    else
    {
        value = input.tangent0;
    }

    float4 value1;

    if (ShGridQuality != 3)
    {
        value1 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum1, product.y), 0.0), g_sh9[1], blended);
    }
    else
    {
        value1 = input.binormal0;
        blended2 = input.tangent0;
    }

    float4 value2;

    if (ShGridQuality != 3)
    {
        value2 = blended2;
    }
    else
    {
        value2 = input.normal0;
    }

    float product1;

    if (condition3)
    {
        float3 transformed = mul(float4(input.texcoord8.xyz, 1.0), g_asmDistantIndexTexMat).xyz;
        float4 asmDistantIndexTextureSample = tex2Dlod(g_asmDistantIndexSampler, float4(transformed.xy, 0.0, 0.0));
        float2 sum2 = floor(abs(asmDistantIndexTextureSample.w)) * g_asmParams.xy * transformed.xy
            + asmDistantIndexTextureSample.xy;
        float sum3 = transformed.z + asmDistantIndexTextureSample.z;
        float4 sum4 = g_asmParams.xyxy * float4(-0.6, -0.6, 0.6, 0.0) + sum2.xyxy;
        float asmDepthAtlasTextureSample = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4.xy, sum3);
        float asmDepthAtlasTextureSample1 = g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, sum4.zw, sum3);

        product1 = (g_asmDepthAtlasTexture.SampleCmpLevelZero(SS_ASMDEPTHATLASSAMPLERLINEAR_shared, g_asmParams.xy
            * float2(0.0, 0.6) + sum2, sum3) + (asmDepthAtlasTextureSample1 + asmDepthAtlasTextureSample)) * 0.33333334;

        if (CloudsShadowMode != 0)
        {
            float2 transformed1 = mul(float4(input.texcoord8.xyz, 1.0), g_cloudsShadowProjMat0).xy;
            float vectorLength = length(sum);
            float product2 = vectorLength
                * (length(float3(g_cloudsShadowProjMat0[0].x, g_cloudsShadowProjMat0[1].x,
                g_cloudsShadowProjMat0[2].x)) * fxo_size_g_cloudsShadowMap0(0u).x / g_viewPort.w);
            float product4 = tex2Dlod(g_cloudsShadowMap0SmlSampler,
                float4(transformed1, 0.0, max(log2(product2 * g_cameraPos.w * 10.0), 0.0))).w * g_cloudsShadowParams.x;
            float product3, value3;
            float2 transformed2;

            if (CloudsShadowMode == 2)
            {
                transformed2 = mul(float4(input.texcoord8.xyz, 1.0), g_cloudsShadowProjMat1).xy;

                float vectorLength1 = length(float3(g_cloudsShadowProjMat1[0].x, g_cloudsShadowProjMat1[1].x,
                    g_cloudsShadowProjMat1[2].x));

                product3 = vectorLength * (vectorLength1 * fxo_size_g_cloudsShadowMap1(0u).x / g_viewPort.w)
                    * g_cameraPos.w * 10.0;
            }
            else
            {
                value3 = saturate(product4);
            }

            if (CloudsShadowMode == 2)
            {
                value3 = saturate(product4
                    + tex2Dlod(g_cloudsShadowMap1SmlSampler, float4(transformed2, 0.0, max(log2(product3), 0.0))).w
                    * g_cloudsShadowParams.y);
            }

            product1 *= 1.0 - value3;
        }
    }
    else
    {
        product1 = 0.0;
    }

    float value4 = condition3 ? product1 : 1.0;
    float product5 = value4 * input.texcoord7.y;
    float2 product6 = value4 * input.texcoord6.yz;
    float product9, value13, value11, value12, value10;

    if (0.0 < input.texcoord2.x)
    {
        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        bool condition4 = abs(input.texcoord4.w) < mvEps;
        float4 value5;

        if (condition4)
        {
            value5 = lerp(lightmapsParticleAtlasSample,
                g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw), input.texcoord4.z);
        }
        else
        {
            value5 = 0.0;
        }

        if (!condition4)
        {
            float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
                input.texcoord0.xy);
            float2 product7 = input.texcoord4.w / float2(fxo_size_g_lightmapsParticleAtlas_uint(0u).xy)
                * (primaryParticleAtlasSample.yz * 2.0 - 1.0);
            float2 sum5 = product7 * input.texcoord4.z + input.texcoord1.xy;

            value5 = lerp(g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum5),
                g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw - product7
                * (1.0 - input.texcoord4.z)), input.texcoord4.z);
        }

        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        float2 value6;

        if (condition4)
        {
            value6 = lerp(primaryParticleAtlasSample1.xw,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw).xw, input.texcoord4.z);
        }
        else
        {
            value6 = 0.0;
        }

        if (!condition4)
        {
            float2 product8 = (primaryParticleAtlasSample1.yz * 2.0 - 1.0)
                * (input.texcoord4.w / float2(fxo_size_g_primaryParticleAtlas_uint(0u).xy));
            float2 sum6 = product8 * input.texcoord4.z + input.texcoord0.xy;

            value6 = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum6).xw,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw - product8
                * (1.0 - input.texcoord4.z)).xw, input.texcoord4.z);
        }

        product9 = value6.y * input.color0.w;

        float value7 = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), value5), 0.625), 1.0);
        float sum7 = input.texcoord6.z * value4 - pow(product9, product6.x) + 1.0;
        bool3 condition5 = 0.0 < input.texcoord9;
        float3 product10 = input.texcoord9 * input.texcoord9;
        float2 product11 = (condition5.xy ? value5.xw : value5.yz) * product10.xy;
        float3 product12 = product5
            * (g_HDRParams.y * g_sunLight.m_color.xyz
            * saturate((condition5.z ? value7 : sum7) * product10.z + (product11.y + product11.x))) * 0.5;
        float4 primaryParticleAtlasSample2 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - value6.x), input.texcoord2.w), 0.0);
        float3 product13 = primaryParticleAtlasSample2.w * primaryParticleAtlasSample2.xyz * input.texcoord6.w;

        value13 = product9;
        value11 = (product12.y + max(dot(value1, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x * value7)
            * input.color0.y + product13.y;
        value12 = (product12.z + max(dot(blended2, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x * value7)
            * input.color0.z + product13.z;
        value10 = (product12.x + max(dot(blended1, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x * value7)
            * input.color0.x + product13.x;
    }
    else
    {
        float dotProduct = dot(direction, -g_cameraDir);
        float3 value8;

        if (CloudsShadowMode == 0)
        {
            value8 = normalize(input.texcoord8.xyz - g_cameraPos.xyz);
        }
        else
        {
            value8 = normalize(sum);
        }

        float2 sum8 = input.texcoord10.zw + 0.0001;
        float4 blended3 = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy),
            g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw), input.texcoord4.z);
        float4 product14 = blended3 * input.color0;
        float3 product15 = product14.xyz * product14.xyz;
        float dotProduct1 = dot(direction, -g_sunLight.m_dir);
        float product16 = dotProduct1 * -1.0;
        float3 product17 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float product18 = max(dot(value, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x;
        float product19 = max(dot(value2, float4(1.0, direction.yzx)), 0.0001) * input.texcoord6.x;
        float value9;

        if (ShGridQuality != 3)
        {
            value9 = product18;
        }
        else
        {
            value9 = product19;
            product19 = product18;
        }

        float3 product20 = (saturate(dotProduct1) * product5
            + (product6.x * (1.0 - pow(saturate(product16), input.texcoord7.z + 0.0001)) + product6.y)) * product17;
        float power = pow(saturate(dot(normalize(g_cameraDir * (dotProduct * 2.0) + direction), -g_sunLight.m_dir)),
            sum8.x);
        float factor = saturate(input.texcoord10.x - blended3.w);
        float3 product21 = value4 * (pow(saturate(dot(value8, -g_sunLight.m_dir)), sum8.y) * input.texcoord10.y)
            * (power * factor) * product17;

        if (!IsScreenSpace && ParticleTransparencyMode == 0)
        {
            product9 = blended3.w;
        }

        value13 = product14.w;
        value11 = (product21.y + (product20.y + max(dot(value1, float4(1.0, direction.yzx)), 0.0001)
            * input.texcoord6.x + input.texcoord6.w)) * product15.y;
        value12 = (product21.z + (product20.z + product19 + input.texcoord6.w)) * product15.z;
        value10 = (product21.x + (product20.x + value9 + input.texcoord6.w)) * product15.x;
    }

    float product22 = saturate(input.texcoord8.w) * value13;
    float factor1;

    if (ParticleTransparencyMode == 0)
    {
        if (product22 < 0.006)
        {
            discard;
        }

        if (!IsScreenSpace)
        {
            if (OffscreenMode == 1)
            {
                if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
                {
                    if (-1 != 0)
                    {
                        discard;
                    }
                }
            }

            float sum9 = (1.0 - product9) * input.texcoord7.w + input.texcoord5.w;
            float sum10 = input.texcoord7.w * 2.0;
            float2 product23 = input.sv_position0.xy * g_screen.zw;

            product22 *= saturate(1.0 / sum10
                * (tex2Dlod(g_hierarchicalZMapSampler, float4(product23, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x
                * g_farNearPlane.x - sum9));
        }

        factor1 = saturate(product22 * input.texcoord4.x);
    }
    else if (product22 < input.texcoord4.y)
    {
        discard;
    }

    if (!IsScreenSpace)
    {
        float3 value14;

        if (ParticleTransparencyMode == 0)
        {
            value10 *= product22;
            value11 *= product22;
            value12 *= product22;
            value14 = factor1 * input.texcoord3.xyz;
        }
        else
        {
            value14 = input.texcoord3.xyz;
        }

        output.sv_target0.xyz = float3(value10 * input.texcoord3.w + value14.x, value11 * input.texcoord3.w
            + value14.y, value12 * input.texcoord3.w + value14.z);
    }
    else if (ParticleTransparencyMode == 0)
    {
        output.sv_target0.xyz = float3(value10 * product22, value11 * product22, value12 * product22);
    }
    else
    {
        output.sv_target0.xyz = float3(value10, value11, value12);
    }

    if (ParticleTransparencyMode == 1)
    {
        output.sv_target0.w = product22;
    }
    else
    {
        output.sv_target0.w = factor1;
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product22;
    }
    else
    {
        output.sv_target1 = factor1;
    }

    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT input, uniform bool IsScreenSpace, uniform int OffscreenMode,
    uniform int ParticleQuality, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float sum6;
    float2 product18;
    float3 direction;

    if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
    {
        direction = normalize(input.texcoord5.xyz);

        if (!IsScreenSpace && ParticleTransparencyMode == 0)
        {
            sum6 = input.texcoord7.w * 2.0;
            product18 = input.sv_position0.xy * g_screen.zw;
        }
    }

    float product2, value9, product15, product16, product14;

    if (0.0 < input.texcoord2.x)
    {
        float value;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value = input.normal0.x;
        }
        else
        {
            value = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value1;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value1 = input.binormal0.x;
        }
        else
        {
            value1 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float value2;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value2 = input.tangent0.x;
        }
        else
        {
            value2 = dot(input.tangent0, float4(1.0, direction.yzx));
        }

        float4 lightmapsParticleAtlasSample = g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
            input.texcoord1.xy);
        float4 primaryParticleAtlasSample1 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        bool3 condition1 = 0.0 < input.texcoord9;
        float3 product3 = input.texcoord9 * input.texcoord9;
        float3 product5 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float2 primaryParticleAtlasXw;
        float4 lightmapsParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            bool condition = abs(input.texcoord4.w) < mvEps;

            if (condition)
            {
                lightmapsParticleAtlasXyzw = lerp(lightmapsParticleAtlasSample,
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw), input.texcoord4.z);
            }
            else
            {
                lightmapsParticleAtlasXyzw = 0.0;
            }

            if (!condition)
            {
                float4 primaryParticleAtlasSample = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared,
                    input.texcoord0.xy);
                float2 product = input.texcoord4.w / float2(fxo_size_g_lightmapsParticleAtlas_uint(0u).xy)
                    * (primaryParticleAtlasSample.yz * 2.0 - 1.0);
                float2 sum = product * input.texcoord4.z + input.texcoord1.xy;

                lightmapsParticleAtlasXyzw = lerp(g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum),
                    g_lightmapsParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord1.zw - product
                    * (1.0 - input.texcoord4.z)), input.texcoord4.z);
            }

            if (condition)
            {
                primaryParticleAtlasXw = lerp(primaryParticleAtlasSample1.xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw).xw, input.texcoord4.z);
            }
            else
            {
                primaryParticleAtlasXw = 0.0;
            }

            if (!condition)
            {
                float2 product1 = (primaryParticleAtlasSample1.yz * 2.0 - 1.0)
                    * (input.texcoord4.w / float2(fxo_size_g_primaryParticleAtlas_uint(0u).xy));
                float2 sum1 = product1 * input.texcoord4.z + input.texcoord0.xy;

                primaryParticleAtlasXw = lerp(g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, sum1).xw,
                    g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw - product1
                    * (1.0 - input.texcoord4.z)).xw, input.texcoord4.z);
            }
        }
        else
        {
            lightmapsParticleAtlasXyzw = lightmapsParticleAtlasSample;
            primaryParticleAtlasXw = primaryParticleAtlasSample1.xw;
        }

        product2 = primaryParticleAtlasXw.y * input.color0.w;

        float value3 = min(pow(dot(float4(0.25, 0.25, 0.25, 0.25), lightmapsParticleAtlasXyzw), 0.625), 1.0);
        float sum2 = ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1
            && (IsScreenSpace || OffscreenMode != 2 || ParticleTransparencyMode == 0)) ? input.texcoord6.z : 1.0)
            - pow(product2, input.texcoord6.y);
        float2 value4;

        if (ParticleQuality == 5 || ParticleQuality == 0)
        {
            value4 = condition1.xy ? lightmapsParticleAtlasSample.xw : lightmapsParticleAtlasSample.yz;
        }
        else
        {
            value4 = condition1.xy ? lightmapsParticleAtlasXyzw.xw : lightmapsParticleAtlasXyzw.yz;
        }

        float2 product4 = value4 * product3.xy;
        float3 product6 = product5
            * saturate((condition1.z ? value3 : sum2
            + ((ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1
            && (IsScreenSpace || OffscreenMode != 2 || ParticleTransparencyMode == 0)) ? 1.0 : input.texcoord6.z))
            * product3.z + (product4.y + product4.x)) * input.texcoord7.y * 0.5;
        float4 primaryParticleAtlasSample2 = g_primaryParticleAtlas.SampleLevel(SS_ATLAS_SAMPLER_shared,
            float2(lerp(input.texcoord2.y, input.texcoord2.z, 1.0 - primaryParticleAtlasXw.x), input.texcoord2.w), 0.0);
        float3 product7 = primaryParticleAtlasSample2.w * primaryParticleAtlasSample2.xyz * input.texcoord6.w;

        value9 = product2;
        product15 = (product6.y + max(value1, 0.0001) * input.texcoord6.x * value3) * input.color0.y + product7.y;
        product16 = (product6.z + max(value2, 0.0001) * input.texcoord6.x * value3) * input.color0.z + product7.z;
        product14 = (product6.x + max(value, 0.0001) * input.texcoord6.x * value3) * input.color0.x + product7.x;
    }
    else
    {
        float4 primaryParticleAtlasSample3 = g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.xy);
        float3 product11 = g_HDRParams.y * g_sunLight.m_color.xyz;
        float value6;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value6 = input.normal0.x;
        }
        else
        {
            value6 = dot(input.normal0, float4(1.0, direction.yzx));
        }

        float value7;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value7 = input.binormal0.x;
        }
        else
        {
            value7 = dot(input.binormal0, float4(1.0, direction.yzx));
        }

        float dotProduct2, value8;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value8 = input.tangent0.x;
        }
        else
        {
            value8 = dot(input.tangent0, float4(1.0, direction.yzx));

            if (ParticleQuality == 4)
            {
                float dotProduct = dot(direction, -g_cameraDir);

                dotProduct2 = dot(normalize(g_cameraDir * (dotProduct * 2.0) + direction), -g_sunLight.m_dir);
            }
        }

        float dotProduct1, product10;
        float3 product13;
        float4 primaryParticleAtlasXyzw;

        if (ParticleQuality == 1 || ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
        {
            primaryParticleAtlasXyzw = lerp(primaryParticleAtlasSample3,
                g_primaryParticleAtlas.Sample(SS_ATLAS_SAMPLER_shared, input.texcoord0.zw), input.texcoord4.z);

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                dotProduct1 = dot(direction, -g_sunLight.m_dir);
                product10 = dotProduct1 * -1.0;

                if (ParticleQuality == 4)
                {
                    product13 = pow(saturate(dotProduct2), input.texcoord10.z + 0.0001)
                        * saturate(input.texcoord10.x - primaryParticleAtlasXyzw.w) * input.texcoord10.y * product11;
                }
            }
        }
        else
        {
            primaryParticleAtlasXyzw = primaryParticleAtlasSample3;
        }

        float4 product8 = primaryParticleAtlasXyzw * input.color0;
        float3 product9 = product8.xyz * product8.xyz;
        float value5;

        if (ParticleQuality == 5 || ParticleQuality == 0 || ParticleQuality == 1)
        {
            value5 = input.texcoord6.z + input.texcoord6.y;
        }
        else
        {
            value5 = saturate(dotProduct1) * input.texcoord7.y
                + (input.texcoord6.y * (1.0 - pow(saturate(product10), input.texcoord7.z + 0.0001))
                + input.texcoord6.z);
        }

        float3 product12 = value5 * product11;
        float sum3 = product12.x + max(value6, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum4 = product12.y + max(value7, 0.0001) * input.texcoord6.x + input.texcoord6.w;
        float sum5 = product12.z + max(value8, 0.0001) * input.texcoord6.x + input.texcoord6.w;

        if (ParticleQuality == 4)
        {
            sum3 += product13.x;
            sum4 += product13.y;
            sum5 += product13.z;

            if (!IsScreenSpace && ParticleTransparencyMode == 0)
            {
                product2 = primaryParticleAtlasXyzw.w;
            }
        }

        value9 = product8.w;
        product15 = product9.y * sum4;
        product16 = product9.z * sum5;
        product14 = product9.x * sum3;
    }

    float product17 = saturate(input.texcoord8.w) * value9;

    if (ParticleTransparencyMode == 0)
    {
        if (product17 < 0.006)
        {
            discard;
        }

        if (!IsScreenSpace && OffscreenMode == 1)
        {
            if (0.5 < tex2Dlod(g_particlesScalerRTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x)
            {
                if (-1 != 0)
                {
                    discard;
                }
            }
        }
    }
    else if (product17 < input.texcoord4.y)
    {
        discard;
    }

    float factor;
    float3 value11;

    if (ParticleTransparencyMode == 0)
    {
        if (!IsScreenSpace)
        {
            float value10;

            if (ParticleQuality == 2 || ParticleQuality == 3)
            {
                value10 = input.texcoord5.w;
            }
            else if (ParticleQuality == 4)
            {
                value10 = (1.0 - product2) * input.texcoord7.w + input.texcoord5.w;
            }

            if (ParticleQuality == 2 || ParticleQuality == 3 || ParticleQuality == 4)
            {
                product17 *= saturate(1.0 / sum6
                    * (tex2Dlod(g_hierarchicalZMapSampler, float4(product18, 0.0, OffscreenMode != 1 ? 0.0 : 1.0)).x
                    * g_farNearPlane.x - value10));
            }
        }

        product14 *= product17;
        product15 *= product17;
        product16 *= product17;
        factor = saturate(product17 * input.texcoord4.x);

        if (!IsScreenSpace && ParticleQuality != 5)
        {
            value11 = factor * input.texcoord3.xyz;
        }
    }
    else if (!IsScreenSpace && ParticleQuality != 5)
    {
        value11 = input.texcoord3.xyz;
    }

    if (!IsScreenSpace && ParticleQuality != 5)
    {
        output.sv_target0.xyz = float3(product14 * input.texcoord3.w + value11.x, product15 * input.texcoord3.w
            + value11.y, product16 * input.texcoord3.w + value11.z);
    }
    else
    {
        output.sv_target0.xyz = float3(product14, product15, product16);
    }

    if (ParticleTransparencyMode == 1)
    {
        output.sv_target0.w = product17;
    }
    else
    {
        output.sv_target0.w = factor;
    }

    if (OffscreenMode != 1 || ParticleTransparencyMode == 1)
    {
        output.sv_target1 = product17;
    }
    else
    {
        output.sv_target1 = factor;
    }

    return output;
}

technique DebugInstanced
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_isScreenSpace, g_offscreenMode, g_particleQuality, g_tracer);
        PixelShader = compile ps_5 fxo_entry1(g_enableClusteredShading, g_isScreenSpace, g_offscreenMode, g_particleDebugMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedUltraWithShadows
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_isScreenSpace, g_offscreenMode, g_tracer);
        PixelShader = compile ps_4_0 fxo_entry3(g_enableClusteredShading, g_isScreenSpace, g_offscreenMode, g_particleDebugMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedUltraWithShadowsWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_5 fxo_entry4(g_isScreenSpace, g_offscreenMode, g_tracer);
        PixelShader = compile ps_5 fxo_entry5(g_isScreenSpace, g_offscreenMode, g_particleDebugMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 0) ? ZERO : INV_DEST_ALPHA;
            DestBlendAlpha = (g_offscreenMode == 0) ? INV_SRC_ALPHA : ONE;
            BlendOpAlpha = ADD;
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry0(g_isScreenSpace, g_offscreenMode, g_particleQuality, g_tracer);
        PixelShader = compile ps_4_0 fxo_entry6(g_enableClusteredShading, g_isScreenSpace, g_offscreenMode, g_particleDebugMode, g_particleTransparencyMode);
    }
}

technique RenderInstanced
{
    pass P0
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
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry7(g_isScreenSpace, g_offscreenMode, g_particleQuality, g_shGridQuality, g_tracer);
        PixelShader = compile ps_5 fxo_entry8(g_enableClusteredShading, g_isScreenSpace, g_offscreenMode, g_particleQuality, g_particleTransparencyMode);
    }
}

technique RenderInstancedUltraWithShadows
{
    pass P0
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
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_5 fxo_entry4(g_isScreenSpace, g_offscreenMode, g_tracer);
        PixelShader = compile ps_5 fxo_entry9(g_cloudsShadowMode, g_enableClusteredShading, g_isScreenSpace, g_offscreenMode, g_particleTransparencyMode, g_shGridQuality);
    }
}

technique RenderInstancedUltraWithShadowsWithoutClustered
{
    pass P0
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
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry2(g_isScreenSpace, g_offscreenMode, g_tracer);
        PixelShader = compile ps_4_0 fxo_entry10(g_cloudsShadowMode, g_isScreenSpace, g_offscreenMode, g_particleTransparencyMode, g_shGridQuality);
    }
}

technique RenderInstancedWithoutClustered
{
    pass P0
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
            DepthAccess = (g_isScreenSpace) ? NONE : READ;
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
        VertexShader = compile vs_4_0 fxo_entry7(g_isScreenSpace, g_offscreenMode, g_particleQuality, g_shGridQuality, g_tracer);
        PixelShader = compile ps_4_0 fxo_entry11(g_isScreenSpace, g_offscreenMode, g_particleQuality, g_particleTransparencyMode);
    }
}

