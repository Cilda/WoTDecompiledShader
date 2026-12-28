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

ubuffer WindSimulationParams
{
    float4 g_simulationParams;
    float4 g_windVoxelSize;
    float4 g_windNoiseParams;
    float4 g_windNoiseWorldOffset;
    float4 g_windNoiseScrollSpeed;
    float2 g_windGlobalDirection;
    uint g_windNoiseOctaves;
    uint g_windPadding0;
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
selection int g_advectionChannel = 0 : [0, 1, 2];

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
Texture3D g_windMap;
Texture3D<int4> g_prevDiffusionTarget;
Texture3D<int4> g_windMapX;
Texture3D<int4> g_windMapY;
Texture3D<int4> g_windMapZ;
RWTexture3D g_windInputXRW;
RWTexture3D g_windInputYRW;
RWTexture3D g_windInputZRW;
RWTexture3D<int> g_diffusionTarget;
RWTexture3D<int> g_advectionTarget;
RWTexture3D<int> g_windMapXRW;
RWTexture3D<int> g_windMapYRW;
RWTexture3D<int> g_windMapZRW;
RWTexture3D g_combinedWindRW;

[numthreads(8, 8, 8)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int AdvectionChannel)
{
    float product = float(g_windMapX.Load(int4(int3(dispatchThreadID), 0)).x) * 0.00024414062;
    float product1 = float(g_windMapY.Load(int4(int3(dispatchThreadID), 0)).x) * 0.00024414062;
    float product2 = float(g_windMapZ.Load(int4(int3(dispatchThreadID), 0)).x) * 0.00024414062;
    float product3;
    precise bool condition;

    if (AdvectionChannel == 2)
    {
        product3 = product2 * g_simulationParams.y;
        condition = product3 < 0.001;
    }
    else
    {
        float product4;
        precise bool condition1;

        if (AdvectionChannel == 1)
        {
            product4 = product1 * g_simulationParams.y;
            condition1 = product4 < 0.001;
        }
        else
        {
            float product5 = product * g_simulationParams.y;
            precise bool condition2 = product5 < 0.001;

            if (!condition2)
            {
                float3 value = float3(dispatchThreadID);
                float ratio = product * g_time.w * g_simulationParams.z / g_windVoxelSize.x;
                float ratio1 = product1 * g_time.w * g_simulationParams.z / g_windVoxelSize.y;
                float ratio2 = product2 * g_time.w * g_simulationParams.z / g_windVoxelSize.z;
                float sum = ratio + value.x;
                float sum1 = ratio1 + value.y;
                float sum2 = ratio2 + value.z;
                precise uint value1 = uint(floor(sum));
                precise uint value2 = uint(floor(sum1));
                precise uint value3 = uint(floor(sum2));
                precise uint value4 = uint(ceil(sum));
                precise uint value5 = uint(ceil(sum1));
                precise uint value6 = uint(ceil(sum2));
                float value7 = frac(ratio);
                float value8 = frac(ratio1);
                float value9 = frac(ratio2);
                float sum3 = 1.0 - value7;
                float sum4 = 1.0 - value8;
                float sum5 = 1.0 - value9;
                uint3 value10 = g_windMapDimensions.xyz + 0xffffffffu;
                float product6 = sum4 * sum3;
                bool condition3 = 0u < value1 && value1 < value10.x;
                bool condition4 = 0u < value2 && value2 < value10.y;
                bool condition5 = 0u < value3 && value3 < value10.z;
                bool condition6 = condition4 && condition3;
                precise bool condition7 = condition5 && condition6;

                if (condition7)
                {
                    precise float product7 = product5 * (sum5 * product6) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value1, value2, value3)], int(product7));
                }

                bool condition8 = 0u < value6 && value6 < value10.z;
                precise bool condition9 = condition8 && condition6;

                if (condition9)
                {
                    precise float product8 = product5 * (value9 * product6) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value1, value2, value6)], int(product8));
                }

                float product9 = value8 * sum3;
                float product10 = value7 * sum4;
                bool condition10 = 0u < value5 && value5 < value10.y;
                bool condition11 = condition10 && condition3;
                precise bool condition12 = condition5 && condition11;

                if (condition12)
                {
                    precise float product11 = product5 * (sum5 * product9) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value1, value5, value3)], int(product11));
                }

                precise bool condition13 = condition8 && condition11;

                if (condition13)
                {
                    precise float product12 = product5 * (value9 * product9) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value1, value5, value6)], int(product12));
                }

                bool condition14 = 0u < value4 && value4 < value10.x;
                bool condition15 = condition4 && condition14;
                precise bool condition16 = condition5 && condition15;

                if (condition16)
                {
                    precise float product13 = product5 * (sum5 * product10) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value4, value2, value3)], int(product13));
                }

                precise bool condition17 = condition8 && condition15;

                if (condition17)
                {
                    precise float product14 = product5 * (value9 * product10) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value4, value2, value6)], int(product14));
                }

                float product15 = value8 * value7;
                bool condition18 = condition10 && condition14;
                precise bool condition19 = condition5 && condition18;

                if (condition19)
                {
                    precise float product16 = product5 * (sum5 * product15) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value4, value5, value3)], int(product16));
                }

                precise bool condition20 = condition8 && condition18;

                if (condition20)
                {
                    precise float product17 = product5 * (value9 * product15) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value4, value5, value6)], int(product17));
                }
            }
        }

        if (AdvectionChannel == 1)
        {
            if (!condition1)
            {
                float3 value11 = float3(dispatchThreadID);
                float ratio3 = product * g_time.w * g_simulationParams.z / g_windVoxelSize.x;
                float ratio4 = product1 * g_time.w * g_simulationParams.z / g_windVoxelSize.y;
                float ratio5 = product2 * g_time.w * g_simulationParams.z / g_windVoxelSize.z;
                float sum6 = ratio3 + value11.x;
                float sum7 = ratio4 + value11.y;
                float sum8 = ratio5 + value11.z;
                precise uint value12 = uint(floor(sum6));
                precise uint value13 = uint(floor(sum7));
                precise uint value14 = uint(floor(sum8));
                precise uint value15 = uint(ceil(sum6));
                precise uint value16 = uint(ceil(sum7));
                precise uint value17 = uint(ceil(sum8));
                float value18 = frac(ratio3);
                float value19 = frac(ratio4);
                float value20 = frac(ratio5);
                float sum9 = 1.0 - value18;
                float sum10 = 1.0 - value19;
                float sum11 = 1.0 - value20;
                uint3 value21 = g_windMapDimensions.xyz + 0xffffffffu;
                float product18 = sum10 * sum9;
                bool condition21 = 0u < value12 && value12 < value21.x;
                bool condition22 = 0u < value13 && value13 < value21.y;
                bool condition23 = 0u < value14 && value14 < value21.z;
                bool condition24 = condition22 && condition21;
                precise bool condition25 = condition23 && condition24;

                if (condition25)
                {
                    precise float product19 = product4 * (sum11 * product18) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value12, value13, value14)], int(product19));
                }

                bool condition26 = 0u < value17 && value17 < value21.z;
                precise bool condition27 = condition26 && condition24;

                if (condition27)
                {
                    precise float product20 = product4 * (value20 * product18) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value12, value13, value17)], int(product20));
                }

                float product21 = value19 * sum9;
                float product22 = value18 * sum10;
                bool condition28 = 0u < value16 && value16 < value21.y;
                bool condition29 = condition28 && condition21;
                precise bool condition30 = condition23 && condition29;

                if (condition30)
                {
                    precise float product23 = product4 * (sum11 * product21) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value12, value16, value14)], int(product23));
                }

                precise bool condition31 = condition26 && condition29;

                if (condition31)
                {
                    precise float product24 = product4 * (value20 * product21) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value12, value16, value17)], int(product24));
                }

                bool condition32 = 0u < value15 && value15 < value21.x;
                bool condition33 = condition22 && condition32;
                precise bool condition34 = condition23 && condition33;

                if (condition34)
                {
                    precise float product25 = product4 * (sum11 * product22) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value15, value13, value14)], int(product25));
                }

                precise bool condition35 = condition26 && condition33;

                if (condition35)
                {
                    precise float product26 = product4 * (value20 * product22) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value15, value13, value17)], int(product26));
                }

                float product27 = value19 * value18;
                bool condition36 = condition28 && condition32;
                precise bool condition37 = condition23 && condition36;

                if (condition37)
                {
                    precise float product28 = product4 * (sum11 * product27) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value15, value16, value14)], int(product28));
                }

                precise bool condition38 = condition26 && condition36;

                if (condition38)
                {
                    precise float product29 = product4 * (value20 * product27) * 4096.0;

                    InterlockedAdd(g_advectionTarget[uint3(value15, value16, value17)], int(product29));
                }
            }
        }
    }

    if (AdvectionChannel == 2)
    {
        if (!condition)
        {
            float3 value22 = float3(dispatchThreadID);
            float ratio6 = product * g_time.w * g_simulationParams.z / g_windVoxelSize.x;
            float ratio7 = product1 * g_time.w * g_simulationParams.z / g_windVoxelSize.y;
            float ratio8 = product2 * g_time.w * g_simulationParams.z / g_windVoxelSize.z;
            float sum12 = ratio6 + value22.x;
            float sum13 = ratio7 + value22.y;
            float sum14 = ratio8 + value22.z;
            precise uint value23 = uint(floor(sum12));
            precise uint value24 = uint(floor(sum13));
            precise uint value25 = uint(floor(sum14));
            precise uint value26 = uint(ceil(sum12));
            precise uint value27 = uint(ceil(sum13));
            precise uint value28 = uint(ceil(sum14));
            float value29 = frac(ratio6);
            float value30 = frac(ratio7);
            float value31 = frac(ratio8);
            float sum15 = 1.0 - value29;
            float sum16 = 1.0 - value30;
            float sum17 = 1.0 - value31;
            uint3 value32 = g_windMapDimensions.xyz + 0xffffffffu;
            float product30 = sum16 * sum15;
            bool condition39 = 0u < value23 && value23 < value32.x;
            bool condition40 = 0u < value24 && value24 < value32.y;
            bool condition41 = 0u < value25 && value25 < value32.z;
            bool condition42 = condition40 && condition39;
            precise bool condition43 = condition41 && condition42;

            if (condition43)
            {
                precise float product31 = product3 * (sum17 * product30) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value23, value24, value25)], int(product31));
            }

            bool condition44 = 0u < value28 && value28 < value32.z;
            precise bool condition45 = condition44 && condition42;

            if (condition45)
            {
                precise float product32 = product3 * (value31 * product30) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value23, value24, value28)], int(product32));
            }

            float product33 = value30 * sum15;
            float product34 = value29 * sum16;
            bool condition46 = 0u < value27 && value27 < value32.y;
            bool condition47 = condition46 && condition39;
            precise bool condition48 = condition41 && condition47;

            if (condition48)
            {
                precise float product35 = product3 * (sum17 * product33) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value23, value27, value25)], int(product35));
            }

            precise bool condition49 = condition44 && condition47;

            if (condition49)
            {
                precise float product36 = product3 * (value31 * product33) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value23, value27, value28)], int(product36));
            }

            bool condition50 = 0u < value26 && value26 < value32.x;
            bool condition51 = condition40 && condition50;
            precise bool condition52 = condition41 && condition51;

            if (condition52)
            {
                precise float product37 = product3 * (sum17 * product34) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value26, value24, value25)], int(product37));
            }

            precise bool condition53 = condition44 && condition51;

            if (condition53)
            {
                precise float product38 = product3 * (value31 * product34) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value26, value24, value28)], int(product38));
            }

            float product39 = value30 * value29;
            bool condition54 = condition46 && condition50;
            precise bool condition55 = condition41 && condition54;

            if (condition55)
            {
                precise float product40 = product3 * (sum17 * product39) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value26, value27, value25)], int(product40));
            }

            precise bool condition56 = condition44 && condition54;

            if (condition56)
            {
                precise float product41 = product3 * (value31 * product39) * 4096.0;

                InterlockedAdd(g_advectionTarget[uint3(value26, value27, value28)], int(product41));
            }
        }
    }
}

