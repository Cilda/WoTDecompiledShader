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
bool g_gpuVfxAccessPong;
float4 g_frustumPlanesMain[6];
uint g_myVfxID;
float g_timeMult;
float g_emitterLifetimeNormalized;
float4 g_nearFarPlane;
float4x4 g_worldMatrix;
float4x4 g_invWorldMatrix;
float2 g_minMaxLifetime;
float g_lodFactor;
uint g_maxParticleCount;
float g_modelRadius;
bool g_isMeshParticle;
float3 g_gravity < bool exposed = true; string name = "Gravity"; string groupName = "Vfx Params"; > = float3(0.0, -3.0, 0.0);
float g_windInfluencePower < bool exposed = true; string name = "Wind influence power"; string groupName = "Vfx Params"; >;
bool g_enableCollision < bool exposed = true; string name = "Enable collision"; string groupName = "Vfx Params"; >;
bool g_killParticleOnCollisionHit < bool exposed = true; string name = "Kill particle on collision hit"; string groupName = "Vfx Params"; >;
float g_bounceDamping < bool exposed = true; string name = "Bounce damping"; string groupName = "Vfx Params"; > = 1.0;
float g_frictionDamping < bool exposed = true; string name = "Friction damping"; string groupName = "Vfx Params"; > = 1.0;
float g_collisionSize < bool exposed = true; string name = "Collision size"; string groupName = "Vfx Params"; > = 0.3;
float g_physicsSimulationDistance < bool exposed = true; string name = "Simulation Distance"; string groupName = "Vfx Params"; string control = "Slider"; float4 range = {0, 1, 0.01, 2}; > = 1.0;
uint g_maxVelocityOrientedBounces < bool exposed = true; string name = "Max Vel. Oriented Bounces"; string groupName = "Vfx Params"; > = 1;
float2 g_minMaxParticleSize < bool exposed = true; string name = "Min/max particle size"; string groupName = "Vfx Params"; > = float2(1.0, 1.0);
bool g_stretchShapeBasedOnVelocity < bool exposed = true; string groupName = "Vfx Params"; string name = "Stretch shape based on velocity"; >;
float g_stretchPower < bool exposed = true; string groupName = "Vfx Params"; string name = "Stretch power"; > = 1.0;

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
selection bool g_useEmitterMatrix = false : [true, false];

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
StructuredBuffer g_gpuVfxParticlesSRV;
Buffer<uint4> g_gpuVfxPerVfxCountersSRV;
Buffer<uint4> g_particlesIndirectionPerVfxSRV;
Texture2D g_timelines;
Texture2D g_depthTex;
Texture2D g_normalMapBuffer;
Buffer g_gpuVfxMeshInstancingBuffer;
RWBuffer g_gpuVfxGlobalCountersUAV;
RWBuffer g_gpuVfxDeadIndirectionUAV;
struct fxo_structured_element_64 { uint words[16]; };
RWStructuredBuffer<fxo_structured_element_64> g_gpuVfxParticlesUAV;
RWBuffer g_gpuVfxParticlesIndirectionUAV;
RWBuffer<uint> g_indirectionCommandDrawMeshUAV;
RWBuffer g_meshTransformInstancesUAV;

