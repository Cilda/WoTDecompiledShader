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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer VTConstants
{
    float4x4 g_vtFrustum0IndirectionTexMat;
    float4x4 g_vtFrustum1IndirectionTexMat;
    float4 g_vtFrustum0Params;
    float4 g_vtFrustum1Params;
    float4 g_vtAtlas0Params;
    float4 g_vtAtlas1Params;
    float4 g_vtAtlas2Params;
    float4 g_vtSlowCacheAtlas0Params;
    float4 g_vtSlowCacheAtlas1Params;
    float4 g_vtSlowCacheAtlas2Params;
    float4 g_vtParams;
    float4 g_vtSpaceSize;
};

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

ubuffer GPUParticlesPerInstance
{
    float g_bounce < bool exposed = true; string name = "Bounce"; string groupName = "Common"; > = 1.0;
    float g_particleSize < bool exposed = true; string name = "Collision Radius"; string desc = "Used as particle size if 'Use particle size' option is disabled"; string groupName = "Common"; > = 0.25;
    float g_particleThickness < bool exposed = true; string name = "Thickness"; string groupName = "Common"; > = 0.5;
    float g_collisionEventSpeedThreshold < bool exposed = true; string name = "Speed Threshold"; string groupName = "Collision Event"; > = 1.0;
    float g_eventProbability < bool exposed = true; string name = "Event Probability"; string groupName = "Collision Event"; > = 1.0;
    bool g_disableBounce < bool exposed = true; string name = "Disable bounce"; string groupName = "Common"; >;
    float g_immuneTime < bool exposed = true; string name = "Immune time"; string groupName = "Common"; > = 0.02;
    bool g_extendedEvents < bool exposed = true; string groupName = "Common"; string name = "Extended events"; string desc = "Raise extended events with more parameters than the basic one"; string control = "CheckBox"; >;
    float4 g_speedThreshold < bool exposed = true; string xyName = "Bounce speed threshold"; string groupName = "Common"; >;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_vtHeightMapFrustum0IndirectionTexMat;
float4 g_vtHeightMapFrustum0Params;
float4 g_vtHeightMapAtlas0Params;
float4 g_vtDisplacementFadeParams;
float4 g_vtHeightMapFrustum0IndirectionTextureDRRParams;
float4 g_tessZoomThresholdAndScale = float4(0.0, -0.03, 0.3, 0.2);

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
selection int g_vtColorPassFilter = 9 : [1, 6, 7, 8, 9];
selection bool g_useParticleSize < bool exposed = true; string name = "Use particle size"; string groupName = "Common"; > = false : [true, false];
selection bool g_dieOnCollision < bool exposed = true; string name = "Die on collision"; string groupName = "Common"; > = false : [true, false];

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
Texture2D g_vtAtlas0Texture;
Texture2D g_vtAtlas1Texture;
Texture2D g_vtAtlas2Texture;
Texture2D g_vtSlowCacheAtlas0Texture;
Texture2D g_vtSlowCacheAtlas1Texture;
Texture2D g_vtSlowCacheAtlas2Texture;
Texture2D g_vtFrustum0IndirectionTexture;
Texture2D g_vtFrustum1IndirectionTexture;
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D g_vtHeightMapAtlas0Texture;
Texture2D g_vtHeightMapFrustum0IndirectionTexture;
Texture2D g_collisionDepthMap;
RWByteAddressBuffer g_sensorData;
RWByteAddressBuffer g_sensorCounters;
RWByteAddressBuffer g_particles;
RWByteAddressBuffer g_counters;
RWStructuredBuffer g_aliveList;
RWStructuredBuffer g_deadList;
RWBuffer g_indirectArgs;

[numthreads(64, 1, 1)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool DieOnCollision, uniform bool UseParticleSize)
{
    if (!(dispatchThreadID.x >= g_counters.Load((g_systemGpuId << 5) | 4u)))
    {
        uint value = g_lastAliveList[dispatchThreadID.x] * g_particleStride;
        uint3 value1 = value + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value1.x);
        uint particlesValue1 = g_particles.Load(value1.y);
        uint3 particlesValue2 = g_particles.Load3(value1.z);
        float value2 = float(particlesValue1 & 0xfffffu);
        float product = float(particlesValue1 >> 20u) * 0.024420027;

        if (!(g_immuneTime >= product - value2 * 0.000095367526))
        {
            float3 transformed = mul(float4(asfloat(particlesValue), 1.0), g_jitteredViewProjMat).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition = -1.0 < ratio && ratio < 1.0;
            float3 value10, value12;
            uint value11;

            if (condition.y && condition.x)
            {
                float transformed1 = mul(float4(asfloat(particlesValue), 1.0), g_viewMat).z;
                float2 sum = ratio * float2(0.5, -0.5) + 0.5;
                uint2 value4 = uint2(sum * g_screen.xy);
                float4 collisionDepthMapSample = g_collisionDepthMap.Load(int3(int2(value4), 0));
                float ratio1 = g_farNearPlane.x * g_farNearPlane.z
                    / lerp(g_farNearPlane.x, g_farNearPlane.z, 1.0 - collisionDepthMapSample.x);
                float value3;

                if (UseParticleSize)
                {
                    uint particlesValue3 = g_particles.Load(value + g_fieldOffsets[1].z);

                    value3 = 0u < g_fieldOffsets[1].z ? asfloat(particlesValue3) : g_particleSize;
                }
                else
                {
                    value3 = g_particleSize;
                }

                if (transformed1 - value3 < ratio1 + g_particleThickness && ratio1 < value3 + transformed1)
                {
                    uint4 value5 = value4.xyxy + uint4(0u, 0xffffffffu, 1u, 0u);
                    float blended = lerp(g_farNearPlane.z, g_farNearPlane.x,
                        g_collisionDepthMap.Load(int3(int2(value5.zw), 0)).x);
                    float blended1 = lerp(g_farNearPlane.z, g_farNearPlane.x,
                        g_collisionDepthMap.Load(int3(int2(value5.xy), 0)).x);
                    float4 transformed2 = mul(float4(float3(sum - g_TAAParams.xy, 1.0
                        / (g_farNearPlane.z / lerp(g_farNearPlane.z, g_farNearPlane.x, collisionDepthMapSample.x))),
                        1.0), g_worldReconstructionMat);
                    float3 ratio2 = transformed2.xyz / transformed2.w;
                    float4 transformed3 = mul(float4(float3(g_screen.z + sum.x - g_TAAParams.x, g_screen.w * 0.0
                        + sum.y - g_TAAParams.y, 1.0 / (g_farNearPlane.z / blended)), 1.0), g_worldReconstructionMat);
                    float4 transformed4 = mul(float4(float3(sum.x - g_screen.z * 0.0 - g_TAAParams.x, sum.y
                        - g_screen.w - g_TAAParams.y, 1.0 / (g_farNearPlane.z / blended1)), 1.0),
                        g_worldReconstructionMat);
                    float3 sum1 = transformed4.xyz / transformed4.w - ratio2;
                    float3 sum2 = transformed3.xyz / transformed3.w - ratio2;
                    float3 direction = normalize(sum1.yzx * sum2.zxy - sum1.zxy * sum2.yzx);
                    float dotProduct = dot(asfloat(particlesValue2), direction);

                    if (dotProduct < 0.0)
                    {
                        float dotProduct1 = dot(asfloat(particlesValue2), asfloat(particlesValue2));
                        float3 sum3 = asfloat(particlesValue2) - direction * (dotProduct * 2.0);
                        float3 product1 = sum3 * g_bounce;
                        uint value6 = asuint(product) * 0x2c9277b5u + 0xac564b05u;
                        uint value7 = (value6 ^ value6 >> (value6 >> 28u) + 4u) * 0x108ef2d9u;
                        float blended2 = lerp(g_speedThreshold.x, g_speedThreshold.y,
                            asfloat(((value7 ^ value7 >> 22u) >> 9u) + 0x3f800000u) - 1.0);
                        float product2 = blended2 * blended2;
                        float value8 = float((0.0 < blended2 ? 1 : 0) + (blended2 < 0.0 ? -1 : 0));
                        float3 value9 = dotProduct1 >= value8 * product2 ? product1 : asfloat(particlesValue2)
                            * (rsqrt(max(dotProduct1, 0.001)) * 0.001);
                        float sum4 = g_time.w * 2.0;
                        float factor = saturate(dotProduct);

                        value10 = g_disableBounce ? value3 * 0.5 * normalize(ratio2 - asfloat(particlesValue)) + ratio2
                            : asfloat(particlesValue);

                        if (DieOnCollision)
                        {
                            value11 = particlesValue1 & 0xfff00000u;
                        }
                        else
                        {
                            value11 = (uint(value2) & 0xfffffu) | (particlesValue1 & 0xfff00000u);
                        }

                        value12 = g_disableBounce ? (1.0 - min(abs(sum4 * (1.0 - factor)), 1.0))
                            * lerp(asfloat(particlesValue2), sum3 * g_bounce, 0.05) : value9;
                    }
                    else
                    {
                        value10 = asfloat(particlesValue);
                        value11 = particlesValue1;
                        value12 = asfloat(particlesValue2);
                    }
                }
                else
                {
                    value10 = asfloat(particlesValue);
                    value11 = particlesValue1;
                    value12 = asfloat(particlesValue2);
                }
            }
            else
            {
                value10 = asfloat(particlesValue);
                value11 = particlesValue1;
                value12 = asfloat(particlesValue2);
            }

            g_particles.Store3(value1.x, asuint(value10));
            g_particles.Store(value1.y, value11);
            g_particles.Store3(value1.z, asuint(value12));
        }
    }
}