[numthreads(8, 8, 8)]
void fxo_entry1(uint3 dispatchThreadID : SV_DispatchThreadID, uniform int AdvectionChannel)
{
    float value3;
    precise float value;

    if (AdvectionChannel == 2)
    {
        value = float(g_windMapZ.Load(int4(int3(dispatchThreadID), 0)).x);
    }
    else
    {
        precise float value1;

        if (AdvectionChannel == 1)
        {
            value1 = float(g_windMapY.Load(int4(int3(dispatchThreadID), 0)).x);
        }
        else
        {
            precise float value2 = float(g_windMapX.Load(int4(int3(dispatchThreadID), 0)).x);

            value3 = value2;
        }

        if (AdvectionChannel == 1)
        {
            value3 = value1;
        }
    }

    if (AdvectionChannel == 2)
    {
        value3 = value;
    }

    precise float product = value3 * 0.00024414062 * 4096.0;

    g_advectionTarget[dispatchThreadID] = int(product);
}

[numthreads(8, 8, 8)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    g_windMapXRW[dispatchThreadID] = g_windMapX.Load(int4(int3(dispatchThreadID), 0)).x;
    g_windMapZRW[dispatchThreadID] = g_windMapZ.Load(int4(int3(dispatchThreadID), 0)).x;
    g_windMapYRW[dispatchThreadID] = g_windMapY.Load(int4(int3(dispatchThreadID), 0)).x;
}

