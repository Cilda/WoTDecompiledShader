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
    float3 g_forceFrom < bool exposed = true; string groupName = "Gravity"; string xyzName = "Gravity from (in world coordinates)"; >;
    float3 g_forceTo < bool exposed = true; string groupName = "Gravity"; string xyzName = "Gravity to (in world coordinates)"; >;
    float4 g_spiralParams < bool exposed = true; string groupName = "Spiral-like movement"; string xyName = "Radius"; string zName = "Expansion coefficient"; string wName = "Speed of rotation"; > = float4(1.0, 1.0, 1.0, 6.28);
    float4 g_accelerationVariation < bool exposed = true; string groupName = "Acceleration"; string xyName = "Acceleration (from / to)"; > = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_dragVariation < bool exposed = true; string groupName = "Drag"; string xyName = "Drag (from / to)"; > = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_windAffectionParams < bool exposed = true; string groupName = "Wind"; string xyName = "Affection (from / to)"; string zName = "Affect direction"; string zControl = "CheckBox"; string wName = "Global wind influence"; > = float4(1.0, 1.0, 0.0, 0.0);
    bool g_applyGravity < bool exposed = true; string groupName = "Gravity"; string name = "Apply gravity"; string control = "CheckBox"; >;
    bool g_applySpiral < bool exposed = true; string groupName = "Spiral-like movement"; string name = "Apply spiral movement"; string control = "CheckBox"; >;
    bool g_accelerate < bool exposed = true; string groupName = "Acceleration"; string name = "Accelerate"; string desc = "Negative acceleration leads to attenuation"; string control = "CheckBox"; >;
    bool g_applyDrag < bool exposed = true; string groupName = "Drag"; string name = "Apply drag"; string desc = "Apply drag (resistance)"; string control = "CheckBox"; >;
    bool g_applyWind < bool exposed = true; string groupName = "Wind"; string name = "Apply wind"; string control = "CheckBox"; >;
    float g_windHardImmuneTime < bool exposed = true; string groupName = "Wind"; string name = "Wind hard immune time"; >;
    float g_windSoftImmuneTime < bool exposed = true; string groupName = "Wind"; string name = "Wind soft immune time"; >;
    float4 g_eventParams < bool exposed = true; string xName = "Sensor Event Probability"; string yzName = "Event period (from/to)"; string groupName = "Sensor"; > = float4(1.0, 1.0, 1.0, 0.0);
    float4 g_eventTimings < bool exposed = true; string xyName = "Start delay (from/to)"; string zwName = "Event duration (from/to)"; string groupName = "Sensor"; > = float4(0.0, 0.0, 10.0, 10.0);
    float4 g_distanceEventParams < bool exposed = true; string xyName = "Event distance (from/to)"; string groupName = "Sensor"; > = float4(0.0, 1.0, 0.0, 0.0);
    bool g_extendedEvents < bool exposed = true; string groupName = "Sensor"; string name = "Extended events"; string desc = "Raise extended events with more parameters than the basic one"; string control = "CheckBox"; >;
    bool g_useGravityTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for gravity"; string control = "CheckBox"; >;
    bool g_useSpiralTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for spiral"; string control = "CheckBox"; >;
    bool g_useAccelerationTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for acceleration"; string control = "CheckBox"; >;
    bool g_useDragTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for drag"; string control = "CheckBox"; >;
    bool g_useVelocityTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for velocity"; string control = "CheckBox"; >;
    float g_gravityOverLifetime < string groupName = "Curves & gradients"; string name = "Gravity coefficient"; bool curveSlice = true; string curveSwitch = "g_useGravityTimeline"; >;
    float g_spiralOverLifetime < string groupName = "Curves & gradients"; string name = "Spiral coefficient"; bool curveSlice = true; string curveSwitch = "g_useSpiralTimeline"; >;
    float g_accelerationOverLifetime < string groupName = "Curves & gradients"; string name = "Acceleration coefficient"; bool curveSlice = true; string curveSwitch = "g_useAccelerationTimeline"; >;
    float g_dragOverLifetime < string groupName = "Curves & gradients"; string name = "Drag coefficient"; bool curveSlice = true; string curveSwitch = "g_useDragTimeline"; >;
    float g_velocityOverLifetime < string groupName = "Curves & gradients"; string name = "Velocity over lifetime"; bool curveSlice = true; string curveSwitch = "g_useVelocityTimeline"; >;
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
selection int g_sensorEventType < bool exposed = true; string groupName = "Sensor"; string name = "Event type"; string control = "ComboBox"; string values = "
('On spawn', 0);
('On death', 1);
('Every Nth seconds', 2);
('Every Nth meter', 3);
"; > = 1 : [0, 1, 2, 3];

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
StructuredBuffer<float4> g_emiterInvModelMatrices;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer<uint> g_aliveList;
RWStructuredBuffer<uint> g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;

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
SamplerState g_windMapSampler_shared {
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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool LocalSpaceParticles)
{
    uint countersValue = g_counters.Load((g_systemGpuId << 5) | 4u);

    if (dispatchThreadID.x < countersValue)
    {
        uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
        uint value = lastAliveList * g_particleStride;
        uint3 value1 = value + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value1.x);
        uint3 particlesValue1 = g_particles.Load3(value1.z);
        uint particlesValue2 = g_particles.Load(value1.y);
        float value2 = float(particlesValue2 & 0xfffffu);

        if (0.0 < value2)
        {
            float product = value2 * 0.000095367526;
            float value3 = float(particlesValue2 >> 20u);
            float sum = 1.0 - saturate(rcp(value3 * 0.024420027) * product);
            float value4;

            if (g_useVelocityTimeline)
            {
                value4 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum * 0.984375 + 0.0078125, 0.5, g_velocityOverLifetime), 0.0).x * g_particleDeltaTime;
            }
            else
            {
                value4 = g_particleDeltaTime;
            }

            float value5 = min(product, value4);
            float3 sum1 = asfloat(particlesValue1) * value5 + asfloat(particlesValue);
            float3 value18;
            uint value8;

            if (g_applyWind)
            {
                float ratio = (value3 * 0.024420027 - product - g_windHardImmuneTime)
                    / max(g_windSoftImmuneTime - g_windHardImmuneTime, 0.00001);
                float sum2 = ratio * 2.0;
                uint value6 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                uint value7 = (value6 ^ value6 >> (value6 >> 28u) + 4u) * 0x108ef2d9u;

                value8 = value7 ^ value7 >> 22u;

                float product4 = saturate(sum2)
                    * lerp(g_windAffectionParams.x, g_windAffectionParams.y, asfloat((value8 >> 9u) + 0x3f800000u)
                    - 1.0) * value5;
                float sum5 = 1.0 - g_windAffectionParams.z;
                float value12;
                uint value10;
                uint2 value11;

                if (LocalSpaceParticles)
                {
                    uint particlesValue3 = g_particles.Load(value + g_fieldOffsets[2].y);
                    uint value9 = 0u < g_fieldOffsets[2].y ? particlesValue3 : 0u;

                    value10 = value9 * 3u;
                    value11 = value9 * 3u + uint2(1u, 2u);
                    value12 = dot(g_emiterModelMatrices[value10], float4(sum1, 1.0));
                }
                else
                {
                    value12 = sum1.x;
                }

                float value13;

                if (LocalSpaceParticles)
                {
                    value13 = dot(g_emiterModelMatrices[value11.x], float4(sum1, 1.0));
                }
                else
                {
                    value13 = sum1.y;
                }

                float value14;

                if (LocalSpaceParticles)
                {
                    value14 = dot(g_emiterModelMatrices[value11.y], float4(sum1, 1.0));
                }
                else
                {
                    value14 = sum1.z;
                }

                float product1 = (value12 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
                float product2 = (value13 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
                float product3 = (value14 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
                bool condition = 1.0 >= product3 && 1.0 >= product2 && 1.0 >= product1;
                bool condition1 = product1 >= 0.0;
                bool condition2 = product2 >= 0.0;
                bool condition3 = product3 >= 0.0;
                float3 product5 = (condition3 && condition2 && condition1 && condition ? 1.0 : 0.0)
                    * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product1, product2, product3), 0.0).xyz
                    * product4;
                float sum4 = product5.y + 0.0;
                float2 sum3 = product5.xz + value5 * g_windAffectionParams.w * g_windParams.p1.x * g_windParams.p0.xy;
                float value15;

                if (LocalSpaceParticles)
                {
                    value15 = dot(g_emiterInvModelMatrices[value10].xyz, float3(sum3.x, sum4, sum3.y));
                }
                else
                {
                    value15 = sum3.x;
                }

                float value16;

                if (LocalSpaceParticles)
                {
                    value16 = dot(g_emiterInvModelMatrices[value11.x].xyz, float3(sum3.x, sum4, sum3.y));
                }
                else
                {
                    value16 = sum4;
                }

                float value17;

                if (LocalSpaceParticles)
                {
                    value17 = dot(g_emiterInvModelMatrices[value11.y].xyz, float3(sum3.x, sum4, sum3.y));
                }
                else
                {
                    value17 = sum3.y;
                }

                value18 = float3(value15 * g_windAffectionParams.z + asfloat(particlesValue1.x), value16
                    * g_windAffectionParams.z + asfloat(particlesValue1.y), value17 * g_windAffectionParams.z
                    + asfloat(particlesValue1.z));
                sum1 = float3(value15 * sum5 + sum1.x, value16 * sum5 + sum1.y, value17 * sum5 + sum1.z);
            }
            else
            {
                value18 = asfloat(particlesValue1);
                value8 = lastAliveList;
            }

            if (g_applyGravity)
            {
                float value19 = g_useGravityTimeline
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum * 0.984375 + 0.0078125, 0.5, g_gravityOverLifetime), 0.0).x : 1.0;
                uint2 value21 = (value8 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value20 = value8 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value22 = value21.x * value21.y + value20.x;
                uint value23 = value21.y * value22 + value21.x;
                uint value24 = value22 * value23 + value21.y;
                uint value25 = value23 >> 16u ^ value23;
                uint value26 = value24 >> 16u ^ value24;
                uint value27 = value25 * value26 + (value22 >> 16u ^ value22);
                uint value28 = value26 * value27 + value25;
                float sum6 = asfloat((value27 * value28 + value26 >> 9u) + 0x3f800000u) - 1.0;
                float blended = lerp(g_forceFrom.x, g_forceTo.x, asfloat((value27 >> 9u) + 0x3f800000u) - 1.0);
                float blended1 = lerp(g_forceFrom.y, g_forceTo.y, asfloat((value28 >> 9u) + 0x3f800000u) - 1.0);
                uint value29 = (value20.y ^ value20.y >> (value20.y >> 28u) + 4u) * 0x108ef2d9u;

                value8 = value29 ^ value29 >> 22u;
                value18 = float3(value19 * blended * g_particleDeltaTime + value18.x, value19 * blended1
                    * g_particleDeltaTime + value18.y, value19 * lerp(g_forceFrom.z, g_forceTo.z, sum6)
                    * g_particleDeltaTime + value18.z);
            }

            if (g_applySpiral)
            {
                float product6 = g_particleTime * g_spiralParams.w;
                float value30 = cos(product6);
                float value31 = g_useSpiralTimeline
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum * 0.984375 + 0.0078125, 0.5, g_spiralOverLifetime), 0.0).x : 1.0;
                float product7 = sin(product6) * g_spiralParams.x;

                value18 = float3(product7 * value31 * g_particleDeltaTime + value18.x, value31 * g_spiralParams.z
                    * g_particleDeltaTime + value18.y, value30 * g_spiralParams.y * value31 * g_particleDeltaTime
                    + value18.z);
            }

            if (g_accelerate)
            {
                float4 particleCurvesSample = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum * 0.984375 + 0.0078125, 0.5, g_accelerationOverLifetime), 0.0);
                uint value32 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value33 = (value32 ^ value32 >> (value32 >> 28u) + 4u) * 0x108ef2d9u;

                value8 = value33 ^ value33 >> 22u;

                float product8 = lerp(g_accelerationVariation.x, g_accelerationVariation.y,
                    asfloat((value8 >> 9u) + 0x3f800000u) - 1.0)
                    * (g_useAccelerationTimeline ? particleCurvesSample.x : 1.0);

                value18 += max(product8, 0.0) * (dot(value18, value18) < 1e-07 ? 0.0 : normalize(value18))
                    * g_particleDeltaTime;
            }

            if (g_applyDrag)
            {
                float value34 = g_useDragTimeline
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum * 0.984375 + 0.0078125, 0.5, g_dragOverLifetime), 0.0).x : 1.0;
                uint value35 = value8 * 0x2c9277b5u + 0xac564b05u;
                uint value36 = (value35 ^ value35 >> (value35 >> 28u) + 4u) * 0x108ef2d9u;
                float sum7 = asfloat(((value36 ^ value36 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                value18 *= 1.0 - saturate(max(lerp(g_dragVariation.x, g_dragVariation.y, sum7) * value34, 0.0)
                    * g_particleDeltaTime);
            }

            uint previous;

            g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous);
            g_aliveList[previous] = lastAliveList;
            g_particles.Store3(value1.x, asuint(sum1));
            g_particles.Store3(value1.z, asuint(value18));
            g_particles.Store(value1.y, particlesValue2 & 0xfff00000u
                | uint(max(value2 * 0.000095367526 - g_particleDeltaTime, 0.0) * 10485.75));
        }
        else
        {
            uint previous1;

            g_counters.InterlockedAdd((g_systemGpuId << 5) | 8u, 1u, previous1);
            g_deadList[previous1] = lastAliveList;
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool LocalSpaceParticles,
    uniform int SensorEventType)
{
    uint countersValue = g_counters.Load((g_systemGpuId << 5) | 4u);

    if (dispatchThreadID.x < countersValue)
    {
        uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
        uint value = lastAliveList * g_particleStride;
        uint3 value1 = value + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value1.x);
        uint3 particlesValue1 = g_particles.Load3(value1.z);
        uint particlesValue2 = g_particles.Load(value1.y);
        float value2 = float(particlesValue2 & 0xfffffu);
        float value3 = float(particlesValue2 >> 20u);
        float product1 = value3 * 0.024420027;
        float product, sum1, sum2;
        uint value6;

        if (SensorEventType != 1)
        {
            product = value2 * 0.000095367526;

            bool condition = 0.0 < g_particleDeltaTime;

            if (SensorEventType == 0 || SensorEventType == 2)
            {
                uint value4 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                uint value5 = (value4 ^ value4 >> (value4 >> 28u) + 4u) * 0x108ef2d9u;

                value6 = value5 ^ value5 >> 22u;
                sum1 = asfloat((value6 >> 9u) + 0x3f800000u) - 1.0;
                sum2 = value3 * 0.024420027 - product;

                bool condition2 = g_eventParams.x >= sum1;
                bool condition1;
                float blended1;
                uint value14;

                if (SensorEventType == 2)
                {
                    uint value7 = (particlesValue2 + 1u) * 0x19660du + 0x3c6ef35fu;
                    uint value8 = value7 * 0x19660du + (particlesValue2 * 0x19660du + 0x3c6ef35fu);
                    uint value9 = value8 * 0x19660du + value7;
                    uint value10 = value9 >> 16u ^ value9;
                    uint value11 = value10 * 0x19660du + (value8 >> 16u ^ value8);
                    float sum = asfloat(((value11 >> 16u ^ value11) >> 9u) + 0x3f800000u) - 1.0;
                    float blended = lerp(g_eventParams.y, g_eventParams.z, sum);

                    blended1 = lerp(g_eventTimings.z, g_eventTimings.w, sum);

                    float ratio = product / blended;
                    float value12 = frac(abs(ratio));

                    condition1 = blended * (ratio >= -ratio ? value12 : -value12) < g_particleDeltaTime && condition;

                    uint value13 = value11 * 0x19660du + value10;

                    value14 = ((value13 >> 16u ^ value13) >> 9u) + 0x3f800000u;
                }
                else if (condition2 && sum2 < 0.001 && condition)
                {
                    float value17, dotProduct, dotProduct1, dotProduct2;
                    float4 emiterModelMatrices1, emiterModelMatrices2;

                    if (LocalSpaceParticles)
                    {
                        uint particlesValue3 = g_particles.Load(value + g_fieldOffsets[2].y);
                        uint value15 = 0u < g_fieldOffsets[2].y ? particlesValue3 : 0u;
                        float4 emiterModelMatrices = g_emiterModelMatrices[value15 * 3u];
                        uint2 value16 = value15 * 3u + uint2(1u, 2u);

                        emiterModelMatrices1 = g_emiterModelMatrices[value16.x];
                        emiterModelMatrices2 = g_emiterModelMatrices[value16.y];
                        dotProduct = dot(emiterModelMatrices.xyz, asfloat(particlesValue1));
                        dotProduct1 = dot(emiterModelMatrices1.xyz, asfloat(particlesValue1));
                        dotProduct2 = dot(emiterModelMatrices2.xyz, asfloat(particlesValue1));
                        value17 = dot(emiterModelMatrices, float4(asfloat(particlesValue), 1.0));
                    }
                    else
                    {
                        value17 = asfloat(particlesValue.x);
                    }

                    float value18;

                    if (LocalSpaceParticles)
                    {
                        value18 = dot(emiterModelMatrices1, float4(asfloat(particlesValue), 1.0));
                    }
                    else
                    {
                        value18 = asfloat(particlesValue.y);
                    }

                    float value19;

                    if (LocalSpaceParticles)
                    {
                        value19 = dot(emiterModelMatrices2, float4(asfloat(particlesValue), 1.0));
                    }
                    else
                    {
                        value19 = asfloat(particlesValue.z);
                    }

                    if (g_extendedEvents)
                    {
                        uint particlesValue4 = g_particles.Load(value + g_fieldOffsets[1].z);
                        uint value20 = 0u < g_fieldOffsets[1].z ? particlesValue4 : 0u;
                        float product2 = product * rcp(product1);
                        uint previous;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous);

                        uint value21 = (previous << 5u) + 32u;
                        float3 value22;

                        if (LocalSpaceParticles)
                        {
                            value22 = normalize(float3(dotProduct, dotProduct1, dotProduct2));
                        }
                        else
                        {
                            value22 = normalize(asfloat(particlesValue1));
                        }

                        uint3 value23 = f32tof16(value22 * 0.5 + 0.5);
                        uint2 value24 = value23.xy << uint2(17u, 6u);

                        g_sensorData.Store4(value21,
                            uint4(asuint(value17), asuint(value18), asuint(value19),
                            ((value24.y & 0x1ffc00u & 0x1fffffu) | (value24.x & 0xffe00000u))
                            + (value23.z >> 5u & 1023u)));

                        float value25;

                        if (LocalSpaceParticles)
                        {
                            value25 = length(float3(dotProduct, dotProduct1, dotProduct2));
                        }
                        else
                        {
                            value25 = length(asfloat(particlesValue1));
                        }

                        g_sensorData.Store4(value21 + 16u,
                            uint4(asuint(value25), 0u, 0u, f32tof16(1.0 - saturate(product2)) * 0x10000u
                            + f32tof16(asfloat(value20))));
                    }
                    else
                    {
                        uint previous1;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous1);

                        float3 value26;

                        if (LocalSpaceParticles)
                        {
                            value26 = normalize(float3(dotProduct, dotProduct1, dotProduct2));
                        }
                        else
                        {
                            value26 = normalize(asfloat(particlesValue1));
                        }

                        uint3 value27 = f32tof16(value26 * 0.5 + 0.5);
                        uint2 value28 = value27.xy << uint2(17u, 6u);

                        g_sensorData.Store4((previous1 << 5u) + 32u,
                            uint4(asuint(value17), asuint(value18), asuint(value19),
                            ((value28.y & 0x1ffc00u & 0x1fffffu) | (value28.x & 0xffe00000u))
                            + (value27.z >> 5u & 1023u)));
                    }
                }

                if (SensorEventType == 2)
                {
                    if (condition1 && blended1 >= sum2
                        && sum2 >= lerp(g_eventTimings.x, g_eventTimings.y, asfloat(value14) - 1.0) && condition2)
                    {
                        float value31, dotProduct3, dotProduct4, dotProduct5;
                        float4 emiterModelMatrices4, emiterModelMatrices5;

                        if (LocalSpaceParticles)
                        {
                            uint particlesValue5 = g_particles.Load(value + g_fieldOffsets[2].y);
                            uint value29 = 0u < g_fieldOffsets[2].y ? particlesValue5 : 0u;
                            float4 emiterModelMatrices3 = g_emiterModelMatrices[value29 * 3u];
                            uint2 value30 = value29 * 3u + uint2(1u, 2u);

                            emiterModelMatrices4 = g_emiterModelMatrices[value30.x];
                            emiterModelMatrices5 = g_emiterModelMatrices[value30.y];
                            dotProduct3 = dot(emiterModelMatrices3.xyz, asfloat(particlesValue1));
                            dotProduct4 = dot(emiterModelMatrices4.xyz, asfloat(particlesValue1));
                            dotProduct5 = dot(emiterModelMatrices5.xyz, asfloat(particlesValue1));
                            value31 = dot(emiterModelMatrices3, float4(asfloat(particlesValue), 1.0));
                        }
                        else
                        {
                            value31 = asfloat(particlesValue.x);
                        }

                        float value32;

                        if (LocalSpaceParticles)
                        {
                            value32 = dot(emiterModelMatrices4, float4(asfloat(particlesValue), 1.0));
                        }
                        else
                        {
                            value32 = asfloat(particlesValue.y);
                        }

                        float value33;

                        if (LocalSpaceParticles)
                        {
                            value33 = dot(emiterModelMatrices5, float4(asfloat(particlesValue), 1.0));
                        }
                        else
                        {
                            value33 = asfloat(particlesValue.z);
                        }

                        if (g_extendedEvents)
                        {
                            uint particlesValue6 = g_particles.Load(value + g_fieldOffsets[1].z);
                            uint value34 = 0u < g_fieldOffsets[1].z ? particlesValue6 : 0u;
                            float product3 = rcp(product1) * product;
                            uint previous2;

                            g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous2);

                            uint value35 = (previous2 << 5u) + 32u;
                            float3 value36;

                            if (LocalSpaceParticles)
                            {
                                value36 = normalize(float3(dotProduct3, dotProduct4, dotProduct5));
                            }
                            else
                            {
                                value36 = normalize(asfloat(particlesValue1));
                            }

                            uint3 value37 = f32tof16(value36 * 0.5 + 0.5);
                            uint2 value38 = value37.xy << uint2(17u, 6u);

                            g_sensorData.Store4(value35,
                                uint4(asuint(value31), asuint(value32), asuint(value33),
                                ((value38.y & 0x1ffc00u & 0x1fffffu) | (value38.x & 0xffe00000u))
                                + (value37.z >> 5u & 1023u)));

                            float value39;

                            if (LocalSpaceParticles)
                            {
                                value39 = length(float3(dotProduct3, dotProduct4, dotProduct5));
                            }
                            else
                            {
                                value39 = length(asfloat(particlesValue1));
                            }

                            g_sensorData.Store4(value35 + 16u,
                                uint4(asuint(value39), 0u, 0u, f32tof16(1.0 - saturate(product3)) * 0x10000u
                                + f32tof16(asfloat(value34))));
                        }
                        else
                        {
                            uint previous3;

                            g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous3);

                            float3 value40;

                            if (LocalSpaceParticles)
                            {
                                value40 = normalize(float3(dotProduct3, dotProduct4, dotProduct5));
                            }
                            else
                            {
                                value40 = normalize(asfloat(particlesValue1));
                            }

                            uint3 value41 = f32tof16(value40 * 0.5 + 0.5);
                            uint2 value42 = value41.xy << uint2(17u, 6u);

                            g_sensorData.Store4((previous3 << 5u) + 32u,
                                uint4(asuint(value31), asuint(value32), asuint(value33),
                                ((value42.y & 0x1ffc00u & 0x1fffffu) | (value42.x & 0xffe00000u))
                                + (value41.z >> 5u & 1023u)));
                        }
                    }
                }
            }
            else if (condition)
            {
                uint value43 = (asuint(product1) + 1u) * 0x19660du + 0x3c6ef35fu;
                uint value44 = value43 * 0x19660du + (asuint(product1) * 0x19660du + 0x3c6ef35fu);
                uint value45 = value44 * 0x19660du + value43;
                uint value46 = value45 >> 16u ^ value45;
                uint value47 = value46 * 0x19660du + (value44 >> 16u ^ value44);
                uint value48 = value47 * 0x19660du + value46;
                float sum3 = asfloat(((value48 >> 16u ^ value48) >> 9u) + 0x3f800000u) - 1.0;
                float sum4 = value3 * 0.024420027 - product;

                if (lerp(g_eventTimings.z, g_eventTimings.w, asfloat(((value47 >> 16u ^ value47) >> 9u) + 0x3f800000u)
                    - 1.0) >= sum4)
                {
                    float blended2 = lerp(g_eventTimings.x, g_eventTimings.y, sum3);

                    if (sum4 - g_particleDeltaTime < blended2)
                    {
                        if (0.0 < blended2 && sum4 >= blended2)
                        {
                            g_particles.Store3(value + g_fieldOffsets[3].y, particlesValue);
                        }
                    }
                    else
                    {
                        uint value49 = value + g_fieldOffsets[3].y;
                        uint3 particlesValue7 = g_particles.Load3(value49);

                        if (g_fieldOffsets[3].y != 0u)
                        {
                            float3 sum5 = asfloat(particlesValue) - asfloat(particlesValue7);
                            uint value50 = (asuint(product1)
                                + asuint(asfloat(particlesValue7.x) * 1024.0 + asfloat(particlesValue7.z)))
                                * 0x2c9277b5u + 0xac564b05u;
                            uint value51 = (value50 ^ value50 >> (value50 >> 28u) + 4u) * 0x108ef2d9u;
                            uint value52 = value51 ^ value51 >> 22u;
                            float blended3 = lerp(g_distanceEventParams.x, g_distanceEventParams.y,
                                asfloat((value52 >> 9u) + 0x3f800000u) - 1.0);

                            if (dot(sum5, sum5) >= blended3 * blended3)
                            {
                                uint value53 = value52 * 0x2c9277b5u + 0xac564b05u;
                                uint value54 = (value53 ^ value53 >> (value53 >> 28u) + 4u) * 0x108ef2d9u;

                                if (g_eventParams.x >= asfloat(((value54 ^ value54 >> 22u) >> 9u) + 0x3f800000u) - 1.0)
                                {
                                    g_particles.Store3(value49, particlesValue);

                                    float dotProduct6, dotProduct9, dotProduct10, dotProduct11, dotProduct7,
                                        dotProduct8;
                                    float4 emiterModelMatrices6, emiterModelMatrices7, emiterModelMatrices8;

                                    if (LocalSpaceParticles)
                                    {
                                        uint particlesValue8 = g_particles.Load(value + g_fieldOffsets[2].y);
                                        uint value55 = 0u < g_fieldOffsets[2].y ? particlesValue8 : 0u;

                                        emiterModelMatrices6 = g_emiterModelMatrices[value55 * 3u];

                                        uint2 value56 = value55 * 3u + uint2(1u, 2u);

                                        emiterModelMatrices7 = g_emiterModelMatrices[value56.x];
                                        emiterModelMatrices8 = g_emiterModelMatrices[value56.y];
                                        dotProduct6 = dot(emiterModelMatrices6, float4(asfloat(particlesValue), 1.0));
                                        dotProduct7 = dot(emiterModelMatrices7, float4(asfloat(particlesValue), 1.0));
                                        dotProduct8 = dot(emiterModelMatrices8, float4(asfloat(particlesValue), 1.0));
                                        dotProduct9 = dot(emiterModelMatrices6.xyz, asfloat(particlesValue1));
                                        dotProduct10 = dot(emiterModelMatrices7.xyz, asfloat(particlesValue1));
                                        dotProduct11 = dot(emiterModelMatrices8.xyz, asfloat(particlesValue1));
                                    }
                                    else
                                    {
                                        dotProduct6 = asfloat(particlesValue.x);
                                        dotProduct7 = asfloat(particlesValue.y);
                                        dotProduct8 = asfloat(particlesValue.z);
                                    }

                                    if (g_extendedEvents)
                                    {
                                        uint particlesValue9 = g_particles.Load(value + g_fieldOffsets[1].z);
                                        float sum6 = 1.0 - saturate(rcp(product1) * product);
                                        uint previous4;

                                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous4);

                                        uint value57 = (previous4 << 5u) + 32u;
                                        float3 value58;

                                        if (LocalSpaceParticles)
                                        {
                                            value58 = normalize(float3(dotProduct9, dotProduct10, dotProduct11));
                                        }
                                        else
                                        {
                                            value58 = normalize(asfloat(particlesValue1));
                                        }

                                        uint3 value59 = f32tof16(value58 * 0.5 + 0.5);
                                        uint2 value60 = value59.xy << uint2(17u, 6u);

                                        g_sensorData.Store4(value57,
                                            uint4(asuint(dotProduct6), asuint(dotProduct7), asuint(dotProduct8),
                                            ((value60.y & 0x1ffc00u & 0x1fffffu) | (value60.x & 0xffe00000u))
                                            + (value59.z >> 5u & 1023u)));

                                        uint value61 = value57 + 16u;
                                        float value62;

                                        if (LocalSpaceParticles)
                                        {
                                            value62 = length(float3(dotProduct9, dotProduct10, dotProduct11));
                                        }
                                        else
                                        {
                                            value62 = length(asfloat(particlesValue1));
                                        }

                                        uint value67 = f32tof16(asfloat(0u < g_fieldOffsets[1].z ? particlesValue9
                                            : 0u));
                                        float sum8, sum9, sum10;
                                        float3 sum7, value63;

                                        if (!LocalSpaceParticles)
                                        {
                                            sum7 = asfloat(particlesValue7) - asfloat(particlesValue);
                                        }
                                        else
                                        {
                                            sum8 = dot(emiterModelMatrices6, float4(asfloat(particlesValue7), 1.0))
                                                - dotProduct6;
                                            sum9 = dot(emiterModelMatrices7, float4(asfloat(particlesValue7), 1.0))
                                                - dotProduct7;
                                            sum10 = dot(emiterModelMatrices8, float4(asfloat(particlesValue7), 1.0))
                                                - dotProduct8;
                                            value63 = normalize(float3(sum8, sum9, sum10));
                                        }

                                        if (!LocalSpaceParticles)
                                        {
                                            value63 = normalize(sum7);
                                        }

                                        uint3 value64 = f32tof16(value63 * 0.5 + 0.5);
                                        uint2 value65 = value64.xy << uint2(17u, 6u);
                                        float value66;

                                        if (LocalSpaceParticles)
                                        {
                                            value66 = length(float3(sum8, sum9, sum10));
                                        }
                                        else
                                        {
                                            value66 = length(sum7);
                                        }

                                        g_sensorData.Store4(value61,
                                            uint4(asuint(value62), ((value65.y & 0x1ffc00u & 0x1fffffu)
                                            | (value65.x & 0xffe00000u)) + (value64.z >> 5u & 1023u), asuint(value66),
                                            f32tof16(sum6) * 0x10000u + value67));
                                    }
                                    else
                                    {
                                        uint previous5;

                                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous5);

                                        float3 value68;

                                        if (LocalSpaceParticles)
                                        {
                                            value68 = normalize(float3(dotProduct9, dotProduct10, dotProduct11));
                                        }
                                        else
                                        {
                                            value68 = normalize(asfloat(particlesValue1));
                                        }

                                        uint3 value69 = f32tof16(value68 * 0.5 + 0.5);
                                        uint2 value70 = value69.xy << uint2(17u, 6u);

                                        g_sensorData.Store4((previous5 << 5u) + 32u,
                                            uint4(asuint(dotProduct6), asuint(dotProduct7), asuint(dotProduct8),
                                            ((value70.y & 0x1ffc00u & 0x1fffffu) | (value70.x & 0xffe00000u))
                                            + (value69.z >> 5u & 1023u)));
                                    }
                                }
                            }
                        }
                    }
                }
            }
        }

        if (0.0 < value2)
        {
            if (SensorEventType == 1)
            {
                product = value2 * 0.000095367526;
            }

            float sum11 = 1.0 - saturate(rcp(product1) * product);
            float value71;

            if (g_useVelocityTimeline)
            {
                value71 = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum11 * 0.984375 + 0.0078125, 0.5, g_velocityOverLifetime), 0.0).x * g_particleDeltaTime;
            }
            else
            {
                value71 = g_particleDeltaTime;
            }

            float value72;

            if (SensorEventType != 1)
            {
                value72 = min(product, value71);
            }
            else
            {
                value72 = min(value71, product);
            }

            float3 sum12 = asfloat(particlesValue1) * value72 + asfloat(particlesValue);
            float3 value84;

            if (g_applyWind)
            {
                float sum13 = 1.0 - g_windAffectionParams.z;

                if (SensorEventType == 1 || SensorEventType == 3)
                {
                    sum2 = value3 * 0.024420027 - product;
                }

                float ratio1 = (sum2 - g_windHardImmuneTime)
                    / max(g_windSoftImmuneTime - g_windHardImmuneTime, 0.00001);

                if (SensorEventType == 1 || SensorEventType == 3)
                {
                    uint value73 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                    uint value74 = (value73 ^ value73 >> (value73 >> 28u) + 4u) * 0x108ef2d9u;

                    value6 = value74 ^ value74 >> 22u;
                    sum1 = asfloat((value6 >> 9u) + 0x3f800000u) - 1.0;
                }

                float product7 = saturate(ratio1 * 2.0) * lerp(g_windAffectionParams.x, g_windAffectionParams.y, sum1)
                    * value72;
                float value78;
                uint value76;
                uint2 value77;

                if (LocalSpaceParticles)
                {
                    uint particlesValue10 = g_particles.Load(value + g_fieldOffsets[2].y);
                    uint value75 = 0u < g_fieldOffsets[2].y ? particlesValue10 : 0u;

                    value76 = value75 * 3u;
                    value77 = value75 * 3u + uint2(1u, 2u);
                    value78 = dot(g_emiterModelMatrices[value76], float4(sum12, 1.0));
                }
                else
                {
                    value78 = sum12.x;
                }

                float value79;

                if (LocalSpaceParticles)
                {
                    value79 = dot(g_emiterModelMatrices[value77.x], float4(sum12, 1.0));
                }
                else
                {
                    value79 = sum12.y;
                }

                float value80;

                if (LocalSpaceParticles)
                {
                    value80 = dot(g_emiterModelMatrices[value77.y], float4(sum12, 1.0));
                }
                else
                {
                    value80 = sum12.z;
                }

                float product4 = (value78 - g_worldCorner.x - g_worldCenter.x) * g_worldBoundsInv.x;
                float product5 = (value79 - g_worldCorner.y - g_worldCenter.y) * g_worldBoundsInv.y;
                float product6 = (value80 - g_worldCorner.z - g_worldCenter.z) * g_worldBoundsInv.z;
                bool condition3 = 1.0 >= product6 && 1.0 >= product5 && 1.0 >= product4;
                bool condition4 = product4 >= 0.0;
                bool condition5 = product5 >= 0.0;
                bool condition6 = product6 >= 0.0;
                float3 product8 = (condition6 && condition5 && condition4 && condition3 ? 1.0 : 0.0)
                    * g_windMap.SampleLevel(g_windMapSampler_shared, float3(product4, product5, product6), 0.0).xyz
                    * product7;
                float sum15 = product8.y + 0.0;
                float2 sum14 = product8.xz + value72 * g_windAffectionParams.w * g_windParams.p1.x * g_windParams.p0.xy;
                float value81;

                if (LocalSpaceParticles)
                {
                    value81 = dot(g_emiterInvModelMatrices[value76].xyz, float3(sum14.x, sum15, sum14.y));
                }
                else
                {
                    value81 = sum14.x;
                }

                float value82;

                if (LocalSpaceParticles)
                {
                    value82 = dot(g_emiterInvModelMatrices[value77.x].xyz, float3(sum14.x, sum15, sum14.y));
                }
                else
                {
                    value82 = sum15;
                }

                float value83;

                if (LocalSpaceParticles)
                {
                    value83 = dot(g_emiterInvModelMatrices[value77.y].xyz, float3(sum14.x, sum15, sum14.y));
                }
                else
                {
                    value83 = sum14.y;
                }

                value84 = float3(value81 * g_windAffectionParams.z + asfloat(particlesValue1.x), value82
                    * g_windAffectionParams.z + asfloat(particlesValue1.y), value83 * g_windAffectionParams.z
                    + asfloat(particlesValue1.z));
                sum12 = float3(value81 * sum13 + sum12.x, value82 * sum13 + sum12.y, value83 * sum13 + sum12.z);
            }
            else
            {
                value84 = asfloat(particlesValue1);
                value6 = lastAliveList;
            }

            if (g_applyGravity)
            {
                float value85 = g_useGravityTimeline
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum11 * 0.984375 + 0.0078125, 0.5, g_gravityOverLifetime), 0.0).x : 1.0;
                uint2 value87 = (value6 + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
                uint2 value86 = value6 * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
                uint value88 = value87.x * value87.y + value86.x;
                uint value89 = value87.y * value88 + value87.x;
                uint value90 = value88 * value89 + value87.y;
                uint value91 = value89 >> 16u ^ value89;
                uint value92 = value90 >> 16u ^ value90;
                uint value93 = value91 * value92 + (value88 >> 16u ^ value88);
                uint value94 = value92 * value93 + value91;
                float sum16 = asfloat((value93 * value94 + value92 >> 9u) + 0x3f800000u) - 1.0;
                float blended4 = lerp(g_forceFrom.x, g_forceTo.x, asfloat((value93 >> 9u) + 0x3f800000u) - 1.0);
                float blended5 = lerp(g_forceFrom.y, g_forceTo.y, asfloat((value94 >> 9u) + 0x3f800000u) - 1.0);
                uint value95 = (value86.y ^ value86.y >> (value86.y >> 28u) + 4u) * 0x108ef2d9u;

                value84 = float3(value85 * blended4 * g_particleDeltaTime + value84.x, value85 * blended5
                    * g_particleDeltaTime + value84.y, value85 * lerp(g_forceFrom.z, g_forceTo.z, sum16)
                    * g_particleDeltaTime + value84.z);
                value6 = value95 ^ value95 >> 22u;
            }

            if (g_applySpiral)
            {
                float product9 = g_particleTime * g_spiralParams.w;
                float value96 = cos(product9);
                float value97 = g_useSpiralTimeline
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum11 * 0.984375 + 0.0078125, 0.5, g_spiralOverLifetime), 0.0).x : 1.0;
                float product10 = sin(product9) * g_spiralParams.x;

                value84 = float3(product10 * value97 * g_particleDeltaTime + value84.x, value97 * g_spiralParams.z
                    * g_particleDeltaTime + value84.y, value96 * g_spiralParams.y * value97 * g_particleDeltaTime
                    + value84.z);
            }

            if (g_accelerate)
            {
                float4 particleCurvesSample = g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum11 * 0.984375 + 0.0078125, 0.5, g_accelerationOverLifetime), 0.0);
                uint value98 = value6 * 0x2c9277b5u + 0xac564b05u;
                uint value99 = (value98 ^ value98 >> (value98 >> 28u) + 4u) * 0x108ef2d9u;

                value6 = value99 ^ value99 >> 22u;

                float product11 = lerp(g_accelerationVariation.x, g_accelerationVariation.y,
                    asfloat((value6 >> 9u) + 0x3f800000u) - 1.0)
                    * (g_useAccelerationTimeline ? particleCurvesSample.x : 1.0);

                value84 += max(product11, 0.0) * (dot(value84, value84) < 1e-07 ? 0.0 : normalize(value84))
                    * g_particleDeltaTime;
            }

            if (g_applyDrag)
            {
                float value100 = g_useDragTimeline
                    ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                    float3(sum11 * 0.984375 + 0.0078125, 0.5, g_dragOverLifetime), 0.0).x : 1.0;
                uint value101 = value6 * 0x2c9277b5u + 0xac564b05u;
                uint value102 = (value101 ^ value101 >> (value101 >> 28u) + 4u) * 0x108ef2d9u;
                float sum17 = asfloat(((value102 ^ value102 >> 22u) >> 9u) + 0x3f800000u) - 1.0;

                value84 *= 1.0 - saturate(max(lerp(g_dragVariation.x, g_dragVariation.y, sum17) * value100, 0.0)
                    * g_particleDeltaTime);
            }

            uint previous6;

            g_counters.InterlockedAdd(g_systemGpuId << 5u, 1u, previous6);
            g_aliveList[previous6] = lastAliveList;
            g_particles.Store3(value1.x, asuint(sum12));
            g_particles.Store3(value1.z, asuint(value84));
            g_particles.Store(value1.y, particlesValue2 & 0xfff00000u
                | uint(max(value2 * 0.000095367526 - g_particleDeltaTime, 0.0) * 10485.75));
        }
        else
        {
            if (SensorEventType == 1)
            {
                uint value103 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                uint value104 = (value103 ^ value103 >> (value103 >> 28u) + 4u) * 0x108ef2d9u;
                bool condition7 = g_eventParams.x >= asfloat(((value104 ^ value104 >> 22u) >> 9u) + 0x3f800000u) - 1.0;
                uint value105 = (particlesValue2 + 1u) * 0x19660du + 0x3c6ef35fu;
                uint value106 = value105 * 0x19660du + (particlesValue2 * 0x19660du + 0x3c6ef35fu);
                uint value107 = value106 * 0x19660du + value105;
                uint value108 = value107 >> 16u ^ value107;
                uint value109 = value108 * 0x19660du + (value106 >> 16u ^ value106);
                uint value110 = value109 * 0x19660du + value108;
                uint value111 = ((value109 >> 16u ^ value109) >> 9u) + 0x3f800000u;
                float sum18 = asfloat(((value110 >> 16u ^ value110) >> 9u) + 0x3f800000u) - 1.0;

                if (lerp(g_eventTimings.z, g_eventTimings.w, asfloat(value111) - 1.0) >= product1
                    && product1 >= lerp(g_eventTimings.x, g_eventTimings.y, sum18) && condition7)
                {
                    float value114, dotProduct12, dotProduct13, dotProduct14;
                    float4 emiterModelMatrices10, emiterModelMatrices11;

                    if (LocalSpaceParticles)
                    {
                        uint particlesValue11 = g_particles.Load(value + g_fieldOffsets[2].y);
                        uint value112 = 0u < g_fieldOffsets[2].y ? particlesValue11 : 0u;
                        float4 emiterModelMatrices9 = g_emiterModelMatrices[value112 * 3u];
                        uint2 value113 = value112 * 3u + uint2(1u, 2u);

                        emiterModelMatrices10 = g_emiterModelMatrices[value113.x];
                        emiterModelMatrices11 = g_emiterModelMatrices[value113.y];
                        dotProduct12 = dot(emiterModelMatrices9.xyz, asfloat(particlesValue1));
                        dotProduct13 = dot(emiterModelMatrices10.xyz, asfloat(particlesValue1));
                        dotProduct14 = dot(emiterModelMatrices11.xyz, asfloat(particlesValue1));
                        value114 = dot(emiterModelMatrices9, float4(asfloat(particlesValue), 1.0));
                    }
                    else
                    {
                        value114 = asfloat(particlesValue.x);
                    }

                    float value115;

                    if (LocalSpaceParticles)
                    {
                        value115 = dot(emiterModelMatrices10, float4(asfloat(particlesValue), 1.0));
                    }
                    else
                    {
                        value115 = asfloat(particlesValue.y);
                    }

                    float value116;

                    if (LocalSpaceParticles)
                    {
                        value116 = dot(emiterModelMatrices11, float4(asfloat(particlesValue), 1.0));
                    }
                    else
                    {
                        value116 = asfloat(particlesValue.z);
                    }

                    if (g_extendedEvents)
                    {
                        uint particlesValue12 = g_particles.Load(value + g_fieldOffsets[1].z);
                        uint previous7;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous7);

                        uint value117 = (previous7 << 5u) + 32u;
                        float3 value118;

                        if (LocalSpaceParticles)
                        {
                            value118 = normalize(float3(dotProduct12, dotProduct13, dotProduct14));
                        }
                        else
                        {
                            value118 = normalize(asfloat(particlesValue1));
                        }

                        uint3 value119 = f32tof16(value118 * 0.5 + 0.5);
                        uint2 value120 = value119.xy << uint2(17u, 6u);

                        g_sensorData.Store4(value117,
                            uint4(asuint(value114), asuint(value115), asuint(value116),
                            ((value120.y & 0x1ffc00u & 0x1fffffu) | (value120.x & 0xffe00000u))
                            + (value119.z >> 5u & 1023u)));

                        float value121;

                        if (LocalSpaceParticles)
                        {
                            value121 = length(float3(dotProduct12, dotProduct13, dotProduct14));
                        }
                        else
                        {
                            value121 = length(asfloat(particlesValue1));
                        }

                        g_sensorData.Store4(value117 + 16u,
                            uint4(asuint(value121), 0u, 0u,
                            f32tof16(asfloat(0u < g_fieldOffsets[1].z ? particlesValue12 : 0u)) + 0x3c000000u));
                    }
                    else
                    {
                        uint previous8;

                        g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous8);

                        float3 value122;

                        if (LocalSpaceParticles)
                        {
                            value122 = normalize(float3(dotProduct12, dotProduct13, dotProduct14));
                        }
                        else
                        {
                            value122 = normalize(asfloat(particlesValue1));
                        }

                        uint3 value123 = f32tof16(value122 * 0.5 + 0.5);
                        uint2 value124 = value123.xy << uint2(17u, 6u);

                        g_sensorData.Store4((previous8 << 5u) + 32u,
                            uint4(asuint(value114), asuint(value115), asuint(value116),
                            ((value124.y & 0x1ffc00u & 0x1fffffu) | (value124.x & 0xffe00000u))
                            + (value123.z >> 5u & 1023u)));
                    }
                }
            }

            uint previous9;

            g_counters.InterlockedAdd((g_systemGpuId << 5) | 8u, 1u, previous9);
            g_deadList[previous9] = lastAliveList;
        }
    }
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 40; int dispatchOrderAttribute = 1; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_localSpaceParticles);
    }
}

technique PARTICLE_SENSOR_KERNEL < int fieldsMask = 7; int sensor = 1; int externalAttributes = 40; int dispatchOrderAttribute = 2; >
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_localSpaceParticles, g_sensorEventType);
    }
}

