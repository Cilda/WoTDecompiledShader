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
    float4 g_noiseParameters0 < bool exposed = true; string groupName = "Noise parameters"; string xName = "Noise affection factor"; string yName = "Noise frequency"; string zName = "Noise persistence"; string wName = "Noise lacunarity"; > = float4(1.0, 0.5, 1.5, 1.513);
    float2 g_noiseParameters1 < bool exposed = true; string groupName = "Noise parameters"; string xName = "Noise scattering"; string yName = "Noise delay"; >;
    float3 g_noiseScrollSpeed < bool exposed = true; string groupName = "Noise parameters"; string xyzName = "Noise scrolling speed"; > = float3(0.0, 0.0, 1.0);
    uint g_octaves < bool exposed = true; string groupName = "Noise parameters"; string name = "Noise complexity"; string desc = "Implies a great impact on performance!"; > = 1;
    float4 g_minimalSpeedSq < bool exposed = true; string xyName = "Speed threshold"; string wName = "Global wind multiplier"; string groupName = "Noise parameters"; > = float4(0.0, 0.0, 0.0, 1.0);
    bool g_useNoiseTimeline < bool exposedRuntime = true; string groupName = "Curves & gradients"; string name = "Use curve for noise"; string control = "CheckBox"; >;
    float g_noiseOverLifetime < string groupName = "Curves & gradients"; string name = "Noise coefficient over lifetime"; bool curveSlice = true; string curveSwitch = "g_useNoiseTimeline"; >;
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
selection int g_noiseBase < bool exposed = true; string groupName = "Noise parameters"; string name = "Noise base"; string control = "ComboBox"; string values = "
('Perlin noise', 0);
('Simplex noise', 1);
('Cellular noise', 2);
('Value noise', 3);
('Texture', 4);
"; > = 0 : [0, 1, 2, 3, 4];
selection int g_noiseModification < bool exposed = true; string groupName = "Noise parameters"; string name = "Noise modification"; string control = "ComboBox"; string values = "
('Use curl noise', 0);
('Use fractal brownian motion noise', 1);
"; > = 0 : [0, 1];
selection int g_noiseApplication < bool exposed = true; string groupName = "Noise parameters"; string name = "Noise application"; string control = "ComboBox"; string values = "
('Apply to positions', 0);
('Apply to directions', 1);
"; > = 0 : [0, 1];
selection bool g_inheritGlobalWindDirection < bool exposed = true; string groupName = "Noise parameters"; string name = "Inherit global wind scroll"; string control = "CheckBox"; > = false : [false, true];
selection bool g_scaleNoiseByVelocity < bool exposed = true; string groupName = "Noise parameters"; string name = "Scale noise by velocity"; string control = "CheckBox"; > = true : [false, true];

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
Texture3D g_noiseField < bool exposed = true; string groupName = "Material"; string name = "Noise field"; >;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;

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
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool InheritGlobalWindDirection,
    uniform int NoiseApplication, uniform int NoiseBase, uniform int NoiseModification,
    uniform bool ScaleNoiseByVelocity)
{
    if (!(dispatchThreadID.x >= g_counters.Load((g_systemGpuId << 5) | 4u)))
    {
        uint3 value = g_lastAliveList[dispatchThreadID.x] * g_particleStride + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value.x);
        uint3 particlesValue1 = g_particles.Load3(value.z);
        uint particlesValue2 = g_particles.Load(value.y);
        float product = float(particlesValue2 & 0xfffffu) * 0.000095367526;
        float product1 = float(particlesValue2 >> 20u) * 0.024420027;
        uint2 value8 = (asuint(product1) + uint2(1u, 2u)) * 0x19660du + 0x3c6ef35fu;
        uint2 value7 = asuint(product1) * uint2(0x19660du, 0x2c9277b5u) + uint2(0x3c6ef35fu, 0xac564b05u);
        uint value9 = value8.x * value8.y + value7.x;
        uint value10 = value8.y * value9 + value8.x;
        uint value11 = value9 * value10 + value8.y;
        uint value12 = value10 >> 16u ^ value10;
        uint value13 = value11 >> 16u ^ value11;
        uint value14 = value12 * value13 + (value9 >> 16u ^ value9);
        uint value15 = value13 * value14 + value12;
        float ratio = rcp(product1);
        float factor = saturate(ratio * (product * g_noiseParameters1.y));
        float value19 = g_useNoiseTimeline
            ? g_particleCurves.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3((1.0 - saturate(product * ratio)) * 0.984375 + 0.0078125, 0.5, g_noiseOverLifetime), 0.0).x : 1.0;
        uint value20 = (value7.y ^ value7.y >> (value7.y >> 28u) + 4u) * 0x108ef2d9u;
        float blended = lerp(g_minimalSpeedSq.x, g_minimalSpeedSq.y,
            asfloat(((value20 ^ value20 >> 22u) >> 9u) + 0x3f800000u) - 1.0);
        float dotProduct = dot(asfloat(particlesValue1), asfloat(particlesValue1));
        bool condition2 = 0.0 < blended;
        float value22 = dotProduct >= blended * float((condition2 ? 1 : 0) + (blended < 0.0 ? -1 : 0)) ? 1.0 : 0.0;
        float product14 = (g_physicalBaseEffect ? float(g_physicsSimulationCount) * g_physicsTickTime
            : g_particleDeltaTime) * g_noiseParameters0.x;
        float product7, product12, sum6, product3, product6;
        float2 value16, product11, product13;
        float3 value18;

        if (InheritGlobalWindDirection)
        {
            float2 product2 = g_windParams.p0.zw * g_windParams.p1.x;
            bool2 condition = g_noiseScrollSpeed.yz < 0.001;
            bool condition1 = condition.y && -g_noiseScrollSpeed.x < 0.001 && condition.x;

            value16 = condition1 ? float2(0.0, 1.0) : g_noiseScrollSpeed.yz;

            float value17 = condition1 ? 0.0 : -g_noiseScrollSpeed.x;
            float sum2, sum5, sum1, sum4, product8;
            float2 direction, value5;

            if (NoiseBase == 4 || NoiseModification == 1)
            {
                product3 = rsqrt(dot(product2, product2)) * 0.0;
                direction = normalize(product2);

                float3 value1 = 0.99 < abs(direction.x) ? float3(1.0, 0.0, 0.0) : float3(0.0, 1.0, 0.0);
                float2 product4 = direction * value1.zy;
                float2 product5 = value1.xz * direction;
                float sum = product5.x - product4.y;
                float value2 = rsqrt(sum * sum);

                product6 = value2 * (product5.y - product3 * value1.x);
                product7 = value2 * sum;
                product8 = value2 * (value1.y * product3 - product4.x);
                sum1 = product7 * direction.y - product3 * product8;
                sum2 = product6 * product3 - direction.x * product7;
            }
            else
            {
                direction = normalize(product2.yx);
                product3 = rsqrt(dot(product2.yx, product2.yx)) * 0.0;

                float3 value3 = 0.99 < abs(direction.y) ? float3(1.0, 0.0, 0.0) : float3(0.0, 0.0, 1.0);
                float2 product9 = direction * value3.zy;
                float2 product10 = value3.xy * direction.yx;
                float sum3 = product10.x - product9.x;
                float value4 = rsqrt(sum3 * sum3);

                product8 = value4 * (product10.y - product3 * value3.x);
                product6 = value4 * (value3.z * product3 - product9.y);
                product7 = value4 * sum3;
                sum4 = product7 * direction.x - product3 * product6;
                sum5 = product8 * product3 - direction.y * product7;
                value5 = normalize(float2(sum5, sum4));
            }

            float value6;

            if (NoiseBase == 4 || NoiseModification == 1)
            {
                value5 = normalize(float2(sum1, sum2));
            }
            else
            {
                value6 = rsqrt(dot(float2(sum5, sum4), float2(sum5, sum4)))
                    * (product6 * direction.y - direction.x * product8);
            }

            if (NoiseBase == 4 || NoiseModification == 1)
            {
                value6 = rsqrt(dot(float2(sum1, sum2), float2(sum1, sum2)))
                    * (product8 * direction.x - direction.y * product6);
            }

            product11 = value5 * value17;
            product12 = value6 * value17;
            sum6 = value16.x * product8 + product11.y;
            product13 = value16.y * direction;
        }
        else
        {
            value18 = g_noiseScrollSpeed;
        }

        if (InheritGlobalWindDirection)
        {
            value18 = normalize(float3(product13.x + (value16.x * product6 + product11.x), value16.y * product3
                + (value16.x * product7 + product12), product13.y + sum6)) * g_minimalSpeedSq.w;
        }

        float3 product15 = -value18 * g_particleTime;
        float2 value23;

        if (!InheritGlobalWindDirection || NoiseBase == 4 || NoiseModification == 1)
        {
            value23 = product15.xz;
        }
        else
        {
            value23 = product15.zx;
        }

        float sum7 = value23.x + (g_noiseParameters1.x * (asfloat((value14 >> 9u) + 0x3f800000u) - 1.0)
            + asfloat(particlesValue.x));
        float sum8 = value23.y + (g_noiseParameters1.x
            * (asfloat((value14 * value15 + value13 >> 9u) + 0x3f800000u) - 1.0) + asfloat(particlesValue.z));
        float sum11 = product15.y
            + (g_noiseParameters1.x * (asfloat((value15 >> 9u) + 0x3f800000u) - 1.0) + asfloat(particlesValue.y));
        float value21;

        if (ScaleNoiseByVelocity)
        {
            value21 = dotProduct < 1e-07 ? 0.0 : length(asfloat(particlesValue1));

            if (NoiseApplication == 0)
            {
                product14 *= value21;
            }
        }

        float sum12, sum10;
        float2 sum9;

        if (NoiseBase != 4 && NoiseModification == 0)
        {
            sum10 = sum8 + 123.4;
            sum9 = sum7 + float2(123.4, -123.4);
            sum12 = sum11 - 123.4;
        }

        float value25, value225, value226, value29;
        float4 noiseFieldSample;

        if (NoiseBase != 4)
        {
            float value24 = 1.0;

            value25 = 0.0;

            float value28 = 0.0;
            int index = 0;

            value29 = 0.0;

            float value30, value31;

            if (NoiseModification == 0)
            {
                value30 = 0.0;
                value31 = 0.0;
            }

            float value26 = g_noiseParameters0.y;
            float value27 = 0.0;
            float value32;

            if (NoiseModification == 0)
            {
                value32 = 0.0;
            }

            [loop]
            while (index < int(g_octaves))
            {
                float product17 = value26 * sum8;
                float product18 = value26 * sum11;
                float product16, product20;

                if (NoiseModification == 1)
                {
                    product16 = sum7 * value26;

                    if (NoiseBase == 1)
                    {
                        product20 = product16 * 0.70710677;
                    }
                }

                float sum20, sum23, product37, product44, product47, sum46, sum49, product59, product62, sum56,
                    product70, product71, product58, product61, sum21, sum24, product38, product36, product39,
                    product48, product46, product72, product73, product45, sum48, product68, product69, sum22, sum25,
                    product60, product63, product49;
                float2 product33, sum37, sum38, sum39, sum57, product34, product32, product35, product43;

                if (NoiseBase == 1)
                {
                    float product19 = product17 * 0.70710677;
                    float product21 = product18 * 0.70710677;
                    float product22 = product17 * 0.70710677;
                    float product25 = product18 * 0.70710677;

                    if (NoiseModification == 1)
                    {
                        float dotProduct1 = dot(float3(product16 * 0.70710677, product21, product19),
                            float3(0.33333334, 0.33333334, 0.33333334));
                        float value33 = floor(product20 + dotProduct1);
                        float value34 = floor(product22 + dotProduct1);
                        float sum13 = value33 - floor(value33 * 0.014492754) * 69.0;
                        float sum14 = value34 - floor(value34 * 0.014492754) * 69.0;
                        float sum15 = sum13 + 50.0;
                        float sum16 = (67.5 >= sum13 ? 1.0 : 0.0) * (sum13 + 1.0) + 50.0;
                        float product23 = sum15 * sum15;
                        float product24 = sum16 * sum16;
                        float3 ratio1 = 1.0 / (sum14 * float3(48.50039, 65.29412, 63.9346)
                            + float3(635.2987, 682.3575, 668.9265));
                        float3 ratio2 = 1.0 / ((67.5 >= sum14 ? 1.0 : 0.0) * (sum14 + 1.0)
                            * float3(48.50039, 65.29412, 63.9346) + float3(635.2987, 682.3575, 668.9265));
                        float value36 = floor(product25 + dotProduct1);
                        float dotProduct3 = dot(float3(value33, value36, value34),
                            float3(0.16666667, 0.16666667, 0.16666667));
                        float sum17 = dotProduct3 + (product20 - value33);
                        float sum18 = dotProduct3 + (product25 - value36);
                        float sum19 = dotProduct3 + (product22 - value34);
                        bool condition3 = sum19 >= sum17;
                        bool condition4 = sum17 >= sum18;
                        bool condition5 = sum18 >= sum19;
                        float value37 = condition4 ? 1.0 : 0.0;
                        float value38 = condition5 ? 1.0 : 0.0;
                        float value39 = condition3 ? 1.0 : 0.0;
                        float value40 = condition3 ? 0.0 : 1.0;
                        float value41 = condition4 ? 0.0 : 1.0;
                        float value42 = condition5 ? 0.0 : 1.0;
                        float value43 = min(value40, value37);
                        float value44 = min(value41, value38);
                        float value45 = min(value42, value39);
                        float value46 = max(value40, value37);
                        float value47 = max(value41, value38);
                        float value48 = max(value42, value39);

                        sum20 = sum17 - value43 + 0.16666667;
                        sum21 = sum18 - value44 + 0.16666667;
                        sum22 = sum19 - value45 + 0.16666667;
                        sum23 = sum17 - value46 + 0.33333334;
                        sum24 = sum18 - value47 + 0.33333334;
                        sum25 = sum19 - value48 + 0.33333334;

                        float sum26 = value36 - floor(value36 * 0.014492754) * 69.0;
                        float sum27 = sum26 + 161.0;
                        float sum28 = (67.5 >= sum26 ? 1.0 : 0.0) * (sum26 + 1.0) + 161.0;
                        float product26 = sum27 * sum27;
                        float product27 = sum28 * sum28;
                        float product28 = product26 * product23;
                        float product29 = lerp(product26, product27, value44) * lerp(product23, product24, value43);
                        float product30 = lerp(product26, product27, value47) * lerp(product23, product24, value46);
                        float product31 = sum28 * sum28 * (sum16 * sum16);
                        float3 value49 = value45 < 0.5 ? ratio1 : ratio2;
                        float3 value50 = value48 < 0.5 ? ratio1 : ratio2;
                        float2 sum29 = frac(product28 * ratio1.xy) - 0.49999;
                        float2 sum30 = frac(product29 * value49.xy) - 0.49999;
                        float2 sum31 = frac(product30 * value50.xy) - 0.49999;
                        float2 sum32 = frac(product31 * ratio2.xy) - 0.49999;
                        float sum33 = frac(ratio1.z * product28) - 0.49999;
                        float sum34 = frac(value49.z * product29) - 0.49999;
                        float sum35 = frac(value50.z * product30) - 0.49999;
                        float sum36 = frac(ratio2.z * product31) - 0.49999;
                        float value51 = rsqrt(sum33 * sum33 + (sum29.x * sum29.x + sum29.y * sum29.y));
                        float value52 = rsqrt(sum34 * sum34 + (sum30.x * sum30.x + sum30.y * sum30.y));
                        float value53 = rsqrt(sum35 * sum35 + (sum31.x * sum31.x + sum31.y * sum31.y));
                        float value54 = rsqrt(sum36 * sum36 + (sum32.x * sum32.x + sum32.y * sum32.y));

                        product32 = sum29 * value51;
                        product33 = sum30 * value52;
                        product34 = sum31 * value53;
                        product35 = sum32 * value54;
                        product36 = sum33 * value51;
                        product37 = sum34 * value52;
                        product38 = sum35 * value53;
                        product39 = sum36 * value54;
                        sum37 = sum17 + float2(0.0, -0.5);
                        sum38 = sum18 + float2(0.0, -0.5);
                        sum39 = sum19 + float2(0.0, -0.5);

                        float value56 = max(0.5 - (sum22 * sum22 + (sum20 * sum20 + sum21 * sum21)), 0.0);
                        float value57 = max(0.5 - (sum25 * sum25 + (sum23 * sum23 + sum24 * sum24)), 0.0);
                        float2 value55 = max(0.5 - (sum39 * sum39 + (sum37 * sum37 + sum38 * sum38)), 0.0);
                        float product41 = value56 * value56;
                        float product42 = value57 * value57;
                        float2 product40 = value55 * value55;

                        product44 = value56 * product41;
                        product45 = value57 * product42;
                        product43 = value55 * product40;
                        product46 = (product36 * sum39.x + (product32.x * sum37.x + product32.y * sum38.x))
                            * product40.x * -6.0;
                        product47 = (product37 * sum22 + (product33.x * sum20 + product33.y * sum21)) * product41
                            * -6.0;
                        product48 = (product38 * sum25 + (product34.x * sum23 + product34.y * sum24)) * product42
                            * -6.0;
                        product49 = (product39 * sum39.y + (product35.x * sum37.y + product35.y * sum38.y))
                            * product40.y * -6.0;
                    }
                    else
                    {
                        float dotProduct2 = dot(float2(product19, product21), float2(0.36602542, 0.36602542));
                        float value58 = floor(product22 + dotProduct2);
                        float value59 = floor(product25 + dotProduct2);
                        float sum40 = value58 + 1.0;
                        float sum41 = value59 + 1.0;
                        float sum42 = value58 - floor(value58 * 0.014084507) * 71.0 + 26.0;
                        float sum43 = value59 - floor(value59 * 0.014084507) * 71.0 + 161.0;
                        float sum44 = sum40 - floor(sum40 * 0.014084507) * 71.0 + 26.0;
                        float sum45 = sum41 - floor(sum41 * 0.014084507) * 71.0 + 161.0;
                        float product50 = sum42 * sum42;
                        float product51 = sum43 * sum43;
                        float product52 = sum44 * sum44;
                        float product53 = sum45 * sum45;
                        float product54 = product51 * product50;
                        float product55 = product51 * product52;
                        float product56 = product53 * product50;
                        float product57 = product53 * product52;
                        float dotProduct4 = dot(float2(value58, value59), float2(0.21132487, 0.21132487));

                        sum46 = value58 - dotProduct4 - product17 * 0.70710677;

                        float sum47 = value59 - dotProduct4 - product18 * 0.70710677;
                        bool condition6 = sum46 < sum47;
                        float2 value60 = condition6 ? float2(0.7886751, -0.21132487) : float2(-0.21132487, 0.7886751);

                        sum48 = sum46 + value60.x;
                        sum49 = sum47 + value60.y;

                        float sum50 = frac(product54 * 0.0010513747) - 0.49999;
                        float sum51 = (condition6 ? frac(product55 * 0.0010513747) : frac(product56 * 0.0010513747))
                            - 0.49999;
                        float sum52 = frac(product57 * 0.0010513747) - 0.49999;
                        float sum53 = frac(product54 * 0.0015553312) - 0.49999;
                        float sum54 = (condition6 ? frac(product55 * 0.0015553312) : frac(product56 * 0.0015553312))
                            - 0.49999;
                        float sum55 = frac(product57 * 0.0015553312) - 0.49999;
                        float value61 = rsqrt(sum50 * sum50 + sum53 * sum53);
                        float value62 = rsqrt(sum51 * sum51 + sum54 * sum54);
                        float value63 = rsqrt(sum52 * sum52 + sum55 * sum55);

                        product58 = sum50 * value61;
                        product59 = sum51 * value62;
                        product60 = sum52 * value63;
                        product61 = sum53 * value61;
                        product62 = sum54 * value62;
                        product63 = sum55 * value63;
                        sum56 = sum46 + 0.57735026;
                        sum57 = sum47 + float2(0.0, 0.57735026);

                        float2 product64 = sum57 * sum57;
                        float value64 = max(0.5 - (sum46 * sum46 + product64.x), 0.0);
                        float value65 = max(0.5 - (sum48 * sum48 + sum49 * sum49), 0.0);
                        float value66 = max(0.5 - (sum56 * sum56 + product64.y), 0.0);
                        float product65 = value64 * value64;
                        float product66 = value65 * value65;
                        float product67 = value66 * value66;

                        product68 = product65 * product65;
                        product69 = product66 * product66;
                        product70 = product67 * product67;
                        product71 = (product58 * sum46 + product61 * sum57.x) * (value64 * product65) * 8.0;
                        product72 = (product59 * sum48 + product62 * sum49) * (value65 * product66) * 8.0;
                        product73 = (product60 * sum56 + product63 * sum57.y) * (value66 * product67) * 8.0;
                    }
                }

                float value35, product159, product243, sum352, product255, product258, sum359, product265, product268,
                    sum408, sum410, product299, product302, sum418, product309, product312, product160, product256,
                    product259, product300, product303, product242, product269, product270, product313, product314,
                    product266, product267, sum411, product310, product311, product257, product260, product301,
                    product304, sum349, sum351;
                float2 sum360, sum419, product241;

                if (NoiseModification == 0)
                {
                    product242 = value26 * sum10;
                    product243 = value26 * sum12;
                    product241 = value26 * sum9;

                    if (NoiseBase == 1)
                    {
                        float2 product244 = product241 * 0.70710677;
                        float dotProduct5 = dot(float2(product244.x, product242 * 0.70710677),
                            float2(0.36602542, 0.36602542));
                        float value166 = floor(product242 * 0.70710677 + dotProduct5);
                        float sum344 = value166 + 1.0;
                        float sum346 = value166 - floor(value166 * 0.014084507) * 71.0 + 161.0;
                        float sum348 = sum344 - floor(sum344 * 0.014084507) * 71.0 + 161.0;
                        float product247 = sum346 * sum346;
                        float product249 = sum348 * sum348;
                        float dotProduct7 = dot(float2(product243 * 0.70710677, product244.y),
                            float2(0.36602542, 0.36602542));
                        float2 product245 = product241 * 0.70710677;
                        float value165 = floor(product245.x + dotProduct5);
                        float sum343 = value165 + 1.0;
                        float sum345 = value165 - floor(value165 * 0.014084507) * 71.0 + 26.0;
                        float sum347 = sum343 - floor(sum343 * 0.014084507) * 71.0 + 26.0;
                        float product246 = sum345 * sum345;
                        float product248 = sum347 * sum347;
                        float product250 = product247 * product246;
                        float product251 = product247 * product248;
                        float product252 = product249 * product246;
                        float product253 = product249 * product248;
                        float dotProduct6 = dot(float2(value165, value166), float2(0.21132487, 0.21132487));
                        float sum350 = value166 - dotProduct6 - product242 * 0.70710677;
                        float sum353 = frac(product250 * 0.0010513747) - 0.49999;
                        float sum355 = frac(product253 * 0.0010513747) - 0.49999;
                        float sum356 = frac(product250 * 0.0015553312) - 0.49999;
                        float sum358 = frac(product253 * 0.0015553312) - 0.49999;
                        float value168 = rsqrt(sum353 * sum353 + sum356 * sum356);
                        float value170 = rsqrt(sum355 * sum355 + sum358 * sum358);

                        product255 = sum353 * value168;
                        product257 = sum355 * value170;
                        product258 = sum356 * value168;
                        product260 = sum358 * value170;
                        sum360 = sum350 + float2(0.0, 0.57735026);

                        float2 product261 = sum360 * sum360;
                        float value198 = floor(product243 * 0.70710677 + dotProduct7);
                        float value199 = floor(product245.y + dotProduct7);
                        float sum402 = value198 + 1.0;
                        float sum403 = value199 + 1.0;
                        float sum404 = value198 - floor(value198 * 0.014084507) * 71.0 + 26.0;
                        float sum405 = value199 - floor(value199 * 0.014084507) * 71.0 + 161.0;
                        float sum406 = sum402 - floor(sum402 * 0.014084507) * 71.0 + 26.0;
                        float sum407 = sum403 - floor(sum403 * 0.014084507) * 71.0 + 161.0;
                        float product291 = sum404 * sum404;
                        float product292 = sum405 * sum405;
                        float product293 = sum406 * sum406;
                        float product294 = sum407 * sum407;
                        float product295 = product292 * product291;
                        float product296 = product292 * product293;
                        float product297 = product294 * product291;
                        float product298 = product294 * product293;
                        float dotProduct8 = dot(float2(value198, value199), float2(0.21132487, 0.21132487));

                        sum408 = value198 - dotProduct8 - product243 * 0.70710677;

                        float2 product254 = -product241 * 0.70710677;

                        sum349 = product254.x + (value165 - dotProduct6);

                        bool condition51 = sum349 < sum350;
                        float2 value167 = condition51 ? float2(0.7886751, -0.21132487) : float2(-0.21132487, 0.7886751);

                        sum351 = sum349 + value167.x;
                        sum352 = sum350 + value167.y;

                        float sum354 = (condition51 ? frac(product251 * 0.0010513747)
                            : frac(product252 * 0.0010513747)) - 0.49999;
                        float sum357 = (condition51 ? frac(product251 * 0.0015553312)
                            : frac(product252 * 0.0015553312)) - 0.49999;
                        float value169 = rsqrt(sum354 * sum354 + sum357 * sum357);

                        product256 = sum354 * value169;
                        product259 = sum357 * value169;
                        sum359 = sum349 + 0.57735026;

                        float value171 = max(0.5 - (sum349 * sum349 + product261.x), 0.0);
                        float value172 = max(0.5 - (sum351 * sum351 + sum352 * sum352), 0.0);
                        float value173 = max(0.5 - (sum359 * sum359 + product261.y), 0.0);
                        float product262 = value171 * value171;
                        float product263 = value172 * value172;
                        float product264 = value173 * value173;

                        product265 = product262 * product262;
                        product266 = product263 * product263;
                        product267 = product264 * product264;
                        product268 = (product255 * sum349 + product258 * sum360.x) * (value171 * product262) * 8.0;
                        product269 = (product256 * sum351 + product259 * sum352) * (value172 * product263) * 8.0;
                        product270 = (product257 * sum359 + product260 * sum360.y) * (value173 * product264) * 8.0;

                        float sum409 = product254.y + (value199 - dotProduct8);
                        bool condition60 = sum408 < sum409;
                        float2 value200 = condition60 ? float2(0.7886751, -0.21132487) : float2(-0.21132487, 0.7886751);

                        sum410 = sum408 + value200.x;
                        sum411 = sum409 + value200.y;

                        float sum412 = frac(product295 * 0.0010513747) - 0.49999;
                        float sum413 = (condition60 ? frac(product296 * 0.0010513747)
                            : frac(product297 * 0.0010513747)) - 0.49999;
                        float sum414 = frac(product298 * 0.0010513747) - 0.49999;
                        float sum415 = frac(product295 * 0.0015553312) - 0.49999;
                        float sum416 = (condition60 ? frac(product296 * 0.0015553312)
                            : frac(product297 * 0.0015553312)) - 0.49999;
                        float sum417 = frac(product298 * 0.0015553312) - 0.49999;
                        float value201 = rsqrt(sum412 * sum412 + sum415 * sum415);
                        float value202 = rsqrt(sum413 * sum413 + sum416 * sum416);
                        float value203 = rsqrt(sum414 * sum414 + sum417 * sum417);

                        product299 = value201 * sum412;
                        product300 = value202 * sum413;
                        product301 = value203 * sum414;
                        product302 = sum415 * value201;
                        product303 = sum416 * value202;
                        product304 = sum417 * value203;
                        sum418 = sum408 + 0.57735026;
                        sum419 = sum409 + float2(0.0, 0.57735026);

                        float2 product305 = sum419 * sum419;
                        float value204 = max(0.5 - (sum408 * sum408 + product305.x), 0.0);
                        float value205 = max(0.5 - (sum410 * sum410 + sum411 * sum411), 0.0);
                        float value206 = max(0.5 - (sum418 * sum418 + product305.y), 0.0);
                        float product306 = value204 * value204;
                        float product307 = value205 * value205;
                        float product308 = value206 * value206;

                        product309 = product306 * product306;
                        product310 = product307 * product307;
                        product311 = product308 * product308;
                        product312 = (product299 * sum408 + product302 * sum419.x) * (value204 * product306) * 8.0;
                        product313 = (product300 * sum410 + product303 * sum411) * (value205 * product307) * 8.0;
                        product314 = (product301 * sum418 + product304 * sum419.y) * (value206 * product308) * 8.0;
                    }
                }
                else if (!InheritGlobalWindDirection && (NoiseBase == 0 || NoiseBase == 2 || NoiseBase == 3))
                {
                    value35 = floor(product16);

                    float sum206 = value35 - floor(value35 * 0.014492754) * 69.0;
                    float sum210 = sum206 + 50.0;
                    float sum212 = (67.5 >= sum206 ? 1.0 : 0.0) * (sum206 + 1.0) + 50.0;

                    product159 = sum210 * sum210;
                    product160 = sum212 * sum212;
                }

                float value68, sum59, sum207, product161, value130, value137, product211, sum333, value175, sum209,
                    product212, product218, sum334, sum400, value67, value129, sum60, sum208, value138, product220,
                    value174;
                float2 sum362, sum398, sum399, sum361;
                float4 value186, value189, product287, product288;

                if (!InheritGlobalWindDirection && (NoiseBase == 0 || NoiseBase == 2 || NoiseBase == 3))
                {
                    value67 = floor(product17);
                    value68 = floor(product18);
                    sum207 = value67 - floor(value67 * (NoiseModification == 0 ? 0.014084507 : 0.014492754))
                        * (NoiseModification == 0 ? 71.0 : 69.0);
                    sum208 = value68 - floor(value68 * (NoiseModification == 0 ? 0.014084507 : 0.014492754))
                        * (NoiseModification == 0 ? 71.0 : 69.0);
                    sum209 = sum207 + (NoiseModification == 0 ? 26.0 : 1.0);

                    float sum211 = sum208 + 161.0;

                    product161 = sum211 * sum211;

                    if (NoiseModification == 0)
                    {
                        sum59 = value67 + 1.0;
                        sum60 = value68 + 1.0;

                        float sum214 = sum59 - floor(sum59 * 0.014084507) * 71.0 + 26.0;
                        float sum215 = sum60 - floor(sum60 * 0.014084507) * 71.0 + 161.0;

                        product160 = sum209 * sum209;
                        product159 = sum214 * sum214;

                        float product163 = sum215 * sum215;
                        float product168 = product163 * product160;
                        float product169 = product163 * product159;

                        value129 = frac(product168 * 0.0010513747);
                        value130 = frac(product169 * 0.0010513747);
                        value174 = floor(product241.x);
                        value175 = floor(product242);
                        sum361 = value174 + float2(0.0, 1.0);
                        sum362 = value175 + float2(0.0, 1.0);

                        float2 sum387 = sum361 - floor(sum361 * 0.014084507) * 71.0 + 26.0;
                        float2 sum388 = sum362 - floor(sum362 * 0.014084507) * 71.0 + 161.0;
                        float4 product282 = sum388.xxyy * sum388.xxyy * (sum387.xyxy * sum387.xyxy);

                        value186 = frac(product282 * 0.0010513747);

                        if (NoiseBase == 0 || NoiseBase == 2)
                        {
                            value137 = frac(product168 * 0.0015553312);
                            value138 = frac(product169 * 0.0015553312);
                            value189 = frac(product282 * 0.0015553312);

                            if (NoiseBase == 0)
                            {
                                float sum288 = value129 - 0.49999;
                                float sum289 = value130 - 0.49999;
                                float sum296 = value137 - 0.49999;
                                float sum297 = value138 - 0.49999;
                                float value156 = rsqrt(sum288 * sum288 + sum296 * sum296);
                                float value157 = rsqrt(sum289 * sum289 + sum297 * sum297);

                                product211 = sum288 * value156;
                                product212 = sum289 * value157;
                                product218 = sum297 * value157;
                                product220 = sum296 * value156;
                                sum333 = product212 - product211;
                                sum334 = product218 - product220;

                                float4 sum394 = value186 - 0.49999;
                                float4 sum395 = value189 - 0.49999;
                                float4 value193 = rsqrt(sum394 * sum394 + sum395 * sum395);

                                product287 = sum394 * value193;
                                product288 = sum395 * value193;
                                sum398 = product287.yz - product287.x;
                                sum399 = product288.yz - product288.x;
                                sum400 = product288.w - product288.z;
                            }
                        }
                    }
                }

                bool condition22, condition24, condition25, condition26, condition21, condition27, condition28,
                    condition42, condition43, condition46, condition47, condition48, condition49, condition50,
                    condition20, condition23, condition44, condition45;
                bool4 condition56, condition57, condition65;
                float value80, value84, product96, product97, product98, sum128, sum140, sum145, sum156, sum171,
                    sum180, product155, sum184, sum186, value111, sum200, sum202, product157, value123, value131,
                    sum231, sum244, sum251, sum255, sum259, value144, product213, product219, sum307, sum325,
                    product228, product231, product232, product234, value160, product236, sum338, product239, sum341,
                    product240, value161, product273, sum368, product315, product154, sum164, sum101, sum165, sum137,
                    sum138, sum166, sum175, sum176, blended5, blended7, sum320, sum321, sum309, sum308, sum322, sum330,
                    sum328, sum332, sum331, sum335, product230, blended12, value159, sum425, sum401, value78, sum125,
                    sum141, sum147, sum148, sum177, sum179, sum183, sum198, sum199, sum201, value121, sum229, sum246,
                    sum247, sum248, sum252, sum323, sum324, sum315, sum340, sum339, sum163, sum146, sum181, sum168,
                    sum245, sum317, sum342, sum428, value79, value86, product149, product150, product151, value122,
                    value133, product233, product235, product229, value90, value120, sum173, sum126, sum249, sum182,
                    sum230, sum142, sum253, sum131, sum189, sum258, sum262, sum363, sum143, sum254, sum129, sum185,
                    sum187, sum232, sum256, sum260, sum130, sum188, sum257, sum261;
                float2 product284, blended16, product290, sum420, product322, blended21, sum397, sum421, product323,
                    blended20, product271, product283, product289, blended17;
                float4 sum389, product285, sum390, product286, product321, value213, sum439, product324;

                if (NoiseBase == 0 || NoiseBase == 2 || NoiseBase == 3)
                {
                    float product75 = sum8 * value26;
                    float product78 = sum11 * value26;
                    bool condition41;
                    float product74, sum58, ratio7, ratio9, value132, sum221, sum242, product175, sum222, product174,
                        product187;
                    float2 ratio8, ratio10, value119, value127, sum228, value118, value126;

                    if (NoiseModification == 1)
                    {
                        product74 = sum7 * value26;

                        if (!InheritGlobalWindDirection)
                        {
                            sum58 = product74 - value35;

                            float product158 = (67.5 >= sum207 ? 1.0 : 0.0) * sum209;
                            float sum213 = (67.5 >= sum208 ? 1.0 : 0.0) * (sum208 + 1.0) + 161.0;
                            float product162 = sum213 * sum213;
                            float product165 = product162 * product159;
                            float product166 = product162 * product160;

                            ratio7 = rcp(sum207 * 48.50039 + 635.2987);
                            ratio9 = rcp(product158 * 48.50039 + 635.2987);
                            value122 = frac(ratio9 * product165);
                            value123 = frac(ratio9 * product166);
                            value132 = frac(ratio7 * product165);
                            value133 = frac(ratio7 * product166);

                            if (NoiseBase == 0 || NoiseBase == 2)
                            {
                                ratio8 = rcp(sum207 * float2(65.29412, 63.9346) + float2(682.3575, 668.9265));
                                ratio10 = rcp(product158 * float2(65.29412, 63.9346) + float2(682.3575, 668.9265));
                                value126 = frac(ratio10 * product165);
                                value127 = frac(ratio10 * product166);
                                value118 = frac(ratio8 * product165);
                                value119 = frac(ratio8 * product166);

                                if (NoiseBase == 2)
                                {
                                    float sum218 = value132 * 2.0 - 1.0;
                                    float product172 = sum218 * sum218;
                                    bool condition29 = 0.0 < sum218;
                                    float sum219 = value133 * 2.0 - 1.0;
                                    float product173 = sum219 * sum219;
                                    bool condition30 = 0.0 < sum219;

                                    sum221 = value118.y * 2.0 - 1.0;
                                    sum222 = value119.y * 2.0 - 1.0;
                                    product174 = sum221 * sum221;
                                    product175 = sum222 * sum222;
                                    sum231 = sum58 - ((product172 * sum218
                                        - float((condition29 ? 1 : 0) + (sum218 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                    sum232 = sum58 - ((product173 * sum219
                                        - float((condition30 ? 1 : 0) + (sum219 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);

                                    float sum239 = value122 * 2.0 - 1.0;
                                    float sum240 = value123 * 2.0 - 1.0;
                                    float product184 = sum239 * sum239;
                                    float product185 = sum240 * sum240;
                                    bool condition38 = 0.0 < sum239;
                                    bool condition39 = 0.0 < sum240;

                                    sum242 = value126.x * 2.0 - 1.0;

                                    float2 sum225 = value127 * 2.0 - 1.0;

                                    product187 = sum242 * sum242;
                                    condition41 = 0.0 < sum242;
                                    sum228 = sum225 * sum225 * sum225
                                        - float2((0.0 < sum225 ? 1 : 0) + (sum225 < 0.0 ? -1 : 0));
                                    sum257 = sum58 - ((product184 * sum239
                                        - float((condition38 ? 1 : 0) + (sum239 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                    sum258 = sum58 - ((product185 * sum240
                                        - float((condition39 ? 1 : 0) + (sum240 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);
                                }
                            }
                        }
                    }

                    float sum64, sum65, sum68, value75, product89, value93, value94, product104, product105,
                        product112, product111, sum100, value103, value104, product102, sum114, product85, product113,
                        sum144, product145, sum154, sum159, sum161, blended2, sum169, sum170, sum174, sum194, blended6,
                        sum204, value117, value128, value134, sum250, product189, product194, product204, sum299,
                        sum303, sum310, product106, product108, product138, product146, sum155, sum153, sum157, sum178,
                        blended4, blended1, value110, product214, sum301, value136, value135, sum203, sum139, value102,
                        product144, product143, sum205, product190, product196, product195, sum172, product100,
                        product141, product193, value105, blended3, product90, product205, product110, product215,
                        product191, sum263, product192;
                    float2 sum72, value77, product92, product123, sum158, sum162, product208, sum300, sum160, sum311,
                        value125, product107, product201, product101, value76, value124, product93, product209,
                        product109, product200;

                    if (!InheritGlobalWindDirection)
                    {
                        sum64 = product75 - value67;
                        sum203 = product78 - value68;

                        float product164 = product161 * product160;

                        if (NoiseModification == 0)
                        {
                            ratio7 = 0.0010513747;
                        }

                        float product167 = product161 * product159;

                        value128 = frac(product167 * ratio7);

                        if (NoiseBase == 0 && NoiseModification == 1)
                        {
                            sum65 = sum64 - 1.0;

                            float sum281 = value122 - 0.49999;
                            float sum282 = value123 - 0.49999;
                            float2 sum285 = value126 - 0.49999;
                            float2 sum286 = value127 - 0.49999;
                            float sum291 = value132 - 0.49999;
                            float sum292 = value133 - 0.49999;
                            float2 sum277 = value118 - 0.49999;
                            float2 sum278 = value119 - 0.49999;
                            float value149 = rsqrt(sum277.y * sum277.y + (sum291 * sum291 + sum277.x * sum277.x));
                            float value150 = rsqrt(sum278.y * sum278.y + (sum292 * sum292 + sum278.x * sum278.x));
                            float value153 = rsqrt(sum285.y * sum285.y + (sum281 * sum281 + sum285.x * sum285.x));
                            float value154 = rsqrt(sum286.y * sum286.y + (sum282 * sum282 + sum286.x * sum286.x));

                            product204 = sum281 * value153;
                            product205 = sum282 * value154;
                            product209 = sum286 * value154;
                            product208 = sum285 * value153;
                            sum299 = sum58 - 1.0;
                            sum300 = sum203 + float2(0.0, -1.0);
                            product214 = sum291 * value149;
                            product215 = sum292 * value150;
                            product201 = sum277 * value149;
                            product200 = sum278 * value150;
                            sum301 = sum64 * product201.y + (sum58 * product214 + product201.x * sum300.y);
                            sum303 = sum65 * product208.y + (sum58 * product204 + product208.x * sum300.y);
                            sum310 = product215 - product214;
                            sum311 = product200 - product201;
                        }
                        else if ((NoiseBase == 0 || NoiseBase == 2) && NoiseModification == 0)
                        {
                            ratio7 = 0.0015553312;
                        }

                        float sum233;
                        float2 product178;

                        if (NoiseBase != 3 || NoiseModification == 1)
                        {
                            value131 = frac(product164 * ratio7);

                            float value115;

                            if (NoiseModification == 0)
                            {
                                if (NoiseBase == 0)
                                {
                                    sum204 = product75 - sum59;
                                    sum205 = product78 - sum60;
                                }

                                value115 = 0.0015553312;
                            }
                            else if (NoiseBase == 0 || NoiseBase == 2)
                            {
                                value115 = ratio8.x;
                            }

                            if (NoiseBase == 0 || NoiseBase == 2)
                            {
                                value134 = frac(product167 * value115);

                                if (NoiseModification == 1)
                                {
                                    value124 = frac(ratio10 * product167);
                                    value125 = frac(ratio10 * product164);
                                    value135 = frac(ratio8.x * product164);
                                    value136 = frac(ratio8.y * product167);

                                    if (NoiseBase == 2)
                                    {
                                        sum233 = value135 * 2.0 - 1.0;

                                        float sum241 = value124.x * 2.0 - 1.0;
                                        float2 sum223 = value125 * 2.0 - 1.0;
                                        float product186 = sum241 * sum241;
                                        bool condition40 = 0.0 < sum241;

                                        product178 = (sum223 * sum223 * sum223
                                            - float2((0.0 < sum223 ? 1 : 0) + (sum223 < 0.0 ? -1 : 0))) * 0.16666667;

                                        float sum243 = value136 * 2.0 - 1.0;
                                        float product188 = sum243 * sum243;

                                        sum251 = sum64 - (product188 * sum243
                                            - float((0.0 < sum243 ? 1 : 0) + (sum243 < 0.0 ? -1 : 0))) * 0.16666667;
                                        sum253 = sum64 - (product174 * sum221
                                            - float((0.0 < sum221 ? 1 : 0) + (sum221 < 0.0 ? -1 : 0))) * 0.16666667;
                                        sum254 = sum64 - (product175 * sum222
                                            - float((0.0 < sum222 ? 1 : 0) + (sum222 < 0.0 ? -1 : 0))) * 0.16666667;
                                        sum259 = sum203 - ((product186 * sum241
                                            - float((condition40 ? 1 : 0) + (sum241 < 0.0 ? -1 : 0))) * 0.16666667
                                            + 0.0);
                                        sum260 = sum203 - (product178.x + 0.0);
                                        sum261 = sum203 - ((product187 * sum242
                                            - float((condition41 ? 1 : 0) + (sum242 < 0.0 ? -1 : 0))) * 0.16666667
                                            + 1.0);
                                        sum262 = sum203 - (sum228.x * 0.16666667 + 1.0);
                                    }
                                }
                            }
                        }

                        float value116;

                        if (NoiseModification == 0)
                        {
                            value116 = 0.0010513747;
                        }
                        else if (NoiseBase == 0 || NoiseBase == 2)
                        {
                            value116 = ratio8.y;
                        }

                        float value142, value143, value146;

                        if (NoiseBase != 3 || NoiseModification == 0)
                        {
                            value117 = frac(product164 * value116);

                            if (NoiseBase == 2)
                            {
                                float sum216 = value128 * 2.0 - 1.0;
                                float product170 = (sum216 * sum216 * sum216
                                    - float((0.0 < sum216 ? 1 : 0) + (sum216 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25);

                                if (NoiseModification == 1)
                                {
                                    value129 = value126.y;
                                    value130 = value124.y;
                                }

                                float sum217 = value131 * 2.0 - 1.0;
                                float product171 = (sum217 * sum217 * sum217
                                    - float((0.0 < sum217 ? 1 : 0) + (sum217 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25);

                                if (NoiseModification == 1)
                                {
                                    value137 = value118.x;
                                    value138 = value119.x;
                                }

                                float sum220 = value117 * 2.0 - 1.0;
                                float sum224 = value129 * 2.0 - 1.0;
                                float sum226 = value130 * 2.0 - 1.0;
                                float product176 = sum224 * sum224;
                                float product177 = sum226 * sum226;
                                bool condition31 = 0.0 < sum224;
                                bool condition32 = 0.0 < sum226;
                                float sum227 = sum220 * sum220 * sum220
                                    - float((0.0 < sum220 ? 1 : 0) + (sum220 < 0.0 ? -1 : 0));
                                float value139;

                                if (NoiseModification == 1)
                                {
                                    value139 = sum228.y;
                                }
                                else
                                {
                                    value139 = sum227;
                                }

                                float value140;

                                if (NoiseModification == 1)
                                {
                                    value140 = product178.y;
                                }
                                else
                                {
                                    value140 = product170;
                                }

                                float sum234 = value134 * 2.0 - 1.0;
                                float sum235 = value137 * 2.0 - 1.0;
                                float sum236 = value138 * 2.0 - 1.0;
                                float product179 = sum234 * sum234;
                                float product180 = sum235 * sum235;
                                float product181 = sum236 * sum236;
                                bool condition33 = 0.0 < sum234;
                                bool condition34 = 0.0 < sum235;
                                bool condition35 = 0.0 < sum236;
                                float value141;

                                if (NoiseModification == 1)
                                {
                                    value141 = (sum233 * sum233 * sum233
                                        - float((0.0 < sum233 ? 1 : 0) + (sum233 < 0.0 ? -1 : 0))) * 0.16666667;
                                }
                                else
                                {
                                    value141 = product171;
                                }

                                sum244 = sum64 - (value139 * (NoiseModification == 1 ? 0.16666667 : 0.25)
                                    + (NoiseModification == 0 ? 0.0 : 1.0));
                                sum245 = sum64 - ((product176 * sum224
                                    - float((condition31 ? 1 : 0) + (sum224 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25)
                                    + (NoiseModification == 0 ? 0.0 : 1.0));
                                sum246 = sum64 - (value140 + 1.0);
                                sum247 = sum64 - ((product177 * sum226
                                    - float((condition32 ? 1 : 0) + (sum226 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25) + 1.0);
                                sum248 = sum203 - (value141 + 0.0);
                                sum249 = sum203 - ((product179 * sum234
                                    - float((condition33 ? 1 : 0) + (sum234 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25) + 0.0);
                                sum250 = sum203 - ((product181 * sum236
                                    - float((condition35 ? 1 : 0) + (sum236 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25) + 1.0);
                                sum263 = sum203 - ((product180 * sum235
                                    - float((condition34 ? 1 : 0) + (sum235 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25) + 1.0);
                                product189 = sum248 * sum248;
                                product190 = sum249 * sum249;
                                product191 = sum263 * sum263;
                                product192 = sum250 * sum250;
                                product193 = sum244 * sum244;
                                product194 = sum246 * sum246;
                                product195 = sum245 * sum245;
                                product196 = sum247 * sum247;

                                if (NoiseModification == 1)
                                {
                                    sum229 = sum58 - (product170 + 0.0);
                                    sum230 = sum58 - (product171 + 1.0);
                                    sum252 = sum64 - sum227 * 0.16666667;

                                    float sum264 = sum251 * sum251 + (sum229 * sum229 + product190);
                                    float sum265 = sum252 * sum252 + (sum230 * sum230 + product189);
                                    float sum266 = sum253 * sum253 + (sum231 * sum231 + product191);
                                    float sum267 = sum254 * sum254 + (sum232 * sum232 + product192);
                                    float sum268 = product193 + (sum258 * sum258 + sum262 * sum262);

                                    condition42 = sum264 < sum265;
                                    condition43 = sum266 < sum267;
                                    value142 = condition42 ? sum264 : sum265;
                                    value143 = condition43 ? sum266 : sum267;

                                    float sum272 = product195 + (sum257 * sum257 + sum261 * sum261);

                                    condition46 = sum272 < sum268;
                                    value146 = condition46 ? sum272 : sum268;
                                    condition47 = value142 < value143;
                                }
                            }
                        }

                        if (NoiseModification == 1)
                        {
                            value120 = frac(ratio9 * product167);
                            value121 = frac(ratio9 * product164);

                            if (NoiseBase == 2)
                            {
                                float sum237 = value120 * 2.0 - 1.0;
                                float sum238 = value121 * 2.0 - 1.0;
                                float product182 = sum237 * sum237;
                                float product183 = sum238 * sum238;
                                bool condition36 = 0.0 < sum237;
                                bool condition37 = 0.0 < sum238;

                                sum255 = sum58 - ((product182 * sum237
                                    - float((condition36 ? 1 : 0) + (sum237 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                sum256 = sum58 - ((product183 * sum238
                                    - float((condition37 ? 1 : 0) + (sum238 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);

                                float sum270 = product194 + (sum256 * sum256 + sum260 * sum260);
                                float sum274 = product196 + (sum255 * sum255 + sum259 * sum259);

                                condition45 = sum274 < sum270;

                                float value145 = condition45 ? sum274 : sum270;

                                condition48 = value145 < value146;
                                condition49 = (condition47 ? value142 : value143) < (condition48 ? value145 : value146);
                            }
                        }
                    }
                    else
                    {
                        float product76, product77;

                        if (NoiseModification == 1)
                        {
                            float value69 = floor(product74);
                            float sum61 = value69 - floor(value69 * 0.014492754) * 69.0;
                            float sum62 = sum61 + 50.0;
                            float sum63 = (67.5 >= sum61 ? 1.0 : 0.0) * (sum61 + 1.0) + 50.0;

                            product76 = sum62 * sum62;
                            product77 = sum63 * sum63;
                            sum169 = product16 - value69;

                            if (NoiseBase == 0)
                            {
                                sum170 = sum169 - 1.0;
                            }
                        }

                        float value70 = floor(product75);
                        float sum66 = value70 - floor(value70 * (NoiseModification == 0 ? 0.014084507 : 0.014492754))
                            * (NoiseModification == 0 ? 71.0 : 69.0);
                        float sum67 = sum66 + (NoiseModification == 0 ? 26.0 : 1.0);
                        float value74 = floor(product78);

                        sum68 = product18 - value74;

                        float sum69 = value74 - floor(value74 * (NoiseModification == 0 ? 0.014084507 : 0.014492754))
                            * (NoiseModification == 0 ? 71.0 : 69.0);
                        float sum70 = sum69 + 161.0;
                        float product80 = sum70 * sum70;

                        sum139 = product17 - value70;

                        float ratio3, value72, ratio5, value85;
                        float2 ratio4, ratio6, value83, value82;

                        if (NoiseModification == 1)
                        {
                            float product79 = (67.5 >= sum66 ? 1.0 : 0.0) * sum67;

                            ratio3 = rcp(sum66 * 48.50039 + 635.2987);
                            ratio5 = rcp(product79 * 48.50039 + 635.2987);

                            float sum71 = (67.5 >= sum69 ? 1.0 : 0.0) * (sum69 + 1.0) + 161.0;
                            float product81 = sum71 * sum71;
                            float product83 = product81 * product76;
                            float product84 = product81 * product77;

                            value79 = frac(ratio5 * product83);
                            value80 = frac(ratio5 * product84);
                            value85 = frac(ratio3 * product83);
                            value86 = frac(ratio3 * product84);

                            if (NoiseBase == 0 || NoiseBase == 2)
                            {
                                ratio4 = rcp(sum66 * float2(65.29412, 63.9346) + float2(682.3575, 668.9265));
                                ratio6 = rcp(product79 * float2(65.29412, 63.9346) + float2(682.3575, 668.9265));
                                value82 = frac(ratio6 * product83);
                                value83 = frac(ratio6 * product84);
                                value76 = frac(ratio4 * product83);
                                value77 = frac(ratio4 * product84);

                                if (NoiseBase == 0)
                                {
                                    sum72 = sum68 + float2(0.0, -1.0);

                                    float sum80 = value79 - 0.49999;
                                    float sum81 = value80 - 0.49999;
                                    float2 sum83 = value82 - 0.49999;
                                    float2 sum84 = value83 - 0.49999;
                                    float sum86 = value85 - 0.49999;
                                    float sum87 = value86 - 0.49999;
                                    float value88 = rsqrt(sum83.y * sum83.y + (sum80 * sum80 + sum83.x * sum83.x));
                                    float value89 = rsqrt(sum84.y * sum84.y + (sum81 * sum81 + sum84.x * sum84.x));

                                    product89 = sum80 * value88;
                                    product90 = sum81 * value89;
                                    product93 = sum84 * value89;
                                    product92 = sum83 * value88;

                                    float2 sum77 = value76 - 0.49999;
                                    float2 sum78 = value77 - 0.49999;
                                    float value98 = rsqrt(sum77.y * sum77.y + (sum86 * sum86 + sum77.x * sum77.x));

                                    product108 = sum86 * value98;
                                    product107 = sum77 * value98;

                                    float value99 = rsqrt(sum78.y * sum78.y + (sum87 * sum87 + sum78.x * sum78.x));

                                    product110 = sum87 * value99;
                                    product109 = sum78 * value99;
                                    sum144 = sum139 - 1.0;
                                    sum157 = product110 - product108;
                                    sum158 = product109 - product107;
                                    sum161 = product90 - product89;
                                    sum172 = sum139 * product107.y + (sum169 * product108 + product107.x * sum72.y);
                                    sum174 = sum144 * product92.y + (sum169 * product89 + product92.x * sum72.y);
                                }
                            }
                        }
                        else if (NoiseBase == 0 || NoiseBase == 2)
                        {
                            ratio3 = 0.0015553312;
                            value72 = 0.0015553312;
                        }

                        float value71;
                        float2 sum113;

                        if ((NoiseBase == 0 || NoiseBase == 2) && NoiseModification == 1)
                        {
                            value72 = ratio4.x;

                            if (NoiseBase == 2)
                            {
                                float sum74 = value85 * 2.0 - 1.0;
                                float product86 = sum74 * sum74;
                                bool condition7 = 0.0 < sum74;
                                float sum75 = value86 * 2.0 - 1.0;
                                float product87 = sum75 * sum75;
                                bool condition8 = 0.0 < sum75;
                                float sum106 = value76.y * 2.0 - 1.0;
                                float sum107 = value77.y * 2.0 - 1.0;
                                float product119 = sum106 * sum106;
                                float product120 = sum107 * sum107;
                                float sum120 = value79 * 2.0 - 1.0;
                                float sum121 = value80 * 2.0 - 1.0;
                                float product129 = sum120 * sum120;
                                float product130 = sum121 * sum121;
                                bool condition16 = 0.0 < sum120;
                                bool condition17 = 0.0 < sum121;
                                float sum123 = value82.x * 2.0 - 1.0;
                                float2 sum110 = value83 * 2.0 - 1.0;
                                float product132 = sum123 * sum123;
                                bool condition19 = 0.0 < sum123;

                                sum113 = sum110 * sum110 * sum110
                                    - float2((0.0 < sum110 ? 1 : 0) + (sum110 < 0.0 ? -1 : 0));
                                sum130 = sum68 - ((product132 * sum123
                                    - float((condition19 ? 1 : 0) + (sum123 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);
                                sum131 = sum68 - (sum113.x * 0.16666667 + 1.0);
                                sum142 = sum139 - (product119 * sum106
                                    - float((0.0 < sum106 ? 1 : 0) + (sum106 < 0.0 ? -1 : 0))) * 0.16666667;
                                sum143 = sum139 - (product120 * sum107
                                    - float((0.0 < sum107 ? 1 : 0) + (sum107 < 0.0 ? -1 : 0))) * 0.16666667;
                                sum184 = sum169 - ((product86 * sum74
                                    - float((condition7 ? 1 : 0) + (sum74 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                sum185 = sum169 - ((product87 * sum75
                                    - float((condition8 ? 1 : 0) + (sum75 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);
                                sum188 = sum169 - ((product129 * sum120
                                    - float((condition16 ? 1 : 0) + (sum120 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                sum189 = sum169 - ((product130 * sum121
                                    - float((condition17 ? 1 : 0) + (sum121 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);
                            }
                        }
                        else if (NoiseModification == 0)
                        {
                            value71 = 0.0010513747;
                        }

                        float value73;

                        if (NoiseModification == 1)
                        {
                            value71 = ratio3;
                        }
                        else
                        {
                            value73 = 0.0010513747;
                        }

                        float sum103, product118, sum133, product117, sum90, sum134;

                        if ((NoiseBase == 0 || NoiseBase == 2) && NoiseModification == 1)
                        {
                            value73 = ratio4.y;
                        }
                        else if (NoiseModification == 0)
                        {
                            product77 = sum67 * sum67;

                            float sum89 = value70 + 1.0;
                            float sum91 = sum89 - floor(sum89 * 0.014084507) * 71.0 + 26.0;

                            product76 = sum91 * sum91;

                            float sum102 = value74 + 1.0;
                            float sum104 = sum102 - floor(sum102 * 0.014084507) * 71.0 + 161.0;
                            float product116 = sum104 * sum104;

                            product117 = product116 * product77;
                            product118 = product116 * product76;
                            value102 = frac(product117 * 0.0010513747);
                            value103 = frac(product118 * 0.0010513747);

                            if (NoiseBase == 0)
                            {
                                sum90 = product17 - sum89;
                                sum103 = product18 - sum102;
                                sum133 = value102 - 0.49999;
                                sum134 = value103 - 0.49999;
                            }
                        }

                        float product82 = product80 * product77;
                        float product99 = product80 * product76;

                        value93 = frac(product99 * value71);

                        float sum98, sum97, value96, value95;
                        float2 sum82, value81, value91, sum93;

                        if (NoiseBase != 3 || NoiseModification == 0)
                        {
                            value75 = frac(product82 * value73);

                            if (NoiseModification == 1)
                            {
                                value81 = frac(ratio6 * product82);
                                value91 = frac(ratio6 * product99);
                                value95 = frac(ratio4.x * product82);
                                value96 = frac(ratio4.y * product99);

                                if (NoiseBase == 0)
                                {
                                    sum82 = value81 - 0.49999;
                                    sum93 = value91 - 0.49999;
                                    sum97 = value95 - 0.49999;
                                    sum98 = value96 - 0.49999;
                                }
                            }
                        }

                        if (NoiseModification == 1)
                        {
                            value78 = frac(ratio5 * product82);
                            value90 = frac(ratio5 * product99);

                            if (NoiseBase == 0)
                            {
                                float sum79 = value78 - 0.49999;
                                float value87 = rsqrt(sum82.y * sum82.y + (sum79 * sum79 + sum82.x * sum82.x));
                                float product88 = sum79 * value87;
                                float2 product91 = sum82 * value87;
                                float sum92 = value90 - 0.49999;
                                float value92 = rsqrt(sum93.y * sum93.y + (sum92 * sum92 + sum93.x * sum93.x));

                                product100 = sum92 * value92;
                                product101 = sum93 * value92;
                                sum159 = product88 - product100;
                                sum160 = product91 - product101;
                                sum162 = product93 - product92 - sum160;
                                sum173 = sum144 * product101.y + (sum169 * product100 + product101.x * sum72.x);
                                sum178 = sum144 * product91.y + (sum170 * product88 + product91.x * sum72.x) - sum173;
                            }
                        }

                        float sum99, sum95, sum96;

                        if (NoiseBase != 3 || NoiseModification == 1)
                        {
                            value84 = frac(product82 * ratio3);

                            if (NoiseBase == 2)
                            {
                                float sum73 = value84 * 2.0 - 1.0;

                                product85 = (sum73 * sum73 * sum73
                                    - float((0.0 < sum73 ? 1 : 0) + (sum73 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25);

                                float sum94 = value93 * 2.0 - 1.0;

                                product102 = (sum94 * sum94 * sum94
                                    - float((0.0 < sum94 ? 1 : 0) + (sum94 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25);

                                if (NoiseModification == 1)
                                {
                                    value102 = value82.y;
                                    value103 = value91.y;
                                }

                                float sum105 = value75 * 2.0 - 1.0;
                                float sum109 = value102 * 2.0 - 1.0;
                                float sum111 = value103 * 2.0 - 1.0;
                                float product121 = sum109 * sum109;
                                float product122 = sum111 * sum111;
                                bool condition9 = 0.0 < sum109;
                                bool condition10 = 0.0 < sum111;
                                float sum112 = sum105 * sum105 * sum105
                                    - float((0.0 < sum105 ? 1 : 0) + (sum105 < 0.0 ? -1 : 0));
                                float value106;

                                if (NoiseModification == 1)
                                {
                                    value106 = sum113.y;
                                }
                                else
                                {
                                    value106 = sum112;
                                }

                                sum145 = sum139 - (value106 * (NoiseModification == 1 ? 0.16666667 : 0.25)
                                    + (NoiseModification == 0 ? 0.0 : 1.0));
                                sum146 = sum139 - ((product121 * sum109
                                    - float((condition9 ? 1 : 0) + (sum109 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25)
                                    + (NoiseModification == 0 ? 0.0 : 1.0));
                                sum148 = sum139 - ((product122 * sum111
                                    - float((condition10 ? 1 : 0) + (sum111 < 0.0 ? -1 : 0)))
                                    * (NoiseModification == 1 ? 0.16666667 : 0.25) + 1.0);
                                product141 = sum145 * sum145;
                                product143 = sum146 * sum146;
                                product144 = sum148 * sum148;

                                if (NoiseModification == 1)
                                {
                                    sum114 = value95 * 2.0 - 1.0;

                                    float sum118 = value90 * 2.0 - 1.0;
                                    float sum119 = value78 * 2.0 - 1.0;
                                    float product127 = sum118 * sum118;
                                    float product128 = sum119 * sum119;
                                    bool condition14 = 0.0 < sum118;
                                    bool condition15 = 0.0 < sum119;
                                    float sum122 = value91.x * 2.0 - 1.0;
                                    float2 sum108 = value81 * 2.0 - 1.0;
                                    float product131 = sum122 * sum122;
                                    bool condition18 = 0.0 < sum122;

                                    product123 = (sum108 * sum108 * sum108
                                        - float2((0.0 < sum108 ? 1 : 0) + (sum108 < 0.0 ? -1 : 0))) * 0.16666667;

                                    float sum124 = value96 * 2.0 - 1.0;
                                    float product133 = sum124 * sum124;

                                    sum128 = sum68 - ((product131 * sum122
                                        - float((condition18 ? 1 : 0) + (sum122 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                    sum129 = sum68 - (product123.x + 0.0);
                                    sum140 = sum139 - (product133 * sum124
                                        - float((0.0 < sum124 ? 1 : 0) + (sum124 < 0.0 ? -1 : 0))) * 0.16666667;
                                    sum141 = sum139 - sum112 * 0.16666667;
                                    sum182 = sum169 - (product102 + 0.0);
                                    sum183 = sum169 - (product85 + 1.0);
                                    sum186 = sum169 - ((product127 * sum118
                                        - float((condition14 ? 1 : 0) + (sum118 < 0.0 ? -1 : 0))) * 0.16666667 + 0.0);
                                    sum187 = sum169 - ((product128 * sum119
                                        - float((condition15 ? 1 : 0) + (sum119 < 0.0 ? -1 : 0))) * 0.16666667 + 1.0);
                                    sum194 = product144 + (sum186 * sum186 + sum128 * sum128);

                                    float sum196 = product143 + (sum188 * sum188 + sum130 * sum130);
                                    float sum197 = product141 + (sum189 * sum189 + sum131 * sum131);

                                    condition24 = sum196 < sum197;
                                    value110 = condition24 ? sum196 : sum197;
                                }
                            }

                            if (NoiseBase == 0 || NoiseBase == 2)
                            {
                                value94 = frac(product99 * value72);

                                if (NoiseBase == 0)
                                {
                                    float sum76 = value75 - 0.49999;
                                    float sum85 = value84 - 0.49999;

                                    sum95 = value93 - 0.49999;
                                    sum96 = value94 - 0.49999;

                                    if (NoiseModification == 0)
                                    {
                                        sum97 = sum85;
                                    }

                                    float product103 = sum97 * sum97;

                                    sum99 = sum95 * sum95 + sum96 * sum96;

                                    if (NoiseModification == 1)
                                    {
                                        product103 += sum85 * sum85;
                                    }

                                    float value97 = rsqrt(sum76 * sum76 + product103);

                                    product104 = sum76 * value97;
                                    product105 = sum85 * value97;
                                    product145 = product104 * sum139;

                                    if (NoiseModification == 1)
                                    {
                                        product106 = sum97 * value97;

                                        float value100 = rsqrt(sum98 * sum98 + sum99);

                                        product111 = sum95 * value100;
                                        product112 = sum96 * value100;
                                        product113 = sum98 * value100;
                                        sum153 = product105 - product111;
                                        sum154 = product106 - product112;
                                        sum155 = product104 - product113;
                                        sum156 = product101.x - product112;
                                    }
                                }
                            }
                        }

                        if (NoiseBase == 0 || NoiseBase == 3)
                        {
                            float product94 = sum68 * sum68;
                            float product95 = sum68 * (NoiseModification == 0 ? 0.0 : 30.0);
                            float sum88 = sum68 * (sum68 * 6.0 - 15.0) + 10.0;

                            if (NoiseModification == 0)
                            {
                                product95 = sum68 * (product95 + 30.0);
                            }

                            product98 = (sum68 * (product95 - 60.0) + 30.0) * product94;

                            float product147 = sum139 * sum139;
                            float product148 = sum139 * (NoiseModification == 0 ? 0.0 : 30.0);
                            float sum167 = sum139 * (sum139 * 6.0 - 15.0) + 10.0;

                            if (NoiseModification == 0)
                            {
                                product148 = sum139 * (product148 + 30.0);
                            }

                            product151 = (sum139 * (product148 - 60.0) + 30.0) * product147;

                            if (NoiseModification == 1)
                            {
                                product96 = sum68 * product94 * sum88;
                                product149 = sum139 * product147 * sum167;

                                float product153 = sum169 * sum169;

                                product154 = sum169 * product153 * (sum169 * (sum169 * 6.0 - 15.0) + 10.0);
                                product155 = (sum169 * (sum169 * 30.0 - 60.0) + 30.0) * product153;

                                if (NoiseBase == 3)
                                {
                                    blended1 = lerp(value93, value90, product149);
                                    blended2 = lerp(value84, value78, product149);
                                    blended3 = lerp(value85, value79, product149);
                                    blended4 = lerp(value86, value80, product149);
                                    blended5 = lerp(value93, value85, product96);
                                }
                            }
                            else
                            {
                                product97 = (sum68 * sum88 + 0.0) * product94;
                                product150 = (sum139 * sum167 + 0.0) * product147;

                                if (NoiseBase == 0)
                                {
                                    float value101 = rsqrt(sum99);
                                    float product114 = sum95 * value101;
                                    float product115 = sum96 * value101;

                                    sum100 = product114 - product104;
                                    sum101 = product115 - product105;
                                    sum163 = product145 + sum68 * product105;
                                    sum165 = product114 * sum90 + sum68 * product115 - sum163;
                                    blended6 = lerp(product104, product114, product150);
                                    blended7 = lerp(product105, product115, product150);
                                }
                            }
                        }

                        float product139, product140;

                        if ((NoiseBase == 0 || NoiseBase == 2) && NoiseModification == 0)
                        {
                            value104 = frac(product117 * 0.0015553312);
                            value105 = frac(product118 * 0.0015553312);

                            if (NoiseBase == 0)
                            {
                                float sum135 = value104 - 0.49999;
                                float sum136 = value105 - 0.49999;
                                float value107 = rsqrt(sum133 * sum133 + sum135 * sum135);
                                float value108 = rsqrt(sum134 * sum134 + sum136 * sum136);

                                product113 = sum133 * value107;
                                product138 = sum134 * value108;
                                product139 = sum136 * value108;
                                product140 = sum135 * value107;
                                sum137 = product140 - product105;
                                sum138 = product139 - product140;
                            }
                        }

                        if (NoiseBase == 0)
                        {
                            product146 = product113 * sum139;

                            if (NoiseModification == 0)
                            {
                                sum164 = product146 + sum103 * product140;
                                sum166 = product138 * sum90 + sum103 * product139 - sum164;
                            }
                        }
                    }

                    float value176, value177;

                    if (!InheritGlobalWindDirection && NoiseModification == 0 || NoiseBase == 0
                        && NoiseModification == 0)
                    {
                        value176 = floor(product243);
                        value177 = floor(product241.y);
                        sum420 = value176 + float2(0.0, 1.0);
                        sum421 = value177 + float2(0.0, 1.0);

                        float2 sum437 = sum420 - floor(sum420 * 0.014084507) * 71.0 + 26.0;
                        float2 sum438 = sum421 - floor(sum421 * 0.014084507) * 71.0 + 161.0;

                        product321 = sum438.xxyy * sum438.xxyy * (sum437.xyxy * sum437.xyxy);
                        value213 = frac(product321 * 0.0010513747);

                        if (NoiseBase == 2)
                        {
                            float sum269 = product193 + product189;
                            float sum271 = product194 + product190;
                            float sum273 = product195 + product191;
                            float sum275 = product196 + product192;

                            condition44 = sum269 < sum271;
                            condition43 = sum273 < sum275;
                            condition50 = (condition44 ? sum269 : sum271) < (condition43 ? sum273 : sum275);
                            sum389 = value186 * 2.0 - 1.0;
                            product285 = sum389 * sum389;
                            condition56 = 0.0 < sum389;
                            sum390 = value189 * 2.0 - 1.0;
                            product286 = sum390 * sum390;
                            condition57 = 0.0 < sum390;
                            sum439 = value213 * 2.0 - 1.0;
                            product324 = sum439 * sum439;
                            condition65 = 0.0 < sum439;
                        }
                    }

                    float sum127, product134, product142, product135, product136, sum132, product137;

                    if (NoiseBase == 2)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value144 = condition43 ? sum263 : sum250;
                        }
                        else
                        {
                            if (NoiseModification == 1)
                            {
                                value104 = value76.x;
                                value105 = value77.x;
                                product102 = product123.y;
                            }

                            float sum115 = value94 * 2.0 - 1.0;
                            float sum116 = value104 * 2.0 - 1.0;
                            float sum117 = value105 * 2.0 - 1.0;
                            float product124 = sum115 * sum115;
                            float product125 = sum116 * sum116;
                            float product126 = sum117 * sum117;
                            bool condition11 = 0.0 < sum115;
                            bool condition12 = 0.0 < sum116;
                            bool condition13 = 0.0 < sum117;

                            if (NoiseModification == 1)
                            {
                                product85 = (sum114 * sum114 * sum114
                                    - float((0.0 < sum114 ? 1 : 0) + (sum114 < 0.0 ? -1 : 0))) * 0.16666667;
                            }

                            sum125 = sum68 - (product85 + 0.0);
                            sum126 = sum68 - ((product124 * sum115
                                - float((condition11 ? 1 : 0) + (sum115 < 0.0 ? -1 : 0)))
                                * (NoiseModification == 1 ? 0.16666667 : 0.25) + 0.0);
                            sum127 = sum68 - ((product126 * sum117
                                - float((condition13 ? 1 : 0) + (sum117 < 0.0 ? -1 : 0)))
                                * (NoiseModification == 1 ? 0.16666667 : 0.25) + 1.0);
                            sum132 = sum68 - ((product125 * sum116
                                - float((condition12 ? 1 : 0) + (sum116 < 0.0 ? -1 : 0)))
                                * (NoiseModification == 1 ? 0.16666667 : 0.25) + 1.0);
                            product134 = sum125 * sum125;
                            product135 = sum126 * sum126;
                            product136 = sum132 * sum132;
                            product137 = sum127 * sum127;
                            sum147 = sum139 - (product102 + 1.0);
                            product142 = sum147 * sum147;

                            if (NoiseModification == 0)
                            {
                                float sum149 = product141 + product134;
                                float sum150 = product142 + product135;
                                float sum151 = product143 + product136;
                                float sum152 = product144 + product137;

                                condition20 = sum149 < sum150;
                                condition21 = sum151 < sum152;
                                condition22 = (condition20 ? sum149 : sum150) < (condition21 ? sum151 : sum152);
                            }
                        }
                    }

                    if (NoiseModification == 0)
                    {
                        product273 = sum10 * value26;
                        product315 = sum12 * value26;
                        product271 = sum9 * value26;

                        if (!InheritGlobalWindDirection && (NoiseBase == 2 || NoiseBase == 3))
                        {
                            sum363 = product271.x - value174;
                            sum368 = product273 - value175;
                            sum425 = product315 - value176;
                            sum428 = product271.y - value177;

                            if (NoiseBase == 3)
                            {
                                product283 = sum363 * sum363
                                    * (sum363 * (sum363 * (sum363 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0));
                                product284 = sum368 * sum368
                                    * (sum368 * (sum368 * (sum368 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0));
                                blended16 = lerp(value186.xy, value186.zw, product284.x);
                                blended17 = lerp(value186.xz, value186.yw, product283.x);
                                product322 = (sum425 * (sum425 * (sum425 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum425 * sum425);
                                product323 = (sum428 * (sum428 * (sum428 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum428 * sum428);
                                blended20 = lerp(value213.xy, value213.zw, product323.x);
                                blended21 = lerp(value213.xz, value213.yw, product322.x);
                            }
                        }
                    }

                    float value114, sum294, value148, product198, product199, product210, product216, product221,
                        sum312, sum329, product225, sum336, product223, sum314, product202, product224, sum337, sum302;
                    float2 sum316, sum313, product206;

                    if (!InheritGlobalWindDirection && (NoiseBase == 0 || NoiseBase == 3))
                    {
                        product224 = sum64 * sum64;
                        product225 = sum203 * sum203;

                        float product226 = sum64 * (NoiseModification == 0 ? 0.0 : 30.0);
                        float product227 = sum203 * (NoiseModification == 0 ? 0.0 : 30.0);

                        sum336 = sum64 * (sum64 * 6.0 - 15.0) + 10.0;
                        sum337 = sum203 * (sum203 * 6.0 - 15.0) + 10.0;

                        if (NoiseModification == 0)
                        {
                            product226 = sum64 * (product226 + 30.0);
                            product227 = sum203 * (product227 + 30.0);
                        }

                        product234 = (sum64 * (product226 - 60.0) + 30.0) * product224;
                        product235 = (sum203 * (product227 - 60.0) + 30.0) * product225;

                        if (NoiseBase == 0)
                        {
                            float sum276 = value117 - 0.49999;
                            float sum287 = value128 - 0.49999;
                            float sum290 = value131 - 0.49999;
                            float sum293 = value134 - 0.49999;
                            float sum298 = sum287 * sum287 + sum293 * sum293;

                            if (NoiseModification == 1)
                            {
                                float sum279 = value120 - 0.49999;
                                float sum280 = value121 - 0.49999;
                                float2 sum283 = value124 - 0.49999;
                                float2 sum284 = value125 - 0.49999;

                                sum294 = value135 - 0.49999;

                                float sum295 = value136 - 0.49999;
                                float value147 = rsqrt(sum295 * sum295 + sum298);
                                float value151 = rsqrt(sum283.y * sum283.y + (sum279 * sum279 + sum283.x * sum283.x));
                                float value152 = rsqrt(sum284.y * sum284.y + (sum280 * sum280 + sum284.x * sum284.x));

                                product198 = sum287 * value147;
                                product202 = sum279 * value151;

                                float product203 = sum280 * value152;

                                product206 = sum283 * value151;

                                float2 product207 = sum284 * value152;

                                product216 = sum293 * value147;
                                product211 = sum295 * value147;
                                sum302 = sum65 * product206.y + (sum58 * product202 + product206.x * sum300.x);
                                sum307 = product202 - product198;
                                sum308 = product206.x - product216;
                                sum309 = product206.y - product211;
                                sum312 = product203 - product202;
                                sum313 = product207 - product206;
                                sum314 = sum65 * product207.y + (sum299 * product203 + product207.x * sum300.x)
                                    - sum302;
                                sum316 = product209 - product208 - sum313;
                            }
                            else
                            {
                                sum294 = sum290;
                            }

                            float product197 = sum294 * sum294;

                            if (NoiseModification == 1)
                            {
                                product197 += sum290 * sum290;
                            }

                            value148 = rsqrt(sum276 * sum276 + product197);
                            product199 = sum276 * value148;
                            product213 = sum290 * value148;
                            product221 = product199 * sum64;
                            product223 = product211 * sum64;

                            if (NoiseModification == 0)
                            {
                                float value155 = rsqrt(sum298);

                                product210 = sum287 * value155;
                                product219 = sum293 * value155;

                                float sum318 = product221 + sum203 * product213;
                                float sum327 = product223 + sum205 * product220;

                                sum328 = product210 * sum204 + sum203 * product219 - sum318;
                                sum329 = product210 - product199;
                                sum330 = product219 - product213;
                                sum331 = sum327 - sum318;
                                sum332 = product220 - product213;
                                sum335 = product212 * sum204 + sum205 * product218 - sum327;

                                float2 sum367 = product271.x - sum361;
                                float2 sum386 = product273 - sum362;
                                float4 sum396 = product287 * sum367.xyxy + sum386.xxyy * product288;

                                sum397 = sum396.yz - sum396.x;
                                sum401 = sum396.w - sum396.z;
                                product289 = (sum367.x * (sum367.x
                                    * (sum367.x * float2(6.0, 0.0) + float2(-15.0, 30.0)) + float2(10.0, -60.0))
                                    + float2(0.0, 30.0)) * (sum367.x * sum367.x);
                                product290 = (sum386.x * (sum386.x
                                    * (sum386.x * float2(6.0, 0.0) + float2(-15.0, 30.0)) + float2(10.0, -60.0))
                                    + float2(0.0, 30.0)) * (sum386.x * sum386.x);
                            }
                        }

                        if (NoiseModification == 0)
                        {
                            product232 = (sum64 * sum336 + 0.0) * product224;
                            product233 = (sum203 * sum337 + 0.0) * product225;
                        }
                    }
                    else if (InheritGlobalWindDirection)
                    {
                        if (NoiseModification == 1)
                        {
                            if (NoiseBase == 0)
                            {
                                float2 product152 = product96
                                    * lerp(float2(product107.x - product112, product107.y - product113), product92
                                    - product101, product149);

                                sum168 = product96 * (sum162.x - (sum158.x - sum154)) + (sum160.x - sum154);
                                sum171 = product146 + (sum169 * product111 + product112 * sum72.x);
                                sum175 = product145 + (sum170 * product105 + product106 * sum72.x) - sum171;
                                sum176 = sum172 - sum171;
                                sum177 = sum139 * product109.y + (sum170 * product110 + product109.x * sum72.y)
                                    - sum172 - sum175;
                                sum179 = sum178 - sum175;
                                sum180 = sum174 - sum173 - sum176;
                                sum181 = sum144 * product93.y + (sum170 * product90 + product93.x * sum72.y) - sum174
                                    - sum178 - sum177;

                                float2 product156 = product154 * lerp(float2(sum154, sum155), sum158, product96);

                                sum198 = product96 * lerp(product108 - product111, product89 - product100, product149)
                                    + (product154 * lerp(sum153, sum157, product96) + product111);
                                sum199 = product152.x + (product156.x + product112);
                                sum200 = product152.y + (product156.y + product113);
                                sum201 = product154 * (product96 * (sum161 - sum159 - (sum157 - sum153))
                                    + (sum159 - sum153)) + (product100 - product111);
                                sum202 = product154 * (product96 * (sum162.y - (sum158.y - sum155))
                                    + (sum160.y - sum155)) + (product101.y - product113);
                                product157 = sum181 * product154;
                            }
                            else if (NoiseBase == 2)
                            {
                                float sum190 = sum140 * sum140 + (sum182 * sum182 + product135);
                                float sum191 = sum141 * sum141 + (sum183 * sum183 + product134);
                                float sum192 = sum142 * sum142 + (sum184 * sum184 + product136);
                                float sum193 = sum143 * sum143 + (sum185 * sum185 + product137);
                                float sum195 = product142 + (sum187 * sum187 + sum129 * sum129);

                                condition23 = sum194 < sum195;

                                float value109 = condition23 ? sum194 : sum195;

                                condition25 = value109 < value110;
                                condition26 = sum190 < sum191;
                                condition21 = sum192 < sum193;

                                float value112 = condition26 ? sum190 : sum191;
                                float value113 = condition21 ? sum192 : sum193;

                                condition27 = value112 < value113;
                                condition28 = (condition27 ? value112 : value113) < (condition25 ? value109 : value110);
                            }
                        }

                        if (NoiseBase == 2)
                        {
                            value111 = condition21 ? sum132 : sum127;
                        }
                        else if (NoiseBase == 3)
                        {
                            if (NoiseModification == 0)
                            {
                                value114 = lerp(value102, value103, product150) - lerp(value75, value93, product150);
                            }
                            else
                            {
                                value114 = lerp(blended3, blended4, product154) - lerp(blended1, blended2, product154);
                            }
                        }
                    }

                    float sum304, blended8, value158, sum306, sum305, blended9, blended11, sum326, blended10;

                    if (!InheritGlobalWindDirection)
                    {
                        if (NoiseModification == 1)
                        {
                            if (NoiseBase == 0)
                            {
                                float product217 = sum294 * value148;

                                sum304 = product213 - product198;
                                sum305 = product217 - product216;
                                sum306 = product199 - product211;
                                sum315 = sum312 - sum304;
                                sum317 = product205 - product204 - sum312 - (sum310 - sum304);

                                float sum319 = product223 + (sum58 * product198 + product216 * sum300.x);

                                sum320 = product221 + (sum299 * product213 + product217 * sum300.x) - sum319;
                                sum321 = sum301 - sum319;
                                sum322 = sum302 - sum319;
                                sum323 = sum64 * product200.y + (sum299 * product215 + product200.x * sum300.y)
                                    - sum301 - sum320;
                                sum324 = sum314 - sum320;
                                sum325 = sum303 - sum302 - sum321;
                                sum326 = sum65 * product209.y + (sum299 * product205 + product209.x * sum300.y)
                                    - sum303 - sum314 - sum323;
                            }

                            if (NoiseBase == 0 || NoiseBase == 3)
                            {
                                float product222 = sum58 * sum58;

                                product228 = sum58 * product222 * (sum58 * (sum58 * 6.0 - 15.0) + 10.0);
                                product229 = sum64 * product224 * sum336;
                                product230 = sum203 * product225 * sum337;
                                product231 = (sum58 * (sum58 * 30.0 - 60.0) + 30.0) * product222;

                                if (NoiseBase == 3)
                                {
                                    blended8 = lerp(value128, value120, product229);
                                    blended9 = lerp(value131, value121, product229);
                                    blended10 = lerp(value132, value122, product229);
                                    blended11 = lerp(value133, value123, product229);
                                    blended12 = lerp(value128, value132, product230);
                                }
                            }
                        }
                        else if (NoiseBase == 3)
                        {
                            value158 = lerp(value129, value130, product232) - lerp(value117, value128, product232);
                        }

                        if (NoiseBase == 3)
                        {
                            if (NoiseModification == 1)
                            {
                                value158 = lerp(blended10, blended11, product228)
                                    - lerp(blended8, blended9, product228);
                            }
                            else
                            {
                                value159 = product234 * (lerp(value128, value130, product233)
                                    - lerp(value117, value129, product233));
                            }
                        }
                    }
                    else if (NoiseBase == 3 && NoiseModification == 0)
                    {
                        value159 = product151 * (lerp(value93, value103, product97)
                            - lerp(value75, value102, product97));
                    }

                    if (NoiseBase == 3)
                    {
                        if (NoiseModification == 1)
                        {
                            if (!InheritGlobalWindDirection)
                            {
                                value159 = (lerp(blended9, blended11, product230)
                                    - lerp(blended8, blended10, product230)) * product231;
                            }
                            else
                            {
                                value159 = (lerp(blended2, blended4, product96) - lerp(blended1, blended3, product96))
                                    * product155;
                            }
                        }

                        if (!InheritGlobalWindDirection)
                        {
                            value160 = product235 * value158;
                        }
                        else
                        {
                            value160 = product98 * value114;
                        }
                    }
                    else if (NoiseBase == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            if (NoiseModification == 1)
                            {
                                product236 = sum323 * product230;

                                float2 product237 = product228 * lerp(float2(sum305, sum306), sum311, product230);

                                sum338 = product230 * lerp(product214 - product198, product204 - product202,
                                    product229) + (product228 * lerp(sum304, sum310, product230) + product198);

                                float2 product238 = product230
                                    * lerp(float2(product201.x - product216, product201.y - product211), product208
                                    - product206, product229);

                                sum339 = product238.x + (product237.x + product216);
                                sum340 = product238.y + (product237.y + product211);
                                product239 = sum326 * product230;
                                sum341 = product230 * (sum316.x - (sum311.x - sum305)) + (sum313.x - sum305);
                                sum342 = product230 * (sum316.y - (sum311.y - sum306)) + (sum313.y - sum306);
                                product240 = sum326 * product228;
                            }
                            else
                            {
                                value161 = product234 * lerp(sum328, sum335, product233)
                                    + (product233 * (product232 * (sum333 - sum329) + (product211 - product199))
                                    + lerp(product199, product210, product232));
                            }
                        }
                        else if (NoiseModification == 0)
                        {
                            value161 = product151 * lerp(sum165, sum166, product97)
                                + (product97 * (product150 * (product138 - product113 - sum100)
                                + (product113 - product104)) + blended6);
                        }
                    }
                }
                else if (NoiseModification == 0)
                {
                    value161 = dot(float3(product71, product72, product73), float3(sum46, sum48, sum56))
                        - dot(float3(product68, product69, product70), float3(product58, product59, product60));
                }

                if (NoiseBase == 2)
                {
                    if (NoiseModification == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value161 = condition50 ? (condition44 ? sum244 : sum246) : condition43 ? sum245 : sum247;
                        }
                        else
                        {
                            value161 = condition22 ? (condition20 ? sum145 : sum147) : condition21 ? sum146 : sum148;
                        }
                    }
                }
                else if (NoiseModification == 1)
                {
                    if (NoiseBase == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value161 = product229 * (product228 * (product230 * sum317 + sum315) + sum307) + sum338
                                + dot(float4(sum320, product236, product229 * sum324, product229 * product239),
                                product231.xxxx);
                        }
                        else
                        {
                            value161 = product149 * sum201 + sum198
                                + dot(float4(sum175, sum177 * product96, product149 * sum179, product149
                                * (sum181 * product96)), product155.xxxx);
                        }
                    }
                    else if (NoiseBase == 1)
                    {
                        value161 = dot(float4(product43.x, product44, product45, product43.y),
                            float4(product32.x, product33.x, product34.x, product35.x))
                            + dot(float4(product46, product47, product48, product49),
                            float4(sum37.x, sum20, sum23, sum37.y));
                    }
                }

                float value162;

                if (NoiseBase == 2)
                {
                    if (NoiseModification == 1)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value161 = condition49 ? (condition47 ? (condition42 ? sum229 : sum230) : condition43
                                ? sum231 : sum232) : condition48 ? (condition45 ? sum255 : sum256) : condition46
                                ? sum257 : sum258;
                        }
                        else
                        {
                            value161 = condition28 ? (condition27 ? (condition26 ? sum182 : sum183) : condition21
                                ? sum184 : sum185) : condition25 ? (condition23 ? sum186 : sum187) : condition24
                                ? sum188 : sum189;
                        }
                    }
                }
                else if (NoiseModification == 0)
                {
                    if (NoiseBase == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value162 = product235 * (product232 * (sum335 - sum328) + sum331)
                                + (product233 * (product232 * (sum334 - sum330) + sum332)
                                + lerp(product213, product219, product232));
                        }
                        else
                        {
                            value162 = product98 * (product150 * (sum166 - sum165) + (sum164 - sum163))
                                + (product97 * (product150 * (sum138 - sum101) + sum137) + blended7);
                        }
                    }
                    else if (NoiseBase == 1)
                    {
                        value162 = dot(float3(product71, product72, product73), float3(sum57.x, sum49, sum57.y))
                            - dot(float3(product68, product69, product70), float3(product61, product62, product63));
                    }
                }

                if (NoiseBase == 2)
                {
                    if (NoiseModification == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value162 = condition50 ? (condition44 ? sum248 : sum249) : value144;
                        }
                        else
                        {
                            value162 = condition22 ? (condition20 ? sum125 : sum126) : value111;
                        }
                    }
                }
                else if (NoiseModification == 1)
                {
                    if (NoiseBase == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value162 = dot(float4(sum321, sum323 * product228, product229 * sum325, product229
                                * product240), product235.xxxx)
                                + (product229 * (product228 * sum341 + sum308) + sum339);
                        }
                        else
                        {
                            value162 = dot(float4(sum176, sum177 * product154, product149 * sum180, product149
                                * product157), product98.xxxx) + (product149 * (product154 * sum168 + sum156) + sum199);
                        }
                    }
                    else if (NoiseBase == 1)
                    {
                        value162 = dot(float4(product46, product47, product48, product49),
                            float4(sum38.x, sum21, sum24, sum38.y))
                            + dot(float4(product43.x, product44, product45, product43.y),
                            float4(product32.y, product33.y, product34.y, product35.y));
                    }
                }

                bool condition59;
                float2 value191, value192;
                float4 sum441;

                if (NoiseBase == 2)
                {
                    if (NoiseModification == 1)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value162 = condition49 ? (condition47 ? (condition42 ? sum249 : sum248) : value144)
                                : condition48 ? (condition45 ? sum259 : sum260) : condition46 ? sum261 : sum262;
                        }
                        else
                        {
                            value162 = condition28 ? (condition27 ? (condition26 ? sum126 : sum125) : value111)
                                : condition25 ? (condition23 ? sum128 : sum129) : condition24 ? sum130 : sum131;
                        }
                    }
                    else if (!InheritGlobalWindDirection)
                    {
                        float4 sum391 = sum363 - ((product285 * sum389
                            - float4((condition56 ? 1 : 0) + (sum389 < 0.0 ? -1 : 0))) * 0.25
                            + float4(0.0, 1.0, 0.0, 1.0));
                        float4 sum392 = sum368 - ((product286 * sum390
                            - float4((condition57 ? 1 : 0) + (sum390 < 0.0 ? -1 : 0))) * 0.25
                            + float4(0.0, 0.0, 1.0, 1.0));
                        float4 sum393 = sum391 * sum391 + sum392 * sum392;
                        bool2 condition58 = sum393.xz < sum393.yw;
                        float2 value190 = condition58 ? sum393.xz : sum393.yw;

                        value191 = condition58 ? sum391.xz : sum391.yw;
                        value192 = condition58 ? sum392.xz : sum392.yw;
                        condition59 = value190.x < value190.y;
                        sum441 = sum425 - ((product324 * sum439
                            - float4((condition65 ? 1 : 0) + (sum439 < 0.0 ? -1 : 0))) * 0.25
                            + float4(0.0, 1.0, 0.0, 1.0));
                    }
                }

                float value163;

                if (NoiseBase <= 2)
                {
                    value163 = value24 * value161
                        * (NoiseBase == 0 && NoiseModification == 0 ? 1.4142135 : NoiseBase == 1
                        && NoiseModification == 0 ? 99.20434 : NoiseModification == 0 ? 1.7777778 : NoiseBase == 0
                        ? 1.1547005 : NoiseBase == 1 ? 37.837227 : 1.5);
                }
                else
                {
                    value163 = value159 * value24;
                }

                float value164;

                if (NoiseBase <= 2)
                {
                    value164 = value24 * value162
                        * (NoiseBase == 0 && NoiseModification == 0 ? 1.4142135 : NoiseBase == 1
                        && NoiseModification == 0 ? 99.20434 : NoiseModification == 0 ? 1.7777778 : NoiseBase == 0
                        ? 1.1547005 : NoiseBase == 1 ? 37.837227 : 1.5);
                }
                else
                {
                    value164 = value160 * value24;
                }

                bool4 condition52, condition53;
                float sum369, value187, sum422, sum427, sum382;
                float2 sum371, product277, product278, product317, blended19, product318, blended18, sum366,
                    product272, blended15;
                float4 value181, sum373, sum379, product279, sum380, product280, product316, value209;

                if (NoiseModification == 0)
                {
                    float2 blended14, product281;

                    if (InheritGlobalWindDirection && (NoiseBase == 0 || NoiseBase == 2 || NoiseBase == 3))
                    {
                        float value178 = floor(product271.x);
                        float2 sum364 = value178 + float2(0.0, 1.0);
                        float2 sum365 = sum364 - floor(sum364 * 0.014084507) * 71.0 + 26.0;
                        float value179 = floor(product273);
                        float2 sum370 = value179 + float2(0.0, 1.0);
                        float2 sum372 = sum370 - floor(sum370 * 0.014084507) * 71.0 + 161.0;
                        float4 product274 = sum372.xxyy * sum372.xxyy * (sum365.xyxy * sum365.xyxy);
                        float4 value180 = frac(product274 * 0.0010513747);

                        if (NoiseBase == 0)
                        {
                            sum366 = product241.x - sum364;
                            product272 = (sum366.x * (sum366.x * (sum366.x * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum366.x * sum366.x);
                            sum371 = product242 - sum370;
                            product277 = (sum371.x * (sum371.x * (sum371.x * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum371.x * sum371.x);
                            sum373 = value180 - 0.49999;
                        }

                        if (NoiseBase == 0 || NoiseBase == 2)
                        {
                            value181 = frac(product274 * 0.0015553312);

                            if (NoiseBase == 2)
                            {
                                sum379 = value180 * 2.0 - 1.0;
                                product279 = sum379 * sum379;
                                condition52 = 0.0 < sum379;
                                sum380 = value181 * 2.0 - 1.0;
                                product280 = sum380 * sum380;
                                condition53 = 0.0 < sum380;
                            }
                        }

                        if (NoiseBase == 2 || NoiseBase == 3)
                        {
                            sum369 = product242 - value179;
                            sum382 = product241.x - value178;

                            float value207 = floor(product315);

                            sum422 = product243 - value207;

                            float2 sum423 = value207 + float2(0.0, 1.0);
                            float2 sum424 = sum423 - floor(sum423 * 0.014084507) * 71.0 + 26.0;
                            float value208 = floor(product271.y);

                            sum427 = product241.y - value208;

                            float2 sum429 = value208 + float2(0.0, 1.0);
                            float2 sum430 = sum429 - floor(sum429 * 0.014084507) * 71.0 + 161.0;

                            product316 = sum430.xxyy * sum430.xxyy * (sum424.xyxy * sum424.xyxy);
                            value209 = frac(product316 * 0.0010513747);

                            if (NoiseBase == 3)
                            {
                                product278 = sum369 * sum369
                                    * (sum369 * (sum369 * (sum369 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0));
                                blended14 = lerp(value180.xy, value180.zw, product278.x);
                                product281 = sum382 * sum382
                                    * (sum382 * (sum382 * (sum382 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0));
                                blended15 = lerp(value180.xz, value180.yw, product281.x);
                                product317 = (sum422 * (sum422 * (sum422 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum422 * sum422);
                                product318 = (sum427 * (sum427 * (sum427 * float2(6.0, 0.0) + float2(-15.0, 30.0))
                                    + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum427 * sum427);
                                blended18 = lerp(value209.xy, value209.zw, product318.x);
                                blended19 = lerp(value209.xz, value209.yw, product317.x);
                            }
                        }
                    }
                    else if (NoiseBase == 3)
                    {
                        value187 = product283.y * (blended16.y - blended16.x);
                    }

                    if (InheritGlobalWindDirection && NoiseBase == 3)
                    {
                        value187 = product281.y * (blended14.y - blended14.x);
                    }
                }
                else if (NoiseBase == 3)
                {
                    if (!InheritGlobalWindDirection)
                    {
                        value187 = (lerp(lerp(value120, value122, product230), lerp(value121, value123, product230),
                            product228) - lerp(blended12, lerp(value131, value133, product230), product228))
                            * product234;
                    }
                    else
                    {
                        value187 = (lerp(lerp(value90, value79, product96), lerp(value78, value80, product96),
                            product154) - lerp(blended5, lerp(value84, value86, product96), product154)) * product151;
                    }
                }

                bool condition55, condition64;
                float value188, value194, value214, blended13, sum385, value215;
                float2 value185, value211, sum378, sum376, value212;
                float4 product276;

                if (NoiseModification == 0)
                {
                    if (NoiseBase == 3)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value188 = product284.y * (blended17.y - blended17.x);
                        }
                        else
                        {
                            value188 = product278.y * (blended15.y - blended15.x);
                        }

                        if (!InheritGlobalWindDirection)
                        {
                            value214 = product322.y * (blended20.y - blended20.x);
                        }
                        else
                        {
                            value214 = product317.y * (blended18.y - blended18.x);
                        }

                        if (!InheritGlobalWindDirection)
                        {
                            value215 = product323.y * (blended21.y - blended21.x);
                        }
                        else
                        {
                            value215 = product318.y * (blended19.y - blended19.x);
                        }
                    }
                    else
                    {
                        float2 sum377, value184;
                        float4 product275;

                        if (InheritGlobalWindDirection)
                        {
                            if (NoiseBase == 2)
                            {
                                float4 sum381 = sum369 - ((product280 * sum380
                                    - float4((condition53 ? 1 : 0) + (sum380 < 0.0 ? -1 : 0))) * 0.25
                                    + float4(0.0, 0.0, 1.0, 1.0));
                                float4 sum383 = sum382 - ((product279 * sum379
                                    - float4((condition52 ? 1 : 0) + (sum379 < 0.0 ? -1 : 0))) * 0.25
                                    + float4(0.0, 1.0, 0.0, 1.0));
                                float4 sum384 = sum383 * sum383 + sum381 * sum381;
                                bool2 condition54 = sum384.xz < sum384.yw;
                                float2 value183 = condition54 ? sum384.xz : sum384.yw;

                                value184 = condition54 ? sum383.xz : sum383.yw;
                                value185 = condition54 ? sum381.xz : sum381.yw;
                                condition55 = value183.x < value183.y;

                                float4 sum431 = value209 * 2.0 - 1.0;
                                float4 product319 = sum431 * sum431;
                                bool4 condition61 = 0.0 < sum431;
                                float4 sum432 = frac(product316 * 0.0015553312) * 2.0 - 1.0;
                                float4 product320 = sum432 * sum432;
                                bool4 condition62 = 0.0 < sum432;
                                float4 sum433 = sum422 - ((product319 * sum431
                                    - float4((condition61 ? 1 : 0) + (sum431 < 0.0 ? -1 : 0))) * 0.25
                                    + float4(0.0, 1.0, 0.0, 1.0));
                                float4 sum434 = sum427 - ((product320 * sum432
                                    - float4((condition62 ? 1 : 0) + (sum432 < 0.0 ? -1 : 0))) * 0.25
                                    + float4(0.0, 0.0, 1.0, 1.0));
                                float4 sum435 = sum433 * sum433 + sum434 * sum434;
                                bool2 condition63 = sum435.xz < sum435.yw;
                                float2 value210 = condition63 ? sum435.xz : sum435.yw;

                                value211 = condition63 ? sum433.xz : sum433.yw;
                                value212 = condition63 ? sum434.xz : sum434.yw;
                                condition64 = value210.x < value210.y;
                            }
                            else if (NoiseBase == 0)
                            {
                                float4 sum374 = value181 - 0.49999;
                                float4 value182 = rsqrt(sum373 * sum373 + sum374 * sum374);

                                product275 = sum373 * value182;
                                product276 = sum374 * value182;
                                blended13 = lerp(product276.x, product276.y, product272.x);

                                float4 sum375 = product275 * sum366.xyxy + sum371.xxyy * product276;

                                sum376 = sum375.yz - sum375.x;
                                sum377 = product275.yz - product275.x;
                                sum378 = product276.yz - product276.x;
                                sum385 = sum375.w - sum375.z;
                            }
                        }
                        else if (NoiseBase == 0)
                        {
                            value194 = product289.y * lerp(sum397.x, sum401, product290.x)
                                + (product290.x * (product289.x * (product287.w - product287.z - sum398.x) + sum398.y)
                                + lerp(product287.x, product287.y, product289.x));
                        }

                        if (InheritGlobalWindDirection && NoiseBase == 0)
                        {
                            value194 = product272.y * lerp(sum376.x, sum385, product277.x)
                                + (product277.x * (product272.x * (product275.w - product275.z - sum377.x) + sum377.y)
                                + lerp(product275.x, product275.y, product272.x));
                        }
                        else if (NoiseBase == 1)
                        {
                            value194 = dot(float3(product268, product269, product270), float3(sum349, sum351, sum359))
                                - dot(float3(product265, product266, product267),
                                float3(product255, product256, product257));
                        }
                        else if (NoiseBase == 2)
                        {
                            if (!InheritGlobalWindDirection)
                            {
                                value194 = condition59 ? value191.x : value191.y;
                            }
                            else
                            {
                                value194 = condition55 ? value184.x : value184.y;
                            }
                        }
                    }
                }
                else if (NoiseBase == 0)
                {
                    if (!InheritGlobalWindDirection)
                    {
                        value194 = dot(float4(sum322, product228 * sum324, product230 * sum325, product230
                            * product240), product234.xxxx) + (product229 * (product228 * sum342 + sum309) + sum340);
                    }
                    else
                    {
                        value194 = dot(float4(sum173 - sum171, product154 * sum179, product96 * sum180, product96
                            * product157), product151.xxxx) + (product149 * sum202 + sum200);
                    }
                }
                else if (NoiseBase == 1)
                {
                    value194 = dot(float4(product43.x, product44, product45, product43.y),
                        float4(product36, product37, product38, product39))
                        + dot(float4(product46, product47, product48, product49),
                        float4(sum39.x, sum22, sum25, sum39.y));
                }
                else if (NoiseBase == 2)
                {
                    if (!InheritGlobalWindDirection)
                    {
                        value194 = condition49 ? (condition47 ? (condition42 ? sum251 : sum252) : condition43 ? sum253
                            : sum254) : condition48 ? (condition45 ? sum247 : sum246) : condition46 ? sum245 : sum244;
                    }
                    else
                    {
                        value194 = condition28 ? (condition27 ? (condition26 ? sum140 : sum141) : condition21 ? sum142
                            : sum143) : condition25 ? (condition23 ? sum148 : sum147) : condition24 ? sum146 : sum145;
                    }
                }

                float value195;
                float2 sum426, product328, sum436, product329;
                float4 sum444;

                if (NoiseModification == 0)
                {
                    if (NoiseBase == 0)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value195 = product290.y * (product289.x * (sum401 - sum397.x) + sum397.y)
                                + (product290.x * (product289.x * (sum400 - sum399.x) + sum399.y)
                                + lerp(product288.x, product288.y, product289.x));
                        }
                        else
                        {
                            value195 = product277.y * (product272.x * (sum385 - sum376.x) + sum376.y)
                                + (product277.x * (product272.x * (product276.w - product276.z - sum378.x) + sum378.y)
                                + blended13);
                        }
                    }
                    else if (NoiseBase == 1)
                    {
                        value195 = dot(float3(product268, product269, product270), float3(sum360.x, sum352, sum360.y))
                            - dot(float3(product265, product266, product267),
                            float3(product258, product259, product260));
                    }
                    else if (NoiseBase == 2)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value195 = condition59 ? value192.x : value192.y;
                        }
                        else
                        {
                            value195 = condition55 ? value185.x : value185.y;
                        }
                    }

                    if (NoiseBase == 0)
                    {
                        sum426 = product315 - sum420;
                        sum436 = product271.y - sum421;
                        sum444 = value213 - 0.49999;
                        product328 = (sum426.x * (sum426.x * (sum426.x * float2(6.0, 0.0) + float2(-15.0, 30.0))
                            + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum426.x * sum426.x);
                        product329 = (sum436.x * (sum436.x * (sum436.x * float2(6.0, 0.0) + float2(-15.0, 30.0))
                            + float2(10.0, -60.0)) + float2(0.0, 30.0)) * (sum436.x * sum436.x);
                    }
                }

                float value196;

                if (NoiseBase <= 2)
                {
                    value196 = value24 * value194
                        * (NoiseBase == 0 && NoiseModification == 0 ? 1.4142135 : NoiseBase == 1
                        && NoiseModification == 0 ? 99.20434 : NoiseModification == 0 ? 1.7777778 : NoiseBase == 0
                        ? 1.1547005 : NoiseBase == 1 ? 37.837227 : 1.5);
                }
                else
                {
                    value196 = value187 * value24;
                }

                float value197, value223, value224;

                if (NoiseModification == 0)
                {
                    if (NoiseBase <= 2)
                    {
                        value197 = value24 * value195
                            * (NoiseBase == 0 ? 1.4142135 : NoiseBase == 1 ? 99.20434 : 1.7777778);
                    }
                    else
                    {
                        value197 = value188 * value24;
                    }

                    bool condition68;
                    float value221, sum450, sum451;
                    float2 value218, value219, sum449, sum447;
                    float4 product327;

                    if (NoiseBase == 0 || !InheritGlobalWindDirection && NoiseBase == 2)
                    {
                        float4 value216 = frac(product321 * 0.0015553312);

                        if (NoiseBase == 2)
                        {
                            float4 sum440 = value216 * 2.0 - 1.0;
                            float4 product325 = sum440 * sum440;
                            bool4 condition66 = 0.0 < sum440;
                            float4 sum442 = sum428 - ((product325 * sum440
                                - float4((condition66 ? 1 : 0) + (sum440 < 0.0 ? -1 : 0))) * 0.25
                                + float4(0.0, 0.0, 1.0, 1.0));
                            float4 sum443 = sum441 * sum441 + sum442 * sum442;
                            bool2 condition67 = sum443.xz < sum443.yw;
                            float2 value217 = condition67 ? sum443.xz : sum443.yw;

                            value218 = condition67 ? sum441.xz : sum441.yw;
                            value219 = condition67 ? sum442.xz : sum442.yw;
                            condition68 = value217.x < value217.y;
                        }
                        else
                        {
                            float4 sum445 = value216 - 0.49999;
                            float4 value220 = rsqrt(sum444 * sum444 + sum445 * sum445);
                            float4 product326 = sum444 * value220;

                            product327 = sum445 * value220;

                            float4 sum446 = product326 * sum426.xyxy + sum436.xxyy * product327;

                            sum447 = sum446.yz - sum446.x;

                            float2 sum448 = product326.yz - product326.x;

                            sum449 = product327.yz - product327.x;
                            sum450 = product327.w - product327.z;
                            sum451 = sum446.w - sum446.z;
                            value221 = product328.y * lerp(sum447.x, sum451, product329.x)
                                + (product329.x * (product328.x * (product326.w - product326.z - sum448.x) + sum448.y)
                                + lerp(product326.x, product326.y, product328.x));
                        }
                    }
                    else if (NoiseBase == 1)
                    {
                        value221 = dot(float3(product312, product313, product314), float3(sum408, sum410, sum418))
                            - dot(float3(product309, product310, product311),
                            float3(product299, product300, product301));
                    }

                    float value222;

                    if (NoiseBase == 2)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value221 = condition68 ? value218.x : value218.y;
                        }
                        else
                        {
                            value221 = condition64 ? value211.x : value211.y;
                        }
                    }
                    else if (NoiseBase == 0)
                    {
                        value222 = product329.y * (product328.x * (sum451 - sum447.x) + sum447.y)
                            + (product329.x * (product328.x * (sum450 - sum449.x) + sum449.y)
                            + lerp(product327.x, product327.y, product328.x));
                    }
                    else if (NoiseBase == 1)
                    {
                        value222 = dot(float3(product312, product313, product314), float3(sum419.x, sum411, sum419.y))
                            - dot(float3(product309, product310, product311),
                            float3(product302, product303, product304));
                    }

                    if (NoiseBase == 2)
                    {
                        if (!InheritGlobalWindDirection)
                        {
                            value222 = condition68 ? value219.x : value219.y;
                        }
                        else
                        {
                            value222 = condition64 ? value212.x : value212.y;
                        }
                    }

                    if (NoiseBase <= 2)
                    {
                        value223 = value24 * value221
                            * (NoiseBase == 0 ? 1.4142135 : NoiseBase == 1 ? 99.20434 : 1.7777778);
                    }
                    else
                    {
                        value223 = value214 * value24;
                    }

                    if (NoiseBase <= 2)
                    {
                        value224 = value24 * value222
                            * (NoiseBase == 0 ? 1.4142135 : NoiseBase == 1 ? 99.20434 : 1.7777778);
                    }
                    else
                    {
                        value224 = value215 * value24;
                    }
                }

                value25 += value24;
                value24 *= g_noiseParameters0.z;
                value28 += value164;
                index += 1;
                value29 += value196;

                if (NoiseModification == 0)
                {
                    value30 += value197;
                    value31 += value223;
                }

                value26 *= g_noiseParameters0.w;
                value27 += value163;

                if (NoiseModification == 0)
                {
                    value32 += value224;
                }
            }

            if (NoiseModification == 0)
            {
                value225 = value31 - value30;
            }
            else
            {
                value225 = value27;
            }

            if (NoiseModification == 0)
            {
                value226 = value27 - value32;
            }
            else
            {
                value226 = value28;
            }

            if (NoiseModification == 0)
            {
                value29 -= value28;
            }
        }
        else
        {
            noiseFieldSample = g_noiseField.SampleLevel(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
                float3(sum7 * g_noiseParameters0.y, sum11 * g_noiseParameters0.y, sum8 * g_noiseParameters0.y), 0.0);
        }

        float noiseFieldZ;

        if (NoiseBase != 4)
        {
            noiseFieldZ = value225 / value25;
        }
        else
        {
            noiseFieldZ = noiseFieldSample.z;
        }

        float noiseFieldY;

        if (NoiseBase != 4)
        {
            noiseFieldY = value226 / value25;
        }
        else
        {
            noiseFieldY = noiseFieldSample.y;
        }

        float noiseFieldX;

        if (NoiseBase != 4)
        {
            noiseFieldX = value29 / value25;
        }
        else
        {
            noiseFieldX = noiseFieldSample.x;
        }

        float product330 = value22 * (value19 * noiseFieldZ);
        float product331 = value22 * (value19 * noiseFieldY);
        float product332 = value22 * (value19 * noiseFieldX);
        float3 value232;

        if (NoiseApplication == 0)
        {
            float value227;

            if (NoiseBase != 4)
            {
                value227 = dot(float3(product330, product331, product332), float3(product330, product331, product332));
            }
            else
            {
                value227 = dot(float3(product332, product331, product330), float3(product332, product331, product330));
            }

            float3 value228;

            if (NoiseBase != 4)
            {
                value228 = normalize(float3(product330, product331, product332));
            }
            else
            {
                value228 = normalize(float3(product332, product331, product330));
            }

            value232 = lerp((value227 < 1e-07 ? 0.0 : value228) * product14 + asfloat(particlesValue),
                asfloat(particlesValue), factor);
        }
        else if (NoiseBase == 4)
        {
            value232 = asfloat(particlesValue);
        }

        if (NoiseApplication == 0 || NoiseBase == 4)
        {
            g_particles.Store3(value.x, asuint(value232));
        }

        float3 value230, value231;

        if (NoiseApplication == 1)
        {
            float product333 = product330 * product14;
            float sum452 = product331 * product14 + asfloat(particlesValue1.y);
            float product334 = product332 * product14;
            float value229;

            if (NoiseBase != 4)
            {
                value229 = product333;
            }
            else
            {
                value229 = product334;
                product334 = product333;
            }

            float sum453 = value229 + asfloat(particlesValue1.x);
            float sum454 = product334 + asfloat(particlesValue1.z);

            value230 = dot(float3(sum453, sum452, sum454), float3(sum453, sum452, sum454)) < 1e-07 ? 0.0
                : normalize(float3(sum453, sum452, sum454));
        }
        else
        {
            value231 = asfloat(particlesValue1);
        }

        if (NoiseApplication == 1)
        {
            if (!ScaleNoiseByVelocity)
            {
                value231 = lerp(value230, asfloat(particlesValue1), factor);
            }
            else
            {
                value231 = factor * (asfloat(particlesValue1) - value230 * value21) + value21 * value230;
            }
        }

        g_particles.Store3(value.z, asuint(value231));
        g_particles.Store(value.y, particlesValue2);
    }
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 0; int dispatchOrderAttribute = 4; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_inheritGlobalWindDirection, g_noiseApplication, g_noiseBase, g_noiseModification, g_scaleNoiseByVelocity);
    }
}

