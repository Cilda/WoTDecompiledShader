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
float4 g_hdrColorMapDRRParams;
float4 g_kernel[16];
float g_sssWidth;
float g_followSurface;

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
Texture2D g_hdrColorMap;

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
sampler g_hdrColorMapSampler = sampler_state
{
    Texture = g_hdrColorMap;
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

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = 0.0;

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 gBufferChannel2Sample = g_GBufferChannel2.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0);
    float value = ceil(g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product, 0.0).w * 255.0);
    float value1 = value >= 128.0 ? value - 128.0 : value;
    float value2 = value1 >= 64.0 ? value1 - 64.0 : value1;
    float value3 = value2 >= 32.0 ? value2 - 32.0 : value2;

    if (!(gBufferChannel2Sample.w == 0.003921569 && value3 - float(int(value3) / 8) * 8.0 == 6.0))
    {
        discard;
    }

    output.sv_target0 = 1.0;

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float product = g_cameraPos.w * 0.5;
    float ratio = 1.0 / (sin(product) / cos(product));
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float product2 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).x)
        * g_farPlane.x;
    float product3 = ratio * g_sssWidth * 10.0;
    float product4 = ratio / product2 * g_sssWidth * 0.01
        * g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).z * 0.33333334;
    float sum = g_kernel[1].w * product4 + product1.x;
    float sum1 = g_kernel[1].w * 0.0 + product1.y;
    float4 hdrColorMapSample = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum, sum1), 0.0, 0.0));
    float product5 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum, sum1),
        0.0).x) * g_farPlane.x);
    float dotProduct = dot(hdrColorMapSample.xyz, float3(1.0, 1.0, 1.0));
    float4 hdrColorMapSample1 = tex2Dlod(g_hdrColorMapSampler, float4(product1, 0.0, 0.0));
    float3 sum2 = hdrColorMapSample1.xyz * g_kernel[0].xyz
        + lerp(hdrColorMapSample.xyz, hdrColorMapSample1.xyz,
        saturate(product5 * g_followSurface + (dotProduct == 0.0 ? 1.0 : 0.0))) * g_kernel[1].xyz;
    float sum3 = g_kernel[2].w * product4 + product1.x;
    float sum4 = g_kernel[2].w * 0.0 + product1.y;
    float4 hdrColorMapSample2 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum3, sum4), 0.0, 0.0));
    float product6 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum3, sum4),
        0.0).x) * g_farPlane.x);
    float3 sum5 = g_kernel[2].xyz
        * lerp(hdrColorMapSample2.xyz, hdrColorMapSample1.xyz,
        saturate(product6 * g_followSurface + (dot(hdrColorMapSample2.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum2;
    float sum6 = g_kernel[3].w * product4 + product1.x;
    float sum7 = g_kernel[3].w * 0.0 + product1.y;
    float4 hdrColorMapSample3 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum6, sum7), 0.0, 0.0));
    float product7 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum6, sum7),
        0.0).x) * g_farPlane.x);
    float3 sum8 = g_kernel[3].xyz
        * lerp(hdrColorMapSample3.xyz, hdrColorMapSample1.xyz,
        saturate(product7 * g_followSurface + (dot(hdrColorMapSample3.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum5;
    float sum9 = g_kernel[4].w * product4 + product1.x;
    float sum10 = g_kernel[4].w * 0.0 + product1.y;
    float4 hdrColorMapSample4 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum9, sum10), 0.0, 0.0));
    float product8 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum9, sum10),
        0.0).x) * g_farPlane.x);
    float3 sum11 = g_kernel[4].xyz
        * lerp(hdrColorMapSample4.xyz, hdrColorMapSample1.xyz,
        saturate(product8 * g_followSurface + (dot(hdrColorMapSample4.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum8;
    float sum12 = g_kernel[5].w * product4 + product1.x;
    float sum13 = g_kernel[5].w * 0.0 + product1.y;
    float4 hdrColorMapSample5 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum12, sum13), 0.0, 0.0));
    float product9 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum12, sum13),
        0.0).x) * g_farPlane.x);
    float3 sum14 = g_kernel[5].xyz
        * lerp(hdrColorMapSample5.xyz, hdrColorMapSample1.xyz,
        saturate(product9 * g_followSurface + (dot(hdrColorMapSample5.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum11;
    float sum15 = g_kernel[6].w * product4 + product1.x;
    float sum16 = g_kernel[6].w * 0.0 + product1.y;
    float4 hdrColorMapSample6 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum15, sum16), 0.0, 0.0));
    float product10 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum15, sum16),
        0.0).x) * g_farPlane.x);
    float3 sum17 = g_kernel[6].xyz
        * lerp(hdrColorMapSample6.xyz, hdrColorMapSample1.xyz,
        saturate(product10 * g_followSurface
        + (dot(hdrColorMapSample6.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum14;
    float sum18 = g_kernel[7].w * product4 + product1.x;
    float sum19 = g_kernel[7].w * 0.0 + product1.y;
    float4 hdrColorMapSample7 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum18, sum19), 0.0, 0.0));
    float product11 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum18, sum19),
        0.0).x) * g_farPlane.x);
    float3 sum20 = g_kernel[7].xyz
        * lerp(hdrColorMapSample7.xyz, hdrColorMapSample1.xyz,
        saturate(product11 * g_followSurface
        + (dot(hdrColorMapSample7.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum17;
    float sum21 = g_kernel[8].w * product4 + product1.x;
    float sum22 = g_kernel[8].w * 0.0 + product1.y;
    float4 hdrColorMapSample8 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum21, sum22), 0.0, 0.0));
    float product12 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum21, sum22),
        0.0).x) * g_farPlane.x);
    float3 sum23 = g_kernel[8].xyz
        * lerp(hdrColorMapSample8.xyz, hdrColorMapSample1.xyz,
        saturate(product12 * g_followSurface
        + (dot(hdrColorMapSample8.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum20;
    float sum24 = g_kernel[9].w * product4 + product1.x;
    float sum25 = g_kernel[9].w * 0.0 + product1.y;
    float4 hdrColorMapSample9 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum24, sum25), 0.0, 0.0));
    float product13 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum24, sum25),
        0.0).x) * g_farPlane.x);
    float3 sum26 = g_kernel[9].xyz
        * lerp(hdrColorMapSample9.xyz, hdrColorMapSample1.xyz,
        saturate(product13 * g_followSurface
        + (dot(hdrColorMapSample9.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum23;
    float sum27 = g_kernel[10].w * product4 + product1.x;
    float sum28 = g_kernel[10].w * 0.0 + product1.y;
    float4 hdrColorMapSample10 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum27, sum28), 0.0, 0.0));
    float product14 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum27, sum28),
        0.0).x) * g_farPlane.x);
    float3 sum29 = g_kernel[10].xyz
        * lerp(hdrColorMapSample10.xyz, hdrColorMapSample1.xyz,
        saturate(product14 * g_followSurface
        + (dot(hdrColorMapSample10.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum26;
    float sum30 = g_kernel[11].w * product4 + product1.x;
    float sum31 = g_kernel[11].w * 0.0 + product1.y;
    float4 hdrColorMapSample11 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum30, sum31), 0.0, 0.0));
    float product15 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum30, sum31),
        0.0).x) * g_farPlane.x);
    float3 sum32 = g_kernel[11].xyz
        * lerp(hdrColorMapSample11.xyz, hdrColorMapSample1.xyz,
        saturate(product15 * g_followSurface
        + (dot(hdrColorMapSample11.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum29;
    float sum33 = g_kernel[12].w * product4 + product1.x;
    float sum34 = g_kernel[12].w * 0.0 + product1.y;
    float4 hdrColorMapSample12 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum33, sum34), 0.0, 0.0));
    float product16 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum33, sum34),
        0.0).x) * g_farPlane.x);
    float3 sum35 = g_kernel[12].xyz
        * lerp(hdrColorMapSample12.xyz, hdrColorMapSample1.xyz,
        saturate(product16 * g_followSurface
        + (dot(hdrColorMapSample12.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum32;
    float sum36 = g_kernel[13].w * product4 + product1.x;
    float sum37 = g_kernel[13].w * 0.0 + product1.y;
    float4 hdrColorMapSample13 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum36, sum37), 0.0, 0.0));
    float product17 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum36, sum37),
        0.0).x) * g_farPlane.x);
    float3 sum38 = g_kernel[13].xyz
        * lerp(hdrColorMapSample13.xyz, hdrColorMapSample1.xyz,
        saturate(product17 * g_followSurface
        + (dot(hdrColorMapSample13.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum35;
    float sum39 = g_kernel[14].w * product4 + product1.x;
    float sum40 = g_kernel[14].w * 0.0 + product1.y;
    float sum41 = g_kernel[15].w * product4 + product1.x;
    float sum42 = g_kernel[15].w * 0.0 + product1.y;
    float4 hdrColorMapSample14 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum39, sum40), 0.0, 0.0));
    float product18 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum39, sum40),
        0.0).x) * g_farPlane.x);
    float3 sum43 = g_kernel[14].xyz
        * lerp(hdrColorMapSample14.xyz, hdrColorMapSample1.xyz,
        saturate(product18 * g_followSurface
        + (dot(hdrColorMapSample14.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum38;
    float4 hdrColorMapSample15 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum41, sum42), 0.0, 0.0));
    float product19 = abs(product2
        - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum41, sum42), 0.0).x)
        * g_farPlane.x) * product3;

    output.sv_target0 = float4(g_kernel[15].xyz
        * lerp(hdrColorMapSample15.xyz, hdrColorMapSample1.xyz,
        saturate(product19 * g_followSurface
        + (dot(hdrColorMapSample15.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum43, hdrColorMapSample1.w);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float product = g_cameraPos.w * 0.5;
    float ratio = 1.0 / (sin(product) / cos(product));
    float2 product1 = input.sv_position0.xy * g_screen.zw;
    float product2 = abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0).x)
        * g_farPlane.x;
    float product3 = ratio * g_sssWidth * 10.0;
    float4 gBufferChannel0Sample = g_GBufferChannel0.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, product1, 0.0);
    float product4 = gBufferChannel0Sample.z * 0.0;
    float product5 = ratio / product2 * g_sssWidth * 0.01 * gBufferChannel0Sample.z * 0.33333334;
    float sum = g_kernel[1].w * product4 + product1.x;
    float sum1 = g_kernel[1].w * product5 + product1.y;
    float4 hdrColorMapSample = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum, sum1), 0.0, 0.0));
    float product6 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum, sum1),
        0.0).x) * g_farPlane.x);
    float dotProduct = dot(hdrColorMapSample.xyz, float3(1.0, 1.0, 1.0));
    float4 hdrColorMapSample1 = tex2Dlod(g_hdrColorMapSampler, float4(product1, 0.0, 0.0));
    float3 sum2 = hdrColorMapSample1.xyz * g_kernel[0].xyz
        + lerp(hdrColorMapSample.xyz, hdrColorMapSample1.xyz,
        saturate(product6 * g_followSurface + (dotProduct == 0.0 ? 1.0 : 0.0))) * g_kernel[1].xyz;
    float sum3 = g_kernel[2].w * product4 + product1.x;
    float sum4 = g_kernel[2].w * product5 + product1.y;
    float4 hdrColorMapSample2 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum3, sum4), 0.0, 0.0));
    float product7 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum3, sum4),
        0.0).x) * g_farPlane.x);
    float3 sum5 = g_kernel[2].xyz
        * lerp(hdrColorMapSample2.xyz, hdrColorMapSample1.xyz,
        saturate(product7 * g_followSurface + (dot(hdrColorMapSample2.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum2;
    float sum6 = g_kernel[3].w * product4 + product1.x;
    float sum7 = g_kernel[3].w * product5 + product1.y;
    float4 hdrColorMapSample3 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum6, sum7), 0.0, 0.0));
    float product8 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum6, sum7),
        0.0).x) * g_farPlane.x);
    float3 sum8 = g_kernel[3].xyz
        * lerp(hdrColorMapSample3.xyz, hdrColorMapSample1.xyz,
        saturate(product8 * g_followSurface + (dot(hdrColorMapSample3.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum5;
    float sum9 = g_kernel[4].w * product4 + product1.x;
    float sum10 = g_kernel[4].w * product5 + product1.y;
    float4 hdrColorMapSample4 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum9, sum10), 0.0, 0.0));
    float product9 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum9, sum10),
        0.0).x) * g_farPlane.x);
    float3 sum11 = g_kernel[4].xyz
        * lerp(hdrColorMapSample4.xyz, hdrColorMapSample1.xyz,
        saturate(product9 * g_followSurface + (dot(hdrColorMapSample4.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0)))
        + sum8;
    float sum12 = g_kernel[5].w * product4 + product1.x;
    float sum13 = g_kernel[5].w * product5 + product1.y;
    float4 hdrColorMapSample5 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum12, sum13), 0.0, 0.0));
    float product10 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum12, sum13),
        0.0).x) * g_farPlane.x);
    float3 sum14 = g_kernel[5].xyz
        * lerp(hdrColorMapSample5.xyz, hdrColorMapSample1.xyz,
        saturate(product10 * g_followSurface
        + (dot(hdrColorMapSample5.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum11;
    float sum15 = g_kernel[6].w * product4 + product1.x;
    float sum16 = g_kernel[6].w * product5 + product1.y;
    float4 hdrColorMapSample6 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum15, sum16), 0.0, 0.0));
    float product11 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum15, sum16),
        0.0).x) * g_farPlane.x);
    float3 sum17 = g_kernel[6].xyz
        * lerp(hdrColorMapSample6.xyz, hdrColorMapSample1.xyz,
        saturate(product11 * g_followSurface
        + (dot(hdrColorMapSample6.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum14;
    float sum18 = g_kernel[7].w * product4 + product1.x;
    float sum19 = g_kernel[7].w * product5 + product1.y;
    float4 hdrColorMapSample7 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum18, sum19), 0.0, 0.0));
    float product12 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum18, sum19),
        0.0).x) * g_farPlane.x);
    float3 sum20 = g_kernel[7].xyz
        * lerp(hdrColorMapSample7.xyz, hdrColorMapSample1.xyz,
        saturate(product12 * g_followSurface
        + (dot(hdrColorMapSample7.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum17;
    float sum21 = g_kernel[8].w * product4 + product1.x;
    float sum22 = g_kernel[8].w * product5 + product1.y;
    float4 hdrColorMapSample8 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum21, sum22), 0.0, 0.0));
    float product13 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum21, sum22),
        0.0).x) * g_farPlane.x);
    float3 sum23 = g_kernel[8].xyz
        * lerp(hdrColorMapSample8.xyz, hdrColorMapSample1.xyz,
        saturate(product13 * g_followSurface
        + (dot(hdrColorMapSample8.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum20;
    float sum24 = g_kernel[9].w * product4 + product1.x;
    float sum25 = g_kernel[9].w * product5 + product1.y;
    float4 hdrColorMapSample9 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum24, sum25), 0.0, 0.0));
    float product14 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum24, sum25),
        0.0).x) * g_farPlane.x);
    float3 sum26 = g_kernel[9].xyz
        * lerp(hdrColorMapSample9.xyz, hdrColorMapSample1.xyz,
        saturate(product14 * g_followSurface
        + (dot(hdrColorMapSample9.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum23;
    float sum27 = g_kernel[10].w * product4 + product1.x;
    float sum28 = g_kernel[10].w * product5 + product1.y;
    float4 hdrColorMapSample10 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum27, sum28), 0.0, 0.0));
    float product15 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum27, sum28),
        0.0).x) * g_farPlane.x);
    float3 sum29 = g_kernel[10].xyz
        * lerp(hdrColorMapSample10.xyz, hdrColorMapSample1.xyz,
        saturate(product15 * g_followSurface
        + (dot(hdrColorMapSample10.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum26;
    float sum30 = g_kernel[11].w * product4 + product1.x;
    float sum31 = g_kernel[11].w * product5 + product1.y;
    float4 hdrColorMapSample11 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum30, sum31), 0.0, 0.0));
    float product16 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum30, sum31),
        0.0).x) * g_farPlane.x);
    float3 sum32 = g_kernel[11].xyz
        * lerp(hdrColorMapSample11.xyz, hdrColorMapSample1.xyz,
        saturate(product16 * g_followSurface
        + (dot(hdrColorMapSample11.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum29;
    float sum33 = g_kernel[12].w * product4 + product1.x;
    float sum34 = g_kernel[12].w * product5 + product1.y;
    float4 hdrColorMapSample12 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum33, sum34), 0.0, 0.0));
    float product17 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum33, sum34),
        0.0).x) * g_farPlane.x);
    float3 sum35 = g_kernel[12].xyz
        * lerp(hdrColorMapSample12.xyz, hdrColorMapSample1.xyz,
        saturate(product17 * g_followSurface
        + (dot(hdrColorMapSample12.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum32;
    float sum36 = g_kernel[13].w * product4 + product1.x;
    float sum37 = g_kernel[13].w * product5 + product1.y;
    float4 hdrColorMapSample13 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum36, sum37), 0.0, 0.0));
    float product18 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum36, sum37),
        0.0).x) * g_farPlane.x);
    float3 sum38 = g_kernel[13].xyz
        * lerp(hdrColorMapSample13.xyz, hdrColorMapSample1.xyz,
        saturate(product18 * g_followSurface
        + (dot(hdrColorMapSample13.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum35;
    float sum39 = g_kernel[14].w * product4 + product1.x;
    float sum40 = g_kernel[14].w * product5 + product1.y;
    float sum41 = g_kernel[15].w * product4 + product1.x;
    float sum42 = g_kernel[15].w * product5 + product1.y;
    float4 hdrColorMapSample14 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum39, sum40), 0.0, 0.0));
    float product19 = product3
        * abs(product2 - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum39, sum40),
        0.0).x) * g_farPlane.x);
    float3 sum43 = g_kernel[14].xyz
        * lerp(hdrColorMapSample14.xyz, hdrColorMapSample1.xyz,
        saturate(product19 * g_followSurface
        + (dot(hdrColorMapSample14.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum38;
    float4 hdrColorMapSample15 = tex2Dlod(g_hdrColorMapSampler, float4(float2(sum41, sum42), 0.0, 0.0));
    float product20 = abs(product2
        - abs(g_hierarchicalZMap.SampleLevel(SS_FILTER_POINT_ADDRESS_CLAMP_shared, float2(sum41, sum42), 0.0).x)
        * g_farPlane.x) * product3;

    output.sv_target0 = float4(g_kernel[15].xyz
        * lerp(hdrColorMapSample15.xyz, hdrColorMapSample1.xyz,
        saturate(product20 * g_followSurface
        + (dot(hdrColorMapSample15.xyz, float3(1.0, 1.0, 1.0)) == 0.0 ? 1.0 : 0.0))) + sum43, hdrColorMapSample1.w);

    return output;
}

technique MainHB
{
    pass StencilClear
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
            StencilFunc = ALWAYS;
            StencilFail = ZERO;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 0;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
    pass StencilUp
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
            StencilFunc = ALWAYS;
            StencilFail = ZERO;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = NONE;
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
            StencilRef = 1;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique MainVB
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
            StencilRef = 1;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