sampler g_GBufferChannel1Sampler = sampler_state
{
    Texture = g_GBufferChannel1;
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

sampler g_depthTexSampler = sampler_state
{
    Texture = g_depthTex;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_timelinesSampler = sampler_state
{
    Texture = g_timelines;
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

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool UseEmitterMatrix)
{
    if (dispatchThreadID.x < g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID)).x)
    {
        uint4 particlesIndirectionPerVfxSRVSample = g_particlesIndirectionPerVfxSRV.Load(int(g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID + 128u)).x + dispatchThreadID.x));
        uint gpuVfxParticlesUAVValue = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0];
        uint gpuVfxParticlesUAVValue1 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1];
        uint gpuVfxParticlesUAVValue2 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2];
        uint gpuVfxParticlesUAVValue3 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[3];
        uint gpuVfxParticlesUAVValue4 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7];
        uint gpuVfxParticlesUAVValue5 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4];
        uint gpuVfxParticlesUAVValue6 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5];
        uint gpuVfxParticlesUAVValue7 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6];
        uint gpuVfxParticlesUAVValue8 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8];
        uint gpuVfxParticlesUAVValue9 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9];
        uint gpuVfxParticlesUAVValue10 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10];
        uint gpuVfxParticlesUAVValue11 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11];
        uint gpuVfxParticlesUAVValue12 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12];
        uint gpuVfxParticlesUAVValue13 = g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13];
        float value = f16tof32(gpuVfxParticlesUAVValue9 & 65535u);
        float value1 = f16tof32(gpuVfxParticlesUAVValue8 & 65535u);
        float value2 = f16tof32(gpuVfxParticlesUAVValue8 >> 16u);
        float value3 = f16tof32(gpuVfxParticlesUAVValue9 >> 16u);

        if (dispatchThreadID.x >= g_maxParticleCount)
        {
            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = 0u;
            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2) * 0x10000u
                + f32tof16(value1);
            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3) * 0x10000u
                + f32tof16(value);
        }
        else
        {
            uint value4 = 0x19660du * gpuVfxParticlesUAVValue3 + 0x3c6ef35fu;
            uint value5 = (value4 >> 16u ^ (value4 ^ 61u)) * 9u;
            uint value6 = (value5 >> 4u ^ value5) * 0x27d4eb2du;
            uint value7 = 0x19660du * (value6 >> 15u ^ value6) + 0x3c6ef35fu;
            uint value8 = (value7 >> 16u ^ (value7 ^ 61u)) * 9u;
            uint value9 = (value8 >> 4u ^ value8) * 0x27d4eb2du;
            uint value10 = value9 >> 15u ^ value9;
            float product = float(value10) * 2.3283064e-10;
            float sum = g_time.x - g_time.y;
            float value11 = max(asfloat(gpuVfxParticlesUAVValue4) - sum * g_timeMult
                / lerp(g_minMaxLifetime.x, g_minMaxLifetime.y, product), 0.0);
            float3 sum1 = (1.0 - value11) * 0.12402344 + float3(0.12548828, 0.25048828, 0.00048828125);
            float4 timelinesSample = tex2Dlod(g_timelinesSampler, float4(float2(sum1.x, 0.5), 0.0, 0.0));
            float product1 = g_emitterLifetimeNormalized * 0.12402344;
            float2 sum2 = product1 + float2(0.5004883, 0.6254883);
            float4 timelinesSample1 = tex2Dlod(g_timelinesSampler, float4(float2(sum2.x, 0.5), 0.0, 0.0));
            float product2 = timelinesSample1.x * (timelinesSample.x * asfloat(gpuVfxParticlesUAVValue5));
            float product3 = timelinesSample1.x * (timelinesSample.x * asfloat(gpuVfxParticlesUAVValue6));
            float product4 = timelinesSample1.x * (timelinesSample.x * asfloat(gpuVfxParticlesUAVValue7));
            float sum3 = sum * product2 * g_timeMult + asfloat(gpuVfxParticlesUAVValue);
            float sum4 = sum * product3 * g_timeMult + asfloat(gpuVfxParticlesUAVValue1);
            float sum5 = sum * product4 * g_timeMult + asfloat(gpuVfxParticlesUAVValue2);
            float3 product5 = tex2Dlod(g_timelinesSampler, float4(float2(sum2.y, 0.5), 0.0, 0.0)).x
                * (tex2Dlod(g_timelinesSampler, float4(float2(sum1.y, 0.5), 0.0, 0.0)).x * g_gravity);
            float sum7 = sum * product5.y * g_timeMult + asfloat(gpuVfxParticlesUAVValue6);
            float2 product6 = sum * (g_windParams.p0.xy * g_windInfluencePower + product5.xz) * g_timeMult;
            float sum6 = product6.x + asfloat(gpuVfxParticlesUAVValue5);
            float sum8 = product6.y + asfloat(gpuVfxParticlesUAVValue7);
            float product7 = tex2Dlod(g_timelinesSampler, float4(float2(sum1.z, 0.5), 0.0, 0.0)).x
                * lerp(g_minMaxParticleSize.x, g_minMaxParticleSize.y, product);
            float sum9 = product1 + 0.37548828;
            float product8 = tex2Dlod(g_timelinesSampler,
                float4(float2(g_lodFactor * 0.12402344 + 0.7504883, 0.5), 0.0, 0.0)).x
                * (tex2Dlod(g_timelinesSampler, float4(float2(sum9, 0.5), 0.0, 0.0)).x * product7);
            float value12;
            float4 transformed;

            if (UseEmitterMatrix)
            {
                transformed = mul(float4(float3(sum3, sum4, sum5), 1.0), g_worldMatrix);
                value12 = transformed.x;
            }
            else
            {
                value12 = sum3;
            }

            float value13;

            if (UseEmitterMatrix)
            {
                value13 = transformed.y;
            }
            else
            {
                value13 = sum4;
            }

            float value14;

            if (UseEmitterMatrix)
            {
                value14 = transformed.z;
            }
            else
            {
                value14 = sum5;
            }

            float value15;

            if (UseEmitterMatrix)
            {
                value15 = transformed.w;
            }
            else
            {
                value15 = 1.0;
            }

            if (!g_isMeshParticle)
            {
                if (g_stretchShapeBasedOnVelocity)
                {
                    float ratio5 = g_screen.x / g_screen.y;
                    float sum11, value16, sum16, value17, value18, sum18, value19, value20;
                    float2 sum12;

                    if (!UseEmitterMatrix)
                    {
                        float4 transformed1 = mul(float4(float3(sum3, sum4, sum5), 1.0), g_viewProjMat);
                        float3 ratio = transformed1.xyz / transformed1.w;
                        float4 transformed2 = mul(float4(float3(sum3 - sum6 * 0.016666668, sum4 - sum7 * 0.016666668,
                            sum5 - sum8 * 0.016666668), 1.0), g_viewProjMat);
                        float3 ratio1 = transformed2.xyz / transformed2.w;

                        sum11 = ratio1.x * ratio5 - ratio.x * ratio5;
                        sum12 = ratio1.yz - ratio.yz;

                        float2 direction = normalize(float2(sum11, sum12.x));
                        float product9 = min(abs(direction.x), abs(direction.y))
                            * (1.0 / max(abs(direction.x), abs(direction.y)));
                        float product10 = product9 * product9;
                        float sum15 = product10 * (product10
                            * (product10 * (product10 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995) + 0.999866;
                        float product11 = product9 * sum15;

                        sum16 = product9 * sum15
                            + (abs(direction.x) < abs(direction.y) ? 1.5707964 - product11 * 2.0 : 0.0)
                            + (-direction.x < direction.x ? -3.1415927 : 0.0);
                        value17 = min(-direction.x, -direction.y);
                        value18 = max(-direction.x, -direction.y);
                    }
                    else
                    {
                        float4 ratio2 = transformed / transformed.w;
                        float4 sum10 = ratio2.w * g_viewProjMat[3] + mul(ratio2.xyz, (float3x4)g_viewProjMat);
                        float3 ratio3 = sum10.xyz / sum10.w;
                        float4 transformed3 = mul(float4(ratio2.xyz
                            - mul(float3(sum6, sum7, sum8), (float3x3)g_worldMatrix) * 0.016666668, 1.0),
                            g_viewProjMat);
                        float3 ratio4 = transformed3.xyz / transformed3.w;
                        float sum13 = ratio4.x * ratio5 - ratio5 * ratio3.x;
                        float2 sum14 = ratio4.yz - ratio3.yz;
                        float2 direction1 = normalize(float2(sum13, sum14.x));
                        float product12 = min(abs(direction1.x), abs(direction1.y))
                            * (1.0 / max(abs(direction1.x), abs(direction1.y)));
                        float product13 = product12 * product12;
                        float sum17 = product13 * (product13
                            * (product13 * (product13 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995) + 0.999866;
                        float product14 = product12 * sum17;

                        sum18 = product12 * sum17
                            + (abs(direction1.x) < abs(direction1.y) ? 1.5707964 - product14 * 2.0 : 0.0)
                            + (-direction1.x < direction1.x ? -3.1415927 : 0.0);
                        value19 = min(-direction1.x, -direction1.y);
                        value20 = max(-direction1.x, -direction1.y);
                        value16 = length(float3(sum13, sum14));
                    }

                    if (!UseEmitterMatrix)
                    {
                        value16 = length(float3(sum11, sum12));
                    }
                    else
                    {
                        value = value20 >= -value20 && value19 < -value19 ? -sum18 : sum18;
                    }

                    if (!UseEmitterMatrix)
                    {
                        value = value17 < -value17 && value18 >= -value18 ? -sum16 : sum16;
                    }

                    value1 = min(max(value16 * 200.0, 1.0), 4.0) * g_stretchPower * product8;
                }
                else
                {
                    value1 = product8;
                }

                value += value3;
                value2 = product8;
            }

            if (g_enableCollision)
            {
                float sum19 = g_nearFarPlane.y - g_nearFarPlane.x;
                float value21;
                float3 ratio6;

                if (UseEmitterMatrix)
                {
                    ratio6 = transformed.xyz / transformed.w;
                    value21 = ratio6.x;
                }
                else
                {
                    value21 = sum3;
                }

                float value22;

                if (UseEmitterMatrix)
                {
                    value22 = ratio6.y;
                }
                else
                {
                    value22 = sum4;
                }

                float value23;

                if (UseEmitterMatrix)
                {
                    value23 = ratio6.z;
                }
                else
                {
                    value23 = sum5;
                }

                float sum20 = g_cameraPos.x - value21;

                if (saturate((length(float3(sum20, g_cameraPos.y - value22, g_cameraPos.z - value23))
                    - g_nearFarPlane.x) / sum19) < g_physicsSimulationDistance)
                {
                    bool condition8 = 0.0 < sum;
                    bool value24;
                    float3 sum22, direction2;

                    if (!UseEmitterMatrix)
                    {
                        float4 transformed4 = mul(float4(float3(sum3, sum4, sum5), 1.0), g_viewProjMat);
                        float3 ratio7 = transformed4.xyz / transformed4.w;
                        bool3 condition = ratio7 >= float3(-1.0, -1.0, 0.0);
                        bool2 condition1 = 1.0 >= ratio7.xy;

                        if (condition1.y && condition.y && condition.x && condition.z && condition1.x)
                        {
                            float2 sum21 = ratio7.xy * float2(0.5, -0.5) + 0.5;

                            direction2 = normalize(tex2Dlod(g_GBufferChannel1Sampler, float4(sum21, 0.0, 0.0)).xyz
                                * 2.0 - 1.0);

                            float4 depthTexSample = tex2Dlod(g_depthTexSampler, float4(sum21, 0.0, 0.0));
                            float4 transformed5 = mul(float4(float3(ratio7.xy, depthTexSample.x), 1.0),
                                g_invViewProjMat);
                            float3 ratio8 = transformed5.xyz / transformed5.w;

                            sum22 = ratio8 - normalize(float3(ratio8.x - sum3, ratio8.y - sum4, ratio8.z - sum5))
                                * g_collisionSize * 0.5;

                            bool condition2 = 0.0 < depthTexSample.x;
                            float sum23 = sum22.x - sum3;
                            float sum24 = sum22.y - sum4;
                            float sum25 = sum22.z - sum5;
                            bool condition3 = length(float3(sum23, sum24, sum25)) < 1.1;
                            float dotProduct = dot(direction2, -normalize(float3(sum6, sum7, sum8)));

                            value24 = (1e-06 >= dotProduct ? false : dot(float3(sum23, sum24, sum25), direction2)
                                / dotProduct >= 0.0) && condition3 && condition2;
                        }
                        else
                        {
                            value24 = false;
                            sum22 = ratio7.zxy;
                            direction2 = asfloat(condition.zxy ? -1 : 0);
                        }
                    }
                    else
                    {
                        float4 transformed6 = mul(float4(ratio6, 1.0), g_viewProjMat);
                        float3 ratio9 = transformed6.xyz / transformed6.w;
                        bool3 condition4 = ratio9 >= float3(-1.0, -1.0, 0.0);
                        bool2 condition5 = 1.0 >= ratio9.xy;
                        bool value25;
                        float3 sum27, direction3;

                        if (condition5.y && condition4.y && condition4.x && condition4.z && condition5.x)
                        {
                            float2 sum26 = ratio9.xy * float2(0.5, -0.5) + 0.5;
                            float4 depthTexSample1 = tex2Dlod(g_depthTexSampler, float4(sum26, 0.0, 0.0));

                            direction3 = normalize(mul(normalize(tex2Dlod(g_GBufferChannel1Sampler,
                                float4(sum26, 0.0, 0.0)).xyz * 2.0 - 1.0), (float3x3)g_invWorldMatrix));

                            float4 transformed7 = mul(float4(float3(ratio9.xy, depthTexSample1.x), 1.0),
                                g_invViewProjMat);
                            float3 ratio10 = transformed7.xyz / transformed7.w;

                            sum27 = ratio10 - normalize(ratio10 - ratio6) * g_collisionSize * 0.5;

                            bool condition6 = 0.0 < depthTexSample1.x;
                            float3 sum28 = sum27 - ratio6;
                            bool condition7 = length(sum28) < 1.1;
                            float dotProduct1 = dot(direction3, -normalize(float3(sum6, sum7, sum8)));

                            value25 = (1e-06 >= dotProduct1 ? false : dot(sum28, direction3) / dotProduct1 >= 0.0)
                                && condition7 && condition6;
                        }
                        else
                        {
                            value25 = false;
                            sum27 = ratio9.zxy;
                            direction3 = float3(asfloat(condition5 ? -1 : 0), asfloat(condition4.y ? -1 : 0));
                        }

                        if (value25 && condition8)
                        {
                            if (g_killParticleOnCollisionHit)
                            {
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum3);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum4);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum5);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum6);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum7);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum8);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = 0u;
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                    * 0x10000u + f32tof16(value1);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                    * 0x10000u + f32tof16(value);
                            }
                            else
                            {
                                bool condition9 = g_maxVelocityOrientedBounces >= gpuVfxParticlesUAVValue10;
                                float value26 = g_isMeshParticle
                                    ? (condition9 ? sum6 : asfloat(gpuVfxParticlesUAVValue11))
                                    : asfloat(gpuVfxParticlesUAVValue11);
                                float value27 = g_isMeshParticle
                                    ? (condition9 ? sum7 : asfloat(gpuVfxParticlesUAVValue12))
                                    : asfloat(gpuVfxParticlesUAVValue12);
                                float value28 = g_isMeshParticle
                                    ? (condition9 ? sum8 : asfloat(gpuVfxParticlesUAVValue13))
                                    : asfloat(gpuVfxParticlesUAVValue13);
                                float3 value29 = abs(direction3.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                    : float3(0.0, 1.0, 0.0);
                                float3 direction4 = normalize(value29.zxy * direction3.zxy - direction3.yzx * value29);
                                float3 sum29 = direction3 * direction4.yzx - direction4 * direction3.yzx;
                                float dotProduct2 = dot(float3(sum6, sum7, sum8), direction4);
                                float dotProduct3 = dot(float3(sum6, sum7, sum8), direction3);
                                float dotProduct4 = dot(float3(sum6, sum7, sum8), sum29.yzx);
                                float value30 = max(1.0 - sum * g_frictionDamping * g_timeMult, 0.0001);
                                float3 sum30 = value30 * dotProduct4 * sum29
                                    + (value30 * dotProduct2 * direction4.zxy - direction3.zxy
                                    * (max(g_bounceDamping, 0.0) * dotProduct3));
                                float4 transformed8 = mul(float4(sum27, 1.0), g_invWorldMatrix);
                                float3 sum31 = sum * sum30 * g_timeMult + transformed8.zxy / transformed8.w;
                                uint value31 = gpuVfxParticlesUAVValue10 + 1u;

                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum31.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum31.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum31.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum30.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum30.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum30.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                    * 0x10000u + f32tof16(value1);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                    * 0x10000u + f32tof16(value);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = value31;
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = asuint(value26);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = asuint(value27);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = asuint(value28);

                                if (g_isMeshParticle)
                                {
                                    float4 transformed9 = mul(float4(sum31.yzx, 1.0), g_worldMatrix);
                                    float3 ratio11 = transformed9.xyz / transformed9.w;
                                    float product15 = product8 * g_modelRadius;
                                    float dotProduct5 = dot(g_frustumPlanesMain[0], float4(ratio11, 1.0));
                                    bool condition10 = dot(g_frustumPlanesMain[2], float4(ratio11, 1.0)) >= -product15
                                        && dot(g_frustumPlanesMain[1], float4(ratio11, 1.0)) >= -product15
                                        && dotProduct5 >= -product15;
                                    bool condition11 = dot(g_frustumPlanesMain[3], float4(ratio11, 1.0)) >= -product15;

                                    if (dot(g_frustumPlanesMain[5], float4(ratio11, 1.0)) >= -product15
                                        && dot(g_frustumPlanesMain[4], float4(ratio11, 1.0)) >= -product15
                                        && condition11 && condition10)
                                    {
                                        uint previous;

                                        InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 1u, previous);

                                        bool condition12 = previous >= g_maxParticleCount;

                                        if (condition12)
                                        {
                                            InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 0xffffffffu);
                                        }

                                        if (!condition12)
                                        {
                                            bool condition13 = g_maxVelocityOrientedBounces < value31;
                                            float3 direction5 = normalize(float3(condition13 ? value26 : product2,
                                                condition13 ? value27 : product3, condition13 ? value28 : product4));
                                            float3 value32 = abs(direction5.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                                : float3(0.0, 1.0, 0.0);
                                            float3 direction6 = normalize(value32.zxy * direction5.zxy - direction5.yzx
                                                * value32);
                                            float3 product16 = product8 * direction6;
                                            float3 product17 = product8
                                                * (direction5 * direction6.yzx - direction5.yzx * direction6);
                                            float3 product18 = product8 * direction5;
                                            uint value33 = 0x19660du * value10 + 0x3c6ef35fu;
                                            uint value34 = (value33 >> 16u ^ (value33 ^ 61u)) * 9u;
                                            uint value35 = (value34 ^ value34 >> 4u) * 0x27d4eb2du;
                                            uint value36 = value35 ^ value35 >> 15u;
                                            float sum32 = value3 * 2.0;
                                            float sum33 = float(value36) * 2.3283064e-10 * sum32 - value3;
                                            uint value37 = 0x19660du * value36 + 0x3c6ef35fu;
                                            uint value38 = (value37 >> 16u ^ (value37 ^ 61u)) * 9u;
                                            uint value39 = (value38 ^ value38 >> 4u) * 0x27d4eb2du;
                                            uint value40 = value39 ^ value39 >> 15u;
                                            float sum34 = sum32 * float(value40) * 2.3283064e-10 - value3;
                                            uint value41 = 0x19660du * value40 + 0x3c6ef35fu;
                                            uint value42 = (value41 >> 16u ^ (value41 ^ 61u)) * 9u;
                                            uint value43 = (value42 ^ value42 >> 4u) * 0x27d4eb2du;
                                            float sum35 = sum32 * float(value43 ^ value43 >> 15u) * 2.3283064e-10
                                                - value3;
                                            float value44 = sin(sum33);
                                            float value45 = cos(sum33);
                                            float value46 = sin(sum34);
                                            float value47 = cos(sum34);
                                            float value48 = sin(sum35);
                                            float value49 = cos(sum35);
                                            float product19 = value44 * value46;
                                            float sum36 = value45 * value49 + value48 * product19;
                                            float product20 = value47 * value48;
                                            float product21 = value45 * value46;
                                            float sum37 = value49 * product19 - value45 * value48;

                                            g_meshTransformInstancesUAV[previous << 2u] = mul((value48 * product21
                                                - value44 * value49) * product18
                                                + (sum36 * product16 + product17.yzx * product20),
                                                (float3x4)g_worldMatrix);

                                            uint3 value50 = (previous << 2) | (uint3(1u, 2u, 3u) & 3u);

                                            g_meshTransformInstancesUAV[value50.x] = mul((value44 * value48 + value49
                                                * product21) * product18
                                                + (sum37 * product16 + product17.yzx * (value47 * value49)),
                                                (float3x4)g_worldMatrix);
                                            g_meshTransformInstancesUAV[value50.y] = mul(value45 * value47 * product18
                                                + (value44 * value47 * product16 - product17.yzx * value46),
                                                (float3x4)g_worldMatrix);
                                            g_meshTransformInstancesUAV[value50.z] = transformed9;
                                        }
                                    }
                                }
                            }
                        }
                        else
                        {
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum3);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum4);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum5);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum6);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum7);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum8);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                * 0x10000u + f32tof16(value1);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                * 0x10000u + f32tof16(value);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = gpuVfxParticlesUAVValue10;
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = gpuVfxParticlesUAVValue11;
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = gpuVfxParticlesUAVValue12;
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = gpuVfxParticlesUAVValue13;

                            if (g_isMeshParticle)
                            {
                                float product22 = product8 * g_modelRadius;
                                float dotProduct6 = dot(g_frustumPlanesMain[0], float4(ratio6, 1.0));
                                bool condition14 = dot(g_frustumPlanesMain[2], float4(ratio6, 1.0)) >= -product22
                                    && dot(g_frustumPlanesMain[1], float4(ratio6, 1.0)) >= -product22
                                    && dotProduct6 >= -product22;
                                bool condition15 = dot(g_frustumPlanesMain[3], float4(ratio6, 1.0)) >= -product22;

                                if (dot(g_frustumPlanesMain[5], float4(ratio6, 1.0)) >= -product22
                                    && dot(g_frustumPlanesMain[4], float4(ratio6, 1.0)) >= -product22 && condition15
                                    && condition14)
                                {
                                    uint previous2;

                                    InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 1u, previous2);

                                    bool condition16 = previous2 >= g_maxParticleCount;

                                    if (condition16)
                                    {
                                        InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 0xffffffffu);
                                    }

                                    if (!condition16)
                                    {
                                        bool condition17 = g_maxVelocityOrientedBounces < gpuVfxParticlesUAVValue10;
                                        float3 direction7 = normalize(float3(condition17
                                            ? asfloat(gpuVfxParticlesUAVValue11) : product2, condition17
                                            ? asfloat(gpuVfxParticlesUAVValue12) : product3, condition17
                                            ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                                        float3 value51 = abs(direction7.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                            : float3(0.0, 1.0, 0.0);
                                        float3 direction8 = normalize(value51.zxy * direction7.zxy - direction7.yzx
                                            * value51);
                                        float3 product23 = product8 * direction8;
                                        float3 product24 = product8
                                            * (direction7 * direction8.yzx - direction7.yzx * direction8);
                                        float3 product25 = product8 * direction7;
                                        uint value52 = 0x19660du * value10 + 0x3c6ef35fu;
                                        uint value53 = (value52 >> 16u ^ (value52 ^ 61u)) * 9u;
                                        uint value54 = (value53 ^ value53 >> 4u) * 0x27d4eb2du;
                                        uint value55 = value54 ^ value54 >> 15u;
                                        float sum38 = value3 * 2.0;
                                        float sum39 = float(value55) * 2.3283064e-10 * sum38 - value3;
                                        uint value56 = 0x19660du * value55 + 0x3c6ef35fu;
                                        uint value57 = (value56 >> 16u ^ (value56 ^ 61u)) * 9u;
                                        uint value58 = (value57 ^ value57 >> 4u) * 0x27d4eb2du;
                                        uint value59 = value58 ^ value58 >> 15u;
                                        float sum40 = sum38 * float(value59) * 2.3283064e-10 - value3;
                                        uint value60 = 0x19660du * value59 + 0x3c6ef35fu;
                                        uint value61 = (value60 >> 16u ^ (value60 ^ 61u)) * 9u;
                                        uint value62 = (value61 ^ value61 >> 4u) * 0x27d4eb2du;
                                        float sum41 = sum38 * float(value62 ^ value62 >> 15u) * 2.3283064e-10 - value3;
                                        float value63 = sin(sum39);
                                        float value64 = cos(sum39);
                                        float value65 = sin(sum40);
                                        float value66 = cos(sum40);
                                        float value67 = sin(sum41);
                                        float value68 = cos(sum41);
                                        float product26 = value63 * value65;
                                        float sum42 = value64 * value68 + value67 * product26;
                                        float product27 = value66 * value67;
                                        float product28 = value64 * value65;
                                        float sum43 = value68 * product26 - value64 * value67;

                                        g_meshTransformInstancesUAV[previous2 << 2u] = mul((value67 * product28
                                            - value63 * value68) * product25
                                            + (sum42 * product23 + product24.yzx * product27), (float3x4)g_worldMatrix);

                                        uint3 value69 = (previous2 << 2) | (uint3(1u, 2u, 3u) & 3u);

                                        g_meshTransformInstancesUAV[value69.x] = mul((value63 * value67 + value68
                                            * product28) * product25
                                            + (sum43 * product23 + product24.yzx * (value66 * value68)),
                                            (float3x4)g_worldMatrix);
                                        g_meshTransformInstancesUAV[value69.y] = mul(value64 * value66 * product25
                                            + (value63 * value66 * product23 - product24.yzx * value65),
                                            (float3x4)g_worldMatrix);
                                        g_meshTransformInstancesUAV[value69.z] = transformed;
                                    }
                                }
                            }
                        }
                    }

                    if (!UseEmitterMatrix)
                    {
                        if (value24 && condition8)
                        {
                            if (g_killParticleOnCollisionHit)
                            {
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum3);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum4);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum5);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum6);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum7);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum8);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = 0u;
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                    * 0x10000u + f32tof16(value1);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                    * 0x10000u + f32tof16(value);
                            }
                            else
                            {
                                bool condition18 = g_maxVelocityOrientedBounces >= gpuVfxParticlesUAVValue10;
                                float value70 = g_isMeshParticle
                                    ? (condition18 ? sum6 : asfloat(gpuVfxParticlesUAVValue11))
                                    : asfloat(gpuVfxParticlesUAVValue11);
                                float value71 = g_isMeshParticle
                                    ? (condition18 ? sum7 : asfloat(gpuVfxParticlesUAVValue12))
                                    : asfloat(gpuVfxParticlesUAVValue12);
                                float value72 = g_isMeshParticle
                                    ? (condition18 ? sum8 : asfloat(gpuVfxParticlesUAVValue13))
                                    : asfloat(gpuVfxParticlesUAVValue13);
                                float3 value73 = abs(direction2.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                    : float3(0.0, 1.0, 0.0);
                                float3 direction9 = normalize(value73.zxy * direction2.zxy - direction2.yzx * value73);
                                float3 sum44 = direction2 * direction9.yzx - direction2.yzx * direction9;
                                float dotProduct7 = dot(float3(sum6, sum7, sum8), direction9);
                                float dotProduct8 = dot(float3(sum6, sum7, sum8), direction2);
                                float dotProduct9 = dot(float3(sum6, sum7, sum8), sum44.yzx);
                                float value74 = max(1.0 - sum * g_frictionDamping * g_timeMult, 0.0001);
                                float3 sum45 = value74 * dotProduct9 * sum44
                                    + (value74 * dotProduct7 * direction9.zxy - direction2.zxy
                                    * (max(g_bounceDamping, 0.0) * dotProduct8));
                                float3 sum46 = sum * sum45 * g_timeMult + sum22.zxy;
                                uint value75 = gpuVfxParticlesUAVValue10 + 1u;

                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum46.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum46.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum46.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum45.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum45.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum45.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                    * 0x10000u + f32tof16(value1);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                    * 0x10000u + f32tof16(value);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = value75;
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = asuint(value70);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = asuint(value71);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = asuint(value72);

                                if (g_isMeshParticle)
                                {
                                    float product29 = product8 * g_modelRadius;
                                    float dotProduct10 = dot(g_frustumPlanesMain[0], float4(sum46.yzx, 1.0));
                                    bool condition19 = dot(g_frustumPlanesMain[2],
                                        float4(sum46.yzx, 1.0)) >= -product29
                                        && dot(g_frustumPlanesMain[1], float4(sum46.yzx, 1.0)) >= -product29
                                        && dotProduct10 >= -product29;
                                    bool condition20 = dot(g_frustumPlanesMain[3],
                                        float4(sum46.yzx, 1.0)) >= -product29;

                                    if (dot(g_frustumPlanesMain[5], float4(sum46.yzx, 1.0)) >= -product29
                                        && dot(g_frustumPlanesMain[4], float4(sum46.yzx, 1.0)) >= -product29
                                        && condition20 && condition19)
                                    {
                                        uint previous4;

                                        InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 1u, previous4);

                                        bool condition21 = previous4 >= g_maxParticleCount;

                                        if (condition21)
                                        {
                                            InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 0xffffffffu);
                                        }

                                        if (!condition21)
                                        {
                                            bool condition22 = g_maxVelocityOrientedBounces < value75;
                                            float3 direction10 = normalize(float3(condition22 ? value70 : product2,
                                                condition22 ? value71 : product3, condition22 ? value72 : product4));
                                            float3 value76 = abs(direction10.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                                : float3(0.0, 1.0, 0.0);
                                            float3 direction11 = normalize(value76.zxy * direction10.zxy
                                                - direction10.yzx * value76);
                                            float3 product30 = product8 * direction11;
                                            float3 product31 = product8
                                                * (direction10 * direction11.yzx - direction10.yzx * direction11);
                                            float3 product32 = product8 * direction10;
                                            uint value77 = 0x19660du * value10 + 0x3c6ef35fu;
                                            uint value78 = (value77 >> 16u ^ (value77 ^ 61u)) * 9u;
                                            uint value79 = (value78 ^ value78 >> 4u) * 0x27d4eb2du;
                                            uint value80 = value79 ^ value79 >> 15u;
                                            float sum47 = value3 * 2.0;
                                            float sum48 = float(value80) * 2.3283064e-10 * sum47 - value3;
                                            uint value81 = 0x19660du * value80 + 0x3c6ef35fu;
                                            uint value82 = (value81 >> 16u ^ (value81 ^ 61u)) * 9u;
                                            uint value83 = (value82 ^ value82 >> 4u) * 0x27d4eb2du;
                                            uint value84 = value83 ^ value83 >> 15u;
                                            float sum49 = sum47 * float(value84) * 2.3283064e-10 - value3;
                                            uint value85 = 0x19660du * value84 + 0x3c6ef35fu;
                                            uint value86 = (value85 >> 16u ^ (value85 ^ 61u)) * 9u;
                                            uint value87 = (value86 ^ value86 >> 4u) * 0x27d4eb2du;
                                            float sum50 = sum47 * float(value87 ^ value87 >> 15u) * 2.3283064e-10
                                                - value3;
                                            float value88 = sin(sum48);
                                            float value89 = cos(sum48);
                                            float value90 = sin(sum49);
                                            float value91 = cos(sum49);
                                            float value92 = sin(sum50);
                                            float value93 = cos(sum50);
                                            float product33 = value88 * value90;
                                            float sum51 = value89 * value93 + value92 * product33;
                                            float product34 = value89 * value90;
                                            float product35 = value93 * product33;

                                            g_meshTransformInstancesUAV[previous4 << 2u] = float4((value92 * product34
                                                - value88 * value93) * product32
                                                + (sum51 * product30 + product31.yzx * (value91 * value92)), 0.0);

                                            uint3 value94 = (previous4 << 2) | (uint3(1u, 2u, 3u) & 3u);

                                            g_meshTransformInstancesUAV[value94.x] = float4((value88 * value92
                                                + value93 * product34) * product32
                                                + ((product35 - value89 * value92) * product30 + product31.yzx
                                                * (value91 * value93)), 0.0);
                                            g_meshTransformInstancesUAV[value94.y] = float4(value89 * value91
                                                * product32 + (value88 * value91 * product30 - product31.yzx
                                                * value90), 0.0);
                                            g_meshTransformInstancesUAV[value94.z] = float4(sum46.yzx, 1.0);
                                        }
                                    }
                                }
                            }
                        }
                        else
                        {
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum3);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum4);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum5);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum6);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum7);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum8);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                * 0x10000u + f32tof16(value1);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                * 0x10000u + f32tof16(value);
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = gpuVfxParticlesUAVValue10;
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = gpuVfxParticlesUAVValue11;
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = gpuVfxParticlesUAVValue12;
                            g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = gpuVfxParticlesUAVValue13;

                            if (g_isMeshParticle)
                            {
                                float product36 = product8 * g_modelRadius;
                                float dotProduct11 = dot(g_frustumPlanesMain[0], float4(sum3, sum4, sum5, 1.0));
                                bool condition23 = dot(g_frustumPlanesMain[2],
                                    float4(sum3, sum4, sum5, 1.0)) >= -product36
                                    && dot(g_frustumPlanesMain[1], float4(sum3, sum4, sum5, 1.0)) >= -product36
                                    && dotProduct11 >= -product36;
                                bool condition24 = dot(g_frustumPlanesMain[3],
                                    float4(sum3, sum4, sum5, 1.0)) >= -product36;

                                if (dot(g_frustumPlanesMain[5], float4(sum3, sum4, sum5, 1.0)) >= -product36
                                    && dot(g_frustumPlanesMain[4], float4(sum3, sum4, sum5, 1.0)) >= -product36
                                    && condition24 && condition23)
                                {
                                    uint previous6;

                                    InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 1u, previous6);

                                    bool condition25 = previous6 >= g_maxParticleCount;

                                    if (condition25)
                                    {
                                        InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 0xffffffffu);
                                    }

                                    if (!condition25)
                                    {
                                        bool condition26 = g_maxVelocityOrientedBounces < gpuVfxParticlesUAVValue10;
                                        float3 direction12 = normalize(float3(condition26
                                            ? asfloat(gpuVfxParticlesUAVValue11) : product2, condition26
                                            ? asfloat(gpuVfxParticlesUAVValue12) : product3, condition26
                                            ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                                        float3 value95 = abs(direction12.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                            : float3(0.0, 1.0, 0.0);
                                        float3 direction13 = normalize(value95.zxy * direction12.zxy - direction12.yzx
                                            * value95);
                                        float3 product37 = product8 * direction13;
                                        float3 product38 = product8
                                            * (direction12 * direction13.yzx - direction12.yzx * direction13);
                                        float3 product39 = product8 * direction12;
                                        uint value96 = 0x19660du * value10 + 0x3c6ef35fu;
                                        uint value97 = (value96 >> 16u ^ (value96 ^ 61u)) * 9u;
                                        uint value98 = (value97 ^ value97 >> 4u) * 0x27d4eb2du;
                                        uint value99 = value98 ^ value98 >> 15u;
                                        float sum52 = value3 * 2.0;
                                        float sum53 = float(value99) * 2.3283064e-10 * sum52 - value3;
                                        uint value100 = 0x19660du * value99 + 0x3c6ef35fu;
                                        uint value101 = (value100 >> 16u ^ (value100 ^ 61u)) * 9u;
                                        uint value102 = (value101 ^ value101 >> 4u) * 0x27d4eb2du;
                                        uint value103 = value102 ^ value102 >> 15u;
                                        float sum54 = sum52 * float(value103) * 2.3283064e-10 - value3;
                                        uint value104 = 0x19660du * value103 + 0x3c6ef35fu;
                                        uint value105 = (value104 >> 16u ^ (value104 ^ 61u)) * 9u;
                                        uint value106 = (value105 ^ value105 >> 4u) * 0x27d4eb2du;
                                        float sum55 = sum52 * float(value106 ^ value106 >> 15u) * 2.3283064e-10
                                            - value3;
                                        float value107 = sin(sum53);
                                        float value108 = cos(sum53);
                                        float value109 = sin(sum54);
                                        float value110 = cos(sum54);
                                        float value111 = sin(sum55);
                                        float value112 = cos(sum55);
                                        float product40 = value107 * value109;
                                        float sum56 = value108 * value112 + value111 * product40;
                                        float product41 = value108 * value109;
                                        float product42 = value112 * product40;

                                        g_meshTransformInstancesUAV[previous6 << 2u] = float4((value111 * product41
                                            - value107 * value112) * product39
                                            + (sum56 * product37 + product38.yzx * (value110 * value111)), 0.0);

                                        uint3 value113 = (previous6 << 2) | (uint3(1u, 2u, 3u) & 3u);

                                        g_meshTransformInstancesUAV[value113.x] = float4((value107 * value111
                                            + value112 * product41) * product39
                                            + ((product42 - value108 * value111) * product37 + product38.yzx
                                            * (value110 * value112)), 0.0);
                                        g_meshTransformInstancesUAV[value113.y] = float4(value108 * value110
                                            * product39 + (value107 * value110 * product37 - product38.yzx * value109),
                                            0.0);
                                        g_meshTransformInstancesUAV[value113.z] = float4(sum3, sum4, sum5, 1.0);
                                    }
                                }
                            }
                        }
                    }
                }
                else
                {
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum3);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum4);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum5);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum6);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum7);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum8);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2) * 0x10000u
                        + f32tof16(value1);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3) * 0x10000u
                        + f32tof16(value);
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = gpuVfxParticlesUAVValue10;
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = gpuVfxParticlesUAVValue11;
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = gpuVfxParticlesUAVValue12;
                    g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = gpuVfxParticlesUAVValue13;

                    if (g_isMeshParticle)
                    {
                        float product43 = product8 * g_modelRadius;
                        float dotProduct12 = dot(g_frustumPlanesMain[0], float4(value21, value22, value23, 1.0));
                        bool condition27 = dot(g_frustumPlanesMain[2],
                            float4(value21, value22, value23, 1.0)) >= -product43
                            && dot(g_frustumPlanesMain[1], float4(value21, value22, value23, 1.0)) >= -product43
                            && dotProduct12 >= -product43;
                        bool condition28 = dot(g_frustumPlanesMain[3],
                            float4(value21, value22, value23, 1.0)) >= -product43;

                        if (dot(g_frustumPlanesMain[5], float4(value21, value22, value23, 1.0)) >= -product43
                            && dot(g_frustumPlanesMain[4], float4(value21, value22, value23, 1.0)) >= -product43
                            && condition28 && condition27)
                        {
                            uint previous8;

                            InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 1u, previous8);

                            bool condition29 = previous8 >= g_maxParticleCount;

                            if (condition29)
                            {
                                InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 0xffffffffu);
                            }

                            if (!condition29)
                            {
                                bool condition30 = g_maxVelocityOrientedBounces < gpuVfxParticlesUAVValue10;
                                float3 direction14 = normalize(float3(condition30 ? asfloat(gpuVfxParticlesUAVValue11)
                                    : product2, condition30 ? asfloat(gpuVfxParticlesUAVValue12) : product3,
                                    condition30 ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                                float3 value114 = abs(direction14.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                    : float3(0.0, 1.0, 0.0);
                                float3 direction15 = normalize(value114.zxy * direction14.zxy - direction14.yzx
                                    * value114);
                                float3 product44 = product8 * direction15;
                                float3 product45 = product8
                                    * (direction14 * direction15.yzx - direction14.yzx * direction15);
                                float3 product46 = product8 * direction14;
                                uint value115 = 0x19660du * value10 + 0x3c6ef35fu;
                                uint value116 = (value115 >> 16u ^ (value115 ^ 61u)) * 9u;
                                uint value117 = (value116 ^ value116 >> 4u) * 0x27d4eb2du;
                                uint value118 = value117 ^ value117 >> 15u;
                                float sum57 = value3 * 2.0;
                                float sum58 = float(value118) * 2.3283064e-10 * sum57 - value3;
                                uint value119 = 0x19660du * value118 + 0x3c6ef35fu;
                                uint value120 = (value119 >> 16u ^ (value119 ^ 61u)) * 9u;
                                uint value121 = (value120 ^ value120 >> 4u) * 0x27d4eb2du;
                                uint value122 = value121 ^ value121 >> 15u;
                                float sum59 = sum57 * float(value122) * 2.3283064e-10 - value3;
                                uint value123 = 0x19660du * value122 + 0x3c6ef35fu;
                                uint value124 = (value123 >> 16u ^ (value123 ^ 61u)) * 9u;
                                uint value125 = (value124 ^ value124 >> 4u) * 0x27d4eb2du;
                                float sum60 = sum57 * float(value125 ^ value125 >> 15u) * 2.3283064e-10 - value3;
                                float value126 = sin(sum58);
                                float value127 = cos(sum58);
                                float value128 = sin(sum59);
                                float value129 = cos(sum59);
                                float value130 = sin(sum60);
                                float value131 = cos(sum60);
                                float product47 = value126 * value128;
                                float product48 = value130 * product47;
                                float product49 = value127 * value128;
                                float product50 = value131 * product47;
                                float3 sum61 = (value130 * product49 - value126 * value131) * product46
                                    + ((value127 * value131 + product48) * product44 + product45.yzx
                                    * (value129 * value130));
                                float3 sum62 = (value126 * value130 + value131 * product49) * product46
                                    + ((product50 - value127 * value130) * product44 + product45.yzx
                                    * (value129 * value131));
                                float3 sum63 = value127 * value129 * product46
                                    + (value126 * value129 * product44 - product45.yzx * value128);
                                uint3 value135 = (previous8 << 2) | (uint3(1u, 2u, 3u) & 3u);
                                float value132;
                                float4 transformed11, transformed12;

                                if (UseEmitterMatrix)
                                {
                                    float4 transformed10 = mul(sum61, (float3x4)g_worldMatrix);

                                    transformed11 = mul(sum62, (float3x4)g_worldMatrix);
                                    transformed12 = mul(sum63, (float3x4)g_worldMatrix);
                                    sum61 = transformed10.xyz;
                                    value132 = transformed10.w;
                                }
                                else
                                {
                                    value132 = 0.0;
                                }

                                float value133;

                                if (UseEmitterMatrix)
                                {
                                    sum62 = transformed11.xyz;
                                    value133 = transformed11.w;
                                }
                                else
                                {
                                    value133 = 0.0;
                                }

                                float value134;

                                if (UseEmitterMatrix)
                                {
                                    sum63 = transformed12.xyz;
                                    value134 = transformed12.w;
                                }
                                else
                                {
                                    value134 = 0.0;
                                }

                                g_meshTransformInstancesUAV[previous8 << 2u] = float4(sum61, value132);
                                g_meshTransformInstancesUAV[value135.x] = float4(sum62, value133);
                                g_meshTransformInstancesUAV[value135.y] = float4(sum63, value134);
                                g_meshTransformInstancesUAV[value135.z] = float4(value12, value13, value14, value15);
                            }
                        }
                    }
                }
            }
            else
            {
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum3);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum4);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum5);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum6);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum7);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum8);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2) * 0x10000u
                    + f32tof16(value1);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3) * 0x10000u
                    + f32tof16(value);
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = gpuVfxParticlesUAVValue10;
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = gpuVfxParticlesUAVValue11;
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = gpuVfxParticlesUAVValue12;
                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = gpuVfxParticlesUAVValue13;

                if (g_isMeshParticle)
                {
                    float product51 = product8 * g_modelRadius;

                    if (UseEmitterMatrix)
                    {
                        float3 ratio12 = transformed.xyz / transformed.w;

                        sum3 = ratio12.x;
                        sum4 = ratio12.y;
                        sum5 = ratio12.z;
                    }

                    float dotProduct13 = dot(g_frustumPlanesMain[0], float4(sum3, sum4, sum5, 1.0));
                    bool condition31 = dot(g_frustumPlanesMain[2], float4(sum3, sum4, sum5, 1.0)) >= -product51
                        && dot(g_frustumPlanesMain[1], float4(sum3, sum4, sum5, 1.0)) >= -product51
                        && dotProduct13 >= -product51;
                    bool condition32 = dot(g_frustumPlanesMain[3], float4(sum3, sum4, sum5, 1.0)) >= -product51;

                    if (dot(g_frustumPlanesMain[5], float4(sum3, sum4, sum5, 1.0)) >= -product51
                        && dot(g_frustumPlanesMain[4], float4(sum3, sum4, sum5, 1.0)) >= -product51 && condition32
                        && condition31)
                    {
                        uint previous10;

                        InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 1u, previous10);

                        bool condition33 = previous10 >= g_maxParticleCount;

                        if (condition33)
                        {
                            InterlockedAdd(g_indirectionCommandDrawMeshUAV[1u], 0xffffffffu);
                        }

                        if (!condition33)
                        {
                            bool condition34 = g_maxVelocityOrientedBounces < gpuVfxParticlesUAVValue10;
                            float3 direction16 = normalize(float3(condition34 ? asfloat(gpuVfxParticlesUAVValue11)
                                : product2, condition34 ? asfloat(gpuVfxParticlesUAVValue12) : product3, condition34
                                ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                            float3 value136 = abs(direction16.y) < 0.99 ? float3(0.0, 0.0, 1.0) : float3(0.0, 1.0, 0.0);
                            float3 direction17 = normalize(value136.zxy * direction16.zxy - direction16.yzx * value136);
                            float3 product52 = product8 * direction17;
                            float3 product53 = product8
                                * (direction16 * direction17.yzx - direction16.yzx * direction17);
                            float3 product54 = product8 * direction16;
                            uint value137 = 0x19660du * value10 + 0x3c6ef35fu;
                            uint value138 = (value137 >> 16u ^ (value137 ^ 61u)) * 9u;
                            uint value139 = (value138 ^ value138 >> 4u) * 0x27d4eb2du;
                            uint value140 = value139 ^ value139 >> 15u;
                            float sum64 = value3 * 2.0;
                            float sum65 = float(value140) * 2.3283064e-10 * sum64 - value3;
                            uint value141 = 0x19660du * value140 + 0x3c6ef35fu;
                            uint value142 = (value141 >> 16u ^ (value141 ^ 61u)) * 9u;
                            uint value143 = (value142 ^ value142 >> 4u) * 0x27d4eb2du;
                            uint value144 = value143 ^ value143 >> 15u;
                            float sum66 = sum64 * float(value144) * 2.3283064e-10 - value3;
                            uint value145 = 0x19660du * value144 + 0x3c6ef35fu;
                            uint value146 = (value145 >> 16u ^ (value145 ^ 61u)) * 9u;
                            uint value147 = (value146 ^ value146 >> 4u) * 0x27d4eb2du;
                            float sum67 = sum64 * float(value147 ^ value147 >> 15u) * 2.3283064e-10 - value3;
                            float value148 = sin(sum65);
                            float value149 = cos(sum65);
                            float value150 = sin(sum66);
                            float value151 = cos(sum66);
                            float value152 = sin(sum67);
                            float value153 = cos(sum67);
                            float product55 = value148 * value150;
                            float product56 = value152 * product55;
                            float product57 = value149 * value150;
                            float product58 = value153 * product55;
                            float3 sum68 = (value152 * product57 - value148 * value153) * product54
                                + ((value149 * value153 + product56) * product52 + product53.yzx
                                * (value151 * value152));
                            float3 sum69 = (value148 * value152 + value153 * product57) * product54
                                + ((product58 - value149 * value152) * product52 + product53.yzx
                                * (value151 * value153));
                            float3 sum70 = value149 * value151 * product54
                                + (value148 * value151 * product52 - product53.yzx * value150);
                            uint3 value157 = (previous10 << 2) | (uint3(1u, 2u, 3u) & 3u);
                            float value154;
                            float4 transformed14, transformed15;

                            if (UseEmitterMatrix)
                            {
                                float4 transformed13 = mul(sum68, (float3x4)g_worldMatrix);

                                transformed14 = mul(sum69, (float3x4)g_worldMatrix);
                                transformed15 = mul(sum70, (float3x4)g_worldMatrix);
                                sum68 = transformed13.xyz;
                                value154 = transformed13.w;
                            }
                            else
                            {
                                value154 = 0.0;
                            }

                            float value155;

                            if (UseEmitterMatrix)
                            {
                                sum69 = transformed14.xyz;
                                value155 = transformed14.w;
                            }
                            else
                            {
                                value155 = 0.0;
                            }

                            float value156;

                            if (UseEmitterMatrix)
                            {
                                sum70 = transformed15.xyz;
                                value156 = transformed15.w;
                            }
                            else
                            {
                                value156 = 0.0;
                            }

                            g_meshTransformInstancesUAV[previous10 << 2u] = float4(sum68, value154);
                            g_meshTransformInstancesUAV[value157.x] = float4(sum69, value155);
                            g_meshTransformInstancesUAV[value157.y] = float4(sum70, value156);
                            g_meshTransformInstancesUAV[value157.z] = float4(value12, value13, value14, value15);
                        }
                    }
                }
            }
        }
    }
}

technique Simulation
{
    pass p0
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
            DepthFunc = GEQUAL;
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_useEmitterMatrix);
    }
}