[numthreads(8, 8, 8)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    float3 sum = g_windNoiseScrollSpeed.xyz * g_time.x
        + (float3(dispatchThreadID) / float3(g_windMapDimensions.xyz) * g_worldBounds.xyz
        + (g_worldCenter.xyz + g_worldCorner.xyz)) + g_windNoiseWorldOffset.xyz;
    float4 sum1 = sum.xzyx + float4(123.4, 123.4, -123.4, -123.4);
    float value = 1.0;
    float value1 = 0.0;
    float value3 = 0.0;
    float value4 = g_windNoiseParams.x;
    int index = 0;
    float value5 = 0.0;
    float value7 = 0.0;
    float value2 = 0.0;
    float value6 = 0.0;
    float value8 = 0.0;

    [loop]
    while (index < int(g_windNoiseOctaves))
    {
        float2 value9 = floor(sum.yz * value4);
        float2 sum2 = value9 + 1.0;
        float2 product = sum.yz * value4;
        float2 sum3 = product - value9;
        float2 sum4 = product - sum2;
        float2 sum5 = value9 - floor(value9 * 0.014084507) * 71.0 + float2(161.0, 26.0);
        float2 sum6 = sum2 - floor(sum2 * 0.014084507) * 71.0 + float2(161.0, 26.0);
        float2 product1 = sum5 * sum5;
        float2 product2 = sum6 * sum6;
        float product3 = product1.x * product1.y;
        float product4 = product1.x * product2.y;
        float product5 = product2.x * product1.y;
        float product6 = product2.x * product2.y;
        float sum7 = frac(product3 * 0.0010513747) - 0.49999;
        float sum8 = frac(product4 * 0.0010513747) - 0.49999;
        float sum9 = frac(product5 * 0.0010513747) - 0.49999;
        float sum10 = frac(product6 * 0.0010513747) - 0.49999;
        float sum11 = frac(product3 * 0.0015553312) - 0.49999;
        float sum12 = frac(product4 * 0.0015553312) - 0.49999;
        float sum13 = frac(product5 * 0.0015553312) - 0.49999;
        float sum14 = frac(product6 * 0.0015553312) - 0.49999;
        float value10 = rsqrt(sum7 * sum7 + sum11 * sum11);
        float value11 = rsqrt(sum8 * sum8 + sum12 * sum12);
        float value12 = rsqrt(sum9 * sum9 + sum13 * sum13);
        float value13 = rsqrt(sum10 * sum10 + sum14 * sum14);
        float product7 = sum7 * value10;
        float product8 = sum8 * value11;
        float product9 = sum9 * value12;
        float product10 = sum10 * value13;
        float product11 = sum11 * value10;
        float product12 = sum14 * value13;
        float product13 = sum12 * value11;
        float product14 = sum13 * value12;
        float sum15 = product7 * sum3.y + sum3.x * product11;
        float sum16 = product9 * sum3.y + sum4.x * product14;
        float sum17 = product8 * sum4.y + sum3.x * product13 - sum15;
        float sum18 = sum16 - sum15;
        float sum19 = product9 - product7;
        float sum20 = product14 - product11;
        float sum21 = product10 * sum4.y + sum4.x * product12 - sum16;
        float sum22 = product10 - product9 - (product8 - product7);
        float sum23 = product12 - product14 - (product13 - product11);
        float sum24 = sum21 - sum17;
        float4 product15 = (sum3.yxyx
            * (sum3.yxyx * (sum3.yxyx * float4(6.0, 6.0, 0.0, 0.0) + float4(-15.0, -15.0, 30.0, 30.0))
            + float4(10.0, 10.0, -60.0, -60.0)) + float4(0.0, 0.0, 30.0, 30.0)) * (sum3.yxyx * sum3.yxyx);
        float4 value14 = floor(sum1 * value4);
        float4 sum25 = value14.xyxy + float4(0.0, 0.0, 1.0, 1.0);
        float4 sum27 = sum25 - floor(sum25 * 0.014084507) * 71.0 + float4(26.0, 161.0, 26.0, 161.0);
        float4 product17 = sum27 * sum27;
        float4 product18 = product17.yyww * product17.xzxz;
        float4 sum28 = frac(product18 * 0.0010513747) - 0.49999;
        float4 sum29 = frac(product18 * 0.0015553312) - 0.49999;
        float4 value15 = rsqrt(sum28 * sum28 + sum29 * sum29);
        float4 product19 = sum28 * value15;
        float4 product20 = sum29 * value15;
        float2 sum32 = product19.yz - product19.x;
        float2 sum33 = product20.yz - product20.x;
        float sum35 = product19.w - product19.z - sum32.x;
        float sum36 = product20.w - product20.z - sum33.x;
        float4 sum38 = value14.zwzw + float4(0.0, 0.0, 1.0, 1.0);
        float4 product16 = sum1 * value4;
        float4 sum26 = product16.xyxy - sum25;
        float4 sum30 = product19 * sum26.xzxz + sum26.yyww * product20;
        float2 sum31 = sum30.yz - sum30.x;
        float sum34 = sum30.w - sum30.z;
        float sum37 = sum34 - sum31.x;
        float4 product21 = (sum26.xyxy
            * (sum26.xyxy * (sum26.xyxy * float4(6.0, 6.0, 0.0, 0.0) + float4(-15.0, -15.0, 30.0, 30.0))
            + float4(10.0, 10.0, -60.0, -60.0)) + float4(0.0, 0.0, 30.0, 30.0)) * (sum26.xyxy * sum26.xyxy);
        float4 sum39 = product16.zwzw - sum38;
        float4 sum40 = sum38 - floor(sum38 * 0.014084507) * 71.0 + float4(26.0, 161.0, 26.0, 161.0);
        float4 product22 = sum40 * sum40;
        float4 product23 = product22.yyww * product22.xzxz;
        float4 sum41 = frac(product23 * 0.0010513747) - 0.49999;
        float4 sum42 = frac(product23 * 0.0015553312) - 0.49999;
        float4 value16 = rsqrt(sum41 * sum41 + sum42 * sum42);
        float4 product24 = sum41 * value16;
        float4 product25 = sum42 * value16;
        float4 sum43 = product24 * sum39.xzxz + sum39.yyww * product25;
        float2 sum44 = sum43.yz - sum43.x;
        float2 sum45 = product24.yz - product24.x;
        float2 sum46 = product25.yz - product25.x;
        float sum47 = sum43.w - sum43.z;
        float sum48 = product24.w - product24.z - sum45.x;
        float sum49 = product25.w - product25.z - sum46.x;
        float sum50 = sum47 - sum44.x;
        float4 product26 = (sum39.xyxy
            * (sum39.xyxy * (sum39.xyxy * float4(6.0, 6.0, 0.0, 0.0) + float4(-15.0, -15.0, 30.0, 30.0))
            + float4(10.0, 10.0, -60.0, -60.0)) + float4(0.0, 0.0, 30.0, 30.0)) * (sum39.xyxy * sum39.xyxy);

        value1 += value;
        value3 += value * (product15.w * (product15.x * sum24 + sum18)
            + (product15.y * (product15.x * sum23 + sum20) + lerp(product11, product13, product15.x))) * 1.4142135;
        value4 *= g_windNoiseParams.z;
        index += 1;
        value5 += value * (product21.z * lerp(sum31.x, sum34, product21.y)
            + (product21.y * (product21.x * sum35 + sum32.y) + lerp(product19.x, product19.y, product21.x)))
            * 1.4142135;
        value7 += value * (product26.z * lerp(sum44.x, sum47, product26.y)
            + (product26.y * (product26.x * sum48 + sum45.y) + lerp(product24.x, product24.y, product26.x)))
            * 1.4142135;
        value2 += value * (product15.z * lerp(sum17, sum21, product15.y)
            + (product15.y * (product15.x * sum22 + sum19) + lerp(product7, product8, product15.x))) * 1.4142135;
        value6 += value * (product21.w * (product21.x * sum37 + sum31.y)
            + (product21.y * (product21.x * sum36 + sum33.y) + lerp(product20.x, product20.y, product21.x)))
            * 1.4142135;
        value8 += value * (product26.w * (product26.x * sum50 + sum44.y)
            + (product26.y * (product26.x * sum49 + sum46.y) + lerp(product25.x, product25.y, product26.x)))
            * 1.4142135;
        value *= g_windNoiseParams.y;
    }

    float sum51 = value2 - value8;
    precise float value17 = float(g_windMapX.Load(int4(int3(dispatchThreadID), 0)).x);
    precise float value18 = float(g_windMapY.Load(int4(int3(dispatchThreadID), 0)).x);
    precise float value19 = float(g_windMapZ.Load(int4(int3(dispatchThreadID), 0)).x);
    float sum52 = value17 * 0.00024414062 + (value7 - value6) / value1 * g_windNoiseParams.w;

    g_combinedWindRW[dispatchThreadID] = float4(sum52, value18 * 0.00024414062 + sum51 / value1 * g_windNoiseParams.w,
        value19 * 0.00024414062 + (value5 - value3) / value1 * g_windNoiseParams.w, sum52);
}

