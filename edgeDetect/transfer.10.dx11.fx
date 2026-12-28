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

ubuffer EdgesInstancingBuffer
{
    float4x4 g_edgesInstancingStream[16];
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_overlayTextureSize;
float4 g_overlayTint;
float4 g_destructibleOverlayTint;
float4 g_targetSSCenter;
float4 g_edgeColor;
float4 g_selfColor;
float4 g_overlayColor1;
float4 g_overlayColor2;
float4 g_destructibleOverlayColor1;
float4 g_destructibleOverlayColor2;
float4 g_fadeColor;
float4 g_edgeColors[64];
float4 g_fillColors[64];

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
selection uint g_overlayMode < bool exposedRuntime = true; > = 0 : [0, 1, 2];
selection uint g_destructibleOverlayMode < bool exposedRuntime = true; > = 0 : [0, 1, 2];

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
Texture2D g_maskMap;
Texture2D g_finalMap;
Texture2D g_overlayTexture;
Texture2D g_destructibleOverlayTexture;

SamplerState SS_FILTER_LINEAR_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_destructibleOverlayTextureSampler = sampler_state
{
    Texture = g_destructibleOverlayTexture;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_finalMapSampler = sampler_state
{
    Texture = g_finalMap;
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

sampler g_overlayTextureSampler = sampler_state
{
    Texture = g_overlayTexture;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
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
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint normal0 : NORMAL0;
    float texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform uint DestructibleOverlayMode, uniform uint OverlayMode)
{
    PS_OUTPUT output;
    float4 finalMapSample = tex2Dlod(g_finalMapSampler, float4(saturate(input.texcoord0) * g_DRRParams.xy, 0.0, 0.0));
    float4 product = finalMapSample.x * g_edgeColor;
    float2 sum, overlayTextureXy;

    if (DestructibleOverlayMode == 2 || OverlayMode == 2)
    {
        sum = g_screen.xy - g_targetSSCenter.xy + input.sv_position0.xy;

        if (OverlayMode == 2)
        {
            float2 ratio = sum / g_overlayTextureSize.xy / g_DRRParams.xy;

            if (DestructibleOverlayMode != 2)
            {
                overlayTextureXy = tex2D(g_overlayTextureSampler, ratio).xy;
            }
            else
            {
                overlayTextureXy = g_overlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, ratio).xy;
            }
        }
    }

    float4 value1;

    if (OverlayMode == 1 || DestructibleOverlayMode != 0 && OverlayMode != 2)
    {
        value1 = g_overlayColor1;
    }
    else if (OverlayMode == 2)
    {
        value1 = (g_overlayColor1 * overlayTextureXy.x + overlayTextureXy.y * g_overlayColor2) * g_overlayTint;
    }

    float2 destructibleOverlayTextureXy;
    float4 value;

    if (DestructibleOverlayMode == 2)
    {
        float2 ratio1 = sum / g_overlayTextureSize.zw / g_DRRParams.xy;

        if (OverlayMode != 2)
        {
            destructibleOverlayTextureXy = tex2D(g_destructibleOverlayTextureSampler, ratio1).xy;
        }
        else
        {
            destructibleOverlayTextureXy = g_destructibleOverlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared,
                ratio1).xy;
        }
    }
    else if (DestructibleOverlayMode != 0 || OverlayMode != 0)
    {
        value = g_destructibleOverlayColor1;
    }

    if (DestructibleOverlayMode == 2)
    {
        value = (g_destructibleOverlayColor1 * destructibleOverlayTextureXy.x + destructibleOverlayTextureXy.y
            * g_destructibleOverlayColor2) * g_destructibleOverlayTint;
    }

    if (DestructibleOverlayMode != 0 || OverlayMode != 0)
    {
        product = value * finalMapSample.z + (product + finalMapSample.y * value1);
    }

    output.sv_target0 = g_fadeColor * product + finalMapSample.w * g_selfColor;

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = tex2Dlod(g_finalMapSampler, float4(saturate(input.texcoord0) * g_DRRParams.xy, 0.0, 0.0));

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform uint DestructibleOverlayMode, uniform uint OverlayMode)
{
    PS_OUTPUT output;
    int2 value = int2(input.sv_position0.xy);
    float4 value1 = (uint(g_maskMap.Load(int3(value, 0)).x * 255.0 + 0.5) & uint4(64u, 64u, 128u, 128u)) != 0u
        ? float4(1.0, 0.0, 0.0, 1.0) : 0.0;

    output.sv_target0 = value1.zwzw + value1.xyyx;

    return output;
}

VS_OUTPUT_1 fxo_entry4(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    uint value = uint(input.texcoord4);
    float4 sum = input.position0.z * g_edgesInstancingStream[value][2]
        + (input.position0.x * g_edgesInstancingStream[value][0] + input.position0.y
        * g_edgesInstancingStream[value][1]) + g_edgesInstancingStream[value][3];

    output.sv_position0 = sum.w * g_jitteredViewProjMat[3] + mul(sum.xyz, (float3x4)g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT_1 input, uniform uint DestructibleOverlayMode, uniform uint OverlayMode)
{
    PS_OUTPUT output;
    float2 value = float2(uint2(min(g_DRRParams.xy - g_DRRParams.zw, 1.0) * g_screen.xy - 1.0));
    float2 value1 = trunc(input.sv_position0.xy);
    float3 sum = value1.xyx + float3(-2.0, 0.0, 2.0);
    float value2 = min(value.x, sum.z);
    uint value3 = uint(g_maskMap.Load(int3(int(value2), int(min(value1.y, sum.y)), 0)).x * 255.0 + 0.5);
    uint value4 = value3 & 63u;
    uint value5 = uint(g_maskMap.Load(int3(int2(abs(sum.xy)), 0)).x * 255.0 + 0.5);
    uint value6 = value5 & 63u;
    uint value7 = value6 != 0u ? value6 : value4 != 0u ? value4 : value6;
    float3 sum1 = value1.xyy + float3(0.0, -2.0, 2.0);
    float value8 = min(value1.x, sum1.x);
    uint value9 = uint(g_maskMap.Load(int3(int2(abs(sum1.xy)), 0)).x * 255.0 + 0.5);
    uint value10 = value9 & 63u;
    bool condition = value10 != 0u;
    uint value11 = uint(g_maskMap.Load(int3(int(value8), int(min(value.y, sum1.z)), 0)).x * 255.0 + 0.5);
    uint value12 = value11 & 63u;
    bool condition1 = ((value3 | value5) & 63u) != 0u;
    bool condition2 = ((value9 | value11) & 63u) != 0u;
    uint value13 = value12 != 0u ? value12 : condition ? value10 : value7;
    bool condition3 = value10 != value12;
    bool condition4 = value10 == 1u;
    bool condition5 = value12 == 1u;
    bool condition6 = value4 == 1u;
    uint value14 = condition1 && value4 != value6 ? value7 : condition2 && condition3
        ? (condition3 ? (condition ? value10 : value13) : value7) : 0u;
    bool condition7 = value14 != 0u;
    float3 value15 = condition7 ? (value14 == 1u ? float3(0.0, 0.0, 1.0) : float3(1.0, 0.0, 0.0)) : 0.0;
    uint value16 = uint(g_maskMap.Load(int3(int2(input.sv_position0.xy), 0)).x * 255.0 + 0.5);
    uint2 value17 = value16 & uint2(63u, 128u);
    float3 value18 = condition5 || condition4 || condition6 || value6 == 1u || value17.x == 1u ? float3(0.0, 0.0, 1.0)
        : float3(1.0, 0.0, 0.0);
    float3 value19 = condition7 ? value18 : float3(0.0, 0.0, value15.z);
    bool condition8 = value17.y != 0u;
    bool condition9 = value16 != 0u;
    float value21;
    float3 value20, value22;

    if (DestructibleOverlayMode != 0 || OverlayMode != 0)
    {
        value20 = (value16 & 64u) != 0u ? float3(0.0, 0.0, 1.0) : float3(0.0, 1.0, 0.0);
        value22 = condition7 ? value18.xyy : value20;
    }
    else
    {
        value21 = 0.0;
    }

    float2 value23;

    if (DestructibleOverlayMode != 0 || OverlayMode != 0)
    {
        value21 = value20.x;
    }
    else
    {
        value23 = value19.xy;
    }

    if (DestructibleOverlayMode != 0 || OverlayMode != 0)
    {
        value23 = value22.xz;
    }

    float3 value24 = condition9 ? (condition8 ? float3(value23, condition7 ? value18.z : value21) : value19) : value15;

    if (DestructibleOverlayMode == 0 && OverlayMode == 0)
    {
        output.sv_target0.y = value24.y;
    }
    else
    {
        output.sv_target0.y = condition9 ? (condition8 ? value22.y : value19.y) : value15.y;
    }

    output.sv_target0.xzw = value24;

    return output;
}

PS_OUTPUT fxo_entry6(VS_OUTPUT_1 input, uniform uint DestructibleOverlayMode, uniform uint OverlayMode)
{
    PS_OUTPUT output;
    float2 value = float2(uint2(min(g_DRRParams.xy - g_DRRParams.zw, 1.0) * g_screen.xy - 1.0));
    float2 value1 = trunc(input.sv_position0.xy);
    float3 sum = value1.xyx + float3(-1.0, 0.0, 1.0);
    float value2 = min(value.x, sum.z);
    uint value3 = uint(g_maskMap.Load(int3(int(value2), int(min(value1.y, sum.y)), 0)).x * 255.0 + 0.5);
    uint value4 = value3 & 63u;
    uint value5 = uint(g_maskMap.Load(int3(int2(abs(sum.xy)), 0)).x * 255.0 + 0.5);
    uint value6 = value5 & 63u;
    uint value7 = value6 != 0u ? value6 : value4 != 0u ? value4 : value6;
    float3 sum1 = value1.xyy + float3(0.0, -1.0, 1.0);
    float value8 = min(value1.x, sum1.x);
    uint value9 = uint(g_maskMap.Load(int3(int2(abs(sum1.xy)), 0)).x * 255.0 + 0.5);
    uint value10 = value9 & 63u;
    bool condition = value10 != 0u;
    uint value11 = uint(g_maskMap.Load(int3(int(value8), int(min(value.y, sum1.z)), 0)).x * 255.0 + 0.5);
    uint value12 = value11 & 63u;
    bool condition1 = ((value3 | value5) & 63u) != 0u;
    bool condition2 = ((value9 | value11) & 63u) != 0u;
    uint value13 = value12 != 0u ? value12 : condition ? value10 : value7;
    bool condition3 = value10 != value12;
    uint value14 = condition1 && value4 != value6 ? value7 : condition2 && condition3
        ? (condition3 ? (condition ? value10 : value13) : value7) : 0u;
    float4 product = g_edgeColor * g_fadeColor;
    bool condition7 = value14 != 0u;
    float4 value15 = condition7 ? (value14 == 1u ? g_selfColor : product) : 0.0;
    uint value16 = uint(g_maskMap.Load(int3(int2(input.sv_position0.xy), 0)).x * 255.0 + 0.5);
    bool condition8 = value16 != 0u;
    float4 value18, value19, product1;
    uint2 value17;

    if (DestructibleOverlayMode != 2 && OverlayMode != 2)
    {
        bool condition4 = value10 == 1u;
        bool condition5 = value12 == 1u;
        bool condition6 = value4 == 1u;

        value17 = value16 & uint2(63u, 128u);
        value18 = condition5 || condition4 || condition6 || value6 == 1u || value17.x == 1u ? g_selfColor : product;
        value19 = condition7 ? value18 : float4(0.0, 0.0, 0.0, value15.w);

        if (DestructibleOverlayMode == 1)
        {
            product1 = g_destructibleOverlayColor1 * g_fadeColor;
        }
    }
    else
    {
        float2 sum2 = g_screen.xy - g_targetSSCenter.xy + input.sv_position0.xy;
        float2 overlayTextureXy;

        if (OverlayMode == 2)
        {
            float2 ratio = sum2 / g_overlayTextureSize.xy / g_DRRParams.xy;

            if (DestructibleOverlayMode != 2)
            {
                overlayTextureXy = tex2D(g_overlayTextureSampler, ratio).xy;
            }
            else
            {
                overlayTextureXy = g_overlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, ratio).xy;
            }
        }

        float2 destructibleOverlayTextureXy;
        float4 destructibleOverlayTextureSample;

        if (DestructibleOverlayMode == 2)
        {
            float2 ratio1 = sum2 / g_overlayTextureSize.zw / g_DRRParams.xy;

            if (OverlayMode != 2)
            {
                destructibleOverlayTextureSample = tex2D(g_destructibleOverlayTextureSampler, ratio1);

                if (OverlayMode == 1)
                {
                    destructibleOverlayTextureXy = destructibleOverlayTextureSample.xy;
                }
            }
            else
            {
                destructibleOverlayTextureXy = g_destructibleOverlayTexture.Sample(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, ratio1).xy;
            }
        }

        if (condition8)
        {
            bool condition9 = value6 == 1u;
            bool condition10 = value4 == 1u;
            uint2 value24 = value16 & uint2(63u, 128u);
            bool condition11 = value12 == 1u || value10 == 1u || condition10 || condition9 || value24.x == 1u;

            if (value24.y != 0u)
            {
                if (condition7)
                {
                    value15 = condition11 ? g_selfColor : product;
                }
                else if (OverlayMode != 0)
                {
                    if (!((value16 & 64u) != 0u))
                    {
                        if (OverlayMode == 1)
                        {
                            value15 = g_overlayColor1 * g_fadeColor;
                        }
                        else
                        {
                            value15 = (g_overlayColor1 * overlayTextureXy.x + overlayTextureXy.y * g_overlayColor2)
                                * g_fadeColor * g_overlayTint;
                        }
                    }
                    else if (DestructibleOverlayMode == 2)
                    {
                        value15 = (g_destructibleOverlayColor1 * destructibleOverlayTextureXy.x
                            + destructibleOverlayTextureXy.y * g_destructibleOverlayColor2) * g_fadeColor
                            * g_destructibleOverlayTint;
                    }
                    else if (DestructibleOverlayMode == 1)
                    {
                        value15 = g_destructibleOverlayColor1 * g_fadeColor;
                    }
                }
                else
                {
                    value15 = (g_destructibleOverlayColor1 * destructibleOverlayTextureSample.x
                        + destructibleOverlayTextureSample.y * g_destructibleOverlayColor2) * g_fadeColor
                        * g_destructibleOverlayTint;
                }
            }
            else
            {
                value15 = condition7 ? (condition11 ? g_selfColor : product) : float4(0.0, 0.0, 0.0, value15.w);
            }
        }
    }

    float3 value21;
    float4 value20;

    if (OverlayMode == 1)
    {
        if (DestructibleOverlayMode == 0)
        {
            product1 = value15;
        }

        if (DestructibleOverlayMode != 2)
        {
            value20 = (value16 & 64u) != 0u ? product1 : g_overlayColor1 * g_fadeColor;
        }
    }
    else if (DestructibleOverlayMode == 1 && OverlayMode == 0)
    {
        value21 = product1.xyz;
    }

    float value22;

    if (DestructibleOverlayMode != 2 && OverlayMode == 1)
    {
        value21 = value20.xyz;
    }
    else if (OverlayMode == 0)
    {
        if (DestructibleOverlayMode == 0)
        {
            value22 = 0.0;
        }
        else if (DestructibleOverlayMode == 1)
        {
            value22 = product1.w;
        }
    }

    float3 value23;

    if (DestructibleOverlayMode != 2 && OverlayMode == 1)
    {
        value22 = value20.w;
    }
    else if (DestructibleOverlayMode == 0 && OverlayMode == 0)
    {
        value23 = value19.xyz;
    }

    if (DestructibleOverlayMode == 0 && OverlayMode == 1 || DestructibleOverlayMode == 1 && OverlayMode != 2)
    {
        value23 = condition7 ? value18.xyz : value21;
    }

    if (DestructibleOverlayMode != 2 && OverlayMode != 2)
    {
        output.sv_target0 = condition8
            ? (value17.y != 0u ? float4(value23, condition7 ? value18.w : value22) : value19) : value15;
    }
    else
    {
        output.sv_target0 = value15;
    }

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float2 value = trunc(input.sv_position0.xy);
    float3 sum = value.xyx + float3(-1.0, 0.0, 1.0);
    uint value1 = uint(g_maskMap.Load(int3(int2(input.sv_position0.xy), 0)).x * 255.0 + 0.5);
    uint value2 = uint(g_maskMap.Load(int3(int2(abs(sum.xy)), 0)).x * 255.0 + 0.5);
    uint value3 = value2 & 63u;
    float2 value4 = float2(uint2(min(g_DRRParams.xy - g_DRRParams.zw, 1.0) * g_screen.xy - 1.0));
    float value5 = min(value4.x, sum.z);
    uint value6 = uint(g_maskMap.Load(int3(int(value5), int(min(value.y, sum.y)), 0)).x * 255.0 + 0.5);
    uint value7 = value6 & 63u;
    float3 sum1 = value.xyy + float3(0.0, -1.0, 1.0);
    uint value8 = uint(g_maskMap.Load(int3(int2(abs(sum1.xy)), 0)).x * 255.0 + 0.5);
    float value9 = min(value.x, sum1.x);
    uint value10 = uint(g_maskMap.Load(int3(int(value9), int(min(value4.y, sum1.z)), 0)).x * 255.0 + 0.5);
    uint value11 = value10 & 63u;
    uint value12 = value8 & 63u;
    uint value13 = value3 != 0u ? value3 : value7 != 0u ? value7 : value3;
    bool condition = ((value2 | value6) & 63u) != 0u && value7 != value3;
    bool condition1 = value11 != value12;
    bool condition2 = value12 != 0u;
    uint value14 = condition2 ? value12 : value11 != 0u ? value11 : condition2 ? value12 : value13;
    uint value15 = condition ? value13 : condition1 && ((value8 | value10) & 63u) != 0u
        ? (condition1 ? value14 : value13) : 0u;
    float4 value16;

    if (value1 != 0u)
    {
        if ((value1 & 128u) != 0u)
        {
            if (value15 != 0u)
            {
                value16 = g_edgeColors[value1 & 63u];
            }
            else
            {
                value16 = g_fillColors[value1 & 63u];
            }
        }
        else
        {
            value16 = value15 != 0u ? g_edgeColors[value1 & 63u] : float4(0.0, 0.0, 0.0, g_edgeColors[value15].w);
        }
    }
    else
    {
        value16 = g_edgeColors[value15];
    }

    output.sv_target0 = value16;

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float2 value = trunc(input.sv_position0.xy);
    float3 sum = value.xyx + float3(-2.0, 0.0, 2.0);
    uint value1 = uint(g_maskMap.Load(int3(int2(input.sv_position0.xy), 0)).x * 255.0 + 0.5);
    uint value2 = uint(g_maskMap.Load(int3(int2(abs(sum.xy)), 0)).x * 255.0 + 0.5);
    uint value3 = value2 & 63u;
    float2 value4 = float2(uint2(min(g_DRRParams.xy - g_DRRParams.zw, 1.0) * g_screen.xy - 1.0));
    float value5 = min(value4.x, sum.z);
    uint value6 = uint(g_maskMap.Load(int3(int(value5), int(min(value.y, sum.y)), 0)).x * 255.0 + 0.5);
    uint value7 = value6 & 63u;
    float3 sum1 = value.xyy + float3(0.0, -2.0, 2.0);
    uint value8 = uint(g_maskMap.Load(int3(int2(abs(sum1.xy)), 0)).x * 255.0 + 0.5);
    float value9 = min(value.x, sum1.x);
    uint value10 = uint(g_maskMap.Load(int3(int(value9), int(min(value4.y, sum1.z)), 0)).x * 255.0 + 0.5);
    uint value11 = value10 & 63u;
    uint value12 = value8 & 63u;
    uint value13 = value3 != 0u ? value3 : value7 != 0u ? value7 : value3;
    bool condition = ((value2 | value6) & 63u) != 0u && value7 != value3;
    bool condition1 = value11 != value12;
    bool condition2 = value12 != 0u;
    uint value14 = condition2 ? value12 : value11 != 0u ? value11 : condition2 ? value12 : value13;
    uint value15 = condition ? value13 : condition1 && ((value8 | value10) & 63u) != 0u
        ? (condition1 ? value14 : value13) : 0u;
    float4 value16;

    if (value1 != 0u)
    {
        if ((value1 & 128u) != 0u)
        {
            if (value15 != 0u)
            {
                value16 = g_edgeColors[value1 & 63u];
            }
            else
            {
                value16 = g_fillColors[value1 & 63u];
            }
        }
        else
        {
            value16 = value15 != 0u ? g_edgeColors[value1 & 63u] : float4(0.0, 0.0, 0.0, g_edgeColors[value15].w);
        }
    }
    else
    {
        value16 = g_edgeColors[value15];
    }

    output.sv_target0 = value16;

    return output;
}

technique Apply
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique ApplySimple
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique DebugView
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique DetectEdges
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
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry5(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique DetectEdgesAndApply
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry6(g_destructibleOverlayMode, g_overlayMode);
    }
}

technique DetectEdgesAndApplySimple
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = NONE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique DetectEdgesSimple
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
            CullMode = CW;
            FillMode = SOLID;
            StencilFunc = NOTEQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 15;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = ALL;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry4();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

