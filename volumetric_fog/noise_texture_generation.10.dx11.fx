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
RWTexture3D g_noise3DTexture;

[numthreads(4, 4, 4)]
void fxo_entry0(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    float3 value = float3(dispatchThreadID);
    float3 product = value * 0.015625;
    float value1 = 0.0;
    int index = 0;
    float2 value2 = float2(4.0, 1.0);

    [loop]
    while (index < 7)
    {
        float3 product1 = product * value2.x;
        float3 value3 = floor(product1);
        float3 value4 = frac(product1);
        float3 product2 = value4 * (value4 * value4) * (value4 * (value4 * 6.0 - 15.0) + 10.0);
        int3 value5 = int3(value2.x * frac(value3 / value2.x)) * int3(1597334673, -482951495, -1496170881);
        int3 value6 = int3(value2.x * frac((value3 + float3(1.0, 0.0, 0.0)) / value2.x))
            * int3(1597334673, -482951495, -1496170881);
        int value7 = value6.y ^ value6.x;
        int2 value8 = int2(value2.x * frac((value3.xy + float2(0.0, 1.0)) / value2.x)) * int2(1597334673, -482951495);
        int value9 = value8.y ^ value8.x;
        int value10 = value8.y ^ value6.x;
        int value11 = int(value2.x * frac((value3.z + 1.0) / value2.x)) * -1496170881;
        float dotProduct = dot(float3(uint3((value5.z ^ (value5.y ^ value5.x))
            * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0, value4);
        float3 sum = value4 + float3(-1.0, -0.0, -0.0);
        float dotProduct1 = dot(float3(uint3((value6.z ^ value7) * int3(1597334673, -482951495, -1496170881)))
            * 4.656613e-10 - 1.0, sum);
        float2 sum1 = value4.xy + float2(-0.0, -1.0);
        float dotProduct2 = dot(float3(uint3((value6.z ^ value9) * int3(1597334673, -482951495, -1496170881)))
            * 4.656613e-10 - 1.0, float3(sum1, sum.z));
        float dotProduct3 = dot(float3(uint3((value6.z ^ value10) * int3(1597334673, -482951495, -1496170881)))
            * 4.656613e-10 - 1.0, float3(sum.x, sum1.y, sum.z));
        float sum2 = value4.z - 1.0;
        float dotProduct4 = dot(float3(uint3((value11 ^ (value6.y ^ value8.x))
            * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0, float3(sum1.x, sum.y, sum2));
        float dotProduct5 = dot(float3(uint3((value11 ^ value7) * int3(1597334673, -482951495, -1496170881)))
            * 4.656613e-10 - 1.0, float3(sum.xy, sum2));
        float dotProduct6 = dot(float3(uint3((value11 ^ value9) * int3(1597334673, -482951495, -1496170881)))
            * 4.656613e-10 - 1.0, float3(sum1, sum2));
        float dotProduct7 = dot(float3(uint3((value11 ^ value10) * int3(1597334673, -482951495, -1496170881)))
            * 4.656613e-10 - 1.0, float3(sum.x, sum1.y, sum2));
        float blended = lerp(dotProduct, dotProduct1, product2.x);
        float3 product3 = product2 * product2.zxy;
        float sum3 = dotProduct - dotProduct1;
        float sum4 = product3.y * (dotProduct3 + (sum3 - dotProduct2))
            + (product2.z * (dotProduct4 - dotProduct) + (product2.y * (dotProduct2 - dotProduct) + blended));
        float sum5 = product3.x * (dotProduct5 + (sum3 - dotProduct4))
            + (product3.z * (dotProduct6 + (dotProduct - dotProduct2 - dotProduct4)) + sum4);
        float product4 = product2.z * product3.y;
        float sum6 = dotProduct2 + (dotProduct1 - dotProduct);

        value1 += value2.y * (product4
            * (dotProduct7 + (dotProduct4 + (sum6 - dotProduct3) - dotProduct5 - dotProduct6)) + sum5);
        index += 1;
        value2 *= float2(2.0, 0.5547847);
    }

    float3 product5 = value * 0.0625;
    float3 value12 = floor(product5);
    float3 value13 = frac(product5);
    float value14 = 10000.0;
    float value15 = -1.0;

    [loop]
    while (!(1.0 < value15))
    {
        float value16 = -1.0;

        [loop]
        while (!(1.0 < value16))
        {
            float value17 = -1.0;

            [loop]
            while (!(1.0 < value17))
            {
                float product6 = (value12.x + value15) * 0.25;
                float product7 = (value12.y + value16) * 0.25;
                float product8 = (value12.z + value17) * 0.25;
                float value18 = frac(abs(product6));
                float value19 = frac(abs(product7));
                float value20 = frac(abs(product8));
                int value21 = int((product7 >= -product7 ? value19 : -value19) * 4.0);
                int value22 = int((product8 >= -product8 ? value20 : -value20) * 4.0);
                int value23 = int((product6 >= -product6 ? value18 : -value18) * 4.0) * 1597334673;
                float3 product9 = (float3(uint3((value22 * -1496170881 ^ (value21 * -482951495 ^ value23))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum7 = value13.x - (product9.x + value15 + 0.5);
                float sum8 = value13.y - (product9.y + value16 + 0.5);
                float sum9 = value13.z - (product9.z + value17 + 0.5);

                value17 += 1.0;
                value14 = min(value14, dot(float3(sum7, sum8, sum9), float3(sum7, sum8, sum9)));
            }

            value16 += 1.0;
        }

        value15 += 1.0;
    }

    float3 product10 = value * 0.125;
    float3 value24 = floor(product10);
    float3 value25 = frac(product10);
    float value26 = 10000.0;
    float value27 = -1.0;

    [loop]
    while (!(1.0 < value27))
    {
        float value28 = -1.0;

        [loop]
        while (!(1.0 < value28))
        {
            float value29 = -1.0;

            [loop]
            while (!(1.0 < value29))
            {
                float product11 = (value24.x + value27) * 0.125;
                float product12 = (value24.y + value28) * 0.125;
                float product13 = (value24.z + value29) * 0.125;
                float value30 = frac(abs(product11));
                float value31 = frac(abs(product12));
                float value32 = frac(abs(product13));
                int value33 = int((product12 >= -product12 ? value31 : -value31) * 8.0);
                int value34 = int((product13 >= -product13 ? value32 : -value32) * 8.0);
                int value35 = int((product11 >= -product11 ? value30 : -value30) * 8.0) * 1597334673;
                float3 product14 = (float3(uint3((value34 * -1496170881 ^ (value33 * -482951495 ^ value35))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum10 = value25.x - (product14.x + value27 + 0.5);
                float sum11 = value25.y - (product14.y + value28 + 0.5);
                float sum12 = value25.z - (product14.z + value29 + 0.5);

                value29 += 1.0;
                value26 = min(dot(float3(sum10, sum11, sum12), float3(sum10, sum11, sum12)), value26);
            }

            value28 += 1.0;
        }

        value27 += 1.0;
    }

    float3 product15 = value * 0.25;
    float3 value36 = floor(product15);
    float3 value37 = frac(product15);
    float value38 = 10000.0;
    float value39 = -1.0;

    [loop]
    while (!(1.0 < value39))
    {
        float value40 = -1.0;

        [loop]
        while (!(1.0 < value40))
        {
            float value41 = -1.0;

            [loop]
            while (!(1.0 < value41))
            {
                float product16 = (value36.x + value39) * 0.0625;
                float product17 = (value36.y + value40) * 0.0625;
                float product18 = (value36.z + value41) * 0.0625;
                float value42 = frac(abs(product16));
                float value43 = frac(abs(product17));
                float value44 = frac(abs(product18));
                int value45 = int((product17 >= -product17 ? value43 : -value43) * 16.0);
                int value46 = int((product18 >= -product18 ? value44 : -value44) * 16.0);
                int value47 = int((product16 >= -product16 ? value42 : -value42) * 16.0) * 1597334673;
                float3 product19 = (float3(uint3((value46 * -1496170881 ^ (value45 * -482951495 ^ value47))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum13 = value37.x - (product19.x + value39 + 0.5);
                float sum14 = value37.y - (product19.y + value40 + 0.5);
                float sum15 = value37.z - (product19.z + value41 + 0.5);

                value38 = min(value38, dot(float3(sum13, sum14, sum15), float3(sum13, sum14, sum15)));
                value41 += 1.0;
            }

            value40 += 1.0;
        }

        value39 += 1.0;
    }

    float sum16 = (1.0 - value38) * 0.125 + ((1.0 - value14) * 0.625 + (1.0 - value26) * 0.25);
    float value48 = 10000.0;
    float value49 = -1.0;

    [loop]
    while (!(1.0 < value49))
    {
        float value50 = -1.0;

        [loop]
        while (!(1.0 < value50))
        {
            float value51 = -1.0;

            [loop]
            while (!(1.0 < value51))
            {
                float product20 = (value24.x + value49) * 0.125;
                float product21 = (value24.y + value50) * 0.125;
                float product22 = (value24.z + value51) * 0.125;
                float value52 = frac(abs(product20));
                float value53 = frac(abs(product21));
                float value54 = frac(abs(product22));
                int value55 = int((product21 >= -product21 ? value53 : -value53) * 8.0);
                int value56 = int((product22 >= -product22 ? value54 : -value54) * 8.0);
                int value57 = int((product20 >= -product20 ? value52 : -value52) * 8.0) * 1597334673;
                float3 product23 = (float3(uint3((value56 * -1496170881 ^ (value55 * -482951495 ^ value57))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum17 = value25.x - (product23.x + value49 + 0.5);
                float sum18 = value25.y - (product23.y + value50 + 0.5);
                float sum19 = value25.z - (product23.z + value51 + 0.5);

                value48 = min(value48, dot(float3(sum17, sum18, sum19), float3(sum17, sum18, sum19)));
                value51 += 1.0;
            }

            value50 += 1.0;
        }

        value49 += 1.0;
    }

    float value58 = 10000.0;
    float value59 = -1.0;

    [loop]
    while (!(1.0 < value59))
    {
        float value60 = -1.0;

        [loop]
        while (!(1.0 < value60))
        {
            float value61 = -1.0;

            [loop]
            while (!(1.0 < value61))
            {
                float product24 = (value59 + value36.x) * 0.0625;
                float product25 = (value60 + value36.y) * 0.0625;
                float product26 = (value61 + value36.z) * 0.0625;
                float value62 = frac(abs(product24));
                float value63 = frac(abs(product25));
                float value64 = frac(abs(product26));
                int value65 = int((product25 >= -product25 ? value63 : -value63) * 16.0);
                int value66 = int((product26 >= -product26 ? value64 : -value64) * 16.0);
                int value67 = int((product24 >= -product24 ? value62 : -value62) * 16.0) * 1597334673;
                float3 product27 = (float3(uint3((value66 * -1496170881 ^ (value65 * -482951495 ^ value67))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum20 = value37.x - (product27.x + value59 + 0.5);
                float sum21 = value37.y - (product27.y + value60 + 0.5);
                float sum22 = value37.z - (product27.z + value61 + 0.5);

                value58 = min(value58, dot(float3(sum20, sum21, sum22), float3(sum20, sum21, sum22)));
                value61 += 1.0;
            }

            value60 += 1.0;
        }

        value59 += 1.0;
    }

    float3 product28 = value * 0.5;
    float3 value68 = floor(product28);
    float3 value69 = frac(product28);
    float value70 = 10000.0;
    float value71 = -1.0;

    [loop]
    while (!(1.0 < value71))
    {
        float value72 = -1.0;

        [loop]
        while (!(1.0 < value72))
        {
            float value73 = -1.0;

            [loop]
            while (!(1.0 < value73))
            {
                float product29 = (value68.x + value71) * 0.03125;
                float product30 = (value68.y + value72) * 0.03125;
                float product31 = (value68.z + value73) * 0.03125;
                float value74 = frac(abs(product29));
                float value75 = frac(abs(product30));
                float value76 = frac(abs(product31));
                int value77 = int((product30 >= -product30 ? value75 : -value75) * 32.0);
                int value78 = int((product31 >= -product31 ? value76 : -value76) * 32.0);
                int value79 = int((product29 >= -product29 ? value74 : -value74) * 32.0) * 1597334673;
                float3 product32 = (float3(uint3((value78 * -1496170881 ^ (value77 * -482951495 ^ value79))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum23 = value69.x - (product32.x + value71 + 0.5);
                float sum24 = value69.y - (product32.y + value72 + 0.5);
                float sum25 = value69.z - (product32.z + value73 + 0.5);

                value70 = min(value70, dot(float3(sum23, sum24, sum25), float3(sum23, sum24, sum25)));
                value73 += 1.0;
            }

            value72 += 1.0;
        }

        value71 += 1.0;
    }

    float sum26 = (1.0 - value70) * 0.125 + ((1.0 - value48) * 0.625 + (1.0 - value58) * 0.25);
    float value80 = 10000.0;
    float value81 = -1.0;

    [loop]
    while (!(1.0 < value81))
    {
        float value82 = -1.0;

        [loop]
        while (!(1.0 < value82))
        {
            float value83 = -1.0;

            [loop]
            while (!(1.0 < value83))
            {
                float product33 = (value36.x + value81) * 0.0625;
                float product34 = (value36.y + value82) * 0.0625;
                float product35 = (value36.z + value83) * 0.0625;
                float value84 = frac(abs(product33));
                float value85 = frac(abs(product34));
                float value86 = frac(abs(product35));
                int value87 = int((product34 >= -product34 ? value85 : -value85) * 16.0);
                int value88 = int((product35 >= -product35 ? value86 : -value86) * 16.0);
                int value89 = int((product33 >= -product33 ? value84 : -value84) * 16.0) * 1597334673;
                float3 product36 = (float3(uint3((value88 * -1496170881 ^ (value87 * -482951495 ^ value89))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum27 = value37.x - (product36.x + value81 + 0.5);
                float sum28 = value37.y - (product36.y + value82 + 0.5);
                float sum29 = value37.z - (product36.z + value83 + 0.5);

                value80 = min(value80, dot(float3(sum27, sum28, sum29), float3(sum27, sum28, sum29)));
                value83 += 1.0;
            }

            value82 += 1.0;
        }

        value81 += 1.0;
    }

    float sum30 = 1.0 - value80;
    float value90 = 10000.0;
    float value91 = -1.0;

    [loop]
    while (!(1.0 < value91))
    {
        float value92 = -1.0;

        [loop]
        while (!(1.0 < value92))
        {
            float value93 = -1.0;

            [loop]
            while (!(1.0 < value93))
            {
                float product37 = (value68.x + value91) * 0.03125;
                float product38 = (value68.y + value92) * 0.03125;
                float product39 = (value68.z + value93) * 0.03125;
                float value94 = frac(abs(product37));
                float value95 = frac(abs(product38));
                float value96 = frac(abs(product39));
                int value97 = int((product38 >= -product38 ? value95 : -value95) * 32.0);
                int value98 = int((product39 >= -product39 ? value96 : -value96) * 32.0);
                int value99 = int((product37 >= -product37 ? value94 : -value94) * 32.0) * 1597334673;
                float3 product40 = (float3(uint3((value98 * -1496170881 ^ (value97 * -482951495 ^ value99))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum31 = value69.x - (product40.x + value91 + 0.5);
                float sum32 = value69.y - (product40.y + value92 + 0.5);
                float sum33 = value69.z - (product40.z + value93 + 0.5);

                value93 += 1.0;
                value90 = min(dot(float3(sum31, sum32, sum33), float3(sum31, sum32, sum33)), value90);
            }

            value92 += 1.0;
        }

        value91 += 1.0;
    }

    float sum34 = 1.0 - value90;
    float value100 = 10000.0;
    float value101 = -1.0;

    [loop]
    while (!(1.0 < value101))
    {
        float value102 = -1.0;

        [loop]
        while (!(1.0 < value102))
        {
            float value103 = -1.0;

            [loop]
            while (!(1.0 < value103))
            {
                float product41 = (value.x + value101) * 0.015625;
                float product42 = (value.y + value102) * 0.015625;
                float product43 = (value.z + value103) * 0.015625;
                float value104 = frac(abs(product41));
                float value105 = frac(abs(product42));
                float value106 = frac(abs(product43));
                int value107 = int((product42 >= -product42 ? value105 : -value105) * 64.0);
                int value108 = int((product43 >= -product43 ? value106 : -value106) * 64.0);
                int value109 = int((product41 >= -product41 ? value104 : -value104) * 64.0) * 1597334673;
                float3 product44 = (float3(uint3((value108 * -1496170881 ^ (value107 * -482951495 ^ value109))
                    * int3(1597334673, -482951495, -1496170881))) * 4.656613e-10 - 1.0) * 0.5;
                float sum35 = product44.x + value101 + 0.5;
                float sum36 = product44.y + value102 + 0.5;
                float sum37 = product44.z + value103 + 0.5;

                value100 = min(value100, dot(float3(-sum35, -sum36, -sum37), float3(-sum35, -sum36, -sum37)));
                value103 += 1.0;
            }

            value102 += 1.0;
        }

        value101 += 1.0;
    }

    float blended1 = lerp(sum16, 1.0, abs(((value1 - 1.0) * 0.5 + 1.0) * 2.0 - 1.0));
    float sum38 = ((1.0 - value100) * 0.125 + (sum30 * 0.625 + sum34 * 0.25)) * 0.25
        + dot(float2(sum16, sum26), float2(0.625, 0.125)) - 1.0;

    g_noise3DTexture[dispatchThreadID] = float4(blended1, sum16, sum26, (blended1 - sum38) / (1.0 - sum38));
}

technique Generate3DNoiseTexture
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
        ComputeShader = compile cs_5_0 fxo_entry0();
    }
}