[numthreads(64, 1, 1)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool DieOnCollision, uniform bool UseParticleSize)
{
    if (!(dispatchThreadID.x >= g_counters.Load((g_systemGpuId << 5) | 4u)))
    {
        uint lastAliveList = g_lastAliveList[dispatchThreadID.x];
        uint value = lastAliveList * g_particleStride;
        uint3 value1 = value + g_fieldOffsets[0].xyz;
        uint3 particlesValue = g_particles.Load3(value1.x);
        uint particlesValue1 = g_particles.Load(value1.y);
        uint3 particlesValue2 = g_particles.Load3(value1.z);
        float value2 = float(particlesValue1 & 0xfffffu);
        float value3 = float(particlesValue1 >> 20u);
        float product = value2 * 0.000095367526;
        float product1 = value3 * 0.024420027;

        if (!(g_immuneTime >= value3 * 0.024420027 - product))
        {
            float3 transformed = mul(float4(asfloat(particlesValue), 1.0), g_jitteredViewProjMat).xyw;
            float2 ratio = transformed.xy / transformed.z;
            bool2 condition = -1.0 < ratio && ratio < 1.0;
            float3 value11, value12;
            uint value25;

            if (condition.y && condition.x)
            {
                float transformed1 = mul(float4(asfloat(particlesValue), 1.0), g_viewMat).z;
                float2 sum = ratio * float2(0.5, -0.5) + 0.5;
                uint2 value5 = uint2(sum * g_screen.xy);
                float4 collisionDepthMapSample = g_collisionDepthMap.Load(int3(int2(value5), 0));
                float ratio1 = g_farNearPlane.x * g_farNearPlane.z
                    / lerp(g_farNearPlane.x, g_farNearPlane.z, 1.0 - collisionDepthMapSample.x);
                float value4;

                if (UseParticleSize)
                {
                    uint particlesValue3 = g_particles.Load(value + g_fieldOffsets[1].z);

                    value4 = 0u < g_fieldOffsets[1].z ? asfloat(particlesValue3) : g_particleSize;
                }
                else
                {
                    value4 = g_particleSize;
                }

                if (transformed1 - value4 < ratio1 + g_particleThickness && ratio1 < value4 + transformed1)
                {
                    uint4 value6 = value5.xyxy + uint4(0u, 0xffffffffu, 1u, 0u);
                    float blended = lerp(g_farNearPlane.z, g_farNearPlane.x,
                        g_collisionDepthMap.Load(int3(int2(value6.zw), 0)).x);
                    float blended1 = lerp(g_farNearPlane.z, g_farNearPlane.x,
                        g_collisionDepthMap.Load(int3(int2(value6.xy), 0)).x);
                    float4 transformed2 = mul(float4(float3(sum - g_TAAParams.xy, 1.0
                        / (g_farNearPlane.z / lerp(g_farNearPlane.z, g_farNearPlane.x, collisionDepthMapSample.x))),
                        1.0), g_worldReconstructionMat);
                    float3 ratio2 = transformed2.xyz / transformed2.w;
                    float4 transformed3 = mul(float4(float3(g_screen.z + sum.x - g_TAAParams.x, g_screen.w * 0.0
                        + sum.y - g_TAAParams.y, 1.0 / (g_farNearPlane.z / blended)), 1.0), g_worldReconstructionMat);
                    float4 transformed4 = mul(float4(float3(sum.x - g_screen.z * 0.0 - g_TAAParams.x, sum.y
                        - g_screen.w - g_TAAParams.y, 1.0 / (g_farNearPlane.z / blended1)), 1.0),
                        g_worldReconstructionMat);
                    float3 sum1 = transformed4.xyz / transformed4.w - ratio2;
                    float3 sum2 = transformed3.xyz / transformed3.w - ratio2;
                    float3 direction = normalize(sum1.yzx * sum2.zxy - sum1.zxy * sum2.yzx);
                    float dotProduct = dot(asfloat(particlesValue2), direction);

                    if (dotProduct < 0.0)
                    {
                        float dotProduct1 = dot(asfloat(particlesValue2), asfloat(particlesValue2));
                        float3 sum3 = asfloat(particlesValue2) - direction * (dotProduct * 2.0);
                        float3 product2 = sum3 * g_bounce;
                        uint value7 = asuint(product1) * 0x2c9277b5u + 0xac564b05u;
                        uint value8 = (value7 ^ value7 >> (value7 >> 28u) + 4u) * 0x108ef2d9u;
                        float blended2 = lerp(g_speedThreshold.x, g_speedThreshold.y,
                            asfloat(((value8 ^ value8 >> 22u) >> 9u) + 0x3f800000u) - 1.0);
                        float product3 = blended2 * blended2;
                        float value9 = float((0.0 < blended2 ? 1 : 0) + (blended2 < 0.0 ? -1 : 0));
                        float3 value10 = dotProduct1 >= value9 * product3 ? product2 : asfloat(particlesValue2)
                            * (rsqrt(max(dotProduct1, 0.001)) * 0.001);
                        float sum4 = g_time.w * 2.0;
                        float factor = saturate(dotProduct);

                        value11 = g_disableBounce ? value4 * 0.5 * normalize(ratio2 - asfloat(particlesValue)) + ratio2
                            : asfloat(particlesValue);
                        value12 = g_disableBounce ? (1.0 - min(abs((1.0 - factor) * sum4), 1.0))
                            * lerp(asfloat(particlesValue2), sum3 * g_bounce, 0.05) : value10;

                        uint value13 = lastAliveList * 0x2c9277b5u + 0xac564b05u;
                        uint value14 = (value13 ^ value13 >> (value13 >> 28u) + 4u) * 0x108ef2d9u;
                        uint value15 = value14 ^ value14 >> 22u;

                        if (g_eventProbability >= asfloat((value15 >> 9u) + 0x3f800000u) - 1.0
                            && dotProduct1 >= g_collisionEventSpeedThreshold * g_collisionEventSpeedThreshold)
                        {
                            if (g_extendedEvents)
                            {
                                float product4 = rcp(product1) * product;
                                float3 value16 = 0.001 < value12 ? 1.0 : 0.0;
                                float3 value17 = dot(value16, value16) != 0.0 ? value12 : direction;
                                uint previous;

                                g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous);

                                uint value18 = (previous << 5u) + 32u;
                                uint3 value19 = f32tof16(normalize(value17) * 0.5 + 0.5);
                                uint2 value20 = value19.xy << uint2(17u, 6u);

                                g_sensorData.Store4(value18,
                                    uint4(asuint(value11), ((value20.y & 0x1ffc00u & 0x1fffffu)
                                    | (value20.x & 0xffe00000u)) + (value19.z >> 5u & 1023u)));

                                uint value21;

                                if (UseParticleSize)
                                {
                                    value21 = f32tof16(value4);
                                }
                                else
                                {
                                    value21 = f32tof16(g_particleSize);
                                }

                                g_sensorData.Store4(value18 + 16u,
                                    uint4(asuint(length(value17)), 0u, 0u, f32tof16(1.0 - saturate(product4))
                                    * 0x10000u + value21));
                            }
                            else
                            {
                                float3 value22 = 0.001 < value12 ? 1.0 : 0.0;
                                uint previous1;

                                g_sensorCounters.InterlockedAdd(g_systemGpuId << 2u, 1u, previous1);

                                uint3 value23 = f32tof16(normalize(dot(value22, value22) != 0.0 ? value12 : direction)
                                    * 0.5 + 0.5);
                                uint2 value24 = value23.xy << uint2(17u, 6u);

                                g_sensorData.Store4((previous1 << 5u) + 32u,
                                    uint4(asuint(value11), ((value24.y & 0x1ffc00u & 0x1fffffu)
                                    | (value24.x & 0xffe00000u)) + (value23.z >> 5u & 1023u)));
                            }
                        }

                        if (DieOnCollision)
                        {
                            value25 = particlesValue1 & 0xfff00000u;
                        }
                        else
                        {
                            value25 = (uint(value2) & 0xfffffu) | (particlesValue1 & 0xfff00000u);
                        }
                    }
                    else
                    {
                        value11 = asfloat(particlesValue);
                        value25 = particlesValue1;
                        value12 = asfloat(particlesValue2);
                    }
                }
                else
                {
                    value11 = asfloat(particlesValue);
                    value25 = particlesValue1;
                    value12 = asfloat(particlesValue2);
                }
            }
            else
            {
                value11 = asfloat(particlesValue);
                value25 = particlesValue1;
                value12 = asfloat(particlesValue2);
            }

            g_particles.Store3(value1.x, asuint(value11));
            g_particles.Store(value1.y, value25);
            g_particles.Store3(value1.z, asuint(value12));
        }
    }
}

technique PARTICLE_KERNEL < int fieldsMask = 7; int externalAttributes = 2; int dispatchOrderAttribute = 20; >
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_dieOnCollision, g_useParticleSize);
    }
}

technique PARTICLE_SENSOR_KERNEL < int fieldsMask = 7; int sensor = 1; int externalAttributes = 2; int dispatchOrderAttribute = 21; >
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_dieOnCollision, g_useParticleSize);
    }
}

