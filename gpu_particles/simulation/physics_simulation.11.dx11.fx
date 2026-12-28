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

SamplerState SS_FILTER_POINT_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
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
        uint4 particlesIndirectionPerVfxSRVSample = g_particlesIndirectionPerVfxSRV.Load(int(g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID + 32u)).x + dispatchThreadID.x));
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
                    bool value27;
                    float3 sum38, transformed5;

                    if (!UseEmitterMatrix)
                    {
                        float4 transformed4 = mul(float4(float3(sum3, sum4, sum5), 1.0), g_viewProjMat);
                        float3 ratio7 = transformed4.xyz / transformed4.w;
                        bool3 condition = ratio7 >= float3(-1.0, -1.0, 0.0);
                        bool2 condition1 = 1.0 >= ratio7.xy;

                        if (condition1.y && condition.y && condition.x && condition.z && condition1.x)
                        {
                            float2 sum21 = ratio7.xy * float2(0.5, -0.5) + 0.5;
                            float4 depthTexSample = g_depthTex.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, sum21);
                            float4 depthTexSample1 = g_depthTex.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, sum21,
                                int2(1, 1));
                            float3 ratio8 = g_projMat[3].z / (depthTexSample.xyz - g_projMat[2].z);
                            float2 sum22 = ratio8.xz - ratio8.y;
                            float2 sum23 = g_projMat[3].z / (depthTexSample1.xz - g_projMat[2].z) - ratio8.y;
                            float2 product15 = (sum23.yx - sum22) * 0.5;
                            float product16 = ratio8.y * 0.011;
                            float2 factor = saturate(1.25 - min(abs(sum22), abs(sum22 + product15)) / product16);
                            float2 factor1 = saturate(1.25 - min(abs(sum23), abs(sum23 - product15.yx)) / product16);
                            float4 sum24 = g_invViewProjMat[0].w * g_viewMat[3]
                                + (g_invViewProjMat[0].z * g_viewMat[2]
                                + (g_invViewProjMat[0].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[0].y));
                            float4 sum25 = g_invViewProjMat[1].w * g_viewMat[3]
                                + (g_invViewProjMat[1].z * g_viewMat[2]
                                + (g_invViewProjMat[1].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[1].y));
                            float4 sum26 = g_invViewProjMat[2].w * g_viewMat[3]
                                + (g_invViewProjMat[2].z * g_viewMat[2]
                                + (g_invViewProjMat[2].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[2].y));
                            float4 sum27 = g_invViewProjMat[3].w * g_viewMat[3]
                                + (g_invViewProjMat[3].z * g_viewMat[2]
                                + (g_invViewProjMat[3].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[3].y));
                            float4 sum28 = sum27 + (depthTexSample.y * sum26
                                + ((sum21.x * 2.0 - 1.0) * sum24 + sum25 * ((1.0 - sum21.y) * 2.0 - 1.0)));
                            float3 ratio9 = sum28.xyz / sum28.w;
                            float2 sum30 = ((g_screen.zw * float2(-1.0, 0.0) + sum21) * float2(1.0, -1.0)
                                + float2(0.0, 1.0)) * 2.0 - 1.0;
                            float4 product17 = sum25 * sum30.y;
                            float4 sum31 = sum27 + (depthTexSample.x * sum26 + (sum30.x * sum24 + product17));
                            float2 sum29 = g_screen.zw + sum21;
                            float4 sum32 = sum27 + (depthTexSample1.z * sum26
                                + (((sum29.x * 1.0 + 0.0) * 2.0 - 1.0) * sum24 + product17));
                            float2 sum33 = ((g_screen.zw * float2(0.0, -1.0) + sum21) * float2(1.0, -1.0)
                                + float2(0.0, 1.0)) * 2.0 - 1.0;
                            float4 product18 = sum33.x * sum24;
                            float4 sum34 = sum27 + (depthTexSample.z * sum26 + (product18 + sum25 * sum33.y));
                            float4 sum35 = sum27 + (depthTexSample1.x * sum26
                                + (product18 + sum25 * ((1.0 - sum29.y * 1.0) * 2.0 - 1.0)));
                            float sum36 = factor.y * factor1.y + 0.01;
                            float value24 = min(factor.x * factor.y + 0.01, 1.0);
                            float value25 = min(factor1.y * factor1.x + 0.01, 1.0);
                            float value26 = min(factor1.x * factor.x + 0.01, 1.0);
                            float3 direction2 = normalize(sum31.yzx / sum31.w - ratio9.yzx);
                            float3 direction3 = normalize(sum32.zxy / sum32.w - ratio9.zxy);
                            float3 direction4 = normalize(sum34.zxy / sum34.w - ratio9.zxy);
                            float3 direction5 = normalize(sum35.zxy / sum35.w - ratio9.zxy);
                            float3 sum37 = value24 * (direction2 * direction4 - direction4.zxy * direction2.yzx)
                                + (direction4.zxy * direction3 - direction3.zxy * direction4) * min(sum36, 1.0);
                            float3 product19 = direction5 * direction3.yzx;

                            transformed5 = mul(normalize(value26
                                * (direction5.zxy * direction2.yzx - direction2 * direction5)
                                + (value25 * (direction3.zxy * direction5 - product19.zxy) + sum37)),
                                (float3x3)g_invViewMat);

                            float4 transformed6 = mul(float4(float3(ratio7.xy, depthTexSample.y), 1.0),
                                g_invViewProjMat);
                            float3 ratio10 = transformed6.xyz / transformed6.w;

                            sum38 = ratio10 - normalize(float3(ratio10.x - sum3, ratio10.y - sum4, ratio10.z - sum5))
                                * g_collisionSize * 0.5;

                            bool condition2 = 0.0 < depthTexSample.y;
                            float sum39 = sum38.x - sum3;
                            float sum40 = sum38.y - sum4;
                            float sum41 = sum38.z - sum5;
                            bool condition3 = length(float3(sum39, sum40, sum41)) < 1.1;
                            float dotProduct = dot(transformed5, -normalize(float3(sum6, sum7, sum8)));

                            value27 = (1e-06 >= dotProduct ? false : dot(float3(sum39, sum40, sum41), transformed5)
                                / dotProduct >= 0.0) && condition3 && condition2;
                        }
                        else
                        {
                            value27 = false;
                            sum38 = ratio7.zxy;
                            transformed5 = asfloat(condition.zxy ? -1 : 0);
                        }
                    }
                    else
                    {
                        float4 transformed7 = mul(float4(ratio6, 1.0), g_viewProjMat);
                        float3 ratio11 = transformed7.xyz / transformed7.w;
                        bool3 condition4 = ratio11 >= float3(-1.0, -1.0, 0.0);
                        bool2 condition5 = 1.0 >= ratio11.xy;
                        bool value32;
                        float3 sum59, direction10;

                        if (condition5.y && condition4.y && condition4.x && condition4.z && condition5.x)
                        {
                            float2 sum42 = ratio11.xy * float2(0.5, -0.5) + 0.5;
                            float4 depthTexSample2 = g_depthTex.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, sum42);
                            float4 depthTexSample3 = g_depthTex.GatherRed(SS_FILTER_POINT_ADDRESS_WRAP_shared, sum42,
                                int2(1, 1));
                            float3 ratio12 = g_projMat[3].z / (depthTexSample2.xyz - g_projMat[2].z);
                            float2 sum43 = ratio12.xz - ratio12.y;
                            float2 sum44 = g_projMat[3].z / (depthTexSample3.xz - g_projMat[2].z) - ratio12.y;
                            float2 product20 = (sum44.yx - sum43) * 0.5;
                            float product21 = ratio12.y * 0.011;
                            float2 factor2 = saturate(1.25 - min(abs(sum43), abs(sum43 + product20)) / product21);
                            float2 factor3 = saturate(1.25 - min(abs(sum44), abs(sum44 - product20.yx)) / product21);
                            float4 sum45 = g_invViewProjMat[0].w * g_viewMat[3]
                                + (g_invViewProjMat[0].z * g_viewMat[2]
                                + (g_invViewProjMat[0].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[0].y));
                            float4 sum46 = g_invViewProjMat[1].w * g_viewMat[3]
                                + (g_invViewProjMat[1].z * g_viewMat[2]
                                + (g_invViewProjMat[1].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[1].y));
                            float4 sum47 = g_invViewProjMat[2].w * g_viewMat[3]
                                + (g_invViewProjMat[2].z * g_viewMat[2]
                                + (g_invViewProjMat[2].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[2].y));
                            float4 sum48 = g_invViewProjMat[3].w * g_viewMat[3]
                                + (g_invViewProjMat[3].z * g_viewMat[2]
                                + (g_invViewProjMat[3].x * g_viewMat[0] + g_viewMat[1] * g_invViewProjMat[3].y));
                            float4 sum49 = sum48 + (depthTexSample2.y * sum47
                                + ((sum42.x * 2.0 - 1.0) * sum45 + sum46 * ((1.0 - sum42.y) * 2.0 - 1.0)));
                            float3 ratio13 = sum49.xyz / sum49.w;
                            float2 sum51 = ((g_screen.zw * float2(-1.0, 0.0) + sum42) * float2(1.0, -1.0)
                                + float2(0.0, 1.0)) * 2.0 - 1.0;
                            float4 product22 = sum46 * sum51.y;
                            float4 sum52 = sum48 + (depthTexSample2.x * sum47 + (sum51.x * sum45 + product22));
                            float2 sum50 = g_screen.zw + sum42;
                            float4 sum53 = sum48 + (depthTexSample3.z * sum47
                                + (((sum50.x * 1.0 + 0.0) * 2.0 - 1.0) * sum45 + product22));
                            float2 sum54 = ((g_screen.zw * float2(0.0, -1.0) + sum42) * float2(1.0, -1.0)
                                + float2(0.0, 1.0)) * 2.0 - 1.0;
                            float4 product23 = sum54.x * sum45;
                            float4 sum55 = sum48 + (depthTexSample2.z * sum47 + (product23 + sum46 * sum54.y));
                            float4 sum56 = sum48 + (depthTexSample3.x * sum47
                                + (product23 + sum46 * ((1.0 - sum50.y * 1.0) * 2.0 - 1.0)));
                            float value28 = min(factor2.x * factor2.y + 0.01, 1.0);
                            float value29 = min(factor2.y * factor3.y + 0.01, 1.0);
                            float value30 = min(factor3.y * factor3.x + 0.01, 1.0);
                            float value31 = min(factor3.x * factor2.x + 0.01, 1.0);
                            float3 direction6 = normalize(sum52.yzx / sum52.w - ratio13.yzx);
                            float3 direction7 = normalize(sum53.zxy / sum53.w - ratio13.zxy);
                            float3 direction8 = normalize(sum55.zxy / sum55.w - ratio13.zxy);
                            float3 direction9 = normalize(sum56.zxy / sum56.w - ratio13.zxy);
                            float3 sum57 = direction6 * direction8 - direction8.zxy * direction6.yzx;
                            float3 sum58 = value30 * (direction7 * direction9.yzx - direction9 * direction7.yzx)
                                + (value28 * sum57.yzx + (direction8 * direction7.yzx - direction7 * direction8.yzx)
                                * value29);

                            direction10 = normalize(mul(mul(normalize(value31
                                * (direction9.zxy * direction6.yzx - direction6 * direction9) + sum58.zxy),
                                (float3x3)g_invViewMat), (float3x3)g_invWorldMatrix));

                            float4 transformed8 = mul(float4(float3(ratio11.xy, depthTexSample2.y), 1.0),
                                g_invViewProjMat);
                            float3 ratio14 = transformed8.xyz / transformed8.w;

                            sum59 = ratio14 - normalize(ratio14 - ratio6) * g_collisionSize * 0.5;

                            bool condition6 = 0.0 < depthTexSample2.y;
                            float3 sum60 = sum59 - ratio6;
                            bool condition7 = length(sum60) < 1.1;
                            float dotProduct1 = dot(direction10, -normalize(float3(sum6, sum7, sum8)));

                            value32 = (1e-06 >= dotProduct1 ? false : dot(sum60, direction10) / dotProduct1 >= 0.0)
                                && condition7 && condition6;
                        }
                        else
                        {
                            value32 = false;
                            sum59 = ratio11.zxy;
                            direction10 = float3(asfloat(condition5 ? -1 : 0), asfloat(condition4.y ? -1 : 0));
                        }

                        if (value32 && condition8)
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
                                float value33 = g_isMeshParticle
                                    ? (condition9 ? sum6 : asfloat(gpuVfxParticlesUAVValue11))
                                    : asfloat(gpuVfxParticlesUAVValue11);
                                float value34 = g_isMeshParticle
                                    ? (condition9 ? sum7 : asfloat(gpuVfxParticlesUAVValue12))
                                    : asfloat(gpuVfxParticlesUAVValue12);
                                float value35 = g_isMeshParticle
                                    ? (condition9 ? sum8 : asfloat(gpuVfxParticlesUAVValue13))
                                    : asfloat(gpuVfxParticlesUAVValue13);
                                float3 value36 = abs(direction10.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                    : float3(0.0, 1.0, 0.0);
                                float3 direction11 = normalize(value36.zxy * direction10.zxy - direction10.yzx
                                    * value36);
                                float3 sum61 = direction10 * direction11.yzx - direction11 * direction10.yzx;
                                float dotProduct2 = dot(float3(sum6, sum7, sum8), direction11);
                                float dotProduct3 = dot(float3(sum6, sum7, sum8), direction10);
                                float dotProduct4 = dot(float3(sum6, sum7, sum8), sum61.yzx);
                                float value37 = max(1.0 - sum * g_frictionDamping * g_timeMult, 0.0001);
                                float3 sum62 = value37 * dotProduct4 * sum61
                                    + (value37 * dotProduct2 * direction11.zxy - direction10.zxy
                                    * (max(g_bounceDamping, 0.0) * dotProduct3));
                                float4 transformed9 = mul(float4(sum59, 1.0), g_invWorldMatrix);
                                float3 sum63 = sum * sum62 * g_timeMult + transformed9.zxy / transformed9.w;
                                uint value38 = gpuVfxParticlesUAVValue10 + 1u;

                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum63.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum63.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum63.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum62.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum62.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum62.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                    * 0x10000u + f32tof16(value1);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                    * 0x10000u + f32tof16(value);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = value38;
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = asuint(value33);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = asuint(value34);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = asuint(value35);

                                if (g_isMeshParticle)
                                {
                                    float4 transformed10 = mul(float4(sum63.yzx, 1.0), g_worldMatrix);
                                    float3 ratio15 = transformed10.xyz / transformed10.w;
                                    float product24 = product8 * g_modelRadius;
                                    float dotProduct5 = dot(g_frustumPlanesMain[0], float4(ratio15, 1.0));
                                    bool condition10 = dot(g_frustumPlanesMain[2], float4(ratio15, 1.0)) >= -product24
                                        && dot(g_frustumPlanesMain[1], float4(ratio15, 1.0)) >= -product24
                                        && dotProduct5 >= -product24;
                                    bool condition11 = dot(g_frustumPlanesMain[3], float4(ratio15, 1.0)) >= -product24;

                                    if (dot(g_frustumPlanesMain[5], float4(ratio15, 1.0)) >= -product24
                                        && dot(g_frustumPlanesMain[4], float4(ratio15, 1.0)) >= -product24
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
                                            bool condition13 = g_maxVelocityOrientedBounces < value38;
                                            float3 direction12 = normalize(float3(condition13 ? value33 : product2,
                                                condition13 ? value34 : product3, condition13 ? value35 : product4));
                                            float3 value39 = abs(direction12.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                                : float3(0.0, 1.0, 0.0);
                                            float3 direction13 = normalize(value39.zxy * direction12.zxy
                                                - direction12.yzx * value39);
                                            float3 product25 = product8 * direction13;
                                            float3 product26 = product8
                                                * (direction12 * direction13.yzx - direction12.yzx * direction13);
                                            float3 product27 = product8 * direction12;
                                            uint value40 = 0x19660du * value10 + 0x3c6ef35fu;
                                            uint value41 = (value40 >> 16u ^ (value40 ^ 61u)) * 9u;
                                            uint value42 = (value41 ^ value41 >> 4u) * 0x27d4eb2du;
                                            uint value43 = value42 ^ value42 >> 15u;
                                            float sum64 = value3 * 2.0;
                                            float sum65 = float(value43) * 2.3283064e-10 * sum64 - value3;
                                            uint value44 = 0x19660du * value43 + 0x3c6ef35fu;
                                            uint value45 = (value44 >> 16u ^ (value44 ^ 61u)) * 9u;
                                            uint value46 = (value45 ^ value45 >> 4u) * 0x27d4eb2du;
                                            uint value47 = value46 ^ value46 >> 15u;
                                            float sum66 = sum64 * float(value47) * 2.3283064e-10 - value3;
                                            uint value48 = 0x19660du * value47 + 0x3c6ef35fu;
                                            uint value49 = (value48 >> 16u ^ (value48 ^ 61u)) * 9u;
                                            uint value50 = (value49 ^ value49 >> 4u) * 0x27d4eb2du;
                                            float sum67 = sum64 * float(value50 ^ value50 >> 15u) * 2.3283064e-10
                                                - value3;
                                            float value51 = sin(sum65);
                                            float value52 = cos(sum65);
                                            float value53 = sin(sum66);
                                            float value54 = cos(sum66);
                                            float value55 = sin(sum67);
                                            float value56 = cos(sum67);
                                            float product28 = value51 * value53;
                                            float sum68 = value52 * value56 + value55 * product28;
                                            float product29 = value54 * value55;
                                            float product30 = value52 * value53;
                                            float sum69 = value56 * product28 - value52 * value55;

                                            g_meshTransformInstancesUAV[previous << 2u] = mul((value55 * product30
                                                - value51 * value56) * product27
                                                + (sum68 * product25 + product26.yzx * product29),
                                                (float3x4)g_worldMatrix);

                                            uint3 value57 = (previous << 2) | (uint3(1u, 2u, 3u) & 3u);

                                            g_meshTransformInstancesUAV[value57.x] = mul((value51 * value55 + value56
                                                * product30) * product27
                                                + (sum69 * product25 + product26.yzx * (value54 * value56)),
                                                (float3x4)g_worldMatrix);
                                            g_meshTransformInstancesUAV[value57.y] = mul(value52 * value54 * product27
                                                + (value51 * value54 * product25 - product26.yzx * value53),
                                                (float3x4)g_worldMatrix);
                                            g_meshTransformInstancesUAV[value57.z] = transformed10;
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
                                float product31 = product8 * g_modelRadius;
                                float dotProduct6 = dot(g_frustumPlanesMain[0], float4(ratio6, 1.0));
                                bool condition14 = dot(g_frustumPlanesMain[2], float4(ratio6, 1.0)) >= -product31
                                    && dot(g_frustumPlanesMain[1], float4(ratio6, 1.0)) >= -product31
                                    && dotProduct6 >= -product31;
                                bool condition15 = dot(g_frustumPlanesMain[3], float4(ratio6, 1.0)) >= -product31;

                                if (dot(g_frustumPlanesMain[5], float4(ratio6, 1.0)) >= -product31
                                    && dot(g_frustumPlanesMain[4], float4(ratio6, 1.0)) >= -product31 && condition15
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
                                        float3 direction14 = normalize(float3(condition17
                                            ? asfloat(gpuVfxParticlesUAVValue11) : product2, condition17
                                            ? asfloat(gpuVfxParticlesUAVValue12) : product3, condition17
                                            ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                                        float3 value58 = abs(direction14.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                            : float3(0.0, 1.0, 0.0);
                                        float3 direction15 = normalize(value58.zxy * direction14.zxy - direction14.yzx
                                            * value58);
                                        float3 product32 = product8 * direction15;
                                        float3 product33 = product8
                                            * (direction14 * direction15.yzx - direction14.yzx * direction15);
                                        float3 product34 = product8 * direction14;
                                        uint value59 = 0x19660du * value10 + 0x3c6ef35fu;
                                        uint value60 = (value59 >> 16u ^ (value59 ^ 61u)) * 9u;
                                        uint value61 = (value60 ^ value60 >> 4u) * 0x27d4eb2du;
                                        uint value62 = value61 ^ value61 >> 15u;
                                        float sum70 = value3 * 2.0;
                                        float sum71 = float(value62) * 2.3283064e-10 * sum70 - value3;
                                        uint value63 = 0x19660du * value62 + 0x3c6ef35fu;
                                        uint value64 = (value63 >> 16u ^ (value63 ^ 61u)) * 9u;
                                        uint value65 = (value64 ^ value64 >> 4u) * 0x27d4eb2du;
                                        uint value66 = value65 ^ value65 >> 15u;
                                        float sum72 = sum70 * float(value66) * 2.3283064e-10 - value3;
                                        uint value67 = 0x19660du * value66 + 0x3c6ef35fu;
                                        uint value68 = (value67 >> 16u ^ (value67 ^ 61u)) * 9u;
                                        uint value69 = (value68 ^ value68 >> 4u) * 0x27d4eb2du;
                                        float sum73 = sum70 * float(value69 ^ value69 >> 15u) * 2.3283064e-10 - value3;
                                        float value70 = sin(sum71);
                                        float value71 = cos(sum71);
                                        float value72 = sin(sum72);
                                        float value73 = cos(sum72);
                                        float value74 = sin(sum73);
                                        float value75 = cos(sum73);
                                        float product35 = value70 * value72;
                                        float sum74 = value71 * value75 + value74 * product35;
                                        float product36 = value73 * value74;
                                        float product37 = value71 * value72;
                                        float sum75 = value75 * product35 - value71 * value74;

                                        g_meshTransformInstancesUAV[previous2 << 2u] = mul((value74 * product37
                                            - value70 * value75) * product34
                                            + (sum74 * product32 + product33.yzx * product36), (float3x4)g_worldMatrix);

                                        uint3 value76 = (previous2 << 2) | (uint3(1u, 2u, 3u) & 3u);

                                        g_meshTransformInstancesUAV[value76.x] = mul((value70 * value74 + value75
                                            * product37) * product34
                                            + (sum75 * product32 + product33.yzx * (value73 * value75)),
                                            (float3x4)g_worldMatrix);
                                        g_meshTransformInstancesUAV[value76.y] = mul(value71 * value73 * product34
                                            + (value70 * value73 * product32 - product33.yzx * value72),
                                            (float3x4)g_worldMatrix);
                                        g_meshTransformInstancesUAV[value76.z] = transformed;
                                    }
                                }
                            }
                        }
                    }

                    if (!UseEmitterMatrix)
                    {
                        if (value27 && condition8)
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
                                float value77 = g_isMeshParticle
                                    ? (condition18 ? sum6 : asfloat(gpuVfxParticlesUAVValue11))
                                    : asfloat(gpuVfxParticlesUAVValue11);
                                float value78 = g_isMeshParticle
                                    ? (condition18 ? sum7 : asfloat(gpuVfxParticlesUAVValue12))
                                    : asfloat(gpuVfxParticlesUAVValue12);
                                float value79 = g_isMeshParticle
                                    ? (condition18 ? sum8 : asfloat(gpuVfxParticlesUAVValue13))
                                    : asfloat(gpuVfxParticlesUAVValue13);
                                float3 value80 = abs(transformed5.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                    : float3(0.0, 1.0, 0.0);
                                float3 direction16 = normalize(value80.zxy * transformed5.zxy - transformed5.yzx
                                    * value80);
                                float3 sum76 = transformed5 * direction16.yzx - transformed5.yzx * direction16;
                                float dotProduct7 = dot(float3(sum6, sum7, sum8), direction16);
                                float dotProduct8 = dot(float3(sum6, sum7, sum8), transformed5);
                                float dotProduct9 = dot(float3(sum6, sum7, sum8), sum76.yzx);
                                float value81 = max(1.0 - sum * g_frictionDamping * g_timeMult, 0.0001);
                                float3 sum77 = value81 * dotProduct9 * sum76
                                    + (value81 * dotProduct7 * direction16.zxy - transformed5.zxy
                                    * (max(g_bounceDamping, 0.0) * dotProduct8));
                                float3 sum78 = sum * sum77 * g_timeMult + sum38.zxy;
                                uint value82 = gpuVfxParticlesUAVValue10 + 1u;

                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[0] = asuint(sum78.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[1] = asuint(sum78.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[2] = asuint(sum78.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[4] = asuint(sum77.y);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[5] = asuint(sum77.z);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[6] = asuint(sum77.x);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[7] = asuint(value11);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[8] = f32tof16(value2)
                                    * 0x10000u + f32tof16(value1);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[9] = f32tof16(value3)
                                    * 0x10000u + f32tof16(value);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[10] = value82;
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[11] = asuint(value77);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[12] = asuint(value78);
                                g_gpuVfxParticlesUAV[particlesIndirectionPerVfxSRVSample.x].words[13] = asuint(value79);

                                if (g_isMeshParticle)
                                {
                                    float product38 = product8 * g_modelRadius;
                                    float dotProduct10 = dot(g_frustumPlanesMain[0], float4(sum78.yzx, 1.0));
                                    bool condition19 = dot(g_frustumPlanesMain[2],
                                        float4(sum78.yzx, 1.0)) >= -product38
                                        && dot(g_frustumPlanesMain[1], float4(sum78.yzx, 1.0)) >= -product38
                                        && dotProduct10 >= -product38;
                                    bool condition20 = dot(g_frustumPlanesMain[3],
                                        float4(sum78.yzx, 1.0)) >= -product38;

                                    if (dot(g_frustumPlanesMain[5], float4(sum78.yzx, 1.0)) >= -product38
                                        && dot(g_frustumPlanesMain[4], float4(sum78.yzx, 1.0)) >= -product38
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
                                            bool condition22 = g_maxVelocityOrientedBounces < value82;
                                            float3 direction17 = normalize(float3(condition22 ? value77 : product2,
                                                condition22 ? value78 : product3, condition22 ? value79 : product4));
                                            float3 value83 = abs(direction17.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                                : float3(0.0, 1.0, 0.0);
                                            float3 direction18 = normalize(value83.zxy * direction17.zxy
                                                - direction17.yzx * value83);
                                            float3 product39 = product8 * direction18;
                                            float3 product40 = product8
                                                * (direction17 * direction18.yzx - direction17.yzx * direction18);
                                            float3 product41 = product8 * direction17;
                                            uint value84 = 0x19660du * value10 + 0x3c6ef35fu;
                                            uint value85 = (value84 >> 16u ^ (value84 ^ 61u)) * 9u;
                                            uint value86 = (value85 ^ value85 >> 4u) * 0x27d4eb2du;
                                            uint value87 = value86 ^ value86 >> 15u;
                                            float sum79 = value3 * 2.0;
                                            float sum80 = float(value87) * 2.3283064e-10 * sum79 - value3;
                                            uint value88 = 0x19660du * value87 + 0x3c6ef35fu;
                                            uint value89 = (value88 >> 16u ^ (value88 ^ 61u)) * 9u;
                                            uint value90 = (value89 ^ value89 >> 4u) * 0x27d4eb2du;
                                            uint value91 = value90 ^ value90 >> 15u;
                                            float sum81 = sum79 * float(value91) * 2.3283064e-10 - value3;
                                            uint value92 = 0x19660du * value91 + 0x3c6ef35fu;
                                            uint value93 = (value92 >> 16u ^ (value92 ^ 61u)) * 9u;
                                            uint value94 = (value93 ^ value93 >> 4u) * 0x27d4eb2du;
                                            float sum82 = sum79 * float(value94 ^ value94 >> 15u) * 2.3283064e-10
                                                - value3;
                                            float value95 = sin(sum80);
                                            float value96 = cos(sum80);
                                            float value97 = sin(sum81);
                                            float value98 = cos(sum81);
                                            float value99 = sin(sum82);
                                            float value100 = cos(sum82);
                                            float product42 = value95 * value97;
                                            float sum83 = value96 * value100 + value99 * product42;
                                            float product43 = value96 * value97;
                                            float product44 = value100 * product42;

                                            g_meshTransformInstancesUAV[previous4 << 2u] = float4((value99 * product43
                                                - value95 * value100) * product41
                                                + (sum83 * product39 + product40.yzx * (value98 * value99)), 0.0);

                                            uint3 value101 = (previous4 << 2) | (uint3(1u, 2u, 3u) & 3u);

                                            g_meshTransformInstancesUAV[value101.x] = float4((value95 * value99
                                                + value100 * product43) * product41
                                                + ((product44 - value96 * value99) * product39 + product40.yzx
                                                * (value98 * value100)), 0.0);
                                            g_meshTransformInstancesUAV[value101.y] = float4(value96 * value98
                                                * product41 + (value95 * value98 * product39 - product40.yzx
                                                * value97), 0.0);
                                            g_meshTransformInstancesUAV[value101.z] = float4(sum78.yzx, 1.0);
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
                                float product45 = product8 * g_modelRadius;
                                float dotProduct11 = dot(g_frustumPlanesMain[0], float4(sum3, sum4, sum5, 1.0));
                                bool condition23 = dot(g_frustumPlanesMain[2],
                                    float4(sum3, sum4, sum5, 1.0)) >= -product45
                                    && dot(g_frustumPlanesMain[1], float4(sum3, sum4, sum5, 1.0)) >= -product45
                                    && dotProduct11 >= -product45;
                                bool condition24 = dot(g_frustumPlanesMain[3],
                                    float4(sum3, sum4, sum5, 1.0)) >= -product45;

                                if (dot(g_frustumPlanesMain[5], float4(sum3, sum4, sum5, 1.0)) >= -product45
                                    && dot(g_frustumPlanesMain[4], float4(sum3, sum4, sum5, 1.0)) >= -product45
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
                                        float3 direction19 = normalize(float3(condition26
                                            ? asfloat(gpuVfxParticlesUAVValue11) : product2, condition26
                                            ? asfloat(gpuVfxParticlesUAVValue12) : product3, condition26
                                            ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                                        float3 value102 = abs(direction19.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                            : float3(0.0, 1.0, 0.0);
                                        float3 direction20 = normalize(value102.zxy * direction19.zxy - direction19.yzx
                                            * value102);
                                        float3 product46 = product8 * direction20;
                                        float3 product47 = product8
                                            * (direction19 * direction20.yzx - direction19.yzx * direction20);
                                        float3 product48 = product8 * direction19;
                                        uint value103 = 0x19660du * value10 + 0x3c6ef35fu;
                                        uint value104 = (value103 >> 16u ^ (value103 ^ 61u)) * 9u;
                                        uint value105 = (value104 ^ value104 >> 4u) * 0x27d4eb2du;
                                        uint value106 = value105 ^ value105 >> 15u;
                                        float sum84 = value3 * 2.0;
                                        float sum85 = float(value106) * 2.3283064e-10 * sum84 - value3;
                                        uint value107 = 0x19660du * value106 + 0x3c6ef35fu;
                                        uint value108 = (value107 >> 16u ^ (value107 ^ 61u)) * 9u;
                                        uint value109 = (value108 ^ value108 >> 4u) * 0x27d4eb2du;
                                        uint value110 = value109 ^ value109 >> 15u;
                                        float sum86 = sum84 * float(value110) * 2.3283064e-10 - value3;
                                        uint value111 = 0x19660du * value110 + 0x3c6ef35fu;
                                        uint value112 = (value111 >> 16u ^ (value111 ^ 61u)) * 9u;
                                        uint value113 = (value112 ^ value112 >> 4u) * 0x27d4eb2du;
                                        float sum87 = sum84 * float(value113 ^ value113 >> 15u) * 2.3283064e-10
                                            - value3;
                                        float value114 = sin(sum85);
                                        float value115 = cos(sum85);
                                        float value116 = sin(sum86);
                                        float value117 = cos(sum86);
                                        float value118 = sin(sum87);
                                        float value119 = cos(sum87);
                                        float product49 = value114 * value116;
                                        float sum88 = value115 * value119 + value118 * product49;
                                        float product50 = value115 * value116;
                                        float product51 = value119 * product49;

                                        g_meshTransformInstancesUAV[previous6 << 2u] = float4((value118 * product50
                                            - value114 * value119) * product48
                                            + (sum88 * product46 + product47.yzx * (value117 * value118)), 0.0);

                                        uint3 value120 = (previous6 << 2) | (uint3(1u, 2u, 3u) & 3u);

                                        g_meshTransformInstancesUAV[value120.x] = float4((value114 * value118
                                            + value119 * product50) * product48
                                            + ((product51 - value115 * value118) * product46 + product47.yzx
                                            * (value117 * value119)), 0.0);
                                        g_meshTransformInstancesUAV[value120.y] = float4(value115 * value117
                                            * product48 + (value114 * value117 * product46 - product47.yzx * value116),
                                            0.0);
                                        g_meshTransformInstancesUAV[value120.z] = float4(sum3, sum4, sum5, 1.0);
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
                        float product52 = product8 * g_modelRadius;
                        float dotProduct12 = dot(g_frustumPlanesMain[0], float4(value21, value22, value23, 1.0));
                        bool condition27 = dot(g_frustumPlanesMain[2],
                            float4(value21, value22, value23, 1.0)) >= -product52
                            && dot(g_frustumPlanesMain[1], float4(value21, value22, value23, 1.0)) >= -product52
                            && dotProduct12 >= -product52;
                        bool condition28 = dot(g_frustumPlanesMain[3],
                            float4(value21, value22, value23, 1.0)) >= -product52;

                        if (dot(g_frustumPlanesMain[5], float4(value21, value22, value23, 1.0)) >= -product52
                            && dot(g_frustumPlanesMain[4], float4(value21, value22, value23, 1.0)) >= -product52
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
                                float3 direction21 = normalize(float3(condition30 ? asfloat(gpuVfxParticlesUAVValue11)
                                    : product2, condition30 ? asfloat(gpuVfxParticlesUAVValue12) : product3,
                                    condition30 ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                                float3 value121 = abs(direction21.y) < 0.99 ? float3(0.0, 0.0, 1.0)
                                    : float3(0.0, 1.0, 0.0);
                                float3 direction22 = normalize(value121.zxy * direction21.zxy - direction21.yzx
                                    * value121);
                                float3 product53 = product8 * direction22;
                                float3 product54 = product8
                                    * (direction21 * direction22.yzx - direction21.yzx * direction22);
                                float3 product55 = product8 * direction21;
                                uint value122 = 0x19660du * value10 + 0x3c6ef35fu;
                                uint value123 = (value122 >> 16u ^ (value122 ^ 61u)) * 9u;
                                uint value124 = (value123 ^ value123 >> 4u) * 0x27d4eb2du;
                                uint value125 = value124 ^ value124 >> 15u;
                                float sum89 = value3 * 2.0;
                                float sum90 = float(value125) * 2.3283064e-10 * sum89 - value3;
                                uint value126 = 0x19660du * value125 + 0x3c6ef35fu;
                                uint value127 = (value126 >> 16u ^ (value126 ^ 61u)) * 9u;
                                uint value128 = (value127 ^ value127 >> 4u) * 0x27d4eb2du;
                                uint value129 = value128 ^ value128 >> 15u;
                                float sum91 = sum89 * float(value129) * 2.3283064e-10 - value3;
                                uint value130 = 0x19660du * value129 + 0x3c6ef35fu;
                                uint value131 = (value130 >> 16u ^ (value130 ^ 61u)) * 9u;
                                uint value132 = (value131 ^ value131 >> 4u) * 0x27d4eb2du;
                                float sum92 = sum89 * float(value132 ^ value132 >> 15u) * 2.3283064e-10 - value3;
                                float value133 = sin(sum90);
                                float value134 = cos(sum90);
                                float value135 = sin(sum91);
                                float value136 = cos(sum91);
                                float value137 = sin(sum92);
                                float value138 = cos(sum92);
                                float product56 = value133 * value135;
                                float product57 = value137 * product56;
                                float product58 = value134 * value135;
                                float product59 = value138 * product56;
                                float3 sum93 = (value137 * product58 - value133 * value138) * product55
                                    + ((value134 * value138 + product57) * product53 + product54.yzx
                                    * (value136 * value137));
                                float3 sum94 = (value133 * value137 + value138 * product58) * product55
                                    + ((product59 - value134 * value137) * product53 + product54.yzx
                                    * (value136 * value138));
                                float3 sum95 = value134 * value136 * product55
                                    + (value133 * value136 * product53 - product54.yzx * value135);
                                uint3 value142 = (previous8 << 2) | (uint3(1u, 2u, 3u) & 3u);
                                float value139;
                                float4 transformed12, transformed13;

                                if (UseEmitterMatrix)
                                {
                                    float4 transformed11 = mul(sum93, (float3x4)g_worldMatrix);

                                    transformed12 = mul(sum94, (float3x4)g_worldMatrix);
                                    transformed13 = mul(sum95, (float3x4)g_worldMatrix);
                                    sum93 = transformed11.xyz;
                                    value139 = transformed11.w;
                                }
                                else
                                {
                                    value139 = 0.0;
                                }

                                float value140;

                                if (UseEmitterMatrix)
                                {
                                    sum94 = transformed12.xyz;
                                    value140 = transformed12.w;
                                }
                                else
                                {
                                    value140 = 0.0;
                                }

                                float value141;

                                if (UseEmitterMatrix)
                                {
                                    sum95 = transformed13.xyz;
                                    value141 = transformed13.w;
                                }
                                else
                                {
                                    value141 = 0.0;
                                }

                                g_meshTransformInstancesUAV[previous8 << 2u] = float4(sum93, value139);
                                g_meshTransformInstancesUAV[value142.x] = float4(sum94, value140);
                                g_meshTransformInstancesUAV[value142.y] = float4(sum95, value141);
                                g_meshTransformInstancesUAV[value142.z] = float4(value12, value13, value14, value15);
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
                    float product60 = product8 * g_modelRadius;

                    if (UseEmitterMatrix)
                    {
                        float3 ratio16 = transformed.xyz / transformed.w;

                        sum3 = ratio16.x;
                        sum4 = ratio16.y;
                        sum5 = ratio16.z;
                    }

                    float dotProduct13 = dot(g_frustumPlanesMain[0], float4(sum3, sum4, sum5, 1.0));
                    bool condition31 = dot(g_frustumPlanesMain[2], float4(sum3, sum4, sum5, 1.0)) >= -product60
                        && dot(g_frustumPlanesMain[1], float4(sum3, sum4, sum5, 1.0)) >= -product60
                        && dotProduct13 >= -product60;
                    bool condition32 = dot(g_frustumPlanesMain[3], float4(sum3, sum4, sum5, 1.0)) >= -product60;

                    if (dot(g_frustumPlanesMain[5], float4(sum3, sum4, sum5, 1.0)) >= -product60
                        && dot(g_frustumPlanesMain[4], float4(sum3, sum4, sum5, 1.0)) >= -product60 && condition32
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
                            float3 direction23 = normalize(float3(condition34 ? asfloat(gpuVfxParticlesUAVValue11)
                                : product2, condition34 ? asfloat(gpuVfxParticlesUAVValue12) : product3, condition34
                                ? asfloat(gpuVfxParticlesUAVValue13) : product4));
                            float3 value143 = abs(direction23.y) < 0.99 ? float3(0.0, 0.0, 1.0) : float3(0.0, 1.0, 0.0);
                            float3 direction24 = normalize(value143.zxy * direction23.zxy - direction23.yzx * value143);
                            float3 product61 = product8 * direction24;
                            float3 product62 = product8
                                * (direction23 * direction24.yzx - direction23.yzx * direction24);
                            float3 product63 = product8 * direction23;
                            uint value144 = 0x19660du * value10 + 0x3c6ef35fu;
                            uint value145 = (value144 >> 16u ^ (value144 ^ 61u)) * 9u;
                            uint value146 = (value145 ^ value145 >> 4u) * 0x27d4eb2du;
                            uint value147 = value146 ^ value146 >> 15u;
                            float sum96 = value3 * 2.0;
                            float sum97 = float(value147) * 2.3283064e-10 * sum96 - value3;
                            uint value148 = 0x19660du * value147 + 0x3c6ef35fu;
                            uint value149 = (value148 >> 16u ^ (value148 ^ 61u)) * 9u;
                            uint value150 = (value149 ^ value149 >> 4u) * 0x27d4eb2du;
                            uint value151 = value150 ^ value150 >> 15u;
                            float sum98 = sum96 * float(value151) * 2.3283064e-10 - value3;
                            uint value152 = 0x19660du * value151 + 0x3c6ef35fu;
                            uint value153 = (value152 >> 16u ^ (value152 ^ 61u)) * 9u;
                            uint value154 = (value153 ^ value153 >> 4u) * 0x27d4eb2du;
                            float sum99 = sum96 * float(value154 ^ value154 >> 15u) * 2.3283064e-10 - value3;
                            float value155 = sin(sum97);
                            float value156 = cos(sum97);
                            float value157 = sin(sum98);
                            float value158 = cos(sum98);
                            float value159 = sin(sum99);
                            float value160 = cos(sum99);
                            float product64 = value155 * value157;
                            float product65 = value159 * product64;
                            float product66 = value156 * value157;
                            float product67 = value160 * product64;
                            float3 sum100 = (value159 * product66 - value155 * value160) * product63
                                + ((value156 * value160 + product65) * product61 + product62.yzx
                                * (value158 * value159));
                            float3 sum101 = (value155 * value159 + value160 * product66) * product63
                                + ((product67 - value156 * value159) * product61 + product62.yzx
                                * (value158 * value160));
                            float3 sum102 = value156 * value158 * product63
                                + (value155 * value158 * product61 - product62.yzx * value157);
                            uint3 value164 = (previous10 << 2) | (uint3(1u, 2u, 3u) & 3u);
                            float value161;
                            float4 transformed15, transformed16;

                            if (UseEmitterMatrix)
                            {
                                float4 transformed14 = mul(sum100, (float3x4)g_worldMatrix);

                                transformed15 = mul(sum101, (float3x4)g_worldMatrix);
                                transformed16 = mul(sum102, (float3x4)g_worldMatrix);
                                sum100 = transformed14.xyz;
                                value161 = transformed14.w;
                            }
                            else
                            {
                                value161 = 0.0;
                            }

                            float value162;

                            if (UseEmitterMatrix)
                            {
                                sum101 = transformed15.xyz;
                                value162 = transformed15.w;
                            }
                            else
                            {
                                value162 = 0.0;
                            }

                            float value163;

                            if (UseEmitterMatrix)
                            {
                                sum102 = transformed16.xyz;
                                value163 = transformed16.w;
                            }
                            else
                            {
                                value163 = 0.0;
                            }

                            g_meshTransformInstancesUAV[previous10 << 2u] = float4(sum100, value161);
                            g_meshTransformInstancesUAV[value164.x] = float4(sum101, value162);
                            g_meshTransformInstancesUAV[value164.y] = float4(sum102, value163);
                            g_meshTransformInstancesUAV[value164.z] = float4(value12, value13, value14, value15);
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

