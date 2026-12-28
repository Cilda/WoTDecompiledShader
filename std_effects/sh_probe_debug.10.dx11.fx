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
float4 g_probePosition;
bool g_diffuse;
float4 g_nearFarPlane;

// --- selection variables ($Selection) ---
shared selection bool g_reverseDepthEnable : ReverseDepthEnabled = false : [true, false];
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection TexFilterType g_mipFilter : MipFilter = LINEAR : [LINEAR, POINT, NONE];
shared selection TexFilterType g_minMagFilter : MinMagFilter = LINEAR : [ANISOTROPIC, LINEAR, POINT];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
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
shared TextureCube g_PMREM : PMREM;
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
Texture2D g_hardwareDepthMap;

SamplerState g_PMREMSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
SamplerState g_SH3DSml_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_EnvBRDFLutSampler = sampler_state
{
    Texture = g_EnvBRDFLut;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_hardwareDepthMapPOINTSampler = sampler_state
{
    Texture = g_hardwareDepthMap;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float3 texcoord1 : TEXCOORD1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_2
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy * 0.5 + float2(-0.5, 0.5), 0.0, 1.0);
    output.texcoord0 = 0.0;
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = float4(((tex2Dlod(g_hardwareDepthMapPOINTSampler, float4(input.texcoord1, 0.0, 0.0)).x
        - g_nearFarPlane.x) / (g_nearFarPlane.y - g_nearFarPlane.x)).xxx, 1.0);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    float dotProduct = dot(float2(input.position0.y, g_probePosition.y), float2(1.0, 1.0));
    float dotProduct1 = dot(float2(input.position0.x, g_probePosition.x), float2(1.0, 1.0));
    float dotProduct2 = dot(float2(input.position0.z, g_probePosition.z), float2(1.0, 1.0));

    output.sv_position0 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = normalize(float3(dotProduct1 - g_probePosition.x, dotProduct - g_probePosition.y, dotProduct2
        - g_probePosition.z));
    output.texcoord1 = float3(dotProduct1, dotProduct, dotProduct2);

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float value = rsqrt(dot(input.texcoord0, input.texcoord0));
    float3 direction = normalize(input.texcoord0);
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord1);
    float4 value2 = g_diffuse ? float4(0.0, 1.0, 1.0, -0.0) : float4(1.0, 0.0, 0.99601597, -1.0);
    float value5 = max(value2.y * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0);
    float blended, dotProduct, dotProduct4, dotProduct5, sum1, dotProduct1, dotProduct2, sum3, sum2, blended4;
    float2 sum;
    float4 shGrid3DSample;

    if (ShGridQuality != 3)
    {
        sum = input.texcoord1.xz * g_shGridSize.zw - g_shGridSize.xy;

        bool2 condition = sum < 0.0;
        bool condition1 = condition.y || condition.x;
        bool2 condition2 = 1.0 < sum;

        shGrid3DSample = g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum, 0.8125), 0.0);
        blended = lerp(saturate((input.texcoord1.y - shGrid3DSample.w) * g_shGridFade), 1.0, condition2.y
            || condition2.x || condition1 ? 1.0 : 0.0);

        float4 shGrid3DSample1 = g_shGrid3D.SampleLevel(g_SH3DSml_shared,
            float3(sum, ShGridQuality <= 1 ? 0.3125 : 0.9375), 0.0);

        dotProduct4 = dot(-direction1.yzx, direction.yzx);
        dotProduct5 = dot(direction1.yzx, direction.yzx);

        if (ShGridQuality <= 1)
        {
            float4 blended1 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum, 0.0625), 0.0), g_sh9[0],
                blended);
            float4 blended2 = lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum, 0.1875), 0.0), g_sh9[1],
                blended);
            float4 blended3 = lerp(shGrid3DSample1, g_sh9[2], blended);

            sum1 = dot(blended1.yzw, direction.yzx) + blended1.x;
            sum2 = dot(blended2.yzw, direction.yzx) + blended2.x;
            sum3 = dot(blended3.yzw, direction.yzx) + blended3.x;
            dotProduct = dot(g_sh9[0], float4(1.0, direction.yzx));
            dotProduct1 = dot(g_sh9[1], float4(1.0, direction.yzx));
            dotProduct2 = dot(g_sh9[2], float4(1.0, direction.yzx));
        }
        else
        {
            blended4 = lerp(dot(shGrid3DSample1, float4(1.0, direction.yzx)), 1.0, blended);
        }
    }

    float sum5, dotProduct3, sum6, sum7;
    float3 product1;
    float4 product;

    if (ShGridQuality == 0 || ShGridQuality == 3)
    {
        product = direction.yzzx * direction.xyzz;

        float sum4 = direction.x * direction.x - direction.y * direction.y;
        float3 product2 = g_sh9[6].xyz * sum4;

        sum5 = product2.x + dot(g_sh9[3], product);
        sum6 = product2.y + dot(g_sh9[4], product);
        sum7 = product2.z + dot(g_sh9[5], product);

        if (ShGridQuality == 0)
        {
            product1 = lerp(shGrid3DSample.xyz, g_sh9[6].xyz, blended) * sum4;
            dotProduct += sum5;
            dotProduct1 += sum6;
            dotProduct2 += sum7;
        }
        else
        {
            dotProduct3 = dot(-direction1, direction);
            dotProduct5 = dot(direction1, direction);
        }
    }

    float value1;

    if (ShGridQuality != 3)
    {
        value1 = dotProduct4 * 2.0;
    }
    else
    {
        value1 = dotProduct3 * 2.0;
    }

    float value3 = abs(dotProduct5) * 2.0;
    float value4 = min(value3, 1.0);

    if (ShGridQuality == 0)
    {
        sum1 += product1.x + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum, 0.4375), 0.0), g_sh9[3],
            blended), product);
    }
    else if (ShGridQuality == 2)
    {
        sum1 = dot(g_sh9[0].yzw, direction.yzx) + g_sh9[0].x;
    }
    else if (ShGridQuality == 3)
    {
        sum1 = sum5 + (dot(g_sh9[0].wyz, direction) + g_sh9[0].x);
    }

    float value6 = max(sum1, 0.0001);

    if (ShGridQuality == 2)
    {
        value6 *= blended4;
    }

    float product3 = value6 * g_sunLight.m_ambientTint.x;

    if (ShGridQuality == 0)
    {
        sum3 += product1.z + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum, 0.6875), 0.0), g_sh9[5],
            blended), product);
    }
    else if (ShGridQuality == 2)
    {
        sum3 = dot(g_sh9[2].yzw, direction.yzx) + g_sh9[2].x;
    }
    else if (ShGridQuality == 3)
    {
        sum3 = sum7 + (dot(g_sh9[2].wyz, direction) + g_sh9[2].x);
    }

    float value7 = max(sum3, 0.0001);

    if (ShGridQuality == 2)
    {
        value7 *= blended4;
    }

    float product4 = value7 * g_sunLight.m_ambientTint.z;

    if (ShGridQuality == 0)
    {
        sum2 += product1.y + dot(lerp(g_shGrid3D.SampleLevel(g_SH3DSml_shared, float3(sum, 0.5625), 0.0), g_sh9[4],
            blended), product);
    }
    else if (ShGridQuality == 2)
    {
        sum2 = dot(g_sh9[1].yzw, direction.yzx) + g_sh9[1].x;
    }
    else if (ShGridQuality == 3)
    {
        sum2 = sum6 + (dot(g_sh9[1].wyz, direction) + g_sh9[1].x);
    }

    float value9 = max(sum2, 0.0001);

    if (ShGridQuality == 2)
    {
        value9 *= blended4;
    }

    float product5 = value9 * g_sunLight.m_ambientTint.y;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, value2.x
        * (direction * -value1 - direction1 - input.texcoord0 * value) + direction, (value4 * 0.5 + 0.5) * value5);
    float3 product6 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz);
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(value2.y, abs(dotProduct5)), 0.0, 0.0));
    float blended5 = lerp(envBRDFLutSample.y, envBRDFLutSample.x, value2.x);
    float factor = saturate(value2.w + envBRDFLutSample.z);
    float value8;

    if (ShGridQuality <= 1)
    {
        blended4 = min(value6 / max(dotProduct, 0.0001), 1.0);
        value8 = min(value7 / max(dotProduct2, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value8 = blended4;
    }

    float value10;

    if (ShGridQuality <= 1)
    {
        value10 = min(value9 / max(dotProduct1, 0.0001), 1.0);
    }
    else if (ShGridQuality == 2)
    {
        value10 = blended4;
    }

    float value11;

    if (ShGridQuality != 3)
    {
        value11 = product6.x * blended4;
    }
    else
    {
        value11 = product6.x;
    }

    float value12;

    if (ShGridQuality != 3)
    {
        value12 = product6.z * value8;
    }
    else
    {
        value12 = product6.z;
    }

    float value13;

    if (ShGridQuality != 3)
    {
        value13 = product6.y * value10;
    }
    else
    {
        value13 = product6.y;
    }

    float product7 = value13 * value2.z;
    float product8 = value11 * value2.z * blended5 * value2.x * 0.125;
    float product9 = value12 * value2.z * blended5 * value2.x;

    output.sv_target0 = float4(product3 * factor + product8, product5 * factor + product7 * blended5 * value2.x
        * 0.125, product4 * factor + product9 * 0.125, 1.0);

    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_2 input)
{
    VS_OUTPUT_1 output;
    float dotProduct = dot(float2(input.position0.y, input.texcoord4.y), float2(0.4, 1.0));
    float dotProduct1 = dot(float2(input.position0.x, input.texcoord4.x), float2(0.4, 1.0));
    float dotProduct2 = dot(float2(input.position0.z, input.texcoord4.z), float2(0.4, 1.0));

    output.sv_position0 = mul(float4(float3(dotProduct1, dotProduct, dotProduct2), 1.0), g_jitteredViewProjMat);
    output.texcoord0 = normalize(float3(dotProduct1 - input.texcoord4.x, dotProduct - input.texcoord4.y, dotProduct2
        - input.texcoord4.z));
    output.texcoord1 = float3(dotProduct1, dotProduct, dotProduct2);

    return output;
}

VS_OUTPUT fxo_entry5(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = lerp(g_nearFarPlane.x, g_nearFarPlane.y,
        tex2Dlod(g_hardwareDepthMapPOINTSampler,
        float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, 0.0)).x);

    return output;
}

technique DEBUG_DEPTH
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

technique GlobalProbeDebug
{
    pass Main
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
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3(g_shGridQuality);
    }
}

technique ProbeDebug
{
    pass Main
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
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry3(g_shGridQuality);
    }
}

technique UNPACK_DEPTH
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
        VertexShader = compile vs_4_0 fxo_entry5();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

