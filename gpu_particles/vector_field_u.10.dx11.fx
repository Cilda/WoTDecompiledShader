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

ubuffer WindSamplingParams
{
    float4 g_worldCenter;
    float4 g_worldCorner;
    float4 g_worldBounds;
    float4 g_worldBoundsInv;
    uint4 g_windMapDimensions;
    int4 g_cameraShift;
    float g_windDeltaTime;
    float g_windGrassInfluence;
    float g_windPadding2;
    float g_windPadding3;
};

ubuffer GPUParticlesPerInstance
{
    float4 g_fieldOffset < bool exposed = true; string groupName = "Field"; string xyzName = "Field offset"; >;
    float4 g_fieldOffsetDest < bool exposed = true; string groupName = "Field"; string xyzName = "Field offset dest"; string wName = "Transition Duration"; >;
    float4 g_fieldExtends < bool exposed = true; string groupName = "Field"; string xyzName = "Field size"; > = float4(1.0, 1.0, 1.0, 0.0);
    float4 g_fieldExtendsMax < bool exposed = true; string groupName = "Field"; string xyzName = "Field size max"; > = float4(1.0, 1.0, 1.0, 0.0);
    float4 g_fieldParams < bool exposed = true; string groupName = "Field"; string xyName = "Force multiplier"; string zName = "Tile field"; string zControl = "CheckBox"; string wName = "Affect direction"; string wControl = "CheckBox"; > = float4(1.0, 1.0, 0.0, 1.0);
    bool g_useFieldAffectionTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for vector field affection"; string control = "CheckBox"; >;
    float g_fieldAffectionOverLifetime < string groupName = "Curves & gradients"; string name = "Vector field affection coefficient"; bool curveSlice = true; string curveSwitch = "g_useFieldAffectionTimeline"; >;
    float4 g_forceMultiplier < bool exposed = true; string groupName = "Wind"; string xyName = "Direction multiplier from/to"; string zwName = "Wind muiltiplier from/to"; > = float4(1.0, 1.0, 1.0, 1.0);
    bool g_sizeParametrization < bool exposed = true; string groupName = "Field"; string name = "Field size parametrization"; string control = "CheckBox"; >;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;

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
selection bool g_localSpaceParticles = false : [true, false];
selection bool g_injectWind < bool exposed = true; string groupName = "Wind"; string name = "Enable"; > = false : [true, false];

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
ByteAddressBuffer g_sensorDataStatic;
ByteAddressBuffer g_particlesStatic;
StructuredBuffer<uint> g_lastAliveList;
StructuredBuffer g_emitters;
StructuredBuffer g_vseModifiers;
Texture2DArray g_particleCurves;
Texture2DArray g_particleGradients;
Texture3D g_windMap;
StructuredBuffer<float4> g_emiterModelMatrices;
StructuredBuffer g_emiterInvModelMatrices;
Texture3D g_vectorField < bool exposed = true; string groupName = "Field"; string name = "Vector field"; >;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D<int> g_windInputXRW;
RWTexture3D<int> g_windInputYRW;
RWTexture3D<int> g_windInputZRW;

SamplerState SS_FILTER_AUTO_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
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
[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool InjectWind, uniform bool LocalSpaceParticles)
{
    if (InjectWind)
    {
        precise bool condition = dispatchThreadID.x >= g_counters.Load(g_systemGpuId * 32u + 4u);

        if (!condition)
        {
            uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
            uint value = lastAliveList * g_particleStride;
            precise uint3 value1 = value + g_fieldOffsets[0].xyz;
            uint3 particlesValue = g_particles.Load3(value1.x);
            precise uint particlesValue1 = g_particles.Load(value1.y);
            uint3 particlesValue2 = g_particles.Load3(value1.z);
            precise uint value2 = value + g_fieldOffsets[1].z;
            precise uint particlesValue3 = g_particles.Load(value2);
            float value3 = g_physicalBaseEffect ? float(g_physicsSimulationCount) * g_physicsTickTime
                : g_particleDeltaTime;
            float product = float(particlesValue1 & 0xfffffu) * 0.000095367526;
            float product1 = float(particlesValue1 >> 20u) * 0.00024420026 * 100.0;
            float particleCurvesX;

            if (g_useFieldAffectionTimeline)
            {
                precise float sum = (1.0 - saturate(rcp(product1) * product)) * 0.984375 + 0.0078125;

                particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum, 0.5, g_fieldAffectionOverLifetime), 0.0).x;
            }
            else
            {
                particleCurvesX = 1.0;
            }

            uint value4 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
            uint value5 = (value4 ^ value4 >> (value4 >> 28u) + 4u) * 0x108ef2d9u;
            uint value6 = value5 ^ value5 >> 22u;
            uint value7 = value6 >> 9u;
            uint value8 = g_sizeParametrization ? particlesValue3 : 0x3f800000u;
            float factor = saturate(rcp(max(g_fieldOffsetDest.w, 0.001)) * (product1 - product));
            float3 product2 = asfloat(value8) * 2.0
                * (factor * (g_fieldExtendsMax.xyz - g_fieldExtends.xyz) + g_fieldExtends.xyz);
            float3 sum1 = asfloat(particlesValue)
                - lerp(g_fieldOffset.xyz, g_fieldOffsetDest.xyz, asfloat(value8) * factor);
            float3 ratio = sum1 / product2;
            float3 value9 = frac(abs(ratio));
            precise float3 sum2 = (0.0 != g_fieldParams.z ? product2 * (ratio >= -ratio ? value9 : -value9) : sum1)
                * rcp(product2) + 0.5;
            bool3 condition1 = sum2 >= 0.0;
            bool condition2 = condition1.z && condition1.y && condition1.x;
            bool3 condition3 = 1.0 >= sum2;
            float3 product3 = value3
                * (condition2 && condition3.z && condition3.y && condition3.x
                ? g_vectorField.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, sum2, 0.0).xyz : 0.0);
            float3 product4 = ((asfloat(value7 + 0x3f800000u) - 1.0) * (g_fieldParams.y - g_fieldParams.x)
                + g_fieldParams.x) * particleCurvesX * product3;
            precise float3 sum3 = product4 * (1.0 - g_fieldParams.w) + asfloat(particlesValue);
            precise float3 sum4 = product4 * g_fieldParams.w + asfloat(particlesValue2);
            float3 value15 = float3(g_windMapDimensions.xyz);
            float value12;
            float4 emiterModelMatrices, emiterModelMatrices1, emiterModelMatrices2;
            precise float dotProduct1, dotProduct2;

            if (LocalSpaceParticles)
            {
                uint particlesValue4 = g_particles.Load(value + g_fieldOffsets[2].y);
                uint value10 = 0u < g_fieldOffsets[2].y ? particlesValue4 : 0u;

                emiterModelMatrices = g_emiterModelMatrices[value10 * 3u];

                uint2 value11 = value10 * 3u + uint2(1u, 2u);

                emiterModelMatrices1 = g_emiterModelMatrices[value11.x];
                emiterModelMatrices2 = g_emiterModelMatrices[value11.y];

                precise float dotProduct = dot(emiterModelMatrices, float4(sum3, 1.0));

                dotProduct1 = dot(emiterModelMatrices1, float4(sum3, 1.0));
                dotProduct2 = dot(emiterModelMatrices2, float4(sum3, 1.0));
                value12 = dotProduct;
            }
            else
            {
                value12 = sum3.x;
            }

            float value13;

            if (LocalSpaceParticles)
            {
                value13 = dotProduct1;
            }
            else
            {
                value13 = sum3.y;
            }

            float value14;

            if (LocalSpaceParticles)
            {
                value14 = dotProduct2;
            }
            else
            {
                value14 = sum3.z;
            }

            precise int value16 = int((value12 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x * value15.x);
            precise int value17 = int((value13 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y * value15.y);
            precise int value18 = int((value14 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z * value15.z);
            bool condition4 = value18 >= 0;
            bool condition5 = value17 >= 0 && value16 >= 0;
            precise bool condition6 = condition4 && condition5 && value18 < int(g_windMapDimensions.z)
                && value17 < int(g_windMapDimensions.y) && value16 < int(g_windMapDimensions.x);

            if (condition6)
            {
                uint value19 = (value6 + 1u) * 0x19660du + 0x3c6ef35fu;
                uint value20 = value19 * 0x19660du + (value6 * 0x19660du + 0x3c6ef35fu);
                uint value21 = value20 * 0x19660du + value19;
                uint value22 = value21 >> 16u ^ value21;
                uint value23 = value22 * 0x19660du + (value20 >> 16u ^ value20);
                uint value24 = value23 * 0x19660du + value22;
                float2 sum5 = g_forceMultiplier.yw - g_forceMultiplier.xz;
                float product5 = sum5.x * (asfloat(((value23 >> 16u ^ value23) >> 9u) + 0x3f800000u) - 1.0);
                float product6 = sum5.y * (asfloat(((value24 >> 16u ^ value24) >> 9u) + 0x3f800000u) - 1.0);
                precise float3 sum6 = particleCurvesX * (product6 + g_forceMultiplier.z) * product3 + value3
                    * (product5 + g_forceMultiplier.x) * sum4;
                float value25;
                precise float dotProduct4, dotProduct5;

                if (LocalSpaceParticles)
                {
                    precise float dotProduct3 = dot(emiterModelMatrices.xyz, sum6);

                    dotProduct4 = dot(emiterModelMatrices1.xyz, sum6);
                    dotProduct5 = dot(emiterModelMatrices2.xyz, sum6);
                    value25 = dotProduct3;
                }
                else
                {
                    value25 = sum6.x;
                }

                float value26;

                if (LocalSpaceParticles)
                {
                    value26 = dotProduct4;
                }
                else
                {
                    value26 = sum6.y;
                }

                float value27;

                if (LocalSpaceParticles)
                {
                    value27 = dotProduct5;
                }
                else
                {
                    value27 = sum6.z;
                }

                precise float product7 = value25 * 4096.0;

                InterlockedAdd(g_windInputXRW[uint3(uint(value16), uint(value17), uint(value18))], int(product7));

                precise float product8 = value26 * 4096.0;

                InterlockedAdd(g_windInputYRW[uint3(uint(value16), uint(value17), uint(value18))], int(product8));

                precise float product9 = value27 * 4096.0;

                InterlockedAdd(g_windInputZRW[uint3(uint(value16), uint(value17), uint(value18))], int(product9));
            }

            g_particles.Store3(value1.x, asuint(sum3));
            g_particles.Store(value1.y, particlesValue1);
            g_particles.Store3(value1.z, asuint(sum4));
            g_particles.Store(value2, particlesValue3);
        }
    }
    else
    {
        if (!(dispatchThreadID.x >= g_counters.Load((g_systemGpuId << 5) | 4u)))
        {
            uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
            uint value = lastAliveList * g_particleStride;
            uint3 value1 = value + g_fieldOffsets[0].xyz;
            uint3 particlesValue = g_particles.Load3(value1.x);
            uint particlesValue1 = g_particles.Load(value1.y);
            uint3 particlesValue2 = g_particles.Load3(value1.z);
            uint value2 = value + g_fieldOffsets[1].z;
            uint particlesValue3 = g_particles.Load(value2);
            float value3 = g_physicalBaseEffect ? float(g_physicsSimulationCount) * g_physicsTickTime
                : g_particleDeltaTime;
            float product = float(particlesValue1 & 0xfffffu) * 0.000095367526;
            float value4 = float(particlesValue1 >> 20u);
            float product1 = value4 * 0.024420027;
            float particleCurvesX;

            if (g_useFieldAffectionTimeline)
            {
                particleCurvesX = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3((1.0 - saturate(product * rcp(product1))) * 0.984375 + 0.0078125, 0.5,
                    g_fieldAffectionOverLifetime), 0.0).x;
            }
            else
            {
                particleCurvesX = 1.0;
            }

            uint value5 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
            uint value6 = (value5 ^ value5 >> (value5 >> 28u) + 4u) * 0x108ef2d9u;
            float product2 = lerp(g_fieldParams.x, g_fieldParams.y,
                asfloat(((value6 ^ value6 >> 22u) >> 9u) + 0x3f800000u) - 1.0) * particleCurvesX;
            uint value7 = g_sizeParametrization ? particlesValue3 : 0x3f800000u;
            float factor = saturate((value4 * 0.024420027 - product) * rcp(max(g_fieldOffsetDest.w, 0.001)));
            float3 product3 = asfloat(value7) * 2.0 * lerp(g_fieldExtends.xyz, g_fieldExtendsMax.xyz, factor);
            float3 sum = asfloat(particlesValue)
                - lerp(g_fieldOffset.xyz, g_fieldOffsetDest.xyz, asfloat(value7) * factor);
            float3 ratio = sum / product3;
            float3 value8 = frac(abs(ratio));
            float3 sum1 = (0.0 != g_fieldParams.z ? product3 * (ratio >= -ratio ? value8 : -value8) : sum)
                * rcp(product3) + 0.5;
            bool3 condition = sum1 >= 0.0;
            bool condition1 = condition.z && condition.y && condition.x;
            bool3 condition2 = 1.0 >= sum1;
            bool condition3 = condition2.y && condition2.x;
            float3 product4 = product2
                * (value3 * (condition2.z && condition3 && condition1
                ? g_vectorField.SampleLevel(SS_FILTER_AUTO_ADDRESS_CLAMP_shared, sum1, 0.0).xyz : 0.0));

            g_particles.Store3(value1.x, asuint(product4 * (1.0 - g_fieldParams.w) + asfloat(particlesValue)));
            g_particles.Store(value1.y, particlesValue1);
            g_particles.Store3(value1.z, asuint(product4 * g_fieldParams.w + asfloat(particlesValue2)));
            g_particles.Store(value2, particlesValue3);
        }
    }
}

technique PARTICLE_KERNEL < int fieldsMask = 71; int externalAttributes = 16; int dispatchOrderAttribute = 16; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_injectWind, g_localSpaceParticles);
    }
}