[numthreads(8, 8, 8)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    bool3 condition = dispatchThreadID == 0u;
    bool3 condition1 = g_windMapDimensions.xyz + 0xffffffffu == dispatchThreadID;
    precise bool condition2 = condition1.z || condition1.y || condition1.x || condition.z || condition.y || condition.x;

    if (condition2)
    {
        g_diffusionTarget[dispatchThreadID] = 0;
    }
    else
    {
        precise uint3 value = dispatchThreadID + uint3(0xffffffffu, 0u, 0u);
        float product = float(g_prevDiffusionTarget.Load(int4(int3(value), 0)).x) * 0.00024414062;
        precise uint value1 = dispatchThreadID.x + 1u;
        float product1 = float(g_prevDiffusionTarget.Load(int4(int(value1), int2(value.yz), 0)).x) * 0.00024414062;
        precise uint2 value2 = dispatchThreadID.xy + uint2(0u, 0xffffffffu);
        float product2 = float(g_prevDiffusionTarget.Load(int4(int2(value2), int(value.z), 0)).x) * 0.00024414062;
        precise uint value3 = dispatchThreadID.y + 1u;
        float value4 = float(g_prevDiffusionTarget.Load(int4(int(value2.x), int(value3), int(value.z), 0)).x);
        precise uint value5 = dispatchThreadID.z + 0xffffffffu;
        int4 prevDiffusionTargetSample = g_prevDiffusionTarget.Load(int4(int(value2.x), int(value.y), int(value5), 0));
        precise uint value6 = dispatchThreadID.z + 1u;
        float product3 = float(g_prevDiffusionTarget.Load(int4(int(value2.x), int(value.y), int(value6), 0)).x)
            * 0.00024414062;
        float product4 = float(g_prevDiffusionTarget.Load(int4(int3(dispatchThreadID), 0)).x) * 0.00024414062;
        float factor = saturate(g_time.w * g_simulationParams.x);
        float sum = float(prevDiffusionTargetSample.x) * 0.00024414062
            + (value4 * 0.00024414062 + (product2 + (product1 + product)));
        float ratio = ((product3 + sum - product4 * 6.0) * factor + product4) / (factor + 1.0);
        uint value7 = asuint(ratio) & 0x7fffffffu;
        precise int value8 = 0x7f800000u < value7 || value7 == 0x7f800000u ? 0 : int(ratio * 4096.0);

        g_diffusionTarget[dispatchThreadID] = value8;
    }
}

