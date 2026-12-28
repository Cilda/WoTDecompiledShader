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
float g_resolution = 1024.0;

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
selection int g_ps_method = 0 : [0, 1, 2, 3, 4];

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
texture2D g_texture;

sampler g_samplerSampler = sampler_state
{
    Texture = g_texture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = NONE;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float value = frac(sin(dot(input.texcoord0, float2(12.9898, 78.233))) * 43758.547);
    float value1 = frac(sin(dot(input.texcoord0.yx, float2(12.9898, 78.233))) * 43758.547);
    float dotProduct = dot(-input.texcoord0, float2(12.9898, 78.233));

    output.sv_target0 = float4(value, value1, frac(sin(dotProduct) * 43758.547),
        frac(sin(dot(-input.texcoord0.yx, float2(12.9898, 78.233))) * 43758.547));

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input, uniform int Ps_method)
{
    PS_OUTPUT output;
    float value3, value5, value6, value9, value10, value12, value13, value16, value17, value19, value20, value21,
        value22, sum33, value23, sum2, product3;
    float2 value, product, sum, sum1, product2, sum8, sum12, sum16, sum21, sum25, sum29, product4;
    float3 ratio, ratio1;

    if (Ps_method == 4)
    {
        value = frac(input.sv_position0.xy * g_resolution * 0.0625);
        product = value * 16.0;
        ratio = (product.xyx + float3(1.0, 0.0, 2.0)) * 16.0 / g_resolution;
        ratio1 = (product.xxy + float3(3.0, 0.0, 1.0)) * 16.0 / g_resolution;
    }
    else
    {
        if (Ps_method == 0)
        {
            sum = frac(input.sv_position0.xy * 0.0078125) * 128.0 + float2(-64.34062, -72.46562);
        }

        float sum6;

        if (Ps_method <= 1)
        {
            sum2 = input.sv_position0.y + 0.0;

            if (Ps_method == 0)
            {
                sum6 = frac(sum2 * 0.0078125) * 128.0 - 72.46562;
                product3 = sum6 * sum6;
            }
        }

        if (Ps_method == 0 || Ps_method == 2)
        {
            sum1 = input.sv_position0.x + float2(0.001, 0.002);
            sum8 = input.sv_position0.x + float2(0.003, 0.004);
            sum12 = input.sv_position0.x + float2(0.0050000004, 0.006);
            sum16 = input.sv_position0.x + float2(0.007, 0.008);
            sum21 = input.sv_position0.x + float2(0.009000001, 0.010000001);
            sum25 = input.sv_position0.x + float2(0.011000001, 0.012);
            sum29 = input.sv_position0.x + float2(0.013, 0.014);
            sum33 = input.sv_position0.x + 0.015000001;

            if (Ps_method == 0)
            {
                float2 sum5 = frac(sum1 * 0.0078125) * 128.0 - 64.34062;

                product2 = sum5 * sum5;
                product4 = sum6 * sum5;
                value3 = frac(dot(float3(product2.y, product3, product4.y), float3(20.390625, 60.703125, 2.4281209)));

                float2 sum11 = frac(sum8 * 0.0078125) * 128.0 - 64.34062;
                float2 product5 = sum11 * sum11;
                float2 product6 = sum6 * sum11;

                value5 = frac(dot(float3(product5.y, product3, product6.y), float3(20.390625, 60.703125, 2.4281209)));
                value6 = frac(dot(float3(product5.x, product3, product6.x), float3(20.390625, 60.703125, 2.4281209)));

                float2 sum15 = frac(sum12 * 0.0078125) * 128.0 - 64.34062;
                float2 product7 = sum15 * sum15;
                float2 product8 = sum6 * sum15;

                value9 = frac(dot(float3(product7.y, product3, product8.y), float3(20.390625, 60.703125, 2.4281209)));
                value10 = frac(dot(float3(product7.x, product3, product8.x), float3(20.390625, 60.703125, 2.4281209)));

                float2 sum19 = frac(sum16 * 0.0078125) * 128.0 - 64.34062;
                float2 product9 = sum19 * sum19;
                float2 product10 = sum6 * sum19;

                value12 = frac(dot(float3(product9.y, product3, product10.y), float3(20.390625, 60.703125, 2.4281209)));
                value13 = frac(dot(float3(product9.x, product3, product10.x), float3(20.390625, 60.703125, 2.4281209)));

                float2 sum24 = frac(sum21 * 0.0078125) * 128.0 - 64.34062;
                float2 product11 = sum24 * sum24;
                float2 product12 = sum6 * sum24;

                value16 = frac(dot(float3(product11.y, product3, product12.y),
                    float3(20.390625, 60.703125, 2.4281209)));
                value17 = frac(dot(float3(product11.x, product3, product12.x),
                    float3(20.390625, 60.703125, 2.4281209)));

                float2 sum28 = frac(sum25 * 0.0078125) * 128.0 - 64.34062;
                float2 product13 = sum28 * sum28;
                float2 product14 = sum6 * sum28;

                value19 = frac(dot(float3(product13.y, product3, product14.y),
                    float3(20.390625, 60.703125, 2.4281209)));
                value20 = frac(dot(float3(product13.x, product3, product14.x),
                    float3(20.390625, 60.703125, 2.4281209)));

                float2 sum32 = frac(sum29 * 0.0078125) * 128.0 - 64.34062;
                float2 product15 = sum32 * sum32;
                float2 product16 = sum6 * sum32;

                value21 = frac(dot(float3(product15.y, product3, product16.y),
                    float3(20.390625, 60.703125, 2.4281209)));
                value22 = frac(dot(float3(product15.x, product3, product16.x),
                    float3(20.390625, 60.703125, 2.4281209)));

                float sum34 = frac(sum33 * 0.0078125) * 128.0 - 64.34062;

                value23 = frac(dot(float3(sum34 * sum34, product3, sum6 * sum34),
                    float3(20.390625, 60.703125, 2.4281209)));
            }
        }
        else if (Ps_method == 1)
        {
            sum1 = input.sv_position0.x + float2(0.0001, 0.0002);
        }
    }

    if (Ps_method == 4)
    {
        sum1 = ratio.xz;
    }
    else if (Ps_method == 1)
    {
        sum8 = input.sv_position0.x + float2(0.00029999999, 0.0004);
    }

    if (Ps_method == 4)
    {
        sum8 = ratio1.xy;
    }
    else if (Ps_method == 1)
    {
        sum12 = input.sv_position0.x + float2(0.00049999997, 0.00059999997);
    }

    if (Ps_method == 4)
    {
        sum12 = ratio.xz;
    }
    else if (Ps_method == 1)
    {
        sum16 = input.sv_position0.x + float2(0.0007, 0.0008);
    }

    if (Ps_method == 4)
    {
        sum16 = ratio1.xy;
    }
    else if (Ps_method == 1)
    {
        sum21 = input.sv_position0.x + float2(0.0009, 0.0009999999);
    }

    if (Ps_method == 4)
    {
        sum21 = ratio.xz;
    }
    else if (Ps_method == 1)
    {
        sum25 = input.sv_position0.x + float2(0.0011, 0.0011999999);
    }

    if (Ps_method == 4)
    {
        sum25 = ratio1.xy;
    }
    else if (Ps_method == 1)
    {
        sum29 = input.sv_position0.x + float2(0.0013, 0.0014);
    }

    if (Ps_method == 4)
    {
        sum29 = ratio.xz;
    }
    else if (Ps_method == 1)
    {
        sum33 = input.sv_position0.x + 0.0015;
    }

    float2 value1;

    if (Ps_method == 4)
    {
        sum33 = ratio1.x;
    }
    else
    {
        value1 = input.sv_position0.xy;
    }

    if (Ps_method == 4)
    {
        value1 = value * 256.0 / g_resolution;
    }

    float4 textureSample = tex2D(g_samplerSampler, value1);

    if (Ps_method == 0 || Ps_method == 3)
    {
        output.sv_target0.yzw = textureSample.yzw * 0.99;
    }
    else
    {
        output.sv_target0.yzw = 0.0;
    }

    float product1, sum20;

    if (Ps_method == 0 || Ps_method == 2 || Ps_method == 3)
    {
        product1 = textureSample.x * (Ps_method == 2 ? 0.001 : 0.99);

        if (Ps_method == 0)
        {
            float sum7 = frac(dot(float3(product2.x, product3, product4.x), float3(20.390625, 60.703125, 2.4281209)))
                + (product1 + frac(dot(sum.xyy * sum.xyx, float3(20.390625, 60.703125, 2.4281209))));

            sum20 = value12 + (value13 + (value9 + (value10 + (value5 + (value6 + (value3 + sum7))))));
        }
        else if (Ps_method == 2)
        {
            sum2 = product1 + input.sv_position0.y;
        }
    }
    else if (Ps_method == 4)
    {
        sum2 = ratio.y;
    }

    if (Ps_method == 1 || Ps_method == 2 || Ps_method == 4)
    {
        float sum3 = textureSample.x + tex2D(g_samplerSampler, float2(sum1.x, sum2)).x;
        float value2;

        if (Ps_method == 2)
        {
            value2 = sum3 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value2 = sum2;
        }

        float sum4 = tex2D(g_samplerSampler, float2(sum1.y, value2)).x + sum3;
        float value4;

        if (Ps_method == 2)
        {
            value4 = sum4 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value4 = sum2;
        }

        float sum9 = sum4 + tex2D(g_samplerSampler, float2(sum8.x, value4)).x;

        if (Ps_method == 2)
        {
            sum2 = sum9 * 0.001 + input.sv_position0.y;
        }
        else if (Ps_method == 4)
        {
            sum2 = ratio1.z;
        }

        float sum10 = tex2D(g_samplerSampler, float2(sum8.y, sum2)).x + sum9;
        float value7;

        if (Ps_method == 2)
        {
            value7 = sum10 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value7 = sum2;
        }

        float sum13 = sum10 + tex2D(g_samplerSampler, float2(sum12.x, value7)).x;
        float value8;

        if (Ps_method == 2)
        {
            value8 = sum13 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value8 = sum2;
        }

        float sum14 = tex2D(g_samplerSampler, float2(sum12.y, value8)).x + sum13;
        float value11;

        if (Ps_method == 2)
        {
            value11 = sum14 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value11 = sum2;
        }

        float sum17 = sum14 + tex2D(g_samplerSampler, float2(sum16.x, value11)).x;

        if (Ps_method == 2)
        {
            sum2 = sum17 * 0.001 + input.sv_position0.y;
        }
        else if (Ps_method == 4)
        {
            sum2 = (product.y + 2.0) * 16.0 / g_resolution;
        }

        float sum18 = tex2D(g_samplerSampler, float2(sum16.y, sum2)).x + sum17;
        float value14;

        if (Ps_method == 2)
        {
            value14 = sum18 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value14 = sum2;
        }

        float sum22 = sum18 + tex2D(g_samplerSampler, float2(sum21.x, value14)).x;
        float value15;

        if (Ps_method == 2)
        {
            value15 = sum22 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value15 = sum2;
        }

        float sum23 = tex2D(g_samplerSampler, float2(sum21.y, value15)).x + sum22;
        float value18;

        if (Ps_method == 2)
        {
            value18 = sum23 * 0.001 + input.sv_position0.y;
        }
        else
        {
            value18 = sum2;
        }

        float sum26 = sum23 + tex2D(g_samplerSampler, float2(sum25.x, value18)).x;

        if (Ps_method == 2)
        {
            sum2 = sum26 * 0.001 + input.sv_position0.y;
        }
        else if (Ps_method == 4)
        {
            sum2 = (product.y + 3.0) * 16.0 / g_resolution;
        }

        float sum27 = tex2D(g_samplerSampler, float2(sum25.y, sum2)).x + sum26;

        if (Ps_method == 2)
        {
            sum2 = sum27 * 0.001 + input.sv_position0.y;
        }

        float sum30 = sum27 + tex2D(g_samplerSampler, float2(sum29.x, sum2)).x;

        if (Ps_method == 2)
        {
            sum2 = sum30 * 0.001 + input.sv_position0.y;
        }

        float sum31 = tex2D(g_samplerSampler, float2(sum29.y, sum2)).x + sum30;

        if (Ps_method == 2)
        {
            sum2 = sum31 * 0.001 + input.sv_position0.y;
        }

        output.sv_target0.x = sum31 + tex2D(g_samplerSampler, float2(sum33, sum2)).x;
    }
    else if (Ps_method == 0)
    {
        output.sv_target0.x = value23 + (value21 + (value22 + (value19 + (value20 + (value16 + (value17 + sum20))))));
    }
    else
    {
        output.sv_target0.x = product1;
    }

    return output;
}

technique GenRandTex
{
    pass P0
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique PixelShaderUnit
{
    pass P0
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
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_ps_method);
    }
}

