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
int g_blendMode;
float g_backBufferWidth;
float g_backBufferHeight;
float g_billboardDepth;
float g_billboardThickness;
float4 g_gfViewRect;
float4 g_spriteRect;
float4x4 g_transform;
float4x4 g_prevOffsetMatrix;
float4x4 g_offsetMatrix;
float4 g_spriteUVScaleOffset;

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
Texture2D g_deviceDepthMap;
Texture2D g_spriteStatic;
Texture2D g_backBufferStatic;
Texture2D g_maskStatic;
RWTexture2D<uint> g_blendBuffer;
RWTexture2D g_mask;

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
SamplerState SS_FILTER_POINT_ADDRESS_CLAMP_shared {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_backBufferStaticSampler = sampler_state
{
    Texture = g_backBufferStatic;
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

sampler g_deviceDepthMapSampler = sampler_state
{
    Texture = g_deviceDepthMap;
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

sampler g_spriteStaticSampler_1 = sampler_state
{
    Texture = g_spriteStatic;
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

sampler g_spriteStaticSampler = sampler_state
{
    Texture = g_spriteStatic;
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
    float2 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct VS_OUTPUT_2
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float2 texcoord3 : TEXCOORD3;
};

struct VS_INPUT
{
    uint sv_vertexid0 : SV_VertexID0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

static const float2 fxo_table0_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float value = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float2 sum = g_gfViewRect.zw + g_gfViewRect.xy;
    bool condition = input.sv_vertexid0 != 0u;
    float2 product = value * sum;
    float4 value1 = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float2 product1 = value1.x * g_gfViewRect.xy;
    float2 product2 = value1.y * g_gfViewRect.xy;
    float2 product3 = value1.z * sum;
    float sum1 = product3.y + (product2.y + (product1.y + (product.y + (condition ? 0.0 : sum.y))));
    float sum2 = value1.w * sum.x
        + (product3.x + (product2.x + (product1.x + (product.x + (condition ? 0.0 : g_gfViewRect.x)))));
    float sum3 = value1.w + (value1.z + (value1.y + (value1.x + (value + (condition ? 0.0 : 1.0)))));
    float ratio = 2.0 / g_backBufferHeight;
    float ratio1 = 2.0 / g_backBufferWidth;

    output.sv_position0 = float4(dot(float2(sum2, sum3), float2(ratio1, -(g_backBufferWidth * 0.5) * ratio1)),
        dot(float2(value1.w * g_gfViewRect.y + sum1, sum3), float2(-ratio, g_backBufferHeight * ratio * 0.5)), 0.0,
        1.0);
    output.texcoord0 = fxo_table0_0[input.sv_vertexid0];

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = saturate(tex2Dlod(g_spriteStaticSampler_1, float4(input.texcoord0, 0.0, 0.0)));

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;

    output.sv_target0 = tex2D(g_backBufferStaticSampler, input.texcoord1);

    return output;
}

static const float2 fxo_table4_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT_2 fxo_entry4(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float value = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float2 sum = g_spriteRect.zw + g_spriteRect.xy;
    bool condition = input.sv_vertexid0 != 0u;
    float2 product = value * sum;
    float4 value1 = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float2 product1 = value1.x * g_spriteRect.xy;
    float2 product2 = value1.y * g_spriteRect.xy;
    float2 product3 = value1.z * sum;
    float sum1 = value1.w * sum.x
        + (product3.x + (product2.x + (product1.x + (product.x + (condition ? 0.0 : g_spriteRect.x)))));
    float sum2 = value1.w * g_spriteRect.y
        + (product3.y + (product2.y + (product1.y + (product.y + (condition ? 0.0 : sum.y)))));
    float sum3 = value1.w + (value1.z + (value1.y + (value1.x + (value + (condition ? 0.0 : 1.0)))));
    float dotProduct = dot(float3(sum1, sum2, sum3), float3(-g_transform[0].z, -g_transform[1].z, -g_transform[3].z));
    float dotProduct1 = dot(float3(sum1, sum2, sum3), float3(g_transform[0].w, g_transform[1].w, g_transform[3].w));
    float2 ratio = 2.0 / g_gfViewRect.zw;
    float product4 = ratio.x * -(0.5 * g_gfViewRect.z);
    float product5 = ratio.y * g_gfViewRect.w * 0.5;
    float dotProduct2 = dot(g_transform[0].xw, float2(ratio.x, product4));
    float ratio1 = 2.0 / g_backBufferHeight;
    float ratio2 = 2.0 / g_backBufferWidth;
    float product6 = -(g_backBufferWidth * 0.5) * ratio2;
    float product7 = g_backBufferHeight * ratio1 * 0.5;
    float dotProduct3 = dot(float3(sum1, sum2, sum3),
        float3(dot(float2(dot(g_transform[0].xw, float2(1.0, g_gfViewRect.x)), g_transform[0].w),
        float2(ratio2, product6)),
        dot(float2(dot(g_transform[1].xw, float2(1.0, g_gfViewRect.x)), g_transform[1].w), float2(ratio2, product6)),
        dot(float2(dot(g_transform[3].xw, float2(1.0, g_gfViewRect.x)), g_transform[3].w), float2(ratio2, product6))));
    float dotProduct4 = dot(float3(sum1, sum2, sum3),
        float3(dot(float2(dot(g_transform[0].yw, float2(1.0, g_gfViewRect.y)), g_transform[0].w),
        float2(-ratio1, product7)),
        dot(float2(dot(g_transform[1].yw, float2(1.0, g_gfViewRect.y)), g_transform[1].w), float2(-ratio1, product7)),
        dot(float2(dot(g_transform[3].yw, float2(1.0, g_gfViewRect.y)), g_transform[3].w), float2(-ratio1, product7))));
    float sum4 = dotProduct3 + g_offsetMatrix[3].x;
    float sum5 = dotProduct4 + g_offsetMatrix[3].y;
    float sum6 = sum4 + g_prevOffsetMatrix[3].x;

    output.sv_position0 = float4(dot(float3(sum1, sum2, sum3),
        float3(dotProduct2, dot(g_transform[1].xw, float2(ratio.x, product4)),
        dot(g_transform[3].xw, float2(ratio.x, product4)))),
        dot(float3(sum1, sum2, sum3),
        float3(dot(g_transform[0].yw, float2(-ratio.y, product5)), dot(g_transform[1].yw, float2(-ratio.y, product5)),
        dot(g_transform[3].yw, float2(-ratio.y, product5)))), dotProduct, dotProduct1);
    output.texcoord0 = fxo_table4_0[input.sv_vertexid0];
    output.texcoord1 = float2((dotProduct3 + 1.0) * 0.5 * 1.0 + 0.0, 1.0 - (dotProduct4 + 1.0) * 0.5 * 1.0);
    output.texcoord2 = float2((sum4 + 1.0) * 0.5 * 1.0 + 0.0, 1.0 - (sum5 + 1.0) * 0.5 * 1.0);
    output.texcoord3 = float2((sum6 + 1.0) * 0.5 * 1.0 + 0.0, 1.0 - (sum5 + g_prevOffsetMatrix[3].y + 1.0) * 0.5 * 1.0);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float3 factor = saturate(g_backBufferStatic.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, input.texcoord1,
        0.0).xyz);
    float3 factor1 = saturate(g_spriteStatic.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, input.texcoord0,
        0.0).xyz);

    if (g_blendMode != 0)
    {
        if (g_blendMode == 1)
        {
            factor1 *= factor;
        }
        else if (g_blendMode == 2)
        {
            factor1 = 1.0 - (1.0 - factor) * (1.0 - factor1);
        }
        else if (g_blendMode == 3)
        {
            float3 sum = 1.0 - factor;
            float3 product = factor * factor1;

            factor1 = 0.5 < factor ? 1.0 - sum * 2.0 * (1.0 - factor1) : product * 2.0;
        }
        else if (g_blendMode == 4)
        {
            factor1 = min(factor, factor1);
        }
        else if (g_blendMode == 5)
        {
            factor1 = max(factor, factor1);
        }
        else if (g_blendMode == 6)
        {
            factor1 = min(factor / (1.0 - factor1), 1.0);
        }
        else if (g_blendMode == 7)
        {
            factor1 = max(1.0 - (1.0 - factor) / factor1, 0.0);
        }
        else if (g_blendMode == 8)
        {
            float3 product1 = factor * factor1;

            factor1 = 0.5 < factor1 ? 1.0 - (1.0 - factor) * (1.0 - (factor1 - 0.5) * 2.0) : product1 * 2.0;
        }
        else if (g_blendMode == 9)
        {
            float3 sum1 = 1.0 - factor;

            factor1 = factor * sum1 * factor1 + factor * (1.0 - sum1 * (1.0 - factor1));
        }
        else if (g_blendMode == 10)
        {
            factor1 = abs(factor - factor1);
        }
        else if (g_blendMode == 11)
        {
            factor1 = factor + factor1 - factor * factor1 * 2.0;
        }
        else if (g_blendMode == 12)
        {
            float sum2 = max(max(factor.z, factor.y), factor.x) - min(factor.x, min(factor.z, factor.y));
            bool2 condition = factor1.yz >= factor1.x;
            float value8, value7, value6;

            if (condition.y && condition.x)
            {
                bool condition1 = factor1.z >= factor1.y;
                bool2 condition2 = factor1.x < factor1.yz;
                float2 sum3 = factor1.yz - factor1.x;
                float2 value1 = condition2 ? sum2 : 0.0;
                float2 value = condition2 ? sum2 * sum3.yx / sum3 : 0.0;

                value8 = condition1 ? value1.y : value.x;
                value7 = condition1 ? value.y : value1.x;
                value6 = condition1 ? 0.0 : 0.0;
            }
            else
            {
                bool2 condition3 = factor1.xz >= factor1.y;

                if (condition3.y && condition3.x)
                {
                    bool2 condition4 = factor1.y < factor1.xz;
                    float2 sum4 = factor1.xz - factor1.y;
                    float2 value3 = condition4 ? sum2 : 0.0;
                    float2 value2 = condition4 ? sum2 * sum4.yx / sum4 : 0.0;

                    value7 = 0.0;
                    value8 = condition.y ? value3.y : value2.x;
                    value6 = condition.y ? value2.y : value3.x;
                }
                else
                {
                    bool2 condition5 = factor1.z < factor1.xy;
                    float2 sum5 = factor1.xy - factor1.z;
                    float2 value5 = condition5 ? sum2 : 0.0;
                    float2 value4 = condition5 ? sum2 * sum5.yx / sum5 : 0.0;

                    value7 = condition.x ? value5.y : value4.x;
                    value8 = 0.0;
                    value6 = condition.x ? value4.y : value5.x;
                }
            }

            float sum6 = dot(factor, float3(0.3, 0.59, 0.11))
                - dot(float3(value6, value7, value8), float3(0.3, 0.59, 0.11));
            float sum7 = sum6 + value6;
            float sum8 = sum6 + value7;
            float sum9 = sum6 + value8;
            float dotProduct = dot(float3(sum7, sum8, sum9), float3(0.3, 0.59, 0.11));
            float value9 = min(min(sum9, sum8), sum7);
            float value10 = max(max(sum9, sum8), sum7);
            bool condition6 = value9 < 0.0;
            float ratio = dotProduct / (dotProduct - value9);
            float value11 = condition6 ? lerp(dotProduct, sum7, ratio) : sum7;
            float value12 = condition6 ? lerp(dotProduct, sum8, ratio) : sum8;
            float value13 = condition6 ? lerp(dotProduct, sum9, ratio) : sum9;
            bool condition7 = 1.0 < value10;
            float ratio1 = (1.0 - dotProduct) / (value10 - dotProduct);

            factor1 = float3(condition7 ? lerp(dotProduct, value11, ratio1) : value11, condition7
                ? lerp(dotProduct, value12, ratio1) : value12, condition7 ? lerp(dotProduct, value13, ratio1)
                : value13);
        }
        else if (g_blendMode == 13)
        {
            float sum10 = max(max(factor1.z, factor1.y), factor1.x) - min(min(factor1.z, factor1.y), factor1.x);
            bool2 condition8 = factor.yz >= factor.x;
            float value20, value21, value22;

            if (condition8.y && condition8.x)
            {
                bool condition9 = factor.z >= factor.y;
                bool2 condition10 = factor.x < factor.yz;
                float2 sum11 = factor.yz - factor.x;
                float2 value15 = condition10 ? sum10 : 0.0;
                float2 value14 = condition10 ? sum10 * sum11.yx / sum11 : 0.0;

                value20 = condition9 ? 0.0 : 0.0;
                value21 = condition9 ? value14.y : value15.x;
                value22 = condition9 ? value15.y : value14.x;
            }
            else
            {
                bool2 condition11 = factor.xz >= factor.y;

                if (condition11.y && condition11.x)
                {
                    bool2 condition12 = factor.y < factor.xz;
                    float2 sum12 = factor.xz - factor.y;
                    float2 value17 = condition12 ? sum10 : 0.0;
                    float2 value16 = condition12 ? sum10 * sum12.yx / sum12 : 0.0;

                    value21 = 0.0;
                    value22 = condition8.y ? value17.y : value16.x;
                    value20 = condition8.y ? value16.y : value17.x;
                }
                else
                {
                    bool2 condition13 = factor.z < factor.xy;
                    float2 sum13 = factor.xy - factor.z;
                    float2 value19 = condition13 ? sum10 : 0.0;
                    float2 value18 = condition13 ? sum10 * sum13.yx / sum13 : 0.0;

                    value21 = condition8.x ? value19.y : value18.x;
                    value22 = 0.0;
                    value20 = condition8.x ? value18.y : value19.x;
                }
            }

            float sum14 = dot(factor, float3(0.3, 0.59, 0.11))
                - dot(float3(value20, value21, value22), float3(0.3, 0.59, 0.11));
            float sum15 = sum14 + value20;
            float sum16 = sum14 + value21;
            float sum17 = sum14 + value22;
            float dotProduct1 = dot(float3(sum15, sum16, sum17), float3(0.3, 0.59, 0.11));
            float value23 = min(min(sum17, sum16), sum15);
            float value24 = max(max(sum17, sum16), sum15);
            bool condition14 = value23 < 0.0;
            float ratio2 = dotProduct1 / (dotProduct1 - value23);
            float value25 = condition14 ? lerp(dotProduct1, sum15, ratio2) : sum15;
            float value26 = condition14 ? lerp(dotProduct1, sum16, ratio2) : sum16;
            float value27 = condition14 ? lerp(dotProduct1, sum17, ratio2) : sum17;
            bool condition15 = 1.0 < value24;
            float ratio3 = (1.0 - dotProduct1) / (value24 - dotProduct1);

            factor1 = float3(condition15 ? lerp(dotProduct1, value25, ratio3) : value25, condition15
                ? lerp(dotProduct1, value26, ratio3) : value26, condition15 ? lerp(dotProduct1, value27, ratio3)
                : value27);
        }
        else if (g_blendMode == 14)
        {
            float3 sum18 = dot(factor, float3(0.3, 0.59, 0.11)) - dot(factor1, float3(0.3, 0.59, 0.11)) + factor1;
            float dotProduct2 = dot(sum18, float3(0.3, 0.59, 0.11));
            float value28 = min(min(sum18.z, sum18.y), sum18.x);
            float value29 = max(max(sum18.z, sum18.y), sum18.x);
            float3 value30 = value28 < 0.0 ? lerp(dotProduct2, sum18, dotProduct2 / (dotProduct2 - value28)) : sum18;

            factor1 = 1.0 < value29 ? lerp(dotProduct2, value30, (1.0 - dotProduct2) / (value29 - dotProduct2))
                : value30;
        }
        else if (g_blendMode == 15)
        {
            float3 sum19 = dot(factor1, float3(0.3, 0.59, 0.11)) - dot(factor, float3(0.3, 0.59, 0.11)) + factor;
            float dotProduct3 = dot(sum19, float3(0.3, 0.59, 0.11));
            float value31 = min(min(sum19.z, sum19.y), sum19.x);
            float value32 = max(max(sum19.z, sum19.y), sum19.x);
            float3 value33 = value31 < 0.0 ? lerp(dotProduct3, sum19, dotProduct3 / (dotProduct3 - value31)) : sum19;

            factor1 = 1.0 < value32 ? lerp(dotProduct3, value33, (1.0 - dotProduct3) / (value32 - dotProduct3))
                : value33;
        }
        else if (g_blendMode == 16)
        {
            factor1 += factor;
        }
    }

    output.sv_target0 = float4(factor1, 1.0);

    return output;
}

[numthreads(16, 16, 1)]
void fxo_entry6(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    int2 value = int2(g_gfViewRect.xy + g_spriteRect.xy) + int2(dispatchThreadID.xy);
    uint blendBufferValue = g_blendBuffer[uint2(value)].x;
    float product = float(blendBufferValue >> 24u) * 0.003921569;
    float2 value1 = float2(blendBufferValue >> uint2(8u, 16u) & 255u);
    float value2 = float(blendBufferValue & 255u);
    float2 product1 = value1 * 0.003921569;
    float product2 = value2 * 0.003921569;
    float4 factor = saturate(tex2Dlod(g_spriteStaticSampler,
        float4((float2(dispatchThreadID.xy) + 0.5) / g_spriteRect.zw * g_spriteUVScaleOffset.xy
        + g_spriteUVScaleOffset.zw, 0.0, 0.0)));
    float3 value3 = min(factor.xyz / max(factor.w, 1e-06), 1.0);

    if (g_blendMode != 0)
    {
        if (g_blendMode == 1)
        {
            value3 = float3(product2 * value3.x, product1 * value3.yz);
        }
        else if (g_blendMode == 2)
        {
            float3 sum = 1.0 - value3;

            value3 = float3(1.0 - (1.0 - value2 * 0.003921569) * sum.x, 1.0 - (1.0 - value1 * 0.003921569) * sum.yz);
        }
        else if (g_blendMode == 3)
        {
            bool condition = 0.5 < product2;
            bool2 condition1 = 0.5 < product1;
            float sum1 = 1.0 - value2 * 0.003921569;
            float2 sum2 = 1.0 - value1 * 0.003921569;
            float2 sum3 = sum2 * 2.0;
            float3 sum4 = 1.0 - value3;
            float sum5 = 1.0 - sum1 * 2.0 * sum4.x;

            value3 = float3(condition ? sum5 : value2 * value3.x * 0.007843138, condition1 ? 1.0 - sum3 * sum4.yz
                : value1 * value3.yz * 0.007843138);
        }
        else if (g_blendMode == 4)
        {
            value3 = float3(min(product2, value3.x), min(product1, value3.yz));
        }
        else if (g_blendMode == 5)
        {
            value3 = float3(max(product2, value3.x), max(product1, value3.yz));
        }
        else if (g_blendMode == 6)
        {
            float3 sum6 = 1.0 - value3;

            value3 = float3(min(product2 / sum6.x, 1.0), min(product1 / sum6.yz, 1.0));
        }
        else if (g_blendMode == 7)
        {
            float sum7 = 1.0 - value2 * 0.003921569;

            value3 = float3(max(1.0 - sum7 / value3.x, 0.0), max(1.0 - (1.0 - value1 * 0.003921569) / value3.yz, 0.0));
        }
        else if (g_blendMode == 8)
        {
            bool3 condition2 = 0.5 < value3;
            float sum8 = 1.0 - value2 * 0.003921569;
            float3 sum9 = 1.0 - (value3 - 0.5) * 2.0;
            float product3 = product2 * value3.x;
            float2 product4 = product1 * value3.yz;

            value3 = float3(condition2.x ? 1.0 - sum8 * sum9.x : product3 * 2.0, condition2.yz ? 1.0
                - (1.0 - value1 * 0.003921569) * sum9.yz : product4 * 2.0);
        }
        else if (g_blendMode == 9)
        {
            float sum10 = 1.0 - value2 * 0.003921569;
            float2 sum11 = 1.0 - value1 * 0.003921569;
            float product5 = product2 * sum10;
            float3 sum12 = 1.0 - value3;

            value3 = float3(product5 * value3.x + (1.0 - sum10 * sum12.x) * product2, product1 * sum11 * value3.yz
                + (1.0 - sum11 * sum12.yz) * product1);
        }
        else if (g_blendMode == 10)
        {
            value3 = float3(abs(value2 * 0.003921569 - value3.x), abs(value1 * 0.003921569 - value3.yz));
        }
        else if (g_blendMode == 11)
        {
            value3 = float3(value2 * 0.003921569 + value3.x - value2 * value3.x * 0.007843138, value1 * 0.003921569
                + value3.yz - value1 * value3.yz * 0.007843138);
        }
        else if (g_blendMode == 12)
        {
            float sum13 = max(max(product1.y, product1.x), product2) - min(min(product1.y, product1.x), product2);
            bool2 condition3 = value3.yz >= value3.x;
            float value10, value11, value12;

            if (condition3.y && condition3.x)
            {
                bool condition4 = value3.z >= value3.y;
                bool2 condition5 = value3.x < value3.yz;
                float2 sum14 = value3.yz - value3.x;
                float2 value5 = condition5 ? sum13 : 0.0;
                float2 value4 = condition5 ? sum13 * sum14.yx / sum14 : 0.0;

                value10 = condition4 ? 0.0 : 0.0;
                value11 = condition4 ? value4.y : value5.x;
                value12 = condition4 ? value5.y : value4.x;
            }
            else
            {
                bool2 condition6 = value3.xz >= value3.y;

                if (condition6.y && condition6.x)
                {
                    bool2 condition7 = value3.y < value3.xz;
                    float2 sum15 = value3.xz - value3.y;
                    float2 value7 = condition7 ? sum13 : 0.0;
                    float2 value6 = condition7 ? sum13 * sum15.yx / sum15 : 0.0;

                    value11 = 0.0;
                    value12 = condition3.y ? value7.y : value6.x;
                    value10 = condition3.y ? value6.y : value7.x;
                }
                else
                {
                    bool2 condition8 = value3.z < value3.xy;
                    float2 sum16 = value3.xy - value3.z;
                    float2 value9 = condition8 ? sum13 : 0.0;
                    float2 value8 = condition8 ? sum13 * sum16.yx / sum16 : 0.0;

                    value11 = condition3.x ? value9.y : value8.x;
                    value12 = 0.0;
                    value10 = condition3.x ? value8.y : value9.x;
                }
            }

            float sum17 = value1.y * 0.00043137258 + (value1.x * 0.0023137254 + value2 * 0.0011764707)
                - dot(float3(value10, value11, value12), float3(0.3, 0.59, 0.11));
            float sum18 = sum17 + value10;
            float sum19 = sum17 + value11;
            float sum20 = sum17 + value12;
            float dotProduct = dot(float3(sum18, sum19, sum20), float3(0.3, 0.59, 0.11));
            float value13 = min(sum18, min(sum20, sum19));
            float value14 = max(sum18, max(sum20, sum19));
            bool condition9 = value13 < 0.0;
            float ratio = dotProduct / (dotProduct - value13);
            float value15 = condition9 ? lerp(dotProduct, sum18, ratio) : sum18;
            float value16 = condition9 ? lerp(dotProduct, sum19, ratio) : sum19;
            float value17 = condition9 ? lerp(dotProduct, sum20, ratio) : sum20;
            bool condition10 = 1.0 < value14;
            float ratio1 = (1.0 - dotProduct) / (value14 - dotProduct);

            value3 = float3(condition10 ? lerp(dotProduct, value15, ratio1) : value15, condition10
                ? lerp(dotProduct, value16, ratio1) : value16, condition10 ? lerp(dotProduct, value17, ratio1)
                : value17);
        }
        else if (g_blendMode == 13)
        {
            float sum21 = max(max(value3.z, value3.y), value3.x) - min(min(value3.z, value3.y), value3.x);
            bool2 condition11 = product1 >= product2;
            float value20, value21, value22;

            if (condition11.y && condition11.x)
            {
                bool condition12 = product1.y >= product1.x;
                bool2 condition13 = product2 < product1;
                float2 sum22 = value1 * 0.003921569 - product2;
                float2 value19 = condition13 ? sum21 : 0.0;
                float2 value18 = condition13 ? sum21 * sum22.yx / sum22 : 0.0;

                value20 = condition12 ? 0.0 : 0.0;
                value21 = condition12 ? value18.y : value19.x;
                value22 = condition12 ? value19.y : value18.x;
            }
            else if (product1.y >= product1.x && product2 >= product1.x)
            {
                bool condition14 = product1.x < product1.y;
                bool condition15 = product1.x < product2;
                float sum23 = value2 * 0.003921569 - product1.x;
                float sum24 = value1.y * 0.003921569 - product1.x;

                value21 = 0.0;
                value22 = condition11.y ? (condition14 ? sum21 : 0.0) : condition15 ? sum21 * sum24 / sum23 : 0.0;
                value20 = condition11.y ? (condition14 ? sum21 * sum23 / sum24 : 0.0) : condition15 ? sum21 : 0.0;
            }
            else
            {
                bool condition16 = product1.y < product1.x;
                bool condition17 = product1.y < product2;
                float sum25 = value2 * 0.003921569 - product1.y;
                float sum26 = value1.x * 0.003921569 - product1.y;

                value21 = condition11.x ? (condition16 ? sum21 : 0.0) : condition17 ? sum21 * sum26 / sum25 : 0.0;
                value22 = 0.0;
                value20 = condition11.x ? (condition16 ? sum21 * sum25 / sum26 : 0.0) : condition17 ? sum21 : 0.0;
            }

            float sum27 = value1.y * 0.00043137258 + (value1.x * 0.0023137254 + value2 * 0.0011764707)
                - dot(float3(value20, value21, value22), float3(0.3, 0.59, 0.11));
            float sum28 = sum27 + value20;
            float sum29 = sum27 + value21;
            float sum30 = sum27 + value22;
            float dotProduct1 = dot(float3(sum28, sum29, sum30), float3(0.3, 0.59, 0.11));
            float value23 = min(sum28, min(sum30, sum29));
            float value24 = max(sum28, max(sum30, sum29));
            bool condition18 = value23 < 0.0;
            float ratio2 = dotProduct1 / (dotProduct1 - value23);
            float value25 = condition18 ? lerp(dotProduct1, sum28, ratio2) : sum28;
            float value26 = condition18 ? lerp(dotProduct1, sum29, ratio2) : sum29;
            float value27 = condition18 ? lerp(dotProduct1, sum30, ratio2) : sum30;
            bool condition19 = 1.0 < value24;
            float ratio3 = (1.0 - dotProduct1) / (value24 - dotProduct1);

            value3 = float3(condition19 ? lerp(dotProduct1, value25, ratio3) : value25, condition19
                ? lerp(dotProduct1, value26, ratio3) : value26, condition19 ? lerp(dotProduct1, value27, ratio3)
                : value27);
        }
        else if (g_blendMode == 14)
        {
            float3 sum31 = value1.y * 0.00043137258 + (value1.x * 0.0023137254 + value2 * 0.0011764707)
                - dot(value3, float3(0.3, 0.59, 0.11)) + value3;
            float dotProduct2 = dot(sum31, float3(0.3, 0.59, 0.11));
            float value28 = min(sum31.x, min(sum31.z, sum31.y));
            float value29 = max(sum31.x, max(sum31.z, sum31.y));
            float3 value30 = value28 < 0.0 ? lerp(dotProduct2, sum31, dotProduct2 / (dotProduct2 - value28)) : sum31;

            value3 = 1.0 < value29 ? lerp(dotProduct2, value30, (1.0 - dotProduct2) / (value29 - dotProduct2))
                : value30;
        }
        else if (g_blendMode == 15)
        {
            float sum32 = dot(value3, float3(0.3, 0.59, 0.11))
                - (value1.y * 0.00043137258 + (value1.x * 0.0023137254 + value2 * 0.0011764707));
            float sum33 = value2 * 0.003921569 + sum32;
            float2 sum34 = value1 * 0.003921569 + sum32;
            float dotProduct3 = dot(float3(sum33, sum34), float3(0.3, 0.59, 0.11));
            float value31 = min(sum33, min(sum34.y, sum34.x));
            float value32 = max(sum33, max(sum34.y, sum34.x));
            bool condition20 = value31 < 0.0;
            float ratio4 = dotProduct3 / (dotProduct3 - value31);
            float value33 = condition20 ? lerp(dotProduct3, sum33, ratio4) : sum33;
            float2 value34 = condition20 ? lerp(dotProduct3, sum34, ratio4) : sum34;
            bool condition21 = 1.0 < value32;
            float ratio5 = (1.0 - dotProduct3) / (value32 - dotProduct3);

            value3 = float3(condition21 ? lerp(dotProduct3, value33, ratio5) : value33, condition21
                ? lerp(dotProduct3, value34, ratio5) : value34);
        }
        else if (g_blendMode == 16)
        {
            value3 = float3(value2 * 0.003921569 + value3.x, value1 * 0.003921569 + value3.yz);
        }
    }

    float sum35 = 1.0 - factor.w;
    float3 product6 = factor.w * value3;
    float value35 = ceil(factor.w);

    if (0.0 < value35)
    {
        g_mask[uint2(value)] = 1.0;
    }

    float product7 = ((factor.w + sum35 * (product * product)) * value35 + (product - product * value35)) * 255.0;
    float product8 = ((product6.x + sum35 * (product * product2)) * value35 + (product2 - product2 * value35)) * 255.0;
    uint2 value36 = uint2(((product6.yz + sum35 * (product * product1)) * value35 + (product1 - product1 * value35))
        * 255.0);

    g_blendBuffer[uint2(value)] = (uint(product8) & 255u)
        | (((uint(product7) << 24) | ((((value36.y & 255u) << 16) | 0u) & 0xffffffu))
        + (((value36.x & 255u) << 8) | 0u) & 0xffffff00u);
}

static const float2 fxo_table7_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT fxo_entry7(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 value = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float value1 = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float product = g_backBufferWidth * 0.6666666;
    bool condition = input.sv_vertexid0 != 0u;
    float2 product1 = value.xy * product;
    float sum1 = g_backBufferWidth * value.w
        + (value.z * g_backBufferWidth
        + (product1.y + (product1.x + (value1 * g_backBufferWidth + (condition ? 0.0 : product)))));
    float3 product2 = value.xyw * (g_backBufferHeight * 0.6666666);
    float sum = value.z * g_backBufferHeight
        + (product2.y + (product2.x + (value1 * g_backBufferHeight + (condition ? 0.0 : g_backBufferHeight))));
    float3 product3 = value.xyw * 1.0;
    float sum2 = product3.z + (value.z + (product3.y + (product3.x + (value1 + (condition ? 0.0 : 1.0)))));
    float ratio = 2.0 / g_backBufferHeight;
    float ratio1 = 2.0 / g_backBufferWidth;

    output.sv_position0 = float4(dot(float2(sum1, sum2), float2(ratio1, -(0.5 * g_backBufferWidth) * ratio1)),
        dot(float2(product2.z + sum, sum2), float2(-ratio, ratio * g_backBufferHeight * 0.5)), 0.0, 1.0);
    output.texcoord0 = fxo_table7_0[input.sv_vertexid0];

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = float4(saturate(tex2Dlod(g_spriteStaticSampler_1, float4(input.texcoord0, 0.0, 0.0)).xyz), 1.0);

    return output;
}

static const float2 fxo_table9_0[6] = {
    float2(0.0, 1.0), float2(1.0, 1.0), float2(0.0, 0.0), float2(0.0, 0.0), float2(1.0, 1.0), float2(1.0, 0.0)
};

VS_OUTPUT_2 fxo_entry9(VS_INPUT input)
{
    VS_OUTPUT_2 output;
    float value = input.sv_vertexid0 == 1u ? 1.0 : 0.0;
    float2 sum = g_spriteRect.zw + g_spriteRect.xy;
    bool condition = input.sv_vertexid0 != 0u;
    float2 product = value * sum;
    float4 value1 = input.sv_vertexid0 == uint4(2u, 3u, 4u, 5u) ? 1.0 : 0.0;
    float2 product1 = value1.x * g_spriteRect.xy;
    float2 product2 = value1.y * g_spriteRect.xy;
    float2 product3 = value1.z * sum;
    float sum1 = value1.w * sum.x
        + (product3.x + (product2.x + (product1.x + (product.x + (condition ? 0.0 : g_spriteRect.x)))));
    float sum2 = value1.w * g_spriteRect.y
        + (product3.y + (product2.y + (product1.y + (product.y + (condition ? 0.0 : sum.y)))));
    float sum3 = value1.w + (value1.z + (value1.y + (value1.x + (value + (condition ? 0.0 : 1.0)))));
    float dotProduct = dot(float3(sum1, sum2, sum3), float3(-g_transform[0].z, -g_transform[1].z, -g_transform[3].z));
    float dotProduct1 = dot(float3(sum1, sum2, sum3), float3(g_transform[0].w, g_transform[1].w, g_transform[3].w));
    float2 ratio = 2.0 / g_gfViewRect.zw;
    float product4 = ratio.x * -(0.5 * g_gfViewRect.z);
    float product5 = ratio.y * g_gfViewRect.w * 0.5;
    float dotProduct2 = dot(g_transform[0].xw, float2(ratio.x, product4));
    float ratio1 = 2.0 / g_backBufferHeight;
    float ratio2 = 2.0 / g_backBufferWidth;
    float product6 = -(g_backBufferWidth * 0.5) * ratio2;
    float product7 = g_backBufferHeight * ratio1 * 0.5;
    float dotProduct3 = dot(float3(sum1, sum2, sum3),
        float3(dot(float2(dot(g_transform[0].xw, float2(1.0, g_gfViewRect.x)), g_transform[0].w),
        float2(ratio2, product6)),
        dot(float2(dot(g_transform[1].xw, float2(1.0, g_gfViewRect.x)), g_transform[1].w), float2(ratio2, product6)),
        dot(float2(dot(g_transform[3].xw, float2(1.0, g_gfViewRect.x)), g_transform[3].w), float2(ratio2, product6))));
    float dotProduct4 = dot(float3(sum1, sum2, sum3),
        float3(dot(float2(dot(g_transform[0].yw, float2(1.0, g_gfViewRect.y)), g_transform[0].w),
        float2(-ratio1, product7)),
        dot(float2(dot(g_transform[1].yw, float2(1.0, g_gfViewRect.y)), g_transform[1].w), float2(-ratio1, product7)),
        dot(float2(dot(g_transform[3].yw, float2(1.0, g_gfViewRect.y)), g_transform[3].w), float2(-ratio1, product7))));
    float sum4 = dotProduct3 + g_offsetMatrix[3].x;
    float sum5 = dotProduct4 + g_offsetMatrix[3].y;
    float sum6 = sum4 + g_prevOffsetMatrix[3].x;

    output.sv_position0 = float4(dot(float3(sum1, sum2, sum3),
        float3(dotProduct2, dot(g_transform[1].xw, float2(ratio.x, product4)),
        dot(g_transform[3].xw, float2(ratio.x, product4)))),
        dot(float3(sum1, sum2, sum3),
        float3(dot(g_transform[0].yw, float2(-ratio.y, product5)), dot(g_transform[1].yw, float2(-ratio.y, product5)),
        dot(g_transform[3].yw, float2(-ratio.y, product5)))), dotProduct, dotProduct1);
    output.texcoord0 = fxo_table9_0[input.sv_vertexid0];
    output.texcoord1 = float2((dotProduct3 + 1.0) * 0.5 * 1.0 + 0.0, 1.0 - (dotProduct4 + 1.0) * 0.5 * 1.0);
    output.texcoord2 = float2((sum4 + 1.0) * 0.5 * 1.0 + 0.0, 1.0 - (sum5 + 1.0) * 0.5 * 1.0);
    output.texcoord3 = float2((sum6 + 1.0) * 0.5 * 1.0 + 0.0, 1.0 - (sum5 + g_prevOffsetMatrix[3].y + 1.0) * 0.5 * 1.0);

    return output;
}

PS_OUTPUT fxo_entry10(VS_OUTPUT_2 input)
{
    PS_OUTPUT output;
    float sum = g_billboardDepth + g_farNearPlane.z;
    float sum1 = sum + g_billboardThickness;
    float sum2 = g_farNearPlane.x - g_farNearPlane.z;
    float product = (sum - g_farNearPlane.x) * -g_farNearPlane.z;
    float product1 = (sum1 - g_farNearPlane.x) * -g_farNearPlane.z;
    float ratio = rcp(sum * sum2);
    float ratio1 = rcp(sum1 * sum2);
    float product2 = ratio1 * product1;
    float product3 = -product * ratio;
    float ratio2 = 1.0 / (product1 * ratio1 - product * ratio);
    float factor = saturate(ratio2
        * (product3 + max(tex2Dlod(g_deviceDepthMapSampler, float4(input.texcoord2, 0.0, 0.0)).x, product2)));
    float factor1 = saturate(ratio2
        * (product3 + max(product2, tex2Dlod(g_deviceDepthMapSampler, float4(input.texcoord3, 0.0, 0.0)).x)));
    float4 factor2 = saturate(tex2Dlod(g_spriteStaticSampler_1, float4(input.texcoord0, 0.0, 0.0)));

    output.sv_target0 = float4(factor2.xyz,
        lerp(factor * factor * (3.0 - factor * 2.0), (3.0 - factor1 * 2.0) * (factor1 * factor1), 0.5) * factor2.w);

    return output;
}

PS_OUTPUT fxo_entry11(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = saturate(g_spriteStatic.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, input.texcoord0,
        0.0)) * g_maskStatic.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, input.texcoord0, 0.0).w;

    return output;
}

technique AlphaBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique AlphaBlendFullScreen
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique Blend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique BlendCompute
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
        ComputeShader = compile cs_5_0 fxo_entry6();
    }
}

technique Debug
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
        VertexShader = compile vs_4_0 fxo_entry7();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

technique DepthBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry9();
        PixelShader = compile ps_5 fxo_entry10();
    }
}

technique MaskedAlphaBlend
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = INV_SRC_ALPHA;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry11();
    }
}

