// Decompiled by fxopack.

struct fxo_geometry_input_2 { float4 field0 : SV_Position0; float3 field1 : TEXCOORD0; float3 field2 : NORMAL0; float2 field3 : TEXCOORD1; };
struct fxo_geometry_output_2 { float4 field0 : SV_Position0; float3 field1 : TEXCOORD0; float3 field2 : NORMAL0; float2 field3 : TEXCOORD1; };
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

ubuffer GPUParticlesPerSystem
{
    uint g_particleStride;
    uint g_systemGpuId;
    uint g_particleBufferCapacity;
    bool g_physicalBaseEffect;
    uint4x4 g_fieldOffsets;
};

ubuffer GPUParticlesPerFrame
{
    float g_particleSpeedFactor;
    float g_particleTime;
    float g_particleDeltaTime;
    uint g_physicsSimulationCount;
    float g_physicsAccumulatedDeltaTime;
    float g_physicsTickTime;
    bool g_sniperMode;
    float g_gpuParticlesPerFramepadding1;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
uint g_meshSamplesCapacity;
uint g_numStructs;
float g_dissolveFactor < bool exposed = true; string name = "Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 2, 0.01, 2}; >;
float g_dissolveEdgeThreshold < bool exposed = true; string name = "Edge Width"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 0.1;
float g_dissolveUV1OffsetX < bool exposed = true; string name = "UV1 Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV1OffsetY < bool exposed = true; string name = "UV1 Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV2OffsetX < bool exposed = true; string name = "UV2 Offset X"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float g_dissolveUV2OffsetY < bool exposed = true; string name = "UV2 Offset Y"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {-2, 2, 0.01, 2}; >;
float4 g_dissolveEdgeColor < bool exposed = true; string name = "Edge Color"; string groupName = "Dissolve"; string control = "ColorPicker"; > = float4(1.0, 1.0, 1.0, 1.0);
float g_dissolveEdgeColorIntensity < bool exposed = true; string name = "Edge Color Intensity"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
bool g_edgeGradient < bool exposed = true; string name = "Edge Gradient"; string groupName = "Dissolve"; >;
bool g_MultiplyBlend < bool exposed = true; string name = "Use multiply blending"; string groupName = "Dissolve"; >;
bool g_use2ndNoiseMap < bool exposed = true; string name = "Use 2nd Noise map"; string groupName = "Dissolve"; >;
float g_dissolveMapScale < bool exposed = true; string name = "UV Dissolve Details Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
float g_dissolveMapScaleUV2 < bool exposed = true; string name = "UV2 Dissolve Regions Map Scale"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
float g_maskThreshold < bool exposed = true; string groupName = "Material.Mask"; string name = "Mask threshold"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; bool trackProperty = true; > = 0.5;
float g_triangleScale < bool exposed = true; string groupName = "Material"; string name = "Triangle scale"; bool trackProperty = true; > = 1.0;
bool g_useSecondUVSet < bool exposed = true; string groupName = "Material"; string name = "Use second UV set"; string control = "CheckBox"; bool trackProperty = true; >;
float g_lifeTimeParticle < bool exposed = true; string name = "Lifetime particle[0-1]"; string groupName = "Material"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; >;
bool g_useDualUV < bool exposed = true; string name = "Use Dual UV"; string groupName = "Dissolve"; >;
bool g_useUV1likeUV2 < bool exposed = true; string name = "Use UV1 like UV2"; string desc = "If model don't have second UV channel use this"; string groupName = "Dissolve"; >;
bool g_useLifetimeForDissolve < bool exposed = true; string groupName = "Dissolve"; string name = "Use lifetime particle for animation"; string control = "CheckBox"; > = true;
bool g_useLifetimeUVOffsetForDissolve < bool exposed = true; string groupName = "Dissolve"; string name = "UV Offset animation"; string control = "CheckBox"; >;
float g_additionalStageDissolveFactor < bool exposed = true; string name = "Additioanl animation stage Dissolve Factor"; string groupName = "Dissolve"; string control = "Slider"; float4 range = {0, 10, 0.1, 2}; >;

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
selection bool g_useMaskTexture < bool exposed = true; string groupName = "Material.Mask"; string name = "Use Mask"; bool trackProperty = true; > = false : [true, false];
selection bool g_useAlbedoTexture < bool exposed = false; string groupName = "Material"; string name = "Sample Albedo"; > = false : [true, false];
selection bool g_useMaskDissolve < bool exposed = true; string groupName = "Material"; string name = "use Mask Dissolve"; string control = "CheckBox"; > = false : [true, false];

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
ByteAddressBuffer g_maxMeshSamplesCounterStatic;
ByteAddressBuffer g_meshSamplesCounterStatic;
StructuredBuffer g_meshSamplesStatic;
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture2D g_dissolveDetailMap < bool exposed = true; string name = "Dissolve Details Map"; string groupName = "Dissolve"; >;
Texture2D g_dissolveRegionsMap < bool exposed = true; string name = "Dissolve Regions Map"; string groupName = "Dissolve"; >;
Texture2D g_albedo < bool exposed = true; string groupName = "Material"; string name = "Albedo map"; >;
Texture2D g_mask < bool exposed = true; string groupName = "Material.Mask"; string name = "Mask map"; bool trackProperty = true; >;
RWByteAddressBuffer g_maxMeshSamplesCounter;
RWByteAddressBuffer g_meshSamplesCounter;
struct fxo_structured_element_32 { uint words[8]; };
RWStructuredBuffer<fxo_structured_element_32> g_meshSamples;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWByteAddressBuffer g_targetToClean;

SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler AlbedoSampler = sampler_state
{
    Texture = g_albedo;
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

sampler MaskSampler = sampler_state
{
    Texture = g_mask;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float3 normal0 : NORMAL0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xyz, 1.0);
    output.texcoord0 = input.position0.xyz;
    output.normal0 = float3(float(input.normal0 & 255u) * 0.007874016 - 1.0,
        float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0);
    output.texcoord1 = input.texcoord0;

    return output;
}

void fxo_entry1(VS_OUTPUT input, uniform bool UseAlbedoTexture, uniform bool UseMaskDissolve,
    uniform bool UseMaskTexture)
{
    uint value = uint(input.texcoord0.y * 4096.0 + (g_time.x * 128000.0 + input.texcoord0.x * 2048.0)) * 0x2c9277b5u
        + 0xac564b05u;
    uint value1 = (value ^ value >> (value >> 28u) + 4u) * 0x108ef2d9u;
    uint value2 = ((value1 ^ value1 >> 22u) >> 9u) + 0x3f800000u;

    if (float(g_meshSamplesCapacity) / float(g_maxMeshSamplesCounterStatic.Load(0u)) < asfloat(value2) - 1.0)
    {
        discard;
    }

    float2 direction = normalize(input.normal0).xy;
    float4 albedoSample;

    if (UseAlbedoTexture)
    {
        albedoSample = tex2Dlod(AlbedoSampler, float4(input.texcoord1, 0.0, 0.0));
    }

    float3 albedoXyz;

    if (UseMaskDissolve && UseMaskTexture)
    {
        float value3 = g_useLifetimeUVOffsetForDissolve ? g_dissolveUV1OffsetX * g_lifeTimeParticle
            : g_dissolveUV1OffsetX;
        float value4 = g_useLifetimeUVOffsetForDissolve ? g_dissolveUV1OffsetY * g_lifeTimeParticle
            : g_dissolveUV1OffsetY;
        float value5 = g_useLifetimeForDissolve ? g_dissolveFactor * g_lifeTimeParticle
            + g_additionalStageDissolveFactor : g_dissolveFactor;
        float value7;

        if (g_useDualUV)
        {
            if (!g_useUV1likeUV2)
            {
                float4 dissolveDetailMapSample = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                    float2((value3 + input.texcoord1.x) * g_dissolveMapScale, (value4 + input.texcoord1.y)
                    * g_dissolveMapScale));
                float sum = dissolveDetailMapSample.x - value5 + g_dissolveEdgeThreshold;

                if (sum < 0.0)
                {
                    discard;
                }

                bool condition = value5 >= dissolveDetailMapSample.x;
                float sum1 = g_dissolveEdgeThreshold + 0.0001;
                float ratio = min(sum1, max(sum, 0.0)) / sum1;

                if (UseAlbedoTexture)
                {
                    albedoXyz = condition ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, albedoSample.xyz, ratio)
                        : lerp(albedoSample.xyz, g_dissolveEdgeColor.xyz, condition ? 1.0 : 0.0)) : albedoSample.xyz;
                }

                value7 = condition ? (g_edgeGradient ? 1.0 - ratio : condition ? 0.0 : 1.0) : 0.0;
            }
            else
            {
                float4 dissolveDetailMapSample1 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                    float2((value3 + input.texcoord1.x) * g_dissolveMapScale, (value4 + input.texcoord1.y)
                    * g_dissolveMapScale));
                float dissolveDetailMapX;

                if (g_use2ndNoiseMap)
                {
                    float product = g_dissolveUV2OffsetY * g_lifeTimeParticle;
                    float value6 = g_useLifetimeUVOffsetForDissolve ? g_dissolveUV2OffsetX * g_lifeTimeParticle
                        : g_dissolveUV2OffsetX;
                    float4 dissolveRegionsMapSample = g_dissolveRegionsMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                        float2((value6 + input.texcoord1.x) * g_dissolveMapScaleUV2,
                        ((g_useLifetimeUVOffsetForDissolve ? product : g_dissolveUV2OffsetY) + input.texcoord1.y)
                        * g_dissolveMapScaleUV2));

                    dissolveDetailMapX = g_MultiplyBlend ? dissolveDetailMapSample1.x * dissolveRegionsMapSample.x
                        : dissolveRegionsMapSample.x
                        * saturate(lerp(dissolveDetailMapSample1.x, 1.0, dissolveRegionsMapSample.x));
                }
                else
                {
                    dissolveDetailMapX = dissolveDetailMapSample1.x;
                }

                float sum2 = dissolveDetailMapX - value5 + g_dissolveEdgeThreshold;

                if (sum2 < 0.0)
                {
                    discard;
                }

                bool condition1 = value5 >= dissolveDetailMapX;
                float sum3 = g_dissolveEdgeThreshold + 0.0001;
                float ratio1 = min(sum3, max(sum2, 0.0)) / sum3;
                bool condition2 = value5 >= dissolveDetailMapSample1.x;

                if (UseAlbedoTexture)
                {
                    albedoXyz = condition1 ? (g_edgeGradient ? ratio1
                        * (albedoSample.xyz - g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity)
                        + g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity
                        : lerp(albedoSample.xyz, g_dissolveEdgeColor.xyz * g_dissolveEdgeColorIntensity, condition2
                        ? 1.0 : 0.0)) : albedoSample.xyz;
                }

                value7 = condition1 ? (g_edgeGradient ? 1.0 - ratio1 : condition2 ? 0.0 : 1.0) : 0.0;
            }
        }
        else
        {
            float4 dissolveDetailMapSample2 = g_dissolveDetailMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                float2((value3 + input.texcoord1.x) * g_dissolveMapScale, (value4 + input.texcoord1.y)
                * g_dissolveMapScale));
            float sum4 = dissolveDetailMapSample2.x - value5 + g_dissolveEdgeThreshold;

            if (sum4 < 0.0)
            {
                discard;
            }

            bool condition3 = value5 >= dissolveDetailMapSample2.x;
            float sum5 = g_dissolveEdgeThreshold + 0.0001;
            float ratio2 = min(sum5, max(sum4, 0.0)) / sum5;

            if (UseAlbedoTexture)
            {
                albedoXyz = condition3 ? (g_edgeGradient ? lerp(g_dissolveEdgeColor.xyz, albedoSample.xyz, ratio2)
                    : lerp(albedoSample.xyz, g_dissolveEdgeColor.xyz, condition3 ? 1.0 : 0.0)) : albedoSample.xyz;
            }

            value7 = condition3 ? (g_edgeGradient ? 1.0 - ratio2 : condition3 ? 0.0 : 1.0) : 0.0;
        }

        if (value7 < g_maskThreshold)
        {
            discard;
        }
    }
    else if (UseAlbedoTexture)
    {
        albedoXyz = albedoSample.xyz;
    }

    uint3 value8;

    if (UseAlbedoTexture)
    {
        value8 = uint3(albedoXyz * 255.0);
    }

    if (!UseMaskDissolve && UseMaskTexture)
    {
        if (tex2Dlod(MaskSampler, float4(input.texcoord1, 0.0, 0.0)).x < g_maskThreshold)
        {
            discard;
        }
    }

    uint value9;

    if (UseAlbedoTexture)
    {
        value9 = (uint(albedoSample.w * 255.0) & 255u)
            | (((value8.x << 24) | ((((value8.y & 255u) << 16) | 0u) & 0xffffffu)) + (((value8.z & 255u) << 8) | 0u)
            & 0xffffff00u);
    }
    else
    {
        value9 = 0u;
    }

    uint previous;

    g_meshSamplesCounter.InterlockedAdd(0u, 1u, previous);
    g_meshSamples[previous].words[0] = asuint(input.texcoord0.x);
    g_meshSamples[previous].words[1] = asuint(input.texcoord0.y);
    g_meshSamples[previous].words[2] = asuint(input.texcoord0.z);
    g_meshSamples[previous].words[3] = 0u;
    g_meshSamples[previous].words[4] = asuint(direction.x);
    g_meshSamples[previous].words[5] = asuint(direction.y);
    g_meshSamples[previous].words[6] = 0u;
    g_meshSamples[previous].words[7] = value9;
}