[numthreads(8, 8, 8)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    g_windMapXRW[dispatchThreadID] = 0;
    g_windMapYRW[dispatchThreadID] = 0;
    g_windMapZRW[dispatchThreadID] = 0;
}

[numthreads(8, 8, 8)]
void fxo_entry6(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    int windMapXRWValue = g_windMapXRW[dispatchThreadID].x;

    g_windMapXRW[dispatchThreadID] = g_windMapX.Load(int4(int3(dispatchThreadID), 0)).x + windMapXRWValue;

    int windMapYRWValue = g_windMapYRW[dispatchThreadID].x;

    g_windMapYRW[dispatchThreadID] = g_windMapY.Load(int4(int3(dispatchThreadID), 0)).x + windMapYRWValue;

    int windMapZRWValue = g_windMapZRW[dispatchThreadID].x;

    g_windMapZRW[dispatchThreadID] = g_windMapZ.Load(int4(int3(dispatchThreadID), 0)).x + windMapZRWValue;
}

[numthreads(8, 8, 8)]
void fxo_entry7(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    int3 value = int3(dispatchThreadID) + g_cameraShift.xyz;
    bool3 condition = value >= 0;
    bool3 condition1 = value < int3(g_windMapDimensions.xyz);

    if (condition1.z && condition1.y && condition1.x && condition.z && condition.y && condition.x)
    {
        g_diffusionTarget[dispatchThreadID] = g_prevDiffusionTarget.Load(int4(value, 0)).x;
    }
    else
    {
        g_diffusionTarget[dispatchThreadID] = 0;
    }
}

technique AdvectForward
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
        ComputeShader = compile cs_5_0 fxo_entry0(g_advectionChannel);
    }
}

technique AdvectReverse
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
        ComputeShader = compile cs_5_0 fxo_entry1(g_advectionChannel);
    }
}

technique Clone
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
        ComputeShader = compile cs_5_0 fxo_entry2();
    }
}

technique Combine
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique DiffuseX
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
        ComputeShader = compile cs_5_0 fxo_entry4();
    }
}

technique Init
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

technique InjectForce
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
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique Shift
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
        ComputeShader = compile cs_5_0 fxo_entry7();
    }
}

