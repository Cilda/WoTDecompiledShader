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
RWTexture2D g_blendBuffer;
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
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;
    uint4 r7 = 0u;
    uint4 r8 = 0u;

    uint4 fxo_tmp_ssa_s1 = asuint((float4(uint4(dispatchThreadID, 0u).xyxx)));
    precise float4 fxo_tmp_precise_s2 = (asfloat(uint4(fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.y, fxo_tmp_ssa_s1.x, fxo_tmp_ssa_s1.x)) + float4(0.5f, 0.5f, 0.0f, 0.0f));
    uint4 fxo_tmp_ssa_s3 = asuint((fxo_tmp_precise_s2));
    precise float4 fxo_tmp_precise_s4 = (asfloat(uint4(asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).y, asuint(fxo_tmp_ssa_s3).x, asuint(fxo_tmp_ssa_s3).x)) / float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).zwzz);
    uint4 fxo_tmp_ssa_s5 = asuint((fxo_tmp_precise_s4));
    precise float4 fxo_tmp_precise_s6 = mad(asfloat(uint4(asuint(fxo_tmp_ssa_s5).x, asuint(fxo_tmp_ssa_s5).y, asuint(fxo_tmp_ssa_s5).x, asuint(fxo_tmp_ssa_s5).x)), float4(g_spriteUVScaleOffset.x, g_spriteUVScaleOffset.y, g_spriteUVScaleOffset.z, g_spriteUVScaleOffset.w).xyxx, float4(g_spriteUVScaleOffset.x, g_spriteUVScaleOffset.y, g_spriteUVScaleOffset.z, g_spriteUVScaleOffset.w).zwzz);
    uint4 fxo_tmp_ssa_s7 = asuint((fxo_tmp_precise_s6));
    precise float4 fxo_tmp_precise_s8 = (float4(g_gfViewRect.x, g_gfViewRect.y, g_gfViewRect.z, g_gfViewRect.w).xyyy + float4(g_spriteRect.x, g_spriteRect.y, g_spriteRect.z, g_spriteRect.w).xyyy);
    uint4 fxo_tmp_ssa_s9 = asuint((asfloat(int4(fxo_tmp_precise_s8))));
    r0.xy = asuint(fxo_tmp_ssa_s7).xy;
    r1.xyzw = fxo_tmp_ssa_s9.xyzw;
    const uint4 fxo_dispatch_offset_77 = r1;
    r1.xyzw = (asint((r1 + uint4(dispatchThreadID, 0u).xyyy))).xyzw;
    uint4 fxo_tmp_ssa_s10 = asuint((((float4)asfloat(asuint(g_blendBuffer[asint(r1.xwww).xy]))).yzxw));
    r0.z = fxo_tmp_ssa_s10.z;
    r0.w = (r0.zzzz >> ((24u).xxxx & 31u)).w;
    uint4 fxo_tmp_ssa_s11 = asuint((float4(r0.wwww)));
    precise float4 fxo_tmp_precise_s12 = (asfloat(uint4(fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w, fxo_tmp_ssa_s11.w)) * (0.003921569f).xxxx);
    uint4 fxo_tmp_ssa_s13 = asuint((fxo_tmp_precise_s12));
    uint4 fxo_tmp_ssa_s14 = ((uint4)((asuint(uint4(r0.z, r0.z, r0.z, r0.z)) >> (asuint(uint4(8u, 16u, 0u, 0u)) & 31u)) & ((0xffffffffu >> ((32u - min(asuint(uint4(8u, 8u, 0u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(8u, 8u, 0u, 0u)), 32u) != 0u)))));
    uint4 fxo_tmp_ssa_s15 = asuint((float4(uint4(fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.x, fxo_tmp_ssa_s14.y, fxo_tmp_ssa_s14.x))));
    r0.w = fxo_tmp_ssa_s11.w;
    r2.x = asuint(fxo_tmp_ssa_s13).x;
    r3.x = fxo_tmp_ssa_s14.x;
    r3.yz = fxo_tmp_ssa_s15.yz;
    r0.z = ((r0.zzzz & (255u).xxxx)).z;
    uint4 fxo_tmp_ssa_s16 = asuint((float4(r0.zzzz)));
    precise float4 fxo_tmp_precise_s17 = (asfloat(uint4(r3.z, r3.z, r3.y, fxo_tmp_ssa_s16.x)) * float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f));
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    uint4 fxo_tmp_ssa_s19 = asuint((tex2Dlod(g_spriteStaticSampler, float4(asfloat(r0.xyxx).xy, 0.0f, (0.0f).xxxx.x)).xyzw));
    r0.xyzw = fxo_tmp_ssa_s19.xyzw;
    r2.yzw = asuint(fxo_tmp_ssa_s18).yzw;
    r3.x = fxo_tmp_ssa_s16.x;
    r0.xyzw = asuint((saturate(asfloat(r0)))).xyzw;
    uint4 fxo_tmp_ssa_s20 = asuint((max(asfloat(r0.wwww), (1e-06f).xxxx)));
    precise float4 fxo_tmp_precise_s21 = (asfloat(r0.xyzx) / asfloat(uint4(fxo_tmp_ssa_s20.w, fxo_tmp_ssa_s20.w, fxo_tmp_ssa_s20.w, fxo_tmp_ssa_s20.w)));
    uint4 fxo_tmp_ssa_s22 = asuint((fxo_tmp_precise_s21));
    uint4 fxo_tmp_ssa_s23 = asuint((min(asfloat(uint4(asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).z, asuint(fxo_tmp_ssa_s22).y, asuint(fxo_tmp_ssa_s22).x)), float4(0.0f, 1.0f, 1.0f, 1.0f))));
    r0.xyz = asuint(fxo_tmp_ssa_s22).xyz;
    r3.w = fxo_tmp_ssa_s20.w;
    r4.yzw = fxo_tmp_ssa_s23.yzw;
    switch (asint((float4(g_FSQuadTCAdjust.x, g_FSQuadTCAdjust.y, asfloat(g_blendMode), g_backBufferWidth).zzzz).x)) {
        case 0:
        break;
        case 1:
        precise float4 fxo_precise_206 = (asfloat(r2.yyzw) * asfloat(r4.yyzw));
        uint4 fxo_ssa_206_0 = asuint((fxo_precise_206));
        r4.yzw = fxo_ssa_206_0.yzw;
        break;
        case 2:
        precise float4 fxo_precise_217 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_217_0 = asuint((fxo_precise_217));
        r0.xyz = fxo_ssa_217_0.xyz;
        precise float4 fxo_precise_233 = ((-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_233_0 = asuint((fxo_precise_233));
        r5.xyz = fxo_ssa_233_0.xyz;
        precise float4 fxo_precise_244 = mad((-asfloat(r0.zzyx)), asfloat(r5.zzyx), float4(0.0f, 1.0f, 1.0f, 1.0f));
        uint4 fxo_ssa_244_0 = asuint((fxo_precise_244));
        r4.yzw = fxo_ssa_244_0.yzw;
        break;
        case 3:
        r0.xyz = asuint((asfloat(((float4(0.5f, 0.5f, 0.5f, 0.0f) < asfloat(r2.wzyw))) ? 0xffffffffu : 0u))).xyz;
        precise float4 fxo_precise_271 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_271_0 = asuint((fxo_precise_271));
        r5.xyz = fxo_ssa_271_0.xyz;
        precise float4 fxo_precise_287 = (asfloat(r5.xyzx) + asfloat(r5.xyzx));
        uint4 fxo_ssa_287_0 = asuint((fxo_precise_287));
        r5.xyz = fxo_ssa_287_0.xyz;
        precise float4 fxo_precise_294 = ((-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_294_0 = asuint((fxo_precise_294));
        r6.xyz = fxo_ssa_294_0.xyz;
        precise float4 fxo_precise_305 = mad((-asfloat(r5.xyzx)), asfloat(r6.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_305_0 = asuint((fxo_precise_305));
        r5.xyz = fxo_ssa_305_0.xyz;
        precise float4 fxo_precise_318 = (asfloat(r3.xyzx) * asfloat(r4.wzyw));
        uint4 fxo_ssa_318_0 = asuint((fxo_precise_318));
        r6.xyz = fxo_ssa_318_0.xyz;
        precise float4 fxo_precise_325 = (asfloat(r6.xyzx) * float4(0.007843138f, 0.007843138f, 0.007843138f, 0.0f));
        uint4 fxo_ssa_325_0 = asuint((fxo_precise_325));
        r6.xyz = fxo_ssa_325_0.xyz;
        r4.yzw = asuint((asuint(asfloat(r0.zzyx)) != 0u ? asfloat(r5.zzyx) : asfloat(r6.zzyx))).yzw;
        break;
        case 4:
        r4.yzw = asuint((min(asfloat(r2.yyzw), asfloat(r4.yyzw)))).yzw;
        break;
        case 5:
        r4.yzw = asuint((max(asfloat(r2.yyzw), asfloat(r4.yyzw)))).yzw;
        break;
        case 6:
        precise float4 fxo_precise_370 = ((-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_370_0 = asuint((fxo_precise_370));
        r0.xyz = fxo_ssa_370_0.xyz;
        precise float4 fxo_precise_381 = (asfloat(r2.wzyw) / asfloat(r0.xyzx));
        uint4 fxo_ssa_381_0 = asuint((fxo_precise_381));
        r0.xyz = fxo_ssa_381_0.xyz;
        r4.yzw = asuint((min(asfloat(r0.zzyx), float4(0.0f, 1.0f, 1.0f, 1.0f)))).yzw;
        break;
        case 7:
        precise float4 fxo_precise_402 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_402_0 = asuint((fxo_precise_402));
        r0.xyz = fxo_ssa_402_0.xyz;
        precise float4 fxo_precise_418 = (asfloat(r0.xyzx) / asfloat(r4.wzyw));
        uint4 fxo_ssa_418_0 = asuint((fxo_precise_418));
        r0.xyz = fxo_ssa_418_0.xyz;
        precise float4 fxo_precise_425 = ((-asfloat(r0.xyzx)) + float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_425_0 = asuint((fxo_precise_425));
        r0.xyz = fxo_ssa_425_0.xyz;
        r4.yzw = asuint((max(asfloat(r0.zzyx), float4(0.0f, 0.0f, 0.0f, 0.0f)))).yzw;
        break;
        case 8:
        r0.xyz = asuint((asfloat(((float4(0.5f, 0.5f, 0.5f, 0.0f) < asfloat(r4.wzyw))) ? 0xffffffffu : 0u))).xyz;
        precise float4 fxo_precise_460 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_460_0 = asuint((fxo_precise_460));
        r5.xyz = fxo_ssa_460_0.xyz;
        precise float4 fxo_precise_476 = (asfloat(r4.wzyw) + float4(-0.5f, -0.5f, -0.5f, 0.0f));
        uint4 fxo_ssa_476_0 = asuint((fxo_precise_476));
        r6.xyz = fxo_ssa_476_0.xyz;
        precise float4 fxo_precise_486 = mad((-asfloat(r6.xyzx)), float4(2.0f, 2.0f, 2.0f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_486_0 = asuint((fxo_precise_486));
        r6.xyz = fxo_ssa_486_0.xyz;
        precise float4 fxo_precise_502 = mad((-asfloat(r5.xyzx)), asfloat(r6.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_502_0 = asuint((fxo_precise_502));
        r5.xyz = fxo_ssa_502_0.xyz;
        precise float4 fxo_precise_515 = (asfloat(r2.wzyw) * asfloat(r4.wzyw));
        uint4 fxo_ssa_515_0 = asuint((fxo_precise_515));
        r6.xyz = fxo_ssa_515_0.xyz;
        precise float4 fxo_precise_522 = (asfloat(r6.xyzx) + asfloat(r6.xyzx));
        uint4 fxo_ssa_522_0 = asuint((fxo_precise_522));
        r6.xyz = fxo_ssa_522_0.xyz;
        r4.yzw = asuint((asuint(asfloat(r0.zzyx)) != 0u ? asfloat(r5.zzyx) : asfloat(r6.zzyx))).yzw;
        break;
        case 9:
        precise float4 fxo_precise_542 = mad((-asfloat(r3.xyzx)), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_542_0 = asuint((fxo_precise_542));
        r0.xyz = fxo_ssa_542_0.xyz;
        precise float4 fxo_precise_558 = (asfloat(r2.wzyw) * asfloat(r0.xyzx));
        uint4 fxo_ssa_558_0 = asuint((fxo_precise_558));
        r5.xyz = fxo_ssa_558_0.xyz;
        precise float4 fxo_precise_565 = ((-asfloat(r4.wzyw)) + float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_565_0 = asuint((fxo_precise_565));
        r6.xyz = fxo_ssa_565_0.xyz;
        precise float4 fxo_precise_576 = mad((-asfloat(r0.xyzx)), asfloat(r6.xyzx), float4(1.0f, 1.0f, 1.0f, 0.0f));
        uint4 fxo_ssa_576_0 = asuint((fxo_precise_576));
        r0.xyz = fxo_ssa_576_0.xyz;
        precise float4 fxo_precise_589 = (asfloat(r0.xyzx) * asfloat(r2.wzyw));
        uint4 fxo_ssa_589_0 = asuint((fxo_precise_589));
        r0.xyz = fxo_ssa_589_0.xyz;
        precise float4 fxo_precise_596 = mad(asfloat(r5.zzyx), asfloat(r4.yyzw), asfloat(r0.zzyx));
        uint4 fxo_ssa_596_0 = asuint((fxo_precise_596));
        r4.yzw = fxo_ssa_596_0.yzw;
        break;
        case 10:
        precise float4 fxo_precise_609 = mad(asfloat(r3.zzyx), float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f), (-asfloat(r4.yyzw)));
        uint4 fxo_ssa_609_0 = asuint((fxo_precise_609));
        r4.yzw = fxo_ssa_609_0.yzw;
        r4.yzw = asuint((abs(asfloat(r4.yyzw)))).yzw;
        break;
        case 11:
        precise float4 fxo_precise_632 = mad(asfloat(r3.xyzx), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), asfloat(r4.wzyw));
        uint4 fxo_ssa_632_0 = asuint((fxo_precise_632));
        r0.xyz = fxo_ssa_632_0.xyz;
        precise float4 fxo_precise_644 = (asfloat(r3.xyzx) * asfloat(r4.wzyw));
        uint4 fxo_ssa_644_0 = asuint((fxo_precise_644));
        r5.xyz = fxo_ssa_644_0.xyz;
        precise float4 fxo_precise_651 = mad((-asfloat(r5.zzyx)), float4(0.0f, 0.007843138f, 0.007843138f, 0.007843138f), asfloat(r0.zzyx));
        uint4 fxo_ssa_651_0 = asuint((fxo_precise_651));
        r4.yzw = fxo_ssa_651_0.yzw;
        break;
        case 12:
        r0.x = asuint((max(asfloat(r2.yyyy), asfloat(r2.zzzz)))).x;
        r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r2.wwww)))).x;
        r0.y = asuint((min(asfloat(r2.yyyy), asfloat(r2.zzzz)))).y;
        r0.y = asuint((min(asfloat(r0.yyyy), asfloat(r2.wwww)))).y;
        precise float4 fxo_precise_696 = ((-asfloat(r0.yyyy)) + asfloat(r0.xxxx));
        uint4 fxo_ssa_696_0 = asuint((fxo_precise_696));
        r0.z = fxo_ssa_696_0.z;
        r5.xy = asuint((asfloat(((asfloat(r4.zyzz) >= asfloat(r4.wwww))) ? 0xffffffffu : 0u))).xy;
        r3.w = ((r5.yyyy & r5.xxxx)).w;
        if (asuint((r3.wwww).x) != 0u) {
            r3.w = asuint((asfloat(((asfloat(r4.yyyy) >= asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).w;
            r5.zw = asuint((asfloat(((asfloat(r4.wwww) < asfloat(r4.yyyz))) ? 0xffffffffu : 0u))).zw;
            precise float4 fxo_precise_735 = ((-asfloat(r4.wwww)) + asfloat(r4.yzyy));
            uint4 fxo_ssa_735_0 = asuint((fxo_precise_735));
            r6.xy = fxo_ssa_735_0.xy;
            precise float4 fxo_precise_743 = (asfloat(r0.zzzz) * asfloat(r6.yyyx));
            uint4 fxo_ssa_743_0 = asuint((fxo_precise_743));
            r6.zw = fxo_ssa_743_0.zw;
            precise float4 fxo_precise_750 = (asfloat(r6.zwzz) / asfloat(r6.xyxx));
            uint4 fxo_ssa_750_0 = asuint((fxo_precise_750));
            r0.xy = fxo_ssa_750_0.xy;
            r6.yz = ((r0.xxzx & r5.zzzz)).yz;
            r7.yz = ((r0.zzyz & r5.wwww)).yz;
            r6.x = asuint(((0.0f).xxxx)).x;
            r7.x = asuint(((0.0f).xxxx)).x;
            r6.xyz = asuint((asuint(asfloat(r3.wwww)) != 0u ? asfloat(r6.xyzx) : asfloat(r7.xyzx))).xyz;
        }
        else {
            r5.zw = asuint((asfloat(((asfloat(r4.wwwy) >= asfloat(r4.zzzz))) ? 0xffffffffu : 0u))).zw;
            r3.w = ((r5.wwww & r5.zzzz)).w;
            if (asuint((r3.wwww).x) != 0u) {
                r5.zw = asuint((asfloat(((asfloat(r4.zzzz) < asfloat(r4.yyyw))) ? 0xffffffffu : 0u))).zw;
                precise float4 fxo_precise_815 = ((-asfloat(r4.zzzz)) + asfloat(r4.ywyy));
                uint4 fxo_ssa_815_0 = asuint((fxo_precise_815));
                r7.xy = fxo_ssa_815_0.xy;
                precise float4 fxo_precise_823 = (asfloat(r0.zzzz) * asfloat(r7.yyyx));
                uint4 fxo_ssa_823_0 = asuint((fxo_precise_823));
                r7.zw = fxo_ssa_823_0.zw;
                precise float4 fxo_precise_830 = (asfloat(r7.zwzz) / asfloat(r7.xyxx));
                uint4 fxo_ssa_830_0 = asuint((fxo_precise_830));
                r0.xy = fxo_ssa_830_0.xy;
                r7.xy = ((r0.xzxx & r5.zzzz)).xy;
                r5.zw = ((r0.zzzy & r5.wwww)).zw;
                r6.xz = asuint((asuint(asfloat(r5.yyyy)) != 0u ? asfloat(r7.xxyx) : asfloat(r5.zzwz))).xz;
                r6.y = asuint(((0.0f).xxxx)).y;
            }
            else {
                r5.yz = asuint((asfloat(((asfloat(r4.yyyy) < asfloat(r4.zzwz))) ? 0xffffffffu : 0u))).yz;
                precise float4 fxo_precise_873 = ((-asfloat(r4.yyyy)) + asfloat(r4.zwzz));
                uint4 fxo_ssa_873_0 = asuint((fxo_precise_873));
                r7.xy = fxo_ssa_873_0.xy;
                precise float4 fxo_precise_881 = (asfloat(r0.zzzz) * asfloat(r7.yyyx));
                uint4 fxo_ssa_881_0 = asuint((fxo_precise_881));
                r7.zw = fxo_ssa_881_0.zw;
                precise float4 fxo_precise_888 = (asfloat(r7.zwzz) / asfloat(r7.xyxx));
                uint4 fxo_ssa_888_0 = asuint((fxo_precise_888));
                r0.xy = fxo_ssa_888_0.xy;
                r7.xyzw = ((r0.xzzy & r5.yyzz)).xyzw;
                r6.xy = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r7.xyxx) : asfloat(r7.zwzz))).xy;
                r6.z = asuint(((0.0f).xxxx)).z;
            }
        }
        precise float4 fxo_precise_918 = (asfloat(r3.xyxx) * float4(0.0011764707f, 0.0023137254f, 0.0f, 0.0f));
        uint4 fxo_ssa_918_0 = asuint((fxo_precise_918));
        r0.xy = fxo_ssa_918_0.xy;
        precise float4 fxo_precise_928 = (asfloat(r0.yyyy) + asfloat(r0.xxxx));
        uint4 fxo_ssa_928_0 = asuint((fxo_precise_928));
        r0.x = fxo_ssa_928_0.x;
        precise float4 fxo_precise_935 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.xxxx));
        uint4 fxo_ssa_935_0 = asuint((fxo_precise_935));
        r0.x = fxo_ssa_935_0.x;
        r0.y = asuint((dot(asfloat(r6.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).y;
        precise float4 fxo_precise_954 = ((-asfloat(r0.yyyy)) + asfloat(r0.xxxx));
        uint4 fxo_ssa_954_0 = asuint((fxo_precise_954));
        r0.x = fxo_ssa_954_0.x;
        precise float4 fxo_precise_962 = (asfloat(r0.xxxx) + asfloat(r6.xyzx));
        uint4 fxo_ssa_962_0 = asuint((fxo_precise_962));
        r0.xyz = fxo_ssa_962_0.xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat(((asfloat(r5.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1014 = (asfloat(r3.wwww) + (-asfloat(r5.xxxx)));
        uint4 fxo_ssa_1014_0 = asuint((fxo_precise_1014));
        r5.x = fxo_ssa_1014_0.x;
        precise float4 fxo_precise_1022 = (asfloat(r3.wwww) / asfloat(r5.xxxx));
        uint4 fxo_ssa_1022_0 = asuint((fxo_precise_1022));
        r5.x = fxo_ssa_1022_0.x;
        precise float4 fxo_precise_1029 = (asfloat(r0.xyzx) + (-asfloat(r3.wwww)));
        uint4 fxo_ssa_1029_0 = asuint((fxo_precise_1029));
        r6.xyz = fxo_ssa_1029_0.xyz;
        precise float4 fxo_precise_1037 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        uint4 fxo_ssa_1037_0 = asuint((fxo_precise_1037));
        r6.xyz = fxo_ssa_1037_0.xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat((((1.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_precise_1062 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
        uint4 fxo_ssa_1062_0 = asuint((fxo_precise_1062));
        r5.z = fxo_ssa_1062_0.z;
        precise float4 fxo_precise_1070 = ((-asfloat(r3.wwww)) + asfloat(r5.yyyy));
        uint4 fxo_ssa_1070_0 = asuint((fxo_precise_1070));
        r5.y = fxo_ssa_1070_0.y;
        precise float4 fxo_precise_1078 = (asfloat(r5.zzzz) / asfloat(r5.yyyy));
        uint4 fxo_ssa_1078_0 = asuint((fxo_precise_1078));
        r5.y = fxo_ssa_1078_0.y;
        precise float4 fxo_precise_1085 = ((-asfloat(r3.wwww)) + asfloat(r0.xyzx));
        uint4 fxo_ssa_1085_0 = asuint((fxo_precise_1085));
        r6.xyz = fxo_ssa_1085_0.xyz;
        precise float4 fxo_precise_1093 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        uint4 fxo_ssa_1093_0 = asuint((fxo_precise_1093));
        r5.yzw = fxo_ssa_1093_0.yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 13:
        r0.x = asuint((max(asfloat(r4.yyyy), asfloat(r4.zzzz)))).x;
        r0.x = asuint((max(asfloat(r0.xxxx), asfloat(r4.wwww)))).x;
        r0.y = asuint((min(asfloat(r4.yyyy), asfloat(r4.zzzz)))).y;
        r0.y = asuint((min(asfloat(r0.yyyy), asfloat(r4.wwww)))).y;
        precise float4 fxo_precise_1143 = ((-asfloat(r0.yyyy)) + asfloat(r0.xxxx));
        uint4 fxo_ssa_1143_0 = asuint((fxo_precise_1143));
        r5.x = fxo_ssa_1143_0.x;
        r0.xy = asuint((asfloat(((asfloat(r2.zyzz) >= asfloat(r2.wwww))) ? 0xffffffffu : 0u))).xy;
        r0.z = ((r0.yyyy & r0.xxxx)).z;
        if (asuint((r0.zzzz).x) != 0u) {
            r0.z = asuint((asfloat(((asfloat(r2.yyyy) >= asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).z;
            r6.xy = asuint((asfloat(((asfloat(r2.wwww) < asfloat(r2.yzyy))) ? 0xffffffffu : 0u))).xy;
            precise float4 fxo_precise_1182 = mad(asfloat(r3.zzzy), float4(0.0f, 0.0f, 0.003921569f, 0.003921569f), (-asfloat(r2.wwww)));
            uint4 fxo_ssa_1182_0 = asuint((fxo_precise_1182));
            r6.zw = fxo_ssa_1182_0.zw;
            precise float4 fxo_precise_1195 = (asfloat(r5.xxxx) * asfloat(r6.wzww));
            uint4 fxo_ssa_1195_0 = asuint((fxo_precise_1195));
            r7.xy = fxo_ssa_1195_0.xy;
            precise float4 fxo_precise_1202 = (asfloat(r7.xxxy) / asfloat(r6.zzzw));
            uint4 fxo_ssa_1202_0 = asuint((fxo_precise_1202));
            r5.zw = fxo_ssa_1202_0.zw;
            r7.yz = ((r5.zzxz & r6.xxxx)).yz;
            r6.yz = ((r5.xxwx & r6.yyyy)).yz;
            r7.x = asuint(((0.0f).xxxx)).x;
            r6.x = asuint(((0.0f).xxxx)).x;
            r6.xyz = asuint((asuint(asfloat(r0.zzzz)) != 0u ? asfloat(r7.xyzx) : asfloat(r6.xyzx))).xyz;
        }
        else {
            r7.xy = asuint((asfloat(((asfloat(r2.wyww) >= asfloat(r2.zzzz))) ? 0xffffffffu : 0u))).xy;
            r0.z = ((r7.yyyy & r7.xxxx)).z;
            if (asuint((r0.zzzz).x) != 0u) {
                r7.xy = asuint((asfloat(((asfloat(r2.zzzz) < asfloat(r2.ywyy))) ? 0xffffffffu : 0u))).xy;
                precise float4 fxo_precise_1267 = mad(asfloat(r3.xxxz), float4(0.0f, 0.0f, 0.003921569f, 0.003921569f), (-asfloat(r2.zzzz)));
                uint4 fxo_ssa_1267_0 = asuint((fxo_precise_1267));
                r7.zw = fxo_ssa_1267_0.zw;
                precise float4 fxo_precise_1280 = (asfloat(r5.xxxx) * asfloat(r7.zwzz));
                uint4 fxo_ssa_1280_0 = asuint((fxo_precise_1280));
                r8.xy = fxo_ssa_1280_0.xy;
                precise float4 fxo_precise_1287 = (asfloat(r8.xxyx) / asfloat(r7.wwzw));
                uint4 fxo_ssa_1287_0 = asuint((fxo_precise_1287));
                r5.yz = fxo_ssa_1287_0.yz;
                r7.xw = ((r5.yyyx & r7.xxxx)).xw;
                r7.yz = ((r5.xxzx & r7.yyyy)).yz;
                r6.xz = asuint((asuint(asfloat(r0.yyyy)) != 0u ? asfloat(r7.xxwx) : asfloat(r7.yyzy))).xz;
                r6.y = asuint(((0.0f).xxxx)).y;
            }
            else {
                r0.yz = asuint((asfloat(((asfloat(r2.yyyy) < asfloat(r2.zzwz))) ? 0xffffffffu : 0u))).yz;
                precise float4 fxo_precise_1330 = mad(asfloat(r3.xyxx), float4(0.003921569f, 0.003921569f, 0.0f, 0.0f), (-asfloat(r2.yyyy)));
                uint4 fxo_ssa_1330_0 = asuint((fxo_precise_1330));
                r7.xy = fxo_ssa_1330_0.xy;
                precise float4 fxo_precise_1343 = (asfloat(r5.xxxx) * asfloat(r7.xxxy));
                uint4 fxo_ssa_1343_0 = asuint((fxo_precise_1343));
                r7.zw = fxo_ssa_1343_0.zw;
                precise float4 fxo_precise_1350 = (asfloat(r7.wwzw) / asfloat(r7.xxyx));
                uint4 fxo_ssa_1350_0 = asuint((fxo_precise_1350));
                r5.yz = fxo_ssa_1350_0.yz;
                r5.xyzw = ((r0.yyzz & r5.zxxy)).xyzw;
                r6.xy = asuint((asuint(asfloat(r0.xxxx)) != 0u ? asfloat(r5.xyxx) : asfloat(r5.zwzz))).xy;
                r6.z = asuint(((0.0f).xxxx)).z;
            }
        }
        precise float4 fxo_precise_1380 = (asfloat(r3.xyxx) * float4(0.0011764707f, 0.0023137254f, 0.0f, 0.0f));
        uint4 fxo_ssa_1380_0 = asuint((fxo_precise_1380));
        r0.xy = fxo_ssa_1380_0.xy;
        precise float4 fxo_precise_1390 = (asfloat(r0.yyyy) + asfloat(r0.xxxx));
        uint4 fxo_ssa_1390_0 = asuint((fxo_precise_1390));
        r0.x = fxo_ssa_1390_0.x;
        precise float4 fxo_precise_1397 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.xxxx));
        uint4 fxo_ssa_1397_0 = asuint((fxo_precise_1397));
        r0.x = fxo_ssa_1397_0.x;
        r0.y = asuint((dot(asfloat(r6.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).y;
        precise float4 fxo_precise_1416 = ((-asfloat(r0.yyyy)) + asfloat(r0.xxxx));
        uint4 fxo_ssa_1416_0 = asuint((fxo_precise_1416));
        r0.x = fxo_ssa_1416_0.x;
        precise float4 fxo_precise_1424 = (asfloat(r0.xxxx) + asfloat(r6.xyzx));
        uint4 fxo_ssa_1424_0 = asuint((fxo_precise_1424));
        r0.xyz = fxo_ssa_1424_0.xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat(((asfloat(r5.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1476 = (asfloat(r3.wwww) + (-asfloat(r5.xxxx)));
        uint4 fxo_ssa_1476_0 = asuint((fxo_precise_1476));
        r5.x = fxo_ssa_1476_0.x;
        precise float4 fxo_precise_1484 = (asfloat(r3.wwww) / asfloat(r5.xxxx));
        uint4 fxo_ssa_1484_0 = asuint((fxo_precise_1484));
        r5.x = fxo_ssa_1484_0.x;
        precise float4 fxo_precise_1491 = (asfloat(r0.xyzx) + (-asfloat(r3.wwww)));
        uint4 fxo_ssa_1491_0 = asuint((fxo_precise_1491));
        r6.xyz = fxo_ssa_1491_0.xyz;
        precise float4 fxo_precise_1499 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        uint4 fxo_ssa_1499_0 = asuint((fxo_precise_1499));
        r6.xyz = fxo_ssa_1499_0.xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat((((1.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_precise_1524 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
        uint4 fxo_ssa_1524_0 = asuint((fxo_precise_1524));
        r5.z = fxo_ssa_1524_0.z;
        precise float4 fxo_precise_1532 = ((-asfloat(r3.wwww)) + asfloat(r5.yyyy));
        uint4 fxo_ssa_1532_0 = asuint((fxo_precise_1532));
        r5.y = fxo_ssa_1532_0.y;
        precise float4 fxo_precise_1540 = (asfloat(r5.zzzz) / asfloat(r5.yyyy));
        uint4 fxo_ssa_1540_0 = asuint((fxo_precise_1540));
        r5.y = fxo_ssa_1540_0.y;
        precise float4 fxo_precise_1547 = ((-asfloat(r3.wwww)) + asfloat(r0.xyzx));
        uint4 fxo_ssa_1547_0 = asuint((fxo_precise_1547));
        r6.xyz = fxo_ssa_1547_0.xyz;
        precise float4 fxo_precise_1555 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        uint4 fxo_ssa_1555_0 = asuint((fxo_precise_1555));
        r5.yzw = fxo_ssa_1555_0.yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 14:
        precise float4 fxo_precise_1577 = (asfloat(r3.xyxx) * float4(0.0011764707f, 0.0023137254f, 0.0f, 0.0f));
        uint4 fxo_ssa_1577_0 = asuint((fxo_precise_1577));
        r0.xy = fxo_ssa_1577_0.xy;
        precise float4 fxo_precise_1587 = (asfloat(r0.yyyy) + asfloat(r0.xxxx));
        uint4 fxo_ssa_1587_0 = asuint((fxo_precise_1587));
        r0.x = fxo_ssa_1587_0.x;
        precise float4 fxo_precise_1594 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.xxxx));
        uint4 fxo_ssa_1594_0 = asuint((fxo_precise_1594));
        r0.x = fxo_ssa_1594_0.x;
        r0.y = asuint((dot(asfloat(r4.wzyw).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).y;
        precise float4 fxo_precise_1613 = ((-asfloat(r0.yyyy)) + asfloat(r0.xxxx));
        uint4 fxo_ssa_1613_0 = asuint((fxo_precise_1613));
        r0.x = fxo_ssa_1613_0.x;
        precise float4 fxo_precise_1621 = (asfloat(r0.xxxx) + asfloat(r4.wzyw));
        uint4 fxo_ssa_1621_0 = asuint((fxo_precise_1621));
        r0.xyz = fxo_ssa_1621_0.xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat(((asfloat(r5.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1673 = (asfloat(r3.wwww) + (-asfloat(r5.xxxx)));
        uint4 fxo_ssa_1673_0 = asuint((fxo_precise_1673));
        r5.x = fxo_ssa_1673_0.x;
        precise float4 fxo_precise_1681 = (asfloat(r3.wwww) / asfloat(r5.xxxx));
        uint4 fxo_ssa_1681_0 = asuint((fxo_precise_1681));
        r5.x = fxo_ssa_1681_0.x;
        precise float4 fxo_precise_1688 = (asfloat(r0.xyzx) + (-asfloat(r3.wwww)));
        uint4 fxo_ssa_1688_0 = asuint((fxo_precise_1688));
        r6.xyz = fxo_ssa_1688_0.xyz;
        precise float4 fxo_precise_1696 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        uint4 fxo_ssa_1696_0 = asuint((fxo_precise_1696));
        r6.xyz = fxo_ssa_1696_0.xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat((((1.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_precise_1721 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
        uint4 fxo_ssa_1721_0 = asuint((fxo_precise_1721));
        r5.z = fxo_ssa_1721_0.z;
        precise float4 fxo_precise_1729 = ((-asfloat(r3.wwww)) + asfloat(r5.yyyy));
        uint4 fxo_ssa_1729_0 = asuint((fxo_precise_1729));
        r5.y = fxo_ssa_1729_0.y;
        precise float4 fxo_precise_1737 = (asfloat(r5.zzzz) / asfloat(r5.yyyy));
        uint4 fxo_ssa_1737_0 = asuint((fxo_precise_1737));
        r5.y = fxo_ssa_1737_0.y;
        precise float4 fxo_precise_1744 = ((-asfloat(r3.wwww)) + asfloat(r0.xyzx));
        uint4 fxo_ssa_1744_0 = asuint((fxo_precise_1744));
        r6.xyz = fxo_ssa_1744_0.xyz;
        precise float4 fxo_precise_1752 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        uint4 fxo_ssa_1752_0 = asuint((fxo_precise_1752));
        r5.yzw = fxo_ssa_1752_0.yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 15:
        r0.x = asuint((dot(asfloat(r4.wzyw).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).x;
        precise float4 fxo_precise_1784 = (asfloat(r3.xxyx) * float4(0.0f, 0.0011764707f, 0.0023137254f, 0.0f));
        uint4 fxo_ssa_1784_0 = asuint((fxo_precise_1784));
        r0.yz = fxo_ssa_1784_0.yz;
        precise float4 fxo_precise_1794 = (asfloat(r0.zzzz) + asfloat(r0.yyyy));
        uint4 fxo_ssa_1794_0 = asuint((fxo_precise_1794));
        r0.y = fxo_ssa_1794_0.y;
        precise float4 fxo_precise_1801 = mad(asfloat(r3.zzzz), (0.00043137258f).xxxx, asfloat(r0.yyyy));
        uint4 fxo_ssa_1801_0 = asuint((fxo_precise_1801));
        r0.y = fxo_ssa_1801_0.y;
        precise float4 fxo_precise_1810 = ((-asfloat(r0.yyyy)) + asfloat(r0.xxxx));
        uint4 fxo_ssa_1810_0 = asuint((fxo_precise_1810));
        r0.x = fxo_ssa_1810_0.x;
        precise float4 fxo_precise_1818 = mad(asfloat(r3.xyzx), float4(0.003921569f, 0.003921569f, 0.003921569f, 0.0f), asfloat(r0.xxxx));
        uint4 fxo_ssa_1818_0 = asuint((fxo_precise_1818));
        r0.xyz = fxo_ssa_1818_0.xyz;
        r3.w = asuint((dot(asfloat(r0.xyzx).xyz, float4(0.3f, 0.59f, 0.11f, 0.0f).xyz).xxxx)).w;
        r5.x = asuint((min(asfloat(r0.zzzz), asfloat(r0.yyyy)))).x;
        r5.x = asuint((min(asfloat(r0.xxxx), asfloat(r5.xxxx)))).x;
        r5.y = asuint((max(asfloat(r0.zzzz), asfloat(r0.yyyy)))).y;
        r5.y = asuint((max(asfloat(r0.xxxx), asfloat(r5.yyyy)))).y;
        r5.z = asuint((asfloat(((asfloat(r5.xxxx) < (0.0f).xxxx)) ? 0xffffffffu : 0u))).z;
        precise float4 fxo_precise_1875 = (asfloat(r3.wwww) + (-asfloat(r5.xxxx)));
        uint4 fxo_ssa_1875_0 = asuint((fxo_precise_1875));
        r5.x = fxo_ssa_1875_0.x;
        precise float4 fxo_precise_1883 = (asfloat(r3.wwww) / asfloat(r5.xxxx));
        uint4 fxo_ssa_1883_0 = asuint((fxo_precise_1883));
        r5.x = fxo_ssa_1883_0.x;
        precise float4 fxo_precise_1890 = (asfloat(r0.xyzx) + (-asfloat(r3.wwww)));
        uint4 fxo_ssa_1890_0 = asuint((fxo_precise_1890));
        r6.xyz = fxo_ssa_1890_0.xyz;
        precise float4 fxo_precise_1898 = mad(asfloat(r5.xxxx), asfloat(r6.xyzx), asfloat(r3.wwww));
        uint4 fxo_ssa_1898_0 = asuint((fxo_precise_1898));
        r6.xyz = fxo_ssa_1898_0.xyz;
        r0.xyz = asuint((asuint(asfloat(r5.zzzz)) != 0u ? asfloat(r6.xyzx) : asfloat(r0.xyzx))).xyz;
        r5.x = asuint((asfloat((((1.0f).xxxx < asfloat(r5.yyyy))) ? 0xffffffffu : 0u))).x;
        precise float4 fxo_precise_1923 = ((-asfloat(r3.wwww)) + (1.0f).xxxx);
        uint4 fxo_ssa_1923_0 = asuint((fxo_precise_1923));
        r5.z = fxo_ssa_1923_0.z;
        precise float4 fxo_precise_1931 = ((-asfloat(r3.wwww)) + asfloat(r5.yyyy));
        uint4 fxo_ssa_1931_0 = asuint((fxo_precise_1931));
        r5.y = fxo_ssa_1931_0.y;
        precise float4 fxo_precise_1939 = (asfloat(r5.zzzz) / asfloat(r5.yyyy));
        uint4 fxo_ssa_1939_0 = asuint((fxo_precise_1939));
        r5.y = fxo_ssa_1939_0.y;
        precise float4 fxo_precise_1946 = ((-asfloat(r3.wwww)) + asfloat(r0.xyzx));
        uint4 fxo_ssa_1946_0 = asuint((fxo_precise_1946));
        r6.xyz = fxo_ssa_1946_0.xyz;
        precise float4 fxo_precise_1954 = mad(asfloat(r5.yyyy), asfloat(r6.xxyz), asfloat(r3.wwww));
        uint4 fxo_ssa_1954_0 = asuint((fxo_precise_1954));
        r5.yzw = fxo_ssa_1954_0.yzw;
        r4.yzw = asuint((asuint(asfloat(r5.xxxx)) != 0u ? asfloat(r5.wwzy) : asfloat(r0.zzyx))).yzw;
        break;
        case 16:
        precise float4 fxo_precise_1976 = mad(asfloat(r3.zzyx), float4(0.0f, 0.003921569f, 0.003921569f, 0.003921569f), asfloat(r4.yyzw));
        uint4 fxo_ssa_1976_0 = asuint((fxo_precise_1976));
        r4.yzw = fxo_ssa_1976_0.yzw;
        break;
        default:
        break;
    }
    uint4 fxo_tmp_ssa_s24 = asuint(((1.0f).xxxx));
    precise float4 fxo_tmp_precise_s25 = (asfloat(r2.xxxx) * asfloat(r2));
    precise float4 fxo_tmp_precise_s26 = ((-asfloat(r0.wwww)) + (1.0f).xxxx);
    uint4 fxo_tmp_ssa_s27 = asuint((fxo_tmp_precise_s26));
    uint4 fxo_tmp_expr_s28 = asuint(fxo_tmp_ssa_s27);
    precise float4 fxo_tmp_precise_s29 = (asfloat(uint4(fxo_tmp_expr_s28.x, fxo_tmp_expr_s28.x, fxo_tmp_expr_s28.x, fxo_tmp_expr_s28.x)) * fxo_tmp_precise_s25);
    precise float4 fxo_tmp_precise_s30 = mad(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)), asfloat(uint4(fxo_tmp_ssa_s24.x, r4.y, r4.z, r4.w)), fxo_tmp_precise_s29);
    uint4 fxo_tmp_ssa_s31 = asuint((ceil(asfloat(uint4(r0.w, r0.w, r0.w, r0.w)))));
    r0.x = fxo_tmp_ssa_s31.x;
    r0.y = asuint(asfloat((((0.0f).xxxx < asfloat(uint4(fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x, fxo_tmp_ssa_s31.x)))) ? 0xffffffffu : 0u)).y;
    r3.xyzw = asuint(fxo_tmp_precise_s30).xyzw;
    r4.x = fxo_tmp_ssa_s24.x;
    if (asuint((r0.yyyy).x) != 0u) {
        g_mask[uint2((dispatchThreadID.x + fxo_dispatch_offset_77.x), (dispatchThreadID.y + fxo_dispatch_offset_77.w))] = float4(1.0f, 1.0f, 1.0f, 1.0f);
    }
    precise float4 fxo_tmp_precise_s32 = mad(asfloat(r2), (-asfloat(r0.xxxx)), asfloat(r2));
    precise float4 fxo_tmp_precise_s33 = mad(asfloat(r3), asfloat(r0.xxxx), fxo_tmp_precise_s32);
    precise float4 fxo_tmp_precise_s34 = (fxo_tmp_precise_s33 * float4(255.0f, 255.0f, 255.0f, 255.0f));
    uint4 fxo_tmp_ssa_s35 = asuint((asfloat(uint4(fxo_tmp_precise_s34))));
    uint4 fxo_tmp_ssa_s36 = ((uint4)((asuint(uint4(0u, 0u, 0u, 0u)) & ~(((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u))) << (asuint(uint4(0u, 16u, 8u, 0u)) & 31u))) | ((asuint(fxo_tmp_ssa_s35.yyzy) << (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)) & (((0xffffffffu >> ((32u - min(asuint(uint4(0u, 8u, 8u, 0u)), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint(uint4(0u, 8u, 8u, 0u)), 32u) != 0u))) << (asuint(uint4(0u, 16u, 8u, 0u)) & 31u)))));
    uint4 fxo_tmp_ssa_s37 = ((uint4)((asuint(uint4(fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.y, fxo_tmp_ssa_s36.y)) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((24u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.x, fxo_tmp_ssa_s35.x)) << (asuint((24u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((24u).xxxx) & 31u)))));
    uint fxo_tmp_expr_s38 = fxo_tmp_ssa_s37.x;
    uint4 fxo_tmp_expr_s39 = uint4(fxo_tmp_expr_s38, fxo_tmp_expr_s38, fxo_tmp_expr_s38, fxo_tmp_expr_s38);
    uint fxo_tmp_expr_s40 = fxo_tmp_ssa_s36.z;
    uint4 fxo_tmp_expr_s41 = uint4(fxo_tmp_expr_s40, fxo_tmp_expr_s40, fxo_tmp_expr_s40, fxo_tmp_expr_s40);
    uint4 fxo_tmp_expr_s42 = (fxo_tmp_expr_s39 + fxo_tmp_expr_s41);
    uint4 fxo_tmp_ssa_s43 = ((uint4)((asuint(uint4(asint(fxo_tmp_expr_s42).x, asint(fxo_tmp_expr_s42).x, asint(fxo_tmp_expr_s42).x, asint(fxo_tmp_expr_s42).x)) & ~(((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u))) | ((asuint(uint4(fxo_tmp_ssa_s35.w, fxo_tmp_ssa_s35.w, fxo_tmp_ssa_s35.w, fxo_tmp_ssa_s35.w)) << (asuint((0u).xxxx) & 31u)) & (((0xffffffffu >> ((32u - min(asuint((8u).xxxx), 32u)) & 31u)) & ((0u).xxxx - uint4(min(asuint((8u).xxxx), 32u) != 0u))) << (asuint((0u).xxxx) & 31u)))));
    g_blendBuffer[uint2((dispatchThreadID.x + fxo_dispatch_offset_77.x), (dispatchThreadID.y + fxo_dispatch_offset_77.y))] = (uint4(fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x, fxo_tmp_ssa_s43.x)).x;
    r0.x = fxo_tmp_ssa_s43.x;
    r0.yz = fxo_tmp_ssa_s36.yz;
    r0.w = fxo_tmp_ssa_s35.w;
    r2.xyzw = asuint(fxo_tmp_precise_s32).xyzw;
    return;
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

