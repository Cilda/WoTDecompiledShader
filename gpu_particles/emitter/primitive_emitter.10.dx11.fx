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
uint g_particleCountToEmitOnCurrentDispatch;
uint g_frameIdx;
float3 g_startEmitterYawPitchRoll;
float2 g_minMaxVelocityMultiplier < bool exposed = true; string name = "Min/Max velocity"; string groupName = "VFX Params"; > = float2(1.0, 1.0);
float2 g_minMaxStartRotation < bool exposed = true; string groupName = "VFX Params"; string name = "Min/Max rotation"; >;
float3 g_epicenterOffset < bool exposed = true; string groupName = "VFX Params"; string name = "Epicenter Offset"; >;
float3 g_epicenterSize < bool exposed = true; string groupName = "VFX Params"; string name = "Epicenter Size"; > = float3(1.0, 1.0, 1.0);
float3 g_spawnLocationOffset < bool exposed = true; string groupName = "VFX Params"; string name = "Spawn location offset"; >;
float3 g_size < bool exposed = true; string groupName = "VFX Params"; string name = "Size"; > = float3(0.5, 0.5, 0.5);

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
selection uint g_emitterMode < bool exposed = true; string groupName = "VFX Params"; string name = "Mode"; string control = "ComboBox"; string Values = " 
('Point',	0);
('Sphere',	1); 
('Cube',	2);"; > = 0 : [0, 1, 2];
selection uint g_speedDirection < bool exposed = true; string groupName = "VFX Params"; string name = "Speed Direction"; string control = "ComboBox"; string Values = " 
('<X> Right', 0);
('<Z> Forward', 1);
('<Y> Up', 2); 
('<E> Epicenter',	3);"; > = 1 : [0, 1, 2, 3];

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
Buffer g_particlesIndirectionPerVfxSRV;
Texture2D g_timelines;
Texture2D g_depthTex;
Texture2D g_normalMapBuffer;
Buffer g_gpuVfxMeshInstancingBuffer;
RWBuffer<uint> g_gpuVfxGlobalCountersUAV;
RWBuffer<uint> g_gpuVfxDeadIndirectionUAV;
struct fxo_structured_element_64 { uint words[16]; };
RWStructuredBuffer<fxo_structured_element_64> g_gpuVfxParticlesUAV;
RWBuffer<uint> g_gpuVfxParticlesIndirectionUAV;
RWBuffer g_indirectionCommandDrawMeshUAV;
RWBuffer g_meshTransformInstancesUAV;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform uint EmitterMode, uniform uint SpeedDirection,
    uniform bool UseEmitterMatrix)
{
    if (dispatchThreadID.x < g_particleCountToEmitOnCurrentDispatch)
    {
        if (dispatchThreadID.x < g_maxParticleCount)
        {
            if (g_gpuVfxPerVfxCountersSRV.Load(int(g_myVfxID)).x < g_maxParticleCount)
            {
                uint previous;

                InterlockedAdd(g_gpuVfxGlobalCountersUAV[1u], 1u, previous);

                bool condition = previous >= 0x3e800u;

                if (condition)
                {
                    InterlockedAdd(g_gpuVfxGlobalCountersUAV[1u], 0xffffffffu);
                }

                if (!condition)
                {
                    uint value = (g_frameIdx + 1u) * (g_maxParticleCount * 10000u);
                    uint value1 = 0x19660du * (~(g_myVfxID << 10u) + (dispatchThreadID.x * 1000u + value))
                        + 0x3c6ef35fu;
                    uint value2 = (value1 >> 16u ^ (value1 ^ 61u)) * 9u;
                    uint value3 = (value2 >> 4u ^ value2) * 0x27d4eb2du;
                    uint value4 = 0x19660du * (value3 >> 15u ^ value3) + 0x3c6ef35fu;
                    uint value5 = (value4 >> 16u ^ (value4 ^ 61u)) * 9u;
                    uint value6 = (value5 >> 4u ^ value5) * 0x27d4eb2du;
                    uint value7 = value6 >> 15u ^ value6;
                    uint value8 = 0x19660du * value7 + 0x3c6ef35fu;
                    uint value9 = (value8 >> 16u ^ (value8 ^ 61u)) * 9u;
                    uint value10 = (value9 >> 4u ^ value9) * 0x27d4eb2du;
                    uint value11 = value10 >> 15u ^ value10;
                    uint value12 = 0x19660du * value11 + 0x3c6ef35fu;
                    uint value13 = (value12 >> 16u ^ (value12 ^ 61u)) * 9u;
                    uint value14 = (value13 >> 4u ^ value13) * 0x27d4eb2du;
                    uint value15 = value14 >> 15u ^ value14;
                    uint value19 = 0x19660du * value15 + 0x3c6ef35fu;
                    uint value20 = (value19 >> 16u ^ (value19 ^ 61u)) * 9u;
                    uint value21 = (value20 ^ value20 >> 4u) * 0x27d4eb2du;
                    uint value22 = value21 ^ value21 >> 15u;
                    float sum3 = (g_minMaxVelocityMultiplier.y - g_minMaxVelocityMultiplier.x) * float(value22)
                        * 2.3283064e-10 + g_minMaxVelocityMultiplier.x;
                    uint value23 = 0x19660du * value22 + 0x3c6ef35fu;
                    uint value24 = (value23 >> 16u ^ (value23 ^ 61u)) * 9u;
                    uint value25 = (value24 >> 4u ^ value24) * 0x27d4eb2du;
                    uint value26 = value25 >> 15u ^ value25;
                    float value27 = float(value26);
                    uint previous2;

                    InterlockedAdd(g_gpuVfxDeadIndirectionUAV[0u], 0xffffffffu, previous2);

                    uint gpuVfxDeadIndirectionUAVValue = g_gpuVfxDeadIndirectionUAV[previous2].x;

                    g_gpuVfxParticlesIndirectionUAV[g_gpuVfxAccessPong ? previous : previous
                        + 0x3e800u] = gpuVfxDeadIndirectionUAVValue;

                    float3 transformed, transformed2;

                    if (!UseEmitterMatrix)
                    {
                        transformed = mul(float4(g_spawnLocationOffset, 1.0), g_worldMatrix).xyz;

                        if (SpeedDirection == 3)
                        {
                            transformed2 = mul(g_epicenterOffset, (float3x3)g_worldMatrix);
                        }
                    }
                    else if (EmitterMode != 2)
                    {
                        transformed = g_spawnLocationOffset;
                    }

                    float3 product5;

                    if (EmitterMode == 1)
                    {
                        product5 = g_size * g_size;
                    }

                    float product, sum, sum1, sum2, product1, product2;

                    if (EmitterMode != 0)
                    {
                        product = (float(value7) * 4.656613e-10 - 1.0) * g_size.x;
                        product1 = (float(value11) * 4.656613e-10 - 1.0) * g_size.y;
                        product2 = (float(value15) * 4.656613e-10 - 1.0) * g_size.z;

                        if (EmitterMode == 2 && UseEmitterMatrix)
                        {
                            sum = product + g_spawnLocationOffset.x;
                            sum1 = product1 + g_spawnLocationOffset.y;
                            sum2 = product2 + g_spawnLocationOffset.z;
                        }
                    }
                    else if (SpeedDirection == 3 && UseEmitterMatrix)
                    {
                        sum = g_spawnLocationOffset.x;
                        sum1 = g_spawnLocationOffset.y;
                        sum2 = g_spawnLocationOffset.z;
                    }

                    float product7, sum4, product8, product9, sum5, sum6;
                    float3 direction;

                    if (SpeedDirection == 3)
                    {
                        uint value28 = 0x19660du * value26 + 0x3c6ef35fu;
                        uint value29 = (value28 >> 16u ^ (value28 ^ 61u)) * 9u;
                        uint value30 = (value29 ^ value29 >> 4u) * 0x27d4eb2du;
                        uint value31 = value30 ^ value30 >> 15u;
                        uint value32 = 0x19660du * value31 + 0x3c6ef35fu;
                        uint value33 = (value32 >> 16u ^ (value32 ^ 61u)) * 9u;
                        uint value34 = (value33 ^ value33 >> 4u) * 0x27d4eb2du;
                        uint value35 = value34 ^ value34 >> 15u;
                        uint value36 = 0x19660du * value35 + 0x3c6ef35fu;
                        uint value37 = (value36 >> 16u ^ (value36 ^ 61u)) * 9u;
                        uint value38 = (value37 >> 4u ^ value37) * 0x27d4eb2du;

                        value26 = value38 >> 15u ^ value38;
                        product7 = (value27 * 4.656613e-10 - 1.0) * g_epicenterSize.x;
                        product8 = (float(value31) * 4.656613e-10 - 1.0) * g_epicenterSize.y;
                        product9 = (float(value35) * 4.656613e-10 - 1.0) * g_epicenterSize.z;

                        if (UseEmitterMatrix)
                        {
                            sum4 = product7 + g_epicenterOffset.x;
                            sum5 = product8 + g_epicenterOffset.y;
                            sum6 = product9 + g_epicenterOffset.z;

                            if (EmitterMode != 1)
                            {
                                direction = normalize(float3(sum - sum4, sum1 - sum5, sum2 - sum6));
                            }
                        }
                    }

                    bool condition1;
                    float vectorLength, value16;
                    float3 transformed1;

                    if (EmitterMode == 2 && !UseEmitterMatrix)
                    {
                        transformed1 = mul(float3(product, product1, product2), (float3x3)g_worldMatrix);
                    }
                    else if (EmitterMode == 1)
                    {
                        float product3 = product * product;
                        float product4 = product1 * product1;

                        condition1 = 1.0 < product2 * product2 / product5.z
                            + (product4 / product5.y + product3 / product5.x);
                        vectorLength = length(float3(product, product1, product2));
                        value16 = condition1 ? product / vectorLength * g_size.x : product;
                    }

                    float value17;

                    if (EmitterMode == 2 && !UseEmitterMatrix)
                    {
                        value16 = transformed1.x;
                    }
                    else if (EmitterMode == 1)
                    {
                        value17 = condition1 ? product1 / vectorLength * g_size.y : product1;
                    }

                    float value18;

                    if (EmitterMode == 2 && !UseEmitterMatrix)
                    {
                        value17 = transformed1.y;
                    }
                    else if (EmitterMode == 1)
                    {
                        value18 = condition1 ? product2 / vectorLength * g_size.z : product2;
                    }

                    if (EmitterMode == 2 && !UseEmitterMatrix)
                    {
                        value18 = transformed1.z;
                    }

                    if (EmitterMode == 1 || EmitterMode == 2 && !UseEmitterMatrix)
                    {
                        sum = value16 + transformed.x;
                        sum1 = value17 + transformed.y;
                        sum2 = value18 + transformed.z;
                    }
                    else if (SpeedDirection == 3 && !UseEmitterMatrix)
                    {
                        sum = transformed.x;
                        sum1 = transformed.y;
                        sum2 = transformed.z;
                    }

                    float value39;
                    float3 direction1;

                    if (SpeedDirection == 3)
                    {
                        if (!UseEmitterMatrix)
                        {
                            sum4 = transformed2.x + (product7 + g_worldMatrix[3].x);
                            sum5 = transformed2.y + (product8 + g_worldMatrix[3].y);
                            sum6 = transformed2.z + (product9 + g_worldMatrix[3].z);
                        }

                        if (EmitterMode == 1 || !UseEmitterMatrix)
                        {
                            direction1 = normalize(float3(sum - sum4, sum1 - sum5, sum2 - sum6));
                        }
                    }
                    else if (SpeedDirection == 0 && !UseEmitterMatrix)
                    {
                        value39 = g_worldMatrix[0].x;
                    }

                    float value41;

                    if (SpeedDirection == 3)
                    {
                        if (EmitterMode != 1 && UseEmitterMatrix)
                        {
                            value39 = direction.x;
                        }
                        else
                        {
                            value39 = direction1.x;
                        }
                    }
                    else if (!UseEmitterMatrix)
                    {
                        if (SpeedDirection == 1)
                        {
                            value39 = g_worldMatrix[2].x;
                        }
                        else if (SpeedDirection == 0)
                        {
                            value41 = g_worldMatrix[0].z;
                        }

                        if (SpeedDirection == 1)
                        {
                            value41 = g_worldMatrix[2].z;
                        }
                        else if (SpeedDirection == 2)
                        {
                            value41 = g_worldMatrix[1].z;
                        }
                    }

                    float value40;

                    if (SpeedDirection == 3)
                    {
                        if (EmitterMode != 1 && UseEmitterMatrix)
                        {
                            value41 = direction.z;
                        }
                        else
                        {
                            value41 = direction1.z;
                        }
                    }
                    else if (SpeedDirection == 2 && !UseEmitterMatrix)
                    {
                        value40 = g_worldMatrix[1].y;
                    }

                    if (SpeedDirection == 3)
                    {
                        if (EmitterMode != 1 && UseEmitterMatrix)
                        {
                            value40 = direction.y;
                        }
                        else
                        {
                            value40 = direction1.y;
                        }
                    }

                    if (EmitterMode == 0)
                    {
                        sum = transformed.x;
                        sum1 = transformed.y;
                        sum2 = transformed.z;
                    }

                    if (SpeedDirection == 3)
                    {
                        value27 = float(value26);
                    }

                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[0] = asuint(sum);
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[1] = asuint(sum1);
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[2] = asuint(sum2);
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[3] = (g_myVfxID & 127u)
                        | (value26 & 0xffffff80u);

                    float value42, product6;

                    if (SpeedDirection != 3)
                    {
                        product6 = sum3 * (UseEmitterMatrix ? 0.0 : SpeedDirection == 0 ? g_worldMatrix[0].y
                            : SpeedDirection == 2 ? g_worldMatrix[1].x : g_worldMatrix[2].y);

                        if (SpeedDirection == 0 && UseEmitterMatrix)
                        {
                            value42 = sum3;
                        }
                    }

                    if (SpeedDirection == 3 || SpeedDirection <= 1 && !UseEmitterMatrix)
                    {
                        value42 = sum3 * value39;
                    }
                    else if (SpeedDirection == 1 || SpeedDirection == 2)
                    {
                        value42 = product6;
                    }

                    float value43;

                    if (SpeedDirection <= 1)
                    {
                        value43 = product6;
                    }
                    else if (SpeedDirection != 2 || !UseEmitterMatrix)
                    {
                        value43 = sum3 * value40;
                    }
                    else
                    {
                        value43 = sum3;
                    }

                    if (SpeedDirection == 3 || !UseEmitterMatrix)
                    {
                        product6 = sum3 * value41;
                    }
                    else if (SpeedDirection == 1)
                    {
                        product6 = sum3;
                    }

                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[4] = asuint(value42);
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[5] = asuint(value43);
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[6] = asuint(product6);
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[7] = 0x3f800000u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[8] = 0x3c003c00u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[9] = f32tof16(((g_minMaxStartRotation.y
                        - g_minMaxStartRotation.x) * value27 * 2.3283064e-10 + g_minMaxStartRotation.x)
                        * 0.017453292) << 16u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[10] = 0u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[11] = 0u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[12] = 0u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[13] = 0u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[14] = 0u;
                    g_gpuVfxParticlesUAV[gpuVfxDeadIndirectionUAVValue].words[15] = 0u;
                }
            }
        }
    }
}

technique Emit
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_emitterMode, g_speedDirection, g_useEmitterMatrix);
    }
}