[maxvertexcount(3)]
void fxo_entry2(triangle fxo_geometry_input_2 vertices[3], inout TriangleStream<fxo_geometry_output_2> geometryStream)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    fxo_geometry_output_2 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xyz = vertices[0].field1;
    v1[1].xyz = vertices[1].field1;
    v1[2].xyz = vertices[2].field1;
    v2[0].xyz = vertices[0].field2;
    v2[1].xyz = vertices[1].field2;
    v2[2].xyz = vertices[2].field2;
    v3[0].xy = vertices[0].field3;
    v3[1].xy = vertices[1].field3;
    v3[2].xy = vertices[2].field3;

    precise float4 fxo_tmp_precise_s1 = ((-v0[0].xyzx) + v0[1].xyzx);
    uint4 fxo_tmp_ssa_s2 = asuint((fxo_tmp_precise_s1));
    uint4 fxo_tmp_expr_s3 = asuint(fxo_tmp_ssa_s2);
    uint4 fxo_tmp_expr_s4 = uint4(fxo_tmp_expr_s3.x, fxo_tmp_expr_s3.y, fxo_tmp_expr_s3.z, fxo_tmp_expr_s3.x);
    float4 fxo_tmp_expr_s5 = asfloat(fxo_tmp_expr_s4);
    float4 fxo_tmp_expr_s6 = dot(fxo_tmp_expr_s5.xyz, fxo_tmp_expr_s5.xyz).xxxx;
    uint4 fxo_tmp_ssa_s7 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s6).w, asuint(fxo_tmp_expr_s6).w, asuint(fxo_tmp_expr_s6).w, asuint(fxo_tmp_expr_s6).w)))));
    precise float4 fxo_tmp_precise_s8 = (asfloat(uint4(fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w, fxo_tmp_ssa_s7.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s2).x, asuint(fxo_tmp_ssa_s2).y, asuint(fxo_tmp_ssa_s2).z, asuint(fxo_tmp_ssa_s2).x)));
    uint4 fxo_tmp_ssa_s9 = asuint((fxo_tmp_precise_s8));
    precise float4 fxo_tmp_precise_s10 = ((-v0[0].zxyz) + v0[2].zxyz);
    uint4 fxo_tmp_ssa_s11 = asuint((fxo_tmp_precise_s10));
    uint4 fxo_tmp_expr_s12 = asuint(fxo_tmp_ssa_s11);
    uint4 fxo_tmp_expr_s13 = uint4(fxo_tmp_expr_s12.x, fxo_tmp_expr_s12.y, fxo_tmp_expr_s12.z, fxo_tmp_expr_s12.x);
    float4 fxo_tmp_expr_s14 = asfloat(fxo_tmp_expr_s13);
    float4 fxo_tmp_expr_s15 = dot(fxo_tmp_expr_s14.xyz, fxo_tmp_expr_s14.xyz).xxxx;
    uint4 fxo_tmp_ssa_s16 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s15).w, asuint(fxo_tmp_expr_s15).w, asuint(fxo_tmp_expr_s15).w, asuint(fxo_tmp_expr_s15).w)))));
    precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w, fxo_tmp_ssa_s16.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s11).x, asuint(fxo_tmp_ssa_s11).y, asuint(fxo_tmp_ssa_s11).z, asuint(fxo_tmp_ssa_s11).x)));
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    precise float4 fxo_tmp_precise_s19 = (asfloat(uint4(asuint(fxo_tmp_ssa_s9).x, asuint(fxo_tmp_ssa_s9).y, asuint(fxo_tmp_ssa_s9).z, asuint(fxo_tmp_ssa_s9).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).z, asuint(fxo_tmp_ssa_s18).x)));
    uint4 fxo_tmp_ssa_s20 = asuint((fxo_tmp_precise_s19));
    precise float4 fxo_tmp_precise_s21 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s9).z, asuint(fxo_tmp_ssa_s9).x, asuint(fxo_tmp_ssa_s9).y, asuint(fxo_tmp_ssa_s9).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).z, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s20).x, asuint(fxo_tmp_ssa_s20).y, asuint(fxo_tmp_ssa_s20).z, asuint(fxo_tmp_ssa_s20).x))));
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    uint4 fxo_tmp_expr_s23 = asuint(fxo_tmp_ssa_s22);
    uint4 fxo_tmp_expr_s24 = uint4(fxo_tmp_expr_s23.x, fxo_tmp_expr_s23.y, fxo_tmp_expr_s23.z, fxo_tmp_expr_s23.x);
    float4 fxo_tmp_expr_s25 = asfloat(fxo_tmp_expr_s24);
    float4 fxo_tmp_expr_s26 = dot(fxo_tmp_expr_s25.xyz, fxo_tmp_expr_s25.xyz).xxxx;
    uint4 fxo_tmp_ssa_s27 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s26).w, asuint(fxo_tmp_expr_s26).w, asuint(fxo_tmp_expr_s26).w, asuint(fxo_tmp_expr_s26).w)))));
    precise float4 fxo_tmp_precise_s28 = (asfloat(uint4(fxo_tmp_ssa_s27.w, fxo_tmp_ssa_s27.w, fxo_tmp_ssa_s27.w, fxo_tmp_ssa_s27.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s22).x, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).x)));
    uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
    precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z)) * float4(0.0f, 0.0f, 1.0f, 0.0f));
    uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));
    precise float4 fxo_tmp_precise_s32 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x)), float4(1.0f, 0.0f, 0.0f, 0.0f), (-asfloat(uint4(asuint(fxo_tmp_ssa_s31).x, asuint(fxo_tmp_ssa_s31).y, asuint(fxo_tmp_ssa_s31).z, asuint(fxo_tmp_ssa_s31).x))));
    uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
    uint4 fxo_tmp_expr_s34 = asuint(fxo_tmp_ssa_s33);
    uint4 fxo_tmp_expr_s35 = uint4(fxo_tmp_expr_s34.x, fxo_tmp_expr_s34.z, fxo_tmp_expr_s34.x, fxo_tmp_expr_s34.x);
    float4 fxo_tmp_expr_s36 = asfloat(fxo_tmp_expr_s35);
    float4 fxo_tmp_expr_s37 = dot(fxo_tmp_expr_s36.xy, fxo_tmp_expr_s36.xy).xxxx;
    uint4 fxo_tmp_ssa_s38 = asuint((sqrt(asfloat(uint4(asuint(fxo_tmp_expr_s37).w, asuint(fxo_tmp_expr_s37).w, asuint(fxo_tmp_expr_s37).w, asuint(fxo_tmp_expr_s37).w)))));
    uint fxo_tmp_expr_s39 = fxo_tmp_ssa_s38.w;
    uint4 fxo_tmp_expr_s40 = uint4(fxo_tmp_expr_s39, fxo_tmp_expr_s39, fxo_tmp_expr_s39, fxo_tmp_expr_s39);
    bool4 fxo_tmp_expr_s41 = (asfloat(fxo_tmp_expr_s40) < (1e-05f).xxxx);
    float4 fxo_tmp_expr_s42 = asfloat((fxo_tmp_expr_s41) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_ssa_s43 = asuint((asuint(asfloat(uint4(asuint(fxo_tmp_expr_s42).w, asuint(fxo_tmp_expr_s42).w, asuint(fxo_tmp_expr_s42).w, asuint(fxo_tmp_expr_s42).w))) != 0u ? float4(0.0f, 0.0f, 1.0f, 0.0f) : asfloat(uint4(asuint(fxo_tmp_ssa_s33).x, asuint(fxo_tmp_ssa_s33).y, asuint(fxo_tmp_ssa_s33).z, asuint(fxo_tmp_ssa_s33).x))));
    uint4 fxo_tmp_expr_s44 = uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.z, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x);
    float4 fxo_tmp_expr_s45 = asfloat(fxo_tmp_expr_s44);
    float4 fxo_tmp_expr_s46 = dot(fxo_tmp_expr_s45.xy, fxo_tmp_expr_s45.xy).xxxx;
    uint4 fxo_tmp_ssa_s47 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s46).w, asuint(fxo_tmp_expr_s46).w, asuint(fxo_tmp_expr_s46).w, asuint(fxo_tmp_expr_s46).w)))));
    precise float4 fxo_tmp_precise_s48 = (asfloat(uint4(fxo_tmp_ssa_s47.w, fxo_tmp_ssa_s47.w, fxo_tmp_ssa_s47.w, fxo_tmp_ssa_s47.w)) * asfloat(uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.y, fxo_tmp_ssa_s43.z, fxo_tmp_ssa_s43.x)));
    uint4 fxo_tmp_ssa_s49 = asuint((fxo_tmp_precise_s48));
    precise float4 fxo_tmp_precise_s50 = (asfloat(uint4(asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x)) * asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x)));
    uint4 fxo_tmp_ssa_s51 = asuint((fxo_tmp_precise_s50));
    precise float4 fxo_tmp_precise_s52 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).y, asuint(fxo_tmp_ssa_s49).z)), asfloat(uint4(asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y)), (-asfloat(uint4(asuint(fxo_tmp_ssa_s51).x, asuint(fxo_tmp_ssa_s51).y, asuint(fxo_tmp_ssa_s51).z, asuint(fxo_tmp_ssa_s51).x))));
    uint4 fxo_tmp_ssa_s53 = asuint((fxo_tmp_precise_s52));
    uint4 fxo_tmp_expr_s54 = asuint(fxo_tmp_ssa_s53);
    uint4 fxo_tmp_expr_s55 = uint4(fxo_tmp_expr_s54.x, fxo_tmp_expr_s54.y, fxo_tmp_expr_s54.z, fxo_tmp_expr_s54.x);
    float4 fxo_tmp_expr_s56 = asfloat(fxo_tmp_expr_s55);
    float4 fxo_tmp_expr_s57 = dot(fxo_tmp_expr_s56.xyz, fxo_tmp_expr_s56.xyz).xxxx;
    uint4 fxo_tmp_ssa_s58 = asuint((rsqrt(asfloat(uint4(asuint(fxo_tmp_expr_s57).w, asuint(fxo_tmp_expr_s57).w, asuint(fxo_tmp_expr_s57).w, asuint(fxo_tmp_expr_s57).w)))));
    precise float4 fxo_tmp_precise_s59 = (asfloat(uint4(fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w, fxo_tmp_ssa_s58.w)) * asfloat(uint4(asuint(fxo_tmp_ssa_s53).x, asuint(fxo_tmp_ssa_s53).y, asuint(fxo_tmp_ssa_s53).z, asuint(fxo_tmp_ssa_s53).x)));
    uint4 fxo_tmp_ssa_s60 = asuint((fxo_tmp_precise_s59));
    uint4 fxo_tmp_ssa_s61 = asuint((dot(v0[1].xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s60).x, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).x)).xyz).xxxx));
    uint4 fxo_tmp_ssa_s62 = asuint((dot(v0[0].zyzz.xy, asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x)).xy).xxxx));
    precise float4 fxo_tmp_precise_s63 = (asfloat(uint4(fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s61.y)) + asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x)));
    uint4 fxo_tmp_ssa_s64 = asuint((fxo_tmp_precise_s63));
    precise float4 fxo_tmp_precise_s65 = (asfloat(uint4(asuint(fxo_tmp_ssa_s64).w, asuint(fxo_tmp_ssa_s64).w, asuint(fxo_tmp_ssa_s64).w, asuint(fxo_tmp_ssa_s64).w)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
    uint4 fxo_tmp_ssa_s66 = asuint((fxo_tmp_precise_s65));
    uint4 fxo_tmp_ssa_s67 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).w, asuint(fxo_tmp_ssa_s66).w))))));
    uint fxo_expr_27 = fxo_tmp_ssa_s67.w;
    uint4 fxo_expr_28 = uint4(fxo_expr_27, fxo_expr_27, fxo_expr_27, fxo_expr_27);
    int4 fxo_expr_29 = (fxo_expr_28 * (747796405u).xxxx);
    int4 fxo_expr_30 = (fxo_expr_29 + (2891336453u).xxxx);
    uint4 fxo_ssa_298_0 = (uint4(fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w, fxo_expr_30.w) >> ((28u).xxxx & 31u));
    uint fxo_expr_31 = fxo_tmp_ssa_s67.w;
    uint4 fxo_expr_32 = uint4(fxo_expr_31, fxo_expr_31, fxo_expr_31, fxo_expr_31);
    int4 fxo_expr_33 = (fxo_expr_32 * (747796405u).xxxx);
    int4 fxo_expr_34 = (fxo_expr_33 + (2891336453u).xxxx);
    uint fxo_expr_35 = fxo_ssa_298_0.y;
    uint4 fxo_expr_36 = uint4(fxo_expr_35, fxo_expr_35, fxo_expr_35, fxo_expr_35);
    uint4 fxo_expr_37 = (fxo_expr_36 + (4u).xxxx);
    uint4 fxo_ssa_312_0 = (uint4(fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w, fxo_expr_34.w) >> (uint4(asint(fxo_expr_37).y, asint(fxo_expr_37).y, asint(fxo_expr_37).y, asint(fxo_expr_37).y) & 31u));
    uint fxo_expr_38 = fxo_tmp_ssa_s67.w;
    uint4 fxo_expr_39 = uint4(fxo_expr_38, fxo_expr_38, fxo_expr_38, fxo_expr_38);
    int4 fxo_expr_40 = (fxo_expr_39 * (747796405u).xxxx);
    int4 fxo_expr_41 = (fxo_expr_40 + (2891336453u).xxxx);
    uint4 fxo_expr_42 = uint4(fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w, fxo_expr_41.w);
    uint fxo_expr_43 = fxo_ssa_312_0.y;
    uint4 fxo_expr_44 = uint4(fxo_expr_43, fxo_expr_43, fxo_expr_43, fxo_expr_43);
    uint4 fxo_expr_45 = (asuint(fxo_expr_42) ^ asuint(fxo_expr_44));
    uint4 fxo_expr_46 = uint4(fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w);
    uint4 fxo_expr_47 = (fxo_expr_46 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_ssa_334_0 = (uint4(fxo_expr_47.w, fxo_expr_47.w, fxo_expr_47.w, fxo_expr_47.w) >> ((22u).xxxx & 31u));
    uint4 fxo_expr_48 = uint4(fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w, fxo_expr_45.w);
    uint4 fxo_expr_49 = (fxo_expr_48 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_expr_50 = uint4(fxo_expr_49.w, fxo_expr_49.w, fxo_expr_49.w, fxo_expr_49.w);
    uint fxo_expr_51 = fxo_ssa_334_0.y;
    uint4 fxo_expr_52 = uint4(fxo_expr_51, fxo_expr_51, fxo_expr_51, fxo_expr_51);
    uint4 fxo_expr_53 = (asuint(fxo_expr_50) ^ asuint(fxo_expr_52));
    uint4 fxo_ssa_348_0 = (uint4(fxo_expr_53.w, fxo_expr_53.w, fxo_expr_53.w, fxo_expr_53.w) >> ((9u).xxxx & 31u));
    uint fxo_expr_54 = fxo_ssa_348_0.w;
    uint4 fxo_expr_55 = uint4(fxo_expr_54, fxo_expr_54, fxo_expr_54, fxo_expr_54);
    uint4 fxo_expr_56 = (fxo_expr_55 + (1065353216u).xxxx);
    precise float4 fxo_precise_362 = (asfloat(uint4(asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w, asint(fxo_expr_56).w)) + (-1.0f).xxxx);
    uint4 fxo_ssa_362_0 = asuint((fxo_precise_362));
    precise float4 fxo_precise_369 = mad(asfloat(uint4(asuint(fxo_ssa_362_0).w, asuint(fxo_ssa_362_0).w, asuint(fxo_ssa_362_0).w, asuint(fxo_ssa_362_0).w)), (0.1f).xxxx, (0.1f).xxxx);
    uint4 fxo_ssa_369_0 = asuint((fxo_precise_369));
    uint4 fxo_tmp_ssa_s96 = asuint((dot(v0[0].xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s60).x, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).x)).xyz).xxxx));
    uint4 fxo_tmp_ssa_s97 = asuint((dot(v0[2].xyzx.xyz, asfloat(uint4(asuint(fxo_tmp_ssa_s60).x, asuint(fxo_tmp_ssa_s60).y, asuint(fxo_tmp_ssa_s60).z, asuint(fxo_tmp_ssa_s60).x)).xyz).xxxx));
    uint4 fxo_tmp_ssa_s98 = asuint((dot(v0[2].zyzz.xy, asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x)).xy).xxxx));
    uint4 fxo_tmp_ssa_s99 = asuint((dot(v0[1].zyzz.xy, asfloat(uint4(asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).z, asuint(fxo_tmp_ssa_s49).x, asuint(fxo_tmp_ssa_s49).x)).xy).xxxx));
    precise float4 fxo_tmp_precise_s100 = (asfloat(uint4(fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s61.y, fxo_tmp_ssa_s99.x, fxo_tmp_ssa_s99.x)) + (-asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x))));
    uint4 fxo_tmp_ssa_s101 = asuint((fxo_tmp_precise_s100));
    precise float4 fxo_precise_418 = mad(asfloat(uint4(asuint(fxo_ssa_369_0).w, asuint(fxo_ssa_369_0).w, asuint(fxo_ssa_369_0).w, asuint(fxo_ssa_369_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s101).x, asuint(fxo_tmp_ssa_s101).y, asuint(fxo_tmp_ssa_s101).x, asuint(fxo_tmp_ssa_s101).x)), asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x)));
    uint4 fxo_ssa_418_0 = asuint((fxo_precise_418));
    precise float4 fxo_tmp_precise_s104 = ((-asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x))) + asfloat(uint4(fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s97.y, fxo_tmp_ssa_s98.x, fxo_tmp_ssa_s98.x)));
    uint4 fxo_tmp_ssa_s105 = asuint((fxo_tmp_precise_s104));
    precise float4 fxo_precise_435 = mad(asfloat(uint4(asuint(fxo_ssa_369_0).w, asuint(fxo_ssa_369_0).w, asuint(fxo_ssa_369_0).w, asuint(fxo_ssa_369_0).w)), asfloat(uint4(asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).y, asuint(fxo_tmp_ssa_s105).x, asuint(fxo_tmp_ssa_s105).x)), asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x)));
    uint4 fxo_ssa_435_0 = asuint((fxo_precise_435));
    precise float4 fxo_precise_444 = (asfloat(uint4(asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).x)) + asfloat(uint4(fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s96.y)));
    uint4 fxo_ssa_444_0 = asuint((fxo_precise_444));
    uint4 fxo_tmp_ssa_s110 = asuint((float4(0.0f, 0.0f, 0.0f, 0.0f)));
    precise float4 fxo_precise_459 = (asfloat(uint4(asuint(fxo_ssa_435_0).x, asuint(fxo_ssa_435_0).x, asuint(fxo_ssa_435_0).x, asuint(fxo_ssa_435_0).y)) + asfloat(uint4(asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x, asuint(fxo_ssa_444_0).x, fxo_tmp_ssa_s110.y)));
    uint4 fxo_ssa_459_0 = asuint((fxo_precise_459));
    precise float4 fxo_precise_466 = (asfloat(uint4(asuint(fxo_ssa_459_0).z, asuint(fxo_ssa_459_0).z, asuint(fxo_ssa_459_0).z, asuint(fxo_ssa_459_0).w)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
    uint4 fxo_ssa_466_0 = asuint((fxo_precise_466));
    uint4 fxo_ssa_474_0 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_ssa_466_0).z, asuint(fxo_ssa_466_0).z, asuint(fxo_ssa_466_0).z, asuint(fxo_ssa_466_0).w))))));
    uint fxo_expr_57 = fxo_ssa_474_0.z;
    uint4 fxo_expr_58 = uint4(fxo_expr_57, fxo_expr_57, fxo_expr_57, fxo_ssa_474_0.w);
    int4 fxo_expr_59 = (fxo_expr_58 * uint4(0u, 0u, 1664525u, 1664525u));
    int4 fxo_expr_60 = (fxo_expr_59 + uint4(0u, 0u, 1013904223u, 1013904223u));
    uint4 fxo_expr_61 = uint4(fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w);
    int4 fxo_expr_62 = (fxo_expr_61 * (1664525u).xxxx);
    uint4 fxo_expr_63 = uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z);
    int4 fxo_expr_64 = (fxo_expr_62 + fxo_expr_63);
    uint fxo_expr_65 = fxo_ssa_474_0.z;
    uint4 fxo_expr_66 = uint4(fxo_expr_65, fxo_expr_65, fxo_expr_65, fxo_ssa_474_0.w);
    int4 fxo_expr_67 = (fxo_expr_66 * uint4(0u, 0u, 1664525u, 1664525u));
    int4 fxo_expr_68 = (fxo_expr_67 + uint4(0u, 0u, 1013904223u, 1013904223u));
    uint4 fxo_expr_69 = uint4(fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w);
    int4 fxo_expr_70 = (fxo_expr_69 * (1664525u).xxxx);
    uint4 fxo_expr_71 = uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z);
    int fxo_expr_72 = (fxo_expr_70 + fxo_expr_71).x;
    uint4 fxo_ssa_512_0 = (uint4(fxo_expr_72, fxo_expr_72, fxo_expr_72, ((uint4(fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x) * (1664525u).xxxx) + uint4(fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w)).y) >> (uint4(0u, 0u, 16u, 16u) & 31u));
    uint4 fxo_expr_73 = uint4(fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w, fxo_expr_60.w);
    int4 fxo_expr_74 = (fxo_expr_73 * (1664525u).xxxx);
    uint4 fxo_expr_75 = uint4(fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z, fxo_expr_60.z);
    int fxo_expr_76 = (fxo_expr_74 + fxo_expr_75).x;
    uint4 fxo_ssa_522_0 = ((uint4)((asuint(uint4(fxo_ssa_512_0.z, fxo_ssa_512_0.z, fxo_ssa_512_0.z, fxo_ssa_512_0.w)) ^ asuint(uint4(fxo_expr_76, fxo_expr_76, fxo_expr_76, ((uint4(fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x, fxo_expr_64.x) * (1664525u).xxxx) + uint4(fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w, fxo_expr_68.w)).y)))));
    uint fxo_expr_77 = fxo_ssa_522_0.w;
    uint4 fxo_expr_78 = uint4(fxo_expr_77, fxo_expr_77, fxo_expr_77, fxo_expr_77);
    int4 fxo_expr_79 = (fxo_expr_78 * (1664525u).xxxx);
    uint fxo_expr_80 = fxo_ssa_522_0.z;
    uint4 fxo_expr_81 = uint4(fxo_expr_80, fxo_expr_80, fxo_expr_80, fxo_expr_80);
    int4 fxo_expr_82 = (fxo_expr_79 + fxo_expr_81);
    uint fxo_expr_83 = fxo_ssa_522_0.w;
    uint4 fxo_expr_84 = uint4(fxo_expr_83, fxo_expr_83, fxo_expr_83, fxo_expr_83);
    int4 fxo_expr_85 = (fxo_expr_84 * (1664525u).xxxx);
    uint fxo_expr_86 = fxo_ssa_522_0.z;
    uint4 fxo_expr_87 = uint4(fxo_expr_86, fxo_expr_86, fxo_expr_86, fxo_expr_86);
    int fxo_expr_88 = (fxo_expr_85 + fxo_expr_87).x;
    uint4 fxo_ssa_547_0 = (uint4(fxo_expr_88, fxo_expr_88, fxo_expr_88, ((uint4(fxo_expr_82.x, fxo_expr_82.x, fxo_expr_82.x, fxo_expr_82.x) * (1664525u).xxxx) + fxo_expr_78).y) >> (uint4(0u, 0u, 16u, 16u) & 31u));
    uint fxo_expr_89 = fxo_ssa_522_0.w;
    uint4 fxo_expr_90 = uint4(fxo_expr_89, fxo_expr_89, fxo_expr_89, fxo_expr_89);
    int4 fxo_expr_91 = (fxo_expr_90 * (1664525u).xxxx);
    uint fxo_expr_92 = fxo_ssa_522_0.z;
    uint4 fxo_expr_93 = uint4(fxo_expr_92, fxo_expr_92, fxo_expr_92, fxo_expr_92);
    int fxo_expr_94 = (fxo_expr_91 + fxo_expr_93).x;
    uint4 fxo_ssa_557_0 = ((uint4)((asuint(uint4(fxo_ssa_547_0.z, fxo_ssa_547_0.z, fxo_ssa_547_0.z, fxo_ssa_547_0.w)) ^ asuint(uint4(fxo_expr_94, fxo_expr_94, fxo_expr_94, ((uint4(fxo_expr_82.x, fxo_expr_82.x, fxo_expr_82.x, fxo_expr_82.x) * (1664525u).xxxx) + fxo_expr_78).y)))));
    uint4 fxo_ssa_564_0 = (uint4(fxo_ssa_557_0.z, fxo_ssa_557_0.z, fxo_ssa_557_0.z, fxo_ssa_557_0.w) >> (uint4(0u, 0u, 9u, 9u) & 31u));
    uint fxo_expr_95 = fxo_ssa_564_0.z;
    uint4 fxo_expr_96 = uint4(fxo_expr_95, fxo_expr_95, fxo_expr_95, fxo_ssa_564_0.w);
    uint4 fxo_expr_97 = (fxo_expr_96 + uint4(0u, 0u, 1065353216u, 1065353216u));
    precise float4 fxo_precise_584 = (asfloat(uint4(asint(fxo_expr_97).z, asint(fxo_expr_97).z, asint(fxo_expr_97).z, asint(fxo_expr_97).w)) + float4(0.0f, 0.0f, -1.0f, -1.0f));
    uint4 fxo_ssa_584_0 = asuint((fxo_precise_584));
    precise float4 fxo_precise_594 = (asfloat(uint4(asuint(fxo_ssa_584_0).z, asuint(fxo_ssa_584_0).z, asuint(fxo_ssa_584_0).z, asuint(fxo_ssa_584_0).w)) * float4(0.0f, 0.0f, 0.1f, 0.1f));
    uint4 fxo_ssa_594_0 = asuint((fxo_precise_594));
    precise float4 fxo_precise_604 = mad(asfloat(uint4(asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).y)), float4(0.0f, 0.0f, 2.0f, 2.0f), asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s96.y)));
    uint4 fxo_ssa_604_0 = asuint((fxo_precise_604));
    precise float4 fxo_precise_616 = mad(asfloat(uint4(asuint(fxo_ssa_604_0).z, asuint(fxo_ssa_604_0).z, asuint(fxo_ssa_604_0).z, asuint(fxo_ssa_604_0).w)), float4(0.0f, 0.0f, 0.33333334f, 0.33333334f), asfloat(uint4(asuint(fxo_ssa_594_0).z, asuint(fxo_ssa_594_0).z, asuint(fxo_ssa_594_0).z, asuint(fxo_ssa_594_0).w)));
    uint4 fxo_ssa_616_0 = asuint((fxo_precise_616));
    precise float4 fxo_precise_628 = ((-asfloat(uint4(asuint(fxo_ssa_616_0).z, asuint(fxo_ssa_616_0).w, asuint(fxo_ssa_616_0).z, asuint(fxo_ssa_616_0).z))) + asfloat(uint4(fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s96.y, fxo_tmp_ssa_s62.x, fxo_tmp_ssa_s62.x)));
    uint4 fxo_ssa_628_0 = asuint((fxo_precise_628));
    precise float4 fxo_precise_636 = ((-asfloat(uint4(asuint(fxo_ssa_616_0).z, asuint(fxo_ssa_616_0).w, asuint(fxo_ssa_616_0).z, asuint(fxo_ssa_616_0).z))) + asfloat(uint4(asuint(fxo_ssa_435_0).x, asuint(fxo_ssa_435_0).y, asuint(fxo_ssa_435_0).x, asuint(fxo_ssa_435_0).x)));
    uint4 fxo_ssa_636_0 = asuint((fxo_precise_636));
    precise float4 fxo_precise_644 = ((-asfloat(uint4(asuint(fxo_ssa_616_0).z, asuint(fxo_ssa_616_0).w, asuint(fxo_ssa_616_0).z, asuint(fxo_ssa_616_0).z))) + asfloat(uint4(asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).y, asuint(fxo_ssa_418_0).x, asuint(fxo_ssa_418_0).x)));
    uint4 fxo_ssa_644_0 = asuint((fxo_precise_644));
    precise float4 fxo_precise_652 = (asfloat(uint4(asuint(fxo_ssa_628_0).y, asuint(fxo_ssa_628_0).y, asuint(fxo_ssa_628_0).y, asuint(fxo_ssa_628_0).y)) + asfloat(uint4(asuint(fxo_ssa_636_0).x, asuint(fxo_ssa_636_0).x, asuint(fxo_ssa_636_0).x, asuint(fxo_ssa_636_0).x)));
    uint4 fxo_ssa_652_0 = asuint((fxo_precise_652));
    precise float4 fxo_precise_659 = (asfloat(uint4(asuint(fxo_ssa_652_0).w, asuint(fxo_ssa_652_0).w, asuint(fxo_ssa_652_0).w, asuint(fxo_ssa_652_0).w)) + float4(g_time.x, g_time.y, g_time.z, g_time.w).xxxx);
    uint4 fxo_ssa_659_0 = asuint((fxo_precise_659));
    uint4 fxo_ssa_667_0 = asuint((asfloat(uint4(asfloat(uint4(asuint(fxo_ssa_659_0).w, asuint(fxo_ssa_659_0).w, asuint(fxo_ssa_659_0).w, asuint(fxo_ssa_659_0).w))))));
    uint fxo_expr_98 = fxo_ssa_667_0.w;
    uint4 fxo_expr_99 = uint4(fxo_expr_98, fxo_expr_98, fxo_expr_98, fxo_expr_98);
    int4 fxo_expr_100 = (fxo_expr_99 * (747796405u).xxxx);
    int4 fxo_expr_101 = (fxo_expr_100 + (2891336453u).xxxx);
    uint4 fxo_ssa_681_0 = (uint4(fxo_expr_101.w, fxo_expr_101.w, fxo_expr_101.w, fxo_expr_101.w) >> ((28u).xxxx & 31u));
    uint fxo_expr_102 = fxo_ssa_667_0.w;
    uint4 fxo_expr_103 = uint4(fxo_expr_102, fxo_expr_102, fxo_expr_102, fxo_expr_102);
    int4 fxo_expr_104 = (fxo_expr_103 * (747796405u).xxxx);
    int4 fxo_expr_105 = (fxo_expr_104 + (2891336453u).xxxx);
    uint fxo_expr_106 = fxo_ssa_681_0.x;
    uint4 fxo_expr_107 = uint4(fxo_expr_106, fxo_expr_106, fxo_expr_106, fxo_expr_106);
    uint4 fxo_expr_108 = (fxo_expr_107 + (4u).xxxx);
    uint4 fxo_ssa_695_0 = (uint4(fxo_expr_105.w, fxo_expr_105.w, fxo_expr_105.w, fxo_expr_105.w) >> (uint4(asint(fxo_expr_108).x, asint(fxo_expr_108).x, asint(fxo_expr_108).x, asint(fxo_expr_108).x) & 31u));
    uint fxo_expr_109 = fxo_ssa_667_0.w;
    uint4 fxo_expr_110 = uint4(fxo_expr_109, fxo_expr_109, fxo_expr_109, fxo_expr_109);
    int4 fxo_expr_111 = (fxo_expr_110 * (747796405u).xxxx);
    int4 fxo_expr_112 = (fxo_expr_111 + (2891336453u).xxxx);
    uint4 fxo_expr_113 = uint4(fxo_expr_112.w, fxo_expr_112.w, fxo_expr_112.w, fxo_expr_112.w);
    uint fxo_expr_114 = fxo_ssa_695_0.x;
    uint4 fxo_expr_115 = uint4(fxo_expr_114, fxo_expr_114, fxo_expr_114, fxo_expr_114);
    uint4 fxo_expr_116 = (asuint(fxo_expr_113) ^ asuint(fxo_expr_115));
    uint4 fxo_expr_117 = uint4(fxo_expr_116.w, fxo_expr_116.w, fxo_expr_116.w, fxo_expr_116.w);
    uint4 fxo_expr_118 = (fxo_expr_117 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_ssa_717_0 = (uint4(fxo_expr_118.w, fxo_expr_118.w, fxo_expr_118.w, fxo_expr_118.w) >> ((22u).xxxx & 31u));
    uint4 fxo_expr_119 = uint4(fxo_expr_116.w, fxo_expr_116.w, fxo_expr_116.w, fxo_expr_116.w);
    uint4 fxo_expr_120 = (fxo_expr_119 * asuint((5.638329e-29f).xxxx));
    uint4 fxo_expr_121 = uint4(fxo_expr_120.w, fxo_expr_120.w, fxo_expr_120.w, fxo_expr_120.w);
    uint fxo_expr_122 = fxo_ssa_717_0.x;
    uint4 fxo_expr_123 = uint4(fxo_expr_122, fxo_expr_122, fxo_expr_122, fxo_expr_122);
    uint4 fxo_expr_124 = (asuint(fxo_expr_121) ^ asuint(fxo_expr_123));
    uint4 fxo_ssa_731_0 = (uint4(fxo_expr_124.w, fxo_expr_124.w, fxo_expr_124.w, fxo_expr_124.w) >> ((9u).xxxx & 31u));
    uint fxo_expr_125 = fxo_ssa_731_0.w;
    uint4 fxo_expr_126 = uint4(fxo_expr_125, fxo_expr_125, fxo_expr_125, fxo_expr_125);
    uint4 fxo_expr_127 = (fxo_expr_126 + (1065353216u).xxxx);
    precise float4 fxo_precise_745 = (asfloat(uint4(asint(fxo_expr_127).w, asint(fxo_expr_127).w, asint(fxo_expr_127).w, asint(fxo_expr_127).w)) + (-1.0f).xxxx);
    uint4 fxo_ssa_745_0 = asuint((fxo_precise_745));
    precise float4 fxo_precise_752 = (asfloat(uint4(asuint(fxo_ssa_745_0).w, asuint(fxo_ssa_745_0).w, asuint(fxo_ssa_745_0).w, asuint(fxo_ssa_745_0).w)) * (0.05f).xxxx);
    uint4 fxo_ssa_752_0 = asuint((fxo_precise_752));
    precise float4 fxo_precise_766 = (asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x)) * float4(0.0f, 1.0f, 1.0f, 0.0f));
    precise float4 fxo_precise_776 = (asfloat(uint4(asuint(fxo_ssa_628_0).x, asuint(fxo_ssa_628_0).y, fxo_tmp_ssa_s110.z, asuint(fxo_ssa_628_0).x)) * fxo_precise_766);
    precise float4 fxo_precise_783 = mad(fxo_precise_766.wzzw, asfloat(uint4(asuint(fxo_ssa_628_0).y, fxo_tmp_ssa_s110.z, asuint(fxo_ssa_628_0).x, asuint(fxo_ssa_628_0).y)), (-fxo_precise_776));
    precise float4 fxo_precise_793 = mad(asfloat(uint4(asuint((cos(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((cos(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x)), asfloat(uint4(fxo_tmp_ssa_s110.z, asuint(fxo_ssa_628_0).x, asuint(fxo_ssa_628_0).y, fxo_tmp_ssa_s110.z)), fxo_precise_783);
    precise float4 fxo_precise_802 = (asfloat(uint4(asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x, asuint((sin(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x)) * float4(0.0f, 1.0f, 1.0f, 0.0f));
    precise float4 fxo_precise_812 = (fxo_precise_793.zzwz * fxo_precise_802.zzwz);
    uint4 fxo_ssa_812_0 = asuint((fxo_precise_812));
    precise float4 fxo_precise_819 = mad(fxo_precise_802.wwzw, fxo_precise_793.xxyx, (-asfloat(uint4(asuint(fxo_ssa_812_0).y, asuint(fxo_ssa_812_0).y, asuint(fxo_ssa_812_0).z, asuint(fxo_ssa_812_0).y))));
    uint4 fxo_ssa_819_0 = asuint((fxo_precise_819));
    precise float4 fxo_precise_829 = (asfloat(uint4(asuint(fxo_ssa_819_0).y, asuint(fxo_ssa_819_0).z, asuint(fxo_ssa_819_0).y, asuint(fxo_ssa_819_0).y)) * float4(2.0f, 2.0f, 0.0f, 0.0f));
    uint4 fxo_ssa_829_0 = asuint((fxo_precise_829));
    uint4 fxo_ssa_839_0 = asuint(((0.0f).xxxx));
    precise float4 fxo_precise_844 = (asfloat(uint4(asuint(fxo_ssa_628_0).x, asuint(fxo_ssa_628_0).y, fxo_tmp_ssa_s110.z, asuint(fxo_ssa_628_0).x)) + asfloat(uint4(asuint(fxo_ssa_829_0).x, asuint(fxo_ssa_829_0).y, fxo_ssa_839_0.z, asuint(fxo_ssa_829_0).x)));
    uint4 fxo_ssa_844_0 = asuint((fxo_precise_844));
    precise float4 fxo_precise_851 = (asfloat(uint4(asuint(fxo_ssa_844_0).x, asuint(fxo_ssa_844_0).y, asuint(fxo_ssa_844_0).x, asuint(fxo_ssa_844_0).x)) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).wwww);
    uint4 fxo_ssa_851_0 = asuint((fxo_precise_851));

    r0.xy = asuint(fxo_ssa_644_0).xy;
    r0.z = asuint(fxo_ssa_616_0).z;
    r0.w = asuint(fxo_ssa_752_0).w;
    r1.xyzw = asuint(fxo_precise_802).xyzw;
    r2.xy = asuint(fxo_ssa_851_0).xy;
    r2.z = asuint(fxo_ssa_844_0).z;
    r3.xy = asuint(fxo_ssa_636_0).xy;
    r4.x = asuint((cos(asfloat(uint4(asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w, asuint(fxo_ssa_752_0).w))))).x;
    r4.yz = asuint(fxo_ssa_819_0).yz;
    r5.xy = asuint(fxo_ssa_829_0).xy;
    r5.z = fxo_ssa_839_0.z;
    r5.w = asuint(fxo_precise_793).w;
    r6.xyzw = asuint(fxo_precise_776).xyzw;
    o0.xy = (asfloat(r2.xyxx)).xy;
    o0.z = (asfloat(r2.zzzz)).z;
    o0.w = (v0[0].wwww).w;
    o1.xyz = (v1[0].xyzx).xyz;
    o2.xyz = (v2[0].xyzx).xyz;
    o3.xy = (v3[0].xyxx).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xy;
    geometryStream.Append(stageVertex);

    uint4 fxo_ssa_896_0 = asuint(((0.0f).xxxx));
    precise float4 fxo_precise_901 = (asfloat(uint4(r0.x, r0.y, fxo_ssa_896_0.z, r0.x)) * asfloat(r1.wzww));
    precise float4 fxo_precise_908 = mad(asfloat(r1.wwzw), asfloat(uint4(r0.y, fxo_ssa_896_0.z, r0.x, r0.y)), (-fxo_precise_901));
    precise float4 fxo_precise_918 = mad(asfloat(r4.xxxx), asfloat(uint4(fxo_ssa_896_0.z, r0.x, r0.y, fxo_ssa_896_0.z)), fxo_precise_908);
    precise float4 fxo_precise_927 = (asfloat(r1.zzzw) * fxo_precise_918.zzzw);
    uint4 fxo_ssa_927_0 = asuint((fxo_precise_927));
    precise float4 fxo_precise_934 = mad(asfloat(r1.wzww), asfloat(uint4(asuint(fxo_precise_918).x, asuint(fxo_precise_918).y, asuint(fxo_precise_918).x, asuint(fxo_precise_918).x)), (-asfloat(uint4(asuint(fxo_ssa_927_0).z, asuint(fxo_ssa_927_0).w, asuint(fxo_ssa_927_0).z, asuint(fxo_ssa_927_0).z))));
    uint4 fxo_ssa_934_0 = asuint((fxo_precise_934));
    precise float4 fxo_precise_944 = (asfloat(uint4(asuint(fxo_ssa_934_0).x, asuint(fxo_ssa_934_0).y, asuint(fxo_ssa_934_0).x, asuint(fxo_ssa_934_0).x)) * float4(2.0f, 2.0f, 0.0f, 0.0f));
    uint4 fxo_ssa_944_0 = asuint((fxo_precise_944));
    uint4 fxo_ssa_954_0 = asuint(((0.0f).xxxx));
    precise float4 fxo_precise_959 = (asfloat(uint4(r0.x, r0.y, fxo_ssa_896_0.z, r0.x)) + asfloat(uint4(asuint(fxo_ssa_944_0).x, asuint(fxo_ssa_944_0).y, fxo_ssa_954_0.z, asuint(fxo_ssa_944_0).x)));
    uint4 fxo_ssa_959_0 = asuint((fxo_precise_959));
    precise float4 fxo_precise_966 = (asfloat(uint4(asuint(fxo_ssa_959_0).x, asuint(fxo_ssa_959_0).y, asuint(fxo_ssa_959_0).x, asuint(fxo_ssa_959_0).x)) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).wwww);
    uint4 fxo_ssa_966_0 = asuint((fxo_precise_966));

    r0.xy = asuint(fxo_ssa_966_0).xy;
    r0.z = asuint(fxo_ssa_959_0).z;
    r2.xy = asuint(fxo_ssa_944_0).xy;
    r2.z = fxo_ssa_954_0.z;
    r2.w = asuint(fxo_ssa_927_0).w;
    o0.xy = (asfloat(r0.xyxx)).xy;
    o0.z = (asfloat(r0.zzzz)).z;
    o0.w = (v0[1].wwww).w;
    o1.xyz = (v1[1].xyzx).xyz;
    o2.xyz = (v2[1].xyzx).xyz;
    o3.xy = (v3[1].xyxx).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xy;
    geometryStream.Append(stageVertex);

    uint4 fxo_ssa_1011_0 = asuint(((0.0f).xxxx));
    precise float4 fxo_precise_1016 = (asfloat(uint4(r3.x, r3.y, fxo_ssa_1011_0.z, r3.x)) * asfloat(r1.wzww));
    precise float4 fxo_precise_1023 = mad(asfloat(r1.wwzw), asfloat(uint4(r3.y, fxo_ssa_1011_0.z, r3.x, r3.y)), (-fxo_precise_1016));
    precise float4 fxo_precise_1033 = mad(asfloat(r4.xxxx), asfloat(uint4(fxo_ssa_1011_0.z, r3.x, r3.y, fxo_ssa_1011_0.z)), fxo_precise_1023);
    precise float4 fxo_precise_1042 = (fxo_precise_1033.zzzw * asfloat(r1.zzzw));
    uint4 fxo_ssa_1042_0 = asuint((fxo_precise_1042));
    precise float4 fxo_precise_1049 = mad(asfloat(r1.xyxx), asfloat(uint4(asuint(fxo_precise_1033).x, asuint(fxo_precise_1033).y, asuint(fxo_precise_1033).x, asuint(fxo_precise_1033).x)), (-asfloat(uint4(asuint(fxo_ssa_1042_0).z, asuint(fxo_ssa_1042_0).w, asuint(fxo_ssa_1042_0).z, asuint(fxo_ssa_1042_0).z))));
    uint4 fxo_ssa_1049_0 = asuint((fxo_precise_1049));
    precise float4 fxo_precise_1059 = (asfloat(uint4(asuint(fxo_ssa_1049_0).x, asuint(fxo_ssa_1049_0).y, asuint(fxo_ssa_1049_0).x, asuint(fxo_ssa_1049_0).x)) * float4(2.0f, 2.0f, 0.0f, 0.0f));
    uint4 fxo_ssa_1059_0 = asuint((fxo_precise_1059));
    uint4 fxo_ssa_1069_0 = asuint(((0.0f).xxxx));
    precise float4 fxo_precise_1074 = (asfloat(uint4(asuint(fxo_ssa_1059_0).x, asuint(fxo_ssa_1059_0).y, fxo_ssa_1069_0.z, asuint(fxo_ssa_1059_0).x)) + asfloat(uint4(r3.x, r3.y, fxo_ssa_1011_0.z, r3.x)));
    uint4 fxo_ssa_1074_0 = asuint((fxo_precise_1074));
    precise float4 fxo_precise_1081 = (asfloat(uint4(asuint(fxo_ssa_1074_0).x, asuint(fxo_ssa_1074_0).y, asuint(fxo_ssa_1074_0).x, asuint(fxo_ssa_1074_0).x)) * float4(g_dissolveMapScale, g_dissolveMapScaleUV2, g_maskThreshold, g_triangleScale).wwww);
    uint4 fxo_ssa_1081_0 = asuint((fxo_precise_1081));

    r0.xy = asuint(fxo_ssa_1081_0).xy;
    r0.z = asuint(fxo_ssa_1074_0).z;
    r0.w = asuint(fxo_ssa_1042_0).w;
    r3.z = fxo_ssa_1011_0.z;
    o0.xy = (asfloat(r0.xyxx)).xy;
    o0.z = (asfloat(r0.zzzz)).z;
    o0.w = (v0[2].wwww).w;
    o1.xyz = (v1[2].xyzx).xyz;
    o2.xyz = (v2[2].xyzx).xyz;
    o3.xy = (v3[2].xyxx).xy;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xyz;
    stageVertex.field2 = o2.xyz;
    stageVertex.field3 = o3.xy;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();

    return;
}

VS_OUTPUT fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT output;
    float2 value = g_useSecondUVSet ? input.texcoord1 : input.texcoord0;

    output.sv_position0 = float4(value, 0.5, 1.0);
    output.texcoord0 = input.position0.xyz;
    output.normal0 = float3(float(input.normal0 & 255u) * 0.007874016 - 1.0,
        float2(input.normal0 >> uint2(8u, 16u) & 255u) * 0.007874016 - 1.0);
    output.texcoord1 = value;

    return output;
}

void fxo_entry4(VS_OUTPUT input)
{
    g_maxMeshSamplesCounter.InterlockedAdd(0u, 1u);
}

[numthreads(1, 1, 1)]
void fxo_entry5()
{
    g_targetToClean.Store(0u, 0u);
}

technique COLLECT_MESH_SAMPLES_UNIFORMLY_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_useAlbedoTexture, g_useMaskDissolve, g_useMaskTexture);
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

technique COLLECT_MESH_SAMPLES_USING_UV_SET_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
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
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry1(g_useAlbedoTexture, g_useMaskDissolve, g_useMaskTexture);
    }
}

technique COUNT_MESH_SAMPLES_UNIFORMLY_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry4();
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

technique COUNT_MESH_SAMPLES_USING_UV_SET_KERNEL < int dispatchOrderAttribute = 30; >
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
            DepthFunc = ALWAYS;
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
        VertexShader = compile vs_5 fxo_entry3();
        PixelShader = compile ps_5 fxo_entry4();
    }
}

technique ClearCounter
{
    pass Pass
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
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

