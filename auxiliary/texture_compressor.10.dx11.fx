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
float4 g_params;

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
selection bool g_useDepthMask = false : [true, false];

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
Texture2D g_srcTexture;

sampler g_srcTexturePointSampler = sampler_state
{
    Texture = g_srcTexture;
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
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_1
{
    uint4 sv_target0 : SV_Target0;
};

struct PS_OUTPUT_2
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.5, 1.0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float value = max(srcTextureSample1.x, srcTextureSample3.x);
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float value1 = max(max(srcTextureSample7.x,
        max(max(srcTextureSample.x,
        max(srcTextureSample5.x, max(max(srcTextureSample2.x, value), srcTextureSample4.x))), srcTextureSample6.x)),
        srcTextureSample8.x);
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float value2 = max(srcTextureSample13.x,
        max(srcTextureSample15.x,
        max(max(srcTextureSample12.x,
        max(max(max(srcTextureSample9.x, value1), srcTextureSample10.x), srcTextureSample11.x)),
        srcTextureSample14.x)));
    float value3 = min(srcTextureSample1.x, srcTextureSample3.x);
    float value4 = min(srcTextureSample8.x,
        min(srcTextureSample7.x,
        min(srcTextureSample6.x,
        min(srcTextureSample.x, min(srcTextureSample5.x,
        min(srcTextureSample4.x, min(srcTextureSample2.x, value3)))))));
    float value5 = min(srcTextureSample13.x,
        min(srcTextureSample15.x,
        min(srcTextureSample14.x,
        min(srcTextureSample12.x,
        min(srcTextureSample11.x, min(srcTextureSample10.x, min(srcTextureSample9.x, value4)))))));
    float sum6 = value2 - value5;
    float sum7 = floor(value5 * 255.0) * 256.0 + floor(value2 * 255.0);
    float2 product1 = sum6 * float2(0.5, 4.0);
    float sum8 = value5 * 7.0 - product1.x;
    float sum9 = srcTextureSample3.x * 7.0 - sum8;
    float product2 = -sum6 * 4.0;
    bool condition = product1.y < sum9;
    float value6 = condition ? product2 + sum9 : sum9;
    float product3 = -sum6 * 2.0;
    float sum10 = sum6 * 2.0;
    bool condition1 = sum10 < value6;
    float value7 = condition1 ? (condition ? 6.0 : 2.0) : condition ? 4.0 : 0.0;
    float value8 = sum6 < (condition1 ? product3 + value6 : value6) ? value7 + 1.0 : value7;
    float value9 = 0.0 < value8 ? 8.0 - value8 : 0.0;
    float sum11 = srcTextureSample1.x * 7.0 - sum8;
    bool condition2 = product1.y < sum11;
    float value10 = condition2 ? product2 + sum11 : sum11;
    bool condition3 = sum10 < value10;
    float value11 = condition3 ? (condition2 ? 6.0 : 2.0) : condition2 ? 4.0 : 0.0;
    float value12 = sum6 < (condition3 ? product3 + value10 : value10) ? value11 + 1.0 : value11;
    float value13 = 0.0 < value12 ? 8.0 - value12 : 0.0;
    float sum12 = (value13 < 2.0 ? 1.0 - value13 : value13) * 8.0 + (value9 < 2.0 ? 1.0 - value9 : value9);
    float sum13 = srcTextureSample2.x * 7.0 - sum8;
    bool condition4 = product1.y < sum13;
    float value14 = condition4 ? product2 + sum13 : sum13;
    bool condition5 = sum10 < value14;
    float value15 = condition5 ? (condition4 ? 6.0 : 2.0) : condition4 ? 4.0 : 0.0;
    float value16 = sum6 < (condition5 ? product3 + value14 : value14) ? value15 + 1.0 : value15;
    float value17 = 0.0 < value16 ? 8.0 - value16 : 0.0;
    bool condition6 = value17 < 2.0;
    float sum14 = srcTextureSample4.x * 7.0 - sum8;
    bool condition7 = product1.y < sum14;
    float value18 = condition7 ? product2 + sum14 : sum14;
    bool condition8 = sum10 < value18;
    float value19 = condition8 ? (condition7 ? 6.0 : 2.0) : condition7 ? 4.0 : 0.0;
    float value20 = sum6 < (condition8 ? product3 + value18 : value18) ? value19 + 1.0 : value19;
    float value21 = 0.0 < value20 ? 8.0 - value20 : 0.0;
    float sum15 = (value21 < 2.0 ? 1.0 - value21 : value21) * 512.0
        + ((condition6 ? 1.0 - value17 : value17) * 64.0 + sum12);
    float sum16 = srcTextureSample5.x * 7.0 - sum8;
    bool condition9 = product1.y < sum16;
    float value22 = condition9 ? product2 + sum16 : sum16;
    bool condition10 = sum10 < value22;
    float value23 = condition10 ? (condition9 ? 6.0 : 2.0) : condition9 ? 4.0 : 0.0;
    float value24 = sum6 < (condition10 ? product3 + value22 : value22) ? value23 + 1.0 : value23;
    float value25 = 0.0 < value24 ? 8.0 - value24 : 0.0;
    bool condition11 = value25 < 2.0;
    float sum17 = srcTextureSample.x * 7.0 - sum8;
    bool condition12 = product1.y < sum17;
    float value26 = condition12 ? product2 + sum17 : sum17;
    bool condition13 = sum10 < value26;
    float value27 = condition13 ? (condition12 ? 6.0 : 2.0) : condition12 ? 4.0 : 0.0;
    float value28 = sum6 < (condition13 ? product3 + value26 : value26) ? value27 + 1.0 : value27;
    float value29 = 0.0 < value28 ? 8.0 - value28 : 0.0;
    float sum18 = (value29 < 2.0 ? 1.0 - value29 : value29) * 32768.0
        + ((condition11 ? 1.0 - value25 : value25) * 4096.0 + sum15);
    float value30 = floor(sum18 * 0.000015258789);
    float sum19 = srcTextureSample6.x * 7.0 - sum8;
    bool condition14 = product1.y < sum19;
    float value31 = condition14 ? product2 + sum19 : sum19;
    bool condition15 = sum10 < value31;
    float value32 = condition15 ? (condition14 ? 6.0 : 2.0) : condition14 ? 4.0 : 0.0;
    float value33 = sum6 < (condition15 ? product3 + value31 : value31) ? value32 + 1.0 : value32;
    float value34 = 0.0 < value33 ? 8.0 - value33 : 0.0;
    float sum20 = (value34 < 2.0 ? 1.0 - value34 : value34) * 4.0 + value30;
    float sum21 = sum18 - value30 * 65536.0;
    float sum22 = srcTextureSample7.x * 7.0 - sum8;
    bool condition16 = product1.y < sum22;
    float value35 = condition16 ? product2 + sum22 : sum22;
    bool condition17 = sum10 < value35;
    float value36 = condition17 ? (condition16 ? 6.0 : 2.0) : condition16 ? 4.0 : 0.0;
    float value37 = sum6 < (condition17 ? product3 + value35 : value35) ? value36 + 1.0 : value36;
    float value38 = 0.0 < value37 ? 8.0 - value37 : 0.0;
    bool condition18 = value38 < 2.0;
    float sum23 = srcTextureSample8.x * 7.0 - sum8;
    bool condition19 = product1.y < sum23;
    float value39 = condition19 ? product2 + sum23 : sum23;
    bool condition20 = sum10 < value39;
    float value40 = condition20 ? (condition19 ? 6.0 : 2.0) : condition19 ? 4.0 : 0.0;
    float value41 = sum6 < (condition20 ? product3 + value39 : value39) ? value40 + 1.0 : value40;
    float value42 = 0.0 < value41 ? 8.0 - value41 : 0.0;
    float sum24 = (value42 < 2.0 ? 1.0 - value42 : value42) * 256.0
        + ((condition18 ? 1.0 - value38 : value38) * 32.0 + sum20);
    float sum25 = srcTextureSample9.x * 7.0 - sum8;
    bool condition21 = product1.y < sum25;
    float value43 = condition21 ? product2 + sum25 : sum25;
    bool condition22 = sum10 < value43;
    float value44 = condition22 ? (condition21 ? 6.0 : 2.0) : condition21 ? 4.0 : 0.0;
    float value45 = sum6 < (condition22 ? product3 + value43 : value43) ? value44 + 1.0 : value44;
    float value46 = 0.0 < value45 ? 8.0 - value45 : 0.0;
    bool condition23 = value46 < 2.0;
    float sum26 = srcTextureSample10.x * 7.0 - sum8;
    bool condition24 = product1.y < sum26;
    float value47 = condition24 ? product2 + sum26 : sum26;
    bool condition25 = sum10 < value47;
    float value48 = condition25 ? (condition24 ? 6.0 : 2.0) : condition24 ? 4.0 : 0.0;
    float value49 = sum6 < (condition25 ? product3 + value47 : value47) ? value48 + 1.0 : value48;
    float value50 = 0.0 < value49 ? 8.0 - value49 : 0.0;
    float sum27 = (value50 < 2.0 ? 1.0 - value50 : value50) * 16384.0
        + ((condition23 ? 1.0 - value46 : value46) * 2048.0 + sum24);
    float value51 = floor(sum27 * 0.000015258789);
    float sum28 = srcTextureSample11.x * 7.0 - sum8;
    bool condition26 = product1.y < sum28;
    float value52 = condition26 ? product2 + sum28 : sum28;
    bool condition27 = sum10 < value52;
    float value53 = condition27 ? (condition26 ? 6.0 : 2.0) : condition26 ? 4.0 : 0.0;
    float value54 = sum6 < (condition27 ? product3 + value52 : value52) ? value53 + 1.0 : value53;
    float value55 = 0.0 < value54 ? 8.0 - value54 : 0.0;
    float sum29 = (value55 < 2.0 ? 1.0 - value55 : value55) * 2.0 + value51;
    float sum30 = sum27 - value51 * 65536.0;
    float sum31 = srcTextureSample12.x * 7.0 - sum8;
    bool condition28 = product1.y < sum31;
    float value56 = condition28 ? product2 + sum31 : sum31;
    bool condition29 = sum10 < value56;
    float value57 = condition29 ? (condition28 ? 6.0 : 2.0) : condition28 ? 4.0 : 0.0;
    float value58 = sum6 < (condition29 ? product3 + value56 : value56) ? value57 + 1.0 : value57;
    float value59 = 0.0 < value58 ? 8.0 - value58 : 0.0;
    bool condition30 = value59 < 2.0;
    float sum32 = srcTextureSample14.x * 7.0 - sum8;
    bool condition31 = product1.y < sum32;
    float value60 = condition31 ? product2 + sum32 : sum32;
    bool condition32 = sum10 < value60;
    float value61 = condition32 ? (condition31 ? 6.0 : 2.0) : condition31 ? 4.0 : 0.0;
    float value62 = sum6 < (condition32 ? product3 + value60 : value60) ? value61 + 1.0 : value61;
    float value63 = 0.0 < value62 ? 8.0 - value62 : 0.0;
    float sum33 = (value63 < 2.0 ? 1.0 - value63 : value63) * 128.0
        + ((condition30 ? 1.0 - value59 : value59) * 16.0 + sum29);
    float sum34 = srcTextureSample15.x * 7.0 - sum8;
    float sum35 = srcTextureSample13.x * 7.0 - sum8;
    bool condition33 = product1.y < sum34;
    bool condition34 = product1.y < sum35;
    float value64 = condition33 ? product2 + sum34 : sum34;
    bool condition35 = sum10 < value64;
    float value65 = condition35 ? (condition33 ? 6.0 : 2.0) : condition33 ? 4.0 : 0.0;
    float value66 = sum6 < (condition35 ? product3 + value64 : value64) ? value65 + 1.0 : value65;
    float value67 = 0.0 < value66 ? 8.0 - value66 : 0.0;
    bool condition36 = value67 < 2.0;
    float value68 = condition34 ? product2 + sum35 : sum35;
    bool condition37 = sum10 < value68;
    float value69 = condition37 ? (condition34 ? 6.0 : 2.0) : condition34 ? 4.0 : 0.0;
    float value70 = sum6 < (condition37 ? product3 + value68 : value68) ? value69 + 1.0 : value69;
    float value71 = 0.0 < value70 ? 8.0 - value70 : 0.0;
    float sum36 = (value71 < 2.0 ? 1.0 - value71 : value71) * 8192.0
        + ((condition36 ? 1.0 - value67 : value67) * 1024.0 + sum33);

    output.sv_target0 = float4(-(sum7 + 0.5), -(sum21 + 0.5), -(sum30 + 0.5),
        -(sum36 - floor(sum36 * 0.000015258789) * 65536.0 + 0.5));

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float value = max(srcTextureSample1.x, srcTextureSample3.x);
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float value1 = max(max(srcTextureSample7.x,
        max(max(srcTextureSample.x,
        max(srcTextureSample5.x, max(max(srcTextureSample2.x, value), srcTextureSample4.x))), srcTextureSample6.x)),
        srcTextureSample8.x);
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float value2 = max(srcTextureSample13.x,
        max(srcTextureSample15.x,
        max(max(srcTextureSample12.x,
        max(max(max(srcTextureSample9.x, value1), srcTextureSample10.x), srcTextureSample11.x)),
        srcTextureSample14.x)));
    float value3 = min(srcTextureSample1.x, srcTextureSample3.x);
    float value4 = min(srcTextureSample8.x,
        min(srcTextureSample7.x,
        min(srcTextureSample6.x,
        min(srcTextureSample.x, min(srcTextureSample5.x,
        min(srcTextureSample4.x, min(srcTextureSample2.x, value3)))))));
    float value5 = min(srcTextureSample13.x,
        min(srcTextureSample15.x,
        min(srcTextureSample14.x,
        min(srcTextureSample12.x,
        min(srcTextureSample11.x, min(srcTextureSample10.x, min(srcTextureSample9.x, value4)))))));
    float sum6 = value2 - value5;
    float2 product1 = sum6 * float2(0.5, 4.0);
    float sum7 = value5 * 7.0 - product1.x;
    float sum8 = srcTextureSample3.x * 7.0 - sum7;
    float product2 = -sum6 * 4.0;
    bool condition = product1.y < sum8;
    float value6 = condition ? product2 + sum8 : sum8;
    float product3 = -sum6 * 2.0;
    float sum9 = sum6 * 2.0;
    bool condition1 = sum9 < value6;
    float value7 = condition1 ? (condition ? 6.0 : 2.0) : condition ? 4.0 : 0.0;
    float value8 = sum6 < (condition1 ? product3 + value6 : value6) ? value7 + 1.0 : value7;
    float value9 = 0.0 < value8 ? 8.0 - value8 : 0.0;
    float sum10 = srcTextureSample1.x * 7.0 - sum7;
    bool condition2 = product1.y < sum10;
    float value10 = condition2 ? product2 + sum10 : sum10;
    bool condition3 = sum9 < value10;
    float value11 = condition3 ? (condition2 ? 6.0 : 2.0) : condition2 ? 4.0 : 0.0;
    float value12 = sum6 < (condition3 ? product3 + value10 : value10) ? value11 + 1.0 : value11;
    float value13 = 0.0 < value12 ? 8.0 - value12 : 0.0;
    float sum11 = (value13 < 2.0 ? 1.0 - value13 : value13) * 8.0 + (value9 < 2.0 ? 1.0 - value9 : value9);
    float sum12 = srcTextureSample2.x * 7.0 - sum7;
    bool condition4 = product1.y < sum12;
    float value14 = condition4 ? product2 + sum12 : sum12;
    bool condition5 = sum9 < value14;
    float value15 = condition5 ? (condition4 ? 6.0 : 2.0) : condition4 ? 4.0 : 0.0;
    float value16 = sum6 < (condition5 ? product3 + value14 : value14) ? value15 + 1.0 : value15;
    float value17 = 0.0 < value16 ? 8.0 - value16 : 0.0;
    bool condition6 = value17 < 2.0;
    float sum13 = srcTextureSample4.x * 7.0 - sum7;
    bool condition7 = product1.y < sum13;
    float value18 = condition7 ? product2 + sum13 : sum13;
    bool condition8 = sum9 < value18;
    float value19 = condition8 ? (condition7 ? 6.0 : 2.0) : condition7 ? 4.0 : 0.0;
    float value20 = sum6 < (condition8 ? product3 + value18 : value18) ? value19 + 1.0 : value19;
    float value21 = 0.0 < value20 ? 8.0 - value20 : 0.0;
    float sum14 = (value21 < 2.0 ? 1.0 - value21 : value21) * 512.0
        + ((condition6 ? 1.0 - value17 : value17) * 64.0 + sum11);
    float sum15 = srcTextureSample5.x * 7.0 - sum7;
    bool condition9 = product1.y < sum15;
    float value22 = condition9 ? product2 + sum15 : sum15;
    bool condition10 = sum9 < value22;
    float value23 = condition10 ? (condition9 ? 6.0 : 2.0) : condition9 ? 4.0 : 0.0;
    float value24 = sum6 < (condition10 ? product3 + value22 : value22) ? value23 + 1.0 : value23;
    float value25 = 0.0 < value24 ? 8.0 - value24 : 0.0;
    bool condition11 = value25 < 2.0;
    float sum16 = srcTextureSample.x * 7.0 - sum7;
    bool condition12 = product1.y < sum16;
    float value26 = condition12 ? product2 + sum16 : sum16;
    bool condition13 = sum9 < value26;
    float value27 = condition13 ? (condition12 ? 6.0 : 2.0) : condition12 ? 4.0 : 0.0;
    float value28 = sum6 < (condition13 ? product3 + value26 : value26) ? value27 + 1.0 : value27;
    float value29 = 0.0 < value28 ? 8.0 - value28 : 0.0;
    float sum17 = (value29 < 2.0 ? 1.0 - value29 : value29) * 32768.0
        + ((condition11 ? 1.0 - value25 : value25) * 4096.0 + sum14);
    float value30 = floor(sum17 * 0.000015258789);
    float sum18 = srcTextureSample6.x * 7.0 - sum7;
    bool condition14 = product1.y < sum18;
    float value31 = condition14 ? product2 + sum18 : sum18;
    bool condition15 = sum9 < value31;
    float value32 = condition15 ? (condition14 ? 6.0 : 2.0) : condition14 ? 4.0 : 0.0;
    float value33 = sum6 < (condition15 ? product3 + value31 : value31) ? value32 + 1.0 : value32;
    float value34 = 0.0 < value33 ? 8.0 - value33 : 0.0;
    float sum19 = (value34 < 2.0 ? 1.0 - value34 : value34) * 4.0 + value30;
    float sum20 = sum17 - value30 * 65536.0;
    float sum21 = srcTextureSample7.x * 7.0 - sum7;
    bool condition16 = product1.y < sum21;
    float value35 = condition16 ? product2 + sum21 : sum21;
    bool condition17 = sum9 < value35;
    float value36 = condition17 ? (condition16 ? 6.0 : 2.0) : condition16 ? 4.0 : 0.0;
    float value37 = sum6 < (condition17 ? product3 + value35 : value35) ? value36 + 1.0 : value36;
    float value38 = 0.0 < value37 ? 8.0 - value37 : 0.0;
    bool condition18 = value38 < 2.0;
    float sum22 = srcTextureSample8.x * 7.0 - sum7;
    bool condition19 = product1.y < sum22;
    float value39 = condition19 ? product2 + sum22 : sum22;
    bool condition20 = sum9 < value39;
    float value40 = condition20 ? (condition19 ? 6.0 : 2.0) : condition19 ? 4.0 : 0.0;
    float value41 = sum6 < (condition20 ? product3 + value39 : value39) ? value40 + 1.0 : value40;
    float value42 = 0.0 < value41 ? 8.0 - value41 : 0.0;
    float sum23 = (value42 < 2.0 ? 1.0 - value42 : value42) * 256.0
        + ((condition18 ? 1.0 - value38 : value38) * 32.0 + sum19);
    float sum24 = srcTextureSample9.x * 7.0 - sum7;
    bool condition21 = product1.y < sum24;
    float value43 = condition21 ? product2 + sum24 : sum24;
    bool condition22 = sum9 < value43;
    float value44 = condition22 ? (condition21 ? 6.0 : 2.0) : condition21 ? 4.0 : 0.0;
    float value45 = sum6 < (condition22 ? product3 + value43 : value43) ? value44 + 1.0 : value44;
    float value46 = 0.0 < value45 ? 8.0 - value45 : 0.0;
    bool condition23 = value46 < 2.0;
    float sum25 = srcTextureSample10.x * 7.0 - sum7;
    bool condition24 = product1.y < sum25;
    float value47 = condition24 ? product2 + sum25 : sum25;
    bool condition25 = sum9 < value47;
    float value48 = condition25 ? (condition24 ? 6.0 : 2.0) : condition24 ? 4.0 : 0.0;
    float value49 = sum6 < (condition25 ? product3 + value47 : value47) ? value48 + 1.0 : value48;
    float value50 = 0.0 < value49 ? 8.0 - value49 : 0.0;
    float sum26 = (value50 < 2.0 ? 1.0 - value50 : value50) * 16384.0
        + ((condition23 ? 1.0 - value46 : value46) * 2048.0 + sum23);
    float value51 = floor(sum26 * 0.000015258789);
    float sum27 = srcTextureSample11.x * 7.0 - sum7;
    bool condition26 = product1.y < sum27;
    float value52 = condition26 ? product2 + sum27 : sum27;
    bool condition27 = sum9 < value52;
    float value53 = condition27 ? (condition26 ? 6.0 : 2.0) : condition26 ? 4.0 : 0.0;
    float value54 = sum6 < (condition27 ? product3 + value52 : value52) ? value53 + 1.0 : value53;
    float value55 = 0.0 < value54 ? 8.0 - value54 : 0.0;
    float sum28 = (value55 < 2.0 ? 1.0 - value55 : value55) * 2.0 + value51;
    float sum29 = sum26 - value51 * 65536.0;
    float sum30 = srcTextureSample12.x * 7.0 - sum7;
    bool condition28 = product1.y < sum30;
    float value56 = condition28 ? product2 + sum30 : sum30;
    bool condition29 = sum9 < value56;
    float value57 = condition29 ? (condition28 ? 6.0 : 2.0) : condition28 ? 4.0 : 0.0;
    float value58 = sum6 < (condition29 ? product3 + value56 : value56) ? value57 + 1.0 : value57;
    float value59 = 0.0 < value58 ? 8.0 - value58 : 0.0;
    bool condition30 = value59 < 2.0;
    float sum31 = srcTextureSample14.x * 7.0 - sum7;
    bool condition31 = product1.y < sum31;
    float value60 = condition31 ? product2 + sum31 : sum31;
    bool condition32 = sum9 < value60;
    float value61 = condition32 ? (condition31 ? 6.0 : 2.0) : condition31 ? 4.0 : 0.0;
    float value62 = sum6 < (condition32 ? product3 + value60 : value60) ? value61 + 1.0 : value61;
    float value63 = 0.0 < value62 ? 8.0 - value62 : 0.0;
    float sum32 = (value63 < 2.0 ? 1.0 - value63 : value63) * 128.0
        + ((condition30 ? 1.0 - value59 : value59) * 16.0 + sum28);
    float sum33 = srcTextureSample15.x * 7.0 - sum7;
    float sum34 = srcTextureSample13.x * 7.0 - sum7;
    bool condition33 = product1.y < sum33;
    bool condition34 = product1.y < sum34;
    float value64 = condition33 ? product2 + sum33 : sum33;
    bool condition35 = sum9 < value64;
    float value65 = condition35 ? (condition33 ? 6.0 : 2.0) : condition33 ? 4.0 : 0.0;
    float value66 = sum6 < (condition35 ? product3 + value64 : value64) ? value65 + 1.0 : value65;
    float value67 = 0.0 < value66 ? 8.0 - value66 : 0.0;
    bool condition36 = value67 < 2.0;
    float value68 = condition34 ? product2 + sum34 : sum34;
    bool condition37 = sum9 < value68;
    float value69 = condition37 ? (condition34 ? 6.0 : 2.0) : condition34 ? 4.0 : 0.0;
    float value70 = sum6 < (condition37 ? product3 + value68 : value68) ? value69 + 1.0 : value69;
    float value71 = 0.0 < value70 ? 8.0 - value70 : 0.0;
    float sum35 = (value71 < 2.0 ? 1.0 - value71 : value71) * 8192.0
        + ((condition36 ? 1.0 - value67 : value67) * 1024.0 + sum32);
    float sum36 = sum35 - floor(sum35 * 0.000015258789) * 65536.0;
    float sum37 = floor(value5 * 255.0) * 256.0 + floor(value2 * 255.0) + 0.5;

    output.sv_target0 = uint4(uint(abs(sum37)), uint(abs(sum20 + 0.5)), uint(abs(sum29 + 0.5)), uint(abs(sum36 + 0.5)));

    return output;
}

PS_OUTPUT_2 fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float2 value = max(srcTextureSample1.xy, srcTextureSample3.xy);
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float2 value1 = max(max(srcTextureSample7.xy,
        max(max(srcTextureSample.xy,
        max(srcTextureSample5.xy, max(max(srcTextureSample2.xy, value), srcTextureSample4.xy))),
        srcTextureSample6.xy)), srcTextureSample8.xy);
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float2 value2 = max(srcTextureSample13.xy,
        max(srcTextureSample15.xy,
        max(max(srcTextureSample12.xy,
        max(max(max(srcTextureSample9.xy, value1), srcTextureSample10.xy), srcTextureSample11.xy)),
        srcTextureSample14.xy)));
    float2 value3 = min(srcTextureSample1.xy, srcTextureSample3.xy);
    float2 value4 = min(srcTextureSample8.xy,
        min(srcTextureSample7.xy,
        min(srcTextureSample6.xy,
        min(srcTextureSample.xy,
        min(srcTextureSample5.xy, min(srcTextureSample4.xy, min(srcTextureSample2.xy, value3)))))));
    float2 value5 = min(srcTextureSample13.xy,
        min(srcTextureSample15.xy,
        min(srcTextureSample14.xy,
        min(srcTextureSample12.xy,
        min(srcTextureSample11.xy, min(srcTextureSample10.xy, min(srcTextureSample9.xy, value4)))))));
    float2 sum6 = value2 - value5;
    float4 product1 = sum6.yyxx * float4(0.5, 4.0, 0.5, 4.0);
    float2 sum7 = value5 * 7.0 - product1.zx;
    float2 sum8 = srcTextureSample3.xy * 7.0 - sum7;
    float2 product2 = -sum6 * 4.0;
    bool2 condition = product1.yw < sum8.yx;
    float2 value6 = condition ? product2.yx + sum8.yx : sum8.yx;
    float2 product3 = -sum6 * 2.0;
    float2 sum9 = sum6 * 2.0;
    bool2 condition1 = sum9 < value6.yx;
    float2 value7 = condition1 ? (condition.yx ? 6.0 : 2.0) : condition.yx ? 4.0 : 0.0;
    float2 value8 = sum6 < (condition1 ? product3 + value6.yx : value6.yx) ? value7 + 1.0 : value7;
    float2 value9 = 0.0 < value8 ? 8.0 - value8 : 0.0;
    float2 sum10 = srcTextureSample1.xy * 7.0 - sum7;
    bool2 condition2 = product1.yw < sum10.yx;
    float2 value10 = condition2 ? product2.yx + sum10.yx : sum10.yx;
    bool2 condition3 = sum9 < value10.yx;
    float2 value11 = condition3 ? (condition2.yx ? 6.0 : 2.0) : condition2.yx ? 4.0 : 0.0;
    float2 value12 = sum6 < (condition3 ? product3 + value10.yx : value10.yx) ? value11 + 1.0 : value11;
    float2 value13 = 0.0 < value12 ? 8.0 - value12 : 0.0;
    float2 sum11 = (value13 < 2.0 ? 1.0 - value13 : value13) * 8.0 + (value9 < 2.0 ? 1.0 - value9 : value9);
    float2 sum12 = srcTextureSample2.xy * 7.0 - sum7;
    bool2 condition4 = product1.yw < sum12.yx;
    float2 value14 = condition4 ? product2.yx + sum12.yx : sum12.yx;
    bool2 condition5 = sum9 < value14.yx;
    float2 value15 = condition5 ? (condition4.yx ? 6.0 : 2.0) : condition4.yx ? 4.0 : 0.0;
    float2 value16 = sum6 < (condition5 ? product3 + value14.yx : value14.yx) ? value15 + 1.0 : value15;
    float2 value17 = 0.0 < value16 ? 8.0 - value16 : 0.0;
    bool2 condition6 = value17 < 2.0;
    float2 sum13 = srcTextureSample4.xy * 7.0 - sum7;
    bool2 condition7 = product1.yw < sum13.yx;
    float2 value18 = condition7 ? product2.yx + sum13.yx : sum13.yx;
    bool2 condition8 = sum9 < value18.yx;
    float2 value19 = condition8 ? (condition7.yx ? 6.0 : 2.0) : condition7.yx ? 4.0 : 0.0;
    float2 value20 = sum6 < (condition8 ? product3 + value18.yx : value18.yx) ? value19 + 1.0 : value19;
    float2 value21 = 0.0 < value20 ? 8.0 - value20 : 0.0;
    float2 sum14 = (value21 < 2.0 ? 1.0 - value21 : value21) * 512.0
        + ((condition6 ? 1.0 - value17 : value17) * 64.0 + sum11);
    float2 sum15 = srcTextureSample5.xy * 7.0 - sum7;
    bool2 condition9 = product1.yw < sum15.yx;
    float2 value22 = condition9 ? product2.yx + sum15.yx : sum15.yx;
    bool2 condition10 = sum9 < value22.yx;
    float2 value23 = condition10 ? (condition9.yx ? 6.0 : 2.0) : condition9.yx ? 4.0 : 0.0;
    float2 value24 = sum6 < (condition10 ? product3 + value22.yx : value22.yx) ? value23 + 1.0 : value23;
    float2 value25 = 0.0 < value24 ? 8.0 - value24 : 0.0;
    bool2 condition11 = value25 < 2.0;
    float2 sum16 = srcTextureSample.xy * 7.0 - sum7;
    bool2 condition12 = product1.yw < sum16.yx;
    float2 value26 = condition12 ? product2.yx + sum16.yx : sum16.yx;
    bool2 condition13 = sum9 < value26.yx;
    float2 value27 = condition13 ? (condition12.yx ? 6.0 : 2.0) : condition12.yx ? 4.0 : 0.0;
    float2 value28 = sum6 < (condition13 ? product3 + value26.yx : value26.yx) ? value27 + 1.0 : value27;
    float2 value29 = 0.0 < value28 ? 8.0 - value28 : 0.0;
    float2 sum17 = (value29 < 2.0 ? 1.0 - value29 : value29) * 32768.0
        + ((condition11 ? 1.0 - value25 : value25) * 4096.0 + sum14);
    float2 value30 = floor(sum17 * 0.000015258789);
    float2 sum18 = srcTextureSample6.xy * 7.0 - sum7;
    bool2 condition14 = product1.yw < sum18.yx;
    float2 value31 = condition14 ? product2.yx + sum18.yx : sum18.yx;
    bool2 condition15 = sum9 < value31.yx;
    float2 value32 = condition15 ? (condition14.yx ? 6.0 : 2.0) : condition14.yx ? 4.0 : 0.0;
    float2 value33 = sum6 < (condition15 ? product3 + value31.yx : value31.yx) ? value32 + 1.0 : value32;
    float2 value34 = 0.0 < value33 ? 8.0 - value33 : 0.0;
    float2 sum19 = (value34 < 2.0 ? 1.0 - value34 : value34) * 4.0 + value30;
    float2 sum20 = srcTextureSample7.xy * 7.0 - sum7;
    bool2 condition16 = product1.yw < sum20.yx;
    float2 value35 = condition16 ? product2.yx + sum20.yx : sum20.yx;
    bool2 condition17 = sum9 < value35.yx;
    float2 value36 = condition17 ? (condition16.yx ? 6.0 : 2.0) : condition16.yx ? 4.0 : 0.0;
    float2 value37 = sum6 < (condition17 ? product3 + value35.yx : value35.yx) ? value36 + 1.0 : value36;
    float2 value38 = 0.0 < value37 ? 8.0 - value37 : 0.0;
    bool2 condition18 = value38 < 2.0;
    float2 sum21 = srcTextureSample8.xy * 7.0 - sum7;
    bool2 condition19 = product1.yw < sum21.yx;
    float2 value39 = condition19 ? product2.yx + sum21.yx : sum21.yx;
    bool2 condition20 = sum9 < value39.yx;
    float2 value40 = condition20 ? (condition19.yx ? 6.0 : 2.0) : condition19.yx ? 4.0 : 0.0;
    float2 value41 = sum6 < (condition20 ? product3 + value39.yx : value39.yx) ? value40 + 1.0 : value40;
    float2 value42 = 0.0 < value41 ? 8.0 - value41 : 0.0;
    float2 sum22 = (value42 < 2.0 ? 1.0 - value42 : value42) * 256.0
        + ((condition18 ? 1.0 - value38 : value38) * 32.0 + sum19);
    float2 sum23 = srcTextureSample9.xy * 7.0 - sum7;
    bool2 condition21 = product1.yw < sum23.yx;
    float2 value43 = condition21 ? product2.yx + sum23.yx : sum23.yx;
    bool2 condition22 = sum9 < value43.yx;
    float2 value44 = condition22 ? (condition21.yx ? 6.0 : 2.0) : condition21.yx ? 4.0 : 0.0;
    float2 value45 = sum6 < (condition22 ? product3 + value43.yx : value43.yx) ? value44 + 1.0 : value44;
    float2 value46 = 0.0 < value45 ? 8.0 - value45 : 0.0;
    bool2 condition23 = value46 < 2.0;
    float2 sum24 = srcTextureSample10.xy * 7.0 - sum7;
    bool2 condition24 = product1.yw < sum24.yx;
    float2 value47 = condition24 ? product2.yx + sum24.yx : sum24.yx;
    bool2 condition25 = sum9 < value47.yx;
    float2 value48 = condition25 ? (condition24.yx ? 6.0 : 2.0) : condition24.yx ? 4.0 : 0.0;
    float2 value49 = sum6 < (condition25 ? product3 + value47.yx : value47.yx) ? value48 + 1.0 : value48;
    float2 value50 = 0.0 < value49 ? 8.0 - value49 : 0.0;
    float2 sum25 = (value50 < 2.0 ? 1.0 - value50 : value50) * 16384.0
        + ((condition23 ? 1.0 - value46 : value46) * 2048.0 + sum22);
    float2 value51 = floor(sum25 * 0.000015258789);
    float2 sum26 = srcTextureSample11.xy * 7.0 - sum7;
    bool2 condition26 = product1.yw < sum26.yx;
    float2 value52 = condition26 ? product2.yx + sum26.yx : sum26.yx;
    bool2 condition27 = sum9 < value52.yx;
    float2 value53 = condition27 ? (condition26.yx ? 6.0 : 2.0) : condition26.yx ? 4.0 : 0.0;
    float2 value54 = sum6 < (condition27 ? product3 + value52.yx : value52.yx) ? value53 + 1.0 : value53;
    float2 value55 = 0.0 < value54 ? 8.0 - value54 : 0.0;
    float2 sum27 = (value55 < 2.0 ? 1.0 - value55 : value55) * 2.0 + value51;
    float2 sum28 = srcTextureSample12.xy * 7.0 - sum7;
    bool2 condition28 = product1.yw < sum28.yx;
    float2 value56 = condition28 ? product2.yx + sum28.yx : sum28.yx;
    bool2 condition29 = sum9 < value56.yx;
    float2 value57 = condition29 ? (condition28.yx ? 6.0 : 2.0) : condition28.yx ? 4.0 : 0.0;
    float2 value58 = sum6 < (condition29 ? product3 + value56.yx : value56.yx) ? value57 + 1.0 : value57;
    float2 value59 = 0.0 < value58 ? 8.0 - value58 : 0.0;
    bool2 condition30 = value59 < 2.0;
    float2 sum29 = srcTextureSample14.xy * 7.0 - sum7;
    bool2 condition31 = product1.yw < sum29.yx;
    float2 value60 = condition31 ? product2.yx + sum29.yx : sum29.yx;
    bool2 condition32 = sum9 < value60.yx;
    float2 value61 = condition32 ? (condition31.yx ? 6.0 : 2.0) : condition31.yx ? 4.0 : 0.0;
    float2 value62 = sum6 < (condition32 ? product3 + value60.yx : value60.yx) ? value61 + 1.0 : value61;
    float2 value63 = 0.0 < value62 ? 8.0 - value62 : 0.0;
    float2 sum30 = (value63 < 2.0 ? 1.0 - value63 : value63) * 128.0
        + ((condition30 ? 1.0 - value59 : value59) * 16.0 + sum27);
    float2 sum31 = srcTextureSample15.xy * 7.0 - sum7;
    float2 sum32 = srcTextureSample13.xy * 7.0 - sum7;
    bool2 condition33 = product1.yw < sum31.yx;
    bool2 condition34 = product1.yw < sum32.yx;
    float2 value64 = condition33 ? product2.yx + sum31.yx : sum31.yx;
    bool2 condition35 = sum9 < value64.yx;
    float2 value65 = condition35 ? (condition33.yx ? 6.0 : 2.0) : condition33.yx ? 4.0 : 0.0;
    float2 value66 = sum6 < (condition35 ? product3 + value64.yx : value64.yx) ? value65 + 1.0 : value65;
    float2 value67 = 0.0 < value66 ? 8.0 - value66 : 0.0;
    bool2 condition36 = value67 < 2.0;
    float2 value68 = condition34 ? product2.yx + sum32.yx : sum32.yx;
    bool2 condition37 = sum9 < value68.yx;
    float2 value69 = condition37 ? (condition34.yx ? 6.0 : 2.0) : condition34.yx ? 4.0 : 0.0;
    float2 value70 = sum6 < (condition37 ? product3 + value68.yx : value68.yx) ? value69 + 1.0 : value69;
    float2 value71 = 0.0 < value70 ? 8.0 - value70 : 0.0;
    float2 sum33 = (value71 < 2.0 ? 1.0 - value71 : value71) * 8192.0
        + ((condition36 ? 1.0 - value67 : value67) * 1024.0 + sum30);
    float2 sum34 = floor(value5 * 255.0) * 256.0 + floor(value2 * 255.0) + 0.5;
    float2 sum35 = sum17 - value30 * 65536.0 + 0.5;
    float2 sum36 = sum25 - value51 * 65536.0 + 0.5;
    float2 sum37 = sum33 - floor(sum33 * 0.000015258789) * 65536.0 + 0.5;

    output.sv_target0 = float4(-sum34.x, -sum35.x, -sum36.x, -sum37.x);
    output.sv_target1 = float4(-sum34.y, -sum35.y, -sum36.y, -sum37.y);

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float2 value = max(srcTextureSample1.xy, srcTextureSample3.xy);
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float2 value1 = max(max(srcTextureSample7.xy,
        max(max(srcTextureSample.xy,
        max(srcTextureSample5.xy, max(max(srcTextureSample2.xy, value), srcTextureSample4.xy))),
        srcTextureSample6.xy)), srcTextureSample8.xy);
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float2 value2 = max(srcTextureSample13.xy,
        max(srcTextureSample15.xy,
        max(max(srcTextureSample12.xy,
        max(max(max(srcTextureSample9.xy, value1), srcTextureSample10.xy), srcTextureSample11.xy)),
        srcTextureSample14.xy)));
    float2 value3 = min(srcTextureSample1.xy, srcTextureSample3.xy);
    float2 value4 = min(srcTextureSample8.xy,
        min(srcTextureSample7.xy,
        min(srcTextureSample6.xy,
        min(srcTextureSample.xy,
        min(srcTextureSample5.xy, min(srcTextureSample4.xy, min(srcTextureSample2.xy, value3)))))));
    float2 value5 = min(srcTextureSample13.xy,
        min(srcTextureSample15.xy,
        min(srcTextureSample14.xy,
        min(srcTextureSample12.xy,
        min(srcTextureSample11.xy, min(srcTextureSample10.xy, min(srcTextureSample9.xy, value4)))))));
    float2 sum6 = value2 - value5;
    float4 product1 = sum6.yyxx * float4(0.5, 4.0, 0.5, 4.0);
    float2 sum7 = value5 * 7.0 - product1.zx;
    float2 sum8 = srcTextureSample3.xy * 7.0 - sum7;
    float2 product2 = -sum6 * 4.0;
    bool2 condition = product1.yw < sum8.yx;
    float2 value6 = condition ? product2.yx + sum8.yx : sum8.yx;
    float2 product3 = -sum6 * 2.0;
    float2 sum9 = sum6 * 2.0;
    bool2 condition1 = sum9 < value6.yx;
    float2 value7 = condition1 ? (condition.yx ? 6.0 : 2.0) : condition.yx ? 4.0 : 0.0;
    float2 value8 = sum6 < (condition1 ? product3 + value6.yx : value6.yx) ? value7 + 1.0 : value7;
    float2 value9 = 0.0 < value8 ? 8.0 - value8 : 0.0;
    float2 sum10 = srcTextureSample1.xy * 7.0 - sum7;
    bool2 condition2 = product1.yw < sum10.yx;
    float2 value10 = condition2 ? product2.yx + sum10.yx : sum10.yx;
    bool2 condition3 = sum9 < value10.yx;
    float2 value11 = condition3 ? (condition2.yx ? 6.0 : 2.0) : condition2.yx ? 4.0 : 0.0;
    float2 value12 = sum6 < (condition3 ? product3 + value10.yx : value10.yx) ? value11 + 1.0 : value11;
    float2 value13 = 0.0 < value12 ? 8.0 - value12 : 0.0;
    float2 sum11 = (value13 < 2.0 ? 1.0 - value13 : value13) * 8.0 + (value9 < 2.0 ? 1.0 - value9 : value9);
    float2 sum12 = srcTextureSample2.xy * 7.0 - sum7;
    bool2 condition4 = product1.yw < sum12.yx;
    float2 value14 = condition4 ? product2.yx + sum12.yx : sum12.yx;
    bool2 condition5 = sum9 < value14.yx;
    float2 value15 = condition5 ? (condition4.yx ? 6.0 : 2.0) : condition4.yx ? 4.0 : 0.0;
    float2 value16 = sum6 < (condition5 ? product3 + value14.yx : value14.yx) ? value15 + 1.0 : value15;
    float2 value17 = 0.0 < value16 ? 8.0 - value16 : 0.0;
    bool2 condition6 = value17 < 2.0;
    float2 sum13 = srcTextureSample4.xy * 7.0 - sum7;
    bool2 condition7 = product1.yw < sum13.yx;
    float2 value18 = condition7 ? product2.yx + sum13.yx : sum13.yx;
    bool2 condition8 = sum9 < value18.yx;
    float2 value19 = condition8 ? (condition7.yx ? 6.0 : 2.0) : condition7.yx ? 4.0 : 0.0;
    float2 value20 = sum6 < (condition8 ? product3 + value18.yx : value18.yx) ? value19 + 1.0 : value19;
    float2 value21 = 0.0 < value20 ? 8.0 - value20 : 0.0;
    float2 sum14 = (value21 < 2.0 ? 1.0 - value21 : value21) * 512.0
        + ((condition6 ? 1.0 - value17 : value17) * 64.0 + sum11);
    float2 sum15 = srcTextureSample5.xy * 7.0 - sum7;
    bool2 condition9 = product1.yw < sum15.yx;
    float2 value22 = condition9 ? product2.yx + sum15.yx : sum15.yx;
    bool2 condition10 = sum9 < value22.yx;
    float2 value23 = condition10 ? (condition9.yx ? 6.0 : 2.0) : condition9.yx ? 4.0 : 0.0;
    float2 value24 = sum6 < (condition10 ? product3 + value22.yx : value22.yx) ? value23 + 1.0 : value23;
    float2 value25 = 0.0 < value24 ? 8.0 - value24 : 0.0;
    bool2 condition11 = value25 < 2.0;
    float2 sum16 = srcTextureSample.xy * 7.0 - sum7;
    bool2 condition12 = product1.yw < sum16.yx;
    float2 value26 = condition12 ? product2.yx + sum16.yx : sum16.yx;
    bool2 condition13 = sum9 < value26.yx;
    float2 value27 = condition13 ? (condition12.yx ? 6.0 : 2.0) : condition12.yx ? 4.0 : 0.0;
    float2 value28 = sum6 < (condition13 ? product3 + value26.yx : value26.yx) ? value27 + 1.0 : value27;
    float2 value29 = 0.0 < value28 ? 8.0 - value28 : 0.0;
    float2 sum17 = (value29 < 2.0 ? 1.0 - value29 : value29) * 32768.0
        + ((condition11 ? 1.0 - value25 : value25) * 4096.0 + sum14);
    float2 value30 = floor(sum17 * 0.000015258789);
    float2 sum18 = srcTextureSample6.xy * 7.0 - sum7;
    bool2 condition14 = product1.yw < sum18.yx;
    float2 value31 = condition14 ? product2.yx + sum18.yx : sum18.yx;
    bool2 condition15 = sum9 < value31.yx;
    float2 value32 = condition15 ? (condition14.yx ? 6.0 : 2.0) : condition14.yx ? 4.0 : 0.0;
    float2 value33 = sum6 < (condition15 ? product3 + value31.yx : value31.yx) ? value32 + 1.0 : value32;
    float2 value34 = 0.0 < value33 ? 8.0 - value33 : 0.0;
    float2 sum19 = (value34 < 2.0 ? 1.0 - value34 : value34) * 4.0 + value30;
    float2 sum20 = srcTextureSample7.xy * 7.0 - sum7;
    bool2 condition16 = product1.yw < sum20.yx;
    float2 value35 = condition16 ? product2.yx + sum20.yx : sum20.yx;
    bool2 condition17 = sum9 < value35.yx;
    float2 value36 = condition17 ? (condition16.yx ? 6.0 : 2.0) : condition16.yx ? 4.0 : 0.0;
    float2 value37 = sum6 < (condition17 ? product3 + value35.yx : value35.yx) ? value36 + 1.0 : value36;
    float2 value38 = 0.0 < value37 ? 8.0 - value37 : 0.0;
    bool2 condition18 = value38 < 2.0;
    float2 sum21 = srcTextureSample8.xy * 7.0 - sum7;
    bool2 condition19 = product1.yw < sum21.yx;
    float2 value39 = condition19 ? product2.yx + sum21.yx : sum21.yx;
    bool2 condition20 = sum9 < value39.yx;
    float2 value40 = condition20 ? (condition19.yx ? 6.0 : 2.0) : condition19.yx ? 4.0 : 0.0;
    float2 value41 = sum6 < (condition20 ? product3 + value39.yx : value39.yx) ? value40 + 1.0 : value40;
    float2 value42 = 0.0 < value41 ? 8.0 - value41 : 0.0;
    float2 sum22 = (value42 < 2.0 ? 1.0 - value42 : value42) * 256.0
        + ((condition18 ? 1.0 - value38 : value38) * 32.0 + sum19);
    float2 sum23 = srcTextureSample9.xy * 7.0 - sum7;
    bool2 condition21 = product1.yw < sum23.yx;
    float2 value43 = condition21 ? product2.yx + sum23.yx : sum23.yx;
    bool2 condition22 = sum9 < value43.yx;
    float2 value44 = condition22 ? (condition21.yx ? 6.0 : 2.0) : condition21.yx ? 4.0 : 0.0;
    float2 value45 = sum6 < (condition22 ? product3 + value43.yx : value43.yx) ? value44 + 1.0 : value44;
    float2 value46 = 0.0 < value45 ? 8.0 - value45 : 0.0;
    bool2 condition23 = value46 < 2.0;
    float2 sum24 = srcTextureSample10.xy * 7.0 - sum7;
    bool2 condition24 = product1.yw < sum24.yx;
    float2 value47 = condition24 ? product2.yx + sum24.yx : sum24.yx;
    bool2 condition25 = sum9 < value47.yx;
    float2 value48 = condition25 ? (condition24.yx ? 6.0 : 2.0) : condition24.yx ? 4.0 : 0.0;
    float2 value49 = sum6 < (condition25 ? product3 + value47.yx : value47.yx) ? value48 + 1.0 : value48;
    float2 value50 = 0.0 < value49 ? 8.0 - value49 : 0.0;
    float2 sum25 = (value50 < 2.0 ? 1.0 - value50 : value50) * 16384.0
        + ((condition23 ? 1.0 - value46 : value46) * 2048.0 + sum22);
    float2 value51 = floor(sum25 * 0.000015258789);
    float2 sum26 = srcTextureSample11.xy * 7.0 - sum7;
    bool2 condition26 = product1.yw < sum26.yx;
    float2 value52 = condition26 ? product2.yx + sum26.yx : sum26.yx;
    bool2 condition27 = sum9 < value52.yx;
    float2 value53 = condition27 ? (condition26.yx ? 6.0 : 2.0) : condition26.yx ? 4.0 : 0.0;
    float2 value54 = sum6 < (condition27 ? product3 + value52.yx : value52.yx) ? value53 + 1.0 : value53;
    float2 value55 = 0.0 < value54 ? 8.0 - value54 : 0.0;
    float2 sum27 = (value55 < 2.0 ? 1.0 - value55 : value55) * 2.0 + value51;
    float2 sum28 = srcTextureSample12.xy * 7.0 - sum7;
    bool2 condition28 = product1.yw < sum28.yx;
    float2 value56 = condition28 ? product2.yx + sum28.yx : sum28.yx;
    bool2 condition29 = sum9 < value56.yx;
    float2 value57 = condition29 ? (condition28.yx ? 6.0 : 2.0) : condition28.yx ? 4.0 : 0.0;
    float2 value58 = sum6 < (condition29 ? product3 + value56.yx : value56.yx) ? value57 + 1.0 : value57;
    float2 value59 = 0.0 < value58 ? 8.0 - value58 : 0.0;
    bool2 condition30 = value59 < 2.0;
    float2 sum29 = srcTextureSample14.xy * 7.0 - sum7;
    bool2 condition31 = product1.yw < sum29.yx;
    float2 value60 = condition31 ? product2.yx + sum29.yx : sum29.yx;
    bool2 condition32 = sum9 < value60.yx;
    float2 value61 = condition32 ? (condition31.yx ? 6.0 : 2.0) : condition31.yx ? 4.0 : 0.0;
    float2 value62 = sum6 < (condition32 ? product3 + value60.yx : value60.yx) ? value61 + 1.0 : value61;
    float2 value63 = 0.0 < value62 ? 8.0 - value62 : 0.0;
    float2 sum30 = (value63 < 2.0 ? 1.0 - value63 : value63) * 128.0
        + ((condition30 ? 1.0 - value59 : value59) * 16.0 + sum27);
    float2 sum31 = srcTextureSample15.xy * 7.0 - sum7;
    float2 sum32 = srcTextureSample13.xy * 7.0 - sum7;
    bool2 condition33 = product1.yw < sum31.yx;
    bool2 condition34 = product1.yw < sum32.yx;
    float2 value64 = condition33 ? product2.yx + sum31.yx : sum31.yx;
    bool2 condition35 = sum9 < value64.yx;
    float2 value65 = condition35 ? (condition33.yx ? 6.0 : 2.0) : condition33.yx ? 4.0 : 0.0;
    float2 value66 = sum6 < (condition35 ? product3 + value64.yx : value64.yx) ? value65 + 1.0 : value65;
    float2 value67 = 0.0 < value66 ? 8.0 - value66 : 0.0;
    bool2 condition36 = value67 < 2.0;
    float2 value68 = condition34 ? product2.yx + sum32.yx : sum32.yx;
    bool2 condition37 = sum9 < value68.yx;
    float2 value69 = condition37 ? (condition34.yx ? 6.0 : 2.0) : condition34.yx ? 4.0 : 0.0;
    float2 value70 = sum6 < (condition37 ? product3 + value68.yx : value68.yx) ? value69 + 1.0 : value69;
    float2 value71 = 0.0 < value70 ? 8.0 - value70 : 0.0;
    float2 sum33 = (value71 < 2.0 ? 1.0 - value71 : value71) * 8192.0
        + ((condition36 ? 1.0 - value67 : value67) * 1024.0 + sum30);
    float2 sum34 = sum33 - floor(sum33 * 0.000015258789) * 65536.0;
    float2 sum35 = floor(value5 * 255.0) * 256.0 + floor(value2 * 255.0);
    uint2 value72 = uint2(abs(sum17 - value30 * 65536.0 + 0.5)) << 16u | uint2(abs(sum35 + 0.5));
    uint2 value73 = uint2(abs(sum34 + 0.5)) << 16u | uint2(abs(sum25 - value51 * 65536.0 + 0.5));

    output.sv_target0 = uint4(value72.x, value73.x, value72.y, value73.y);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float dotProduct1 = dot(srcTextureSample3.xyz, float3(0.299, 0.587, 0.114));
    float dotProduct2 = dot(srcTextureSample2.xyz, float3(0.299, 0.587, 0.114));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float dotProduct = dot(srcTextureSample1.xyz, float3(0.299, 0.587, 0.114));
    bool condition = dotProduct < dotProduct1;
    float value = condition ? dotProduct : dotProduct1;
    bool condition1 = dotProduct2 < value;
    float value1 = condition1 ? dotProduct2 : value;
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float dotProduct3 = dot(srcTextureSample4.xyz, float3(0.299, 0.587, 0.114));
    bool condition2 = dotProduct3 < value1;
    float3 value2 = condition2 ? srcTextureSample4.xyz : condition1 ? srcTextureSample2.xyz : condition
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value3 = condition2 ? dotProduct3 : value1;
    float dotProduct4 = dot(srcTextureSample5.xyz, float3(0.299, 0.587, 0.114));
    bool condition3 = dotProduct4 < value3;
    float value4 = condition3 ? dotProduct4 : value3;
    float dotProduct5 = dot(srcTextureSample.xyz, float3(0.299, 0.587, 0.114));
    bool condition4 = dotProduct5 < value4;
    float value5 = condition4 ? dotProduct5 : value4;
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float dotProduct6 = dot(srcTextureSample6.xyz, float3(0.299, 0.587, 0.114));
    bool condition5 = dotProduct6 < value5;
    float value6 = condition5 ? dotProduct6 : value5;
    float dotProduct7 = dot(srcTextureSample7.xyz, float3(0.299, 0.587, 0.114));
    bool condition6 = dotProduct7 < value6;
    float value7 = condition6 ? dotProduct7 : value6;
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float dotProduct8 = dot(srcTextureSample8.xyz, float3(0.299, 0.587, 0.114));
    bool condition7 = dotProduct8 < value7;
    float value8 = condition7 ? dotProduct8 : value7;
    float dotProduct9 = dot(srcTextureSample9.xyz, float3(0.299, 0.587, 0.114));
    bool condition8 = dotProduct9 < value8;
    float value9 = condition8 ? dotProduct9 : value8;
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float dotProduct10 = dot(srcTextureSample10.xyz, float3(0.299, 0.587, 0.114));
    bool condition9 = dotProduct10 < value9;
    float3 value10 = condition9 ? srcTextureSample10.xyz : condition8 ? srcTextureSample9.xyz : condition7
        ? srcTextureSample8.xyz : condition6 ? srcTextureSample7.xyz : condition5 ? srcTextureSample6.xyz : condition4
        ? srcTextureSample.xyz : condition3 ? srcTextureSample5.xyz : value2;
    float value11 = condition9 ? dotProduct10 : value9;
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float dotProduct11 = dot(srcTextureSample11.xyz, float3(0.299, 0.587, 0.114));
    bool condition10 = dotProduct11 < value11;
    float value12 = condition10 ? dotProduct11 : value11;
    float dotProduct12 = dot(srcTextureSample12.xyz, float3(0.299, 0.587, 0.114));
    bool condition11 = dotProduct12 < value12;
    float value13 = condition11 ? dotProduct12 : value12;
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float dotProduct13 = dot(srcTextureSample14.xyz, float3(0.299, 0.587, 0.114));
    bool condition12 = dotProduct13 < value13;
    float value14 = condition12 ? dotProduct13 : value13;
    float dotProduct14 = dot(srcTextureSample15.xyz, float3(0.299, 0.587, 0.114));
    bool condition13 = dotProduct14 < value14;
    float dotProduct15 = dot(srcTextureSample13.xyz, float3(0.299, 0.587, 0.114));
    float3 value15 = dotProduct15 < (condition13 ? dotProduct14 : value14) ? srcTextureSample13.xyz : condition13
        ? srcTextureSample15.xyz : condition12 ? srcTextureSample14.xyz : condition11 ? srcTextureSample12.xyz
        : condition10 ? srcTextureSample11.xyz : value10;
    bool condition14 = dotProduct1 < dotProduct;
    float value16 = condition14 ? dotProduct : dotProduct1;
    bool condition15 = value16 < dotProduct2;
    float value17 = condition15 ? dotProduct2 : value16;
    bool condition16 = value17 < dotProduct3;
    float3 value18 = condition16 ? srcTextureSample4.xyz : condition15 ? srcTextureSample2.xyz : condition14
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value19 = condition16 ? dotProduct3 : value17;
    bool condition17 = value19 < dotProduct4;
    float value20 = condition17 ? dotProduct4 : value19;
    bool condition18 = value20 < dotProduct5;
    float value21 = condition18 ? dotProduct5 : value20;
    bool condition19 = value21 < dotProduct6;
    float value22 = condition19 ? dotProduct6 : value21;
    bool condition20 = value22 < dotProduct7;
    float value23 = condition20 ? dotProduct7 : value22;
    bool condition21 = value23 < dotProduct8;
    float value24 = condition21 ? dotProduct8 : value23;
    bool condition22 = value24 < dotProduct9;
    float value25 = condition22 ? dotProduct9 : value24;
    bool condition23 = value25 < dotProduct10;
    float3 value26 = condition23 ? srcTextureSample10.xyz : condition22 ? srcTextureSample9.xyz : condition21
        ? srcTextureSample8.xyz : condition20 ? srcTextureSample7.xyz : condition19 ? srcTextureSample6.xyz
        : condition18 ? srcTextureSample.xyz : condition17 ? srcTextureSample5.xyz : value18;
    float value27 = condition23 ? dotProduct10 : value25;
    bool condition24 = value27 < dotProduct11;
    float value28 = condition24 ? dotProduct11 : value27;
    bool condition25 = value28 < dotProduct12;
    float value29 = condition25 ? dotProduct12 : value28;
    bool condition26 = value29 < dotProduct13;
    float value30 = condition26 ? dotProduct13 : value29;
    bool condition27 = value30 < dotProduct14;
    float3 value31 = (condition27 ? dotProduct14 : value30) < dotProduct15 ? srcTextureSample13.xyz : condition27
        ? srcTextureSample15.xyz : condition26 ? srcTextureSample14.xyz : condition25 ? srcTextureSample12.xyz
        : condition24 ? srcTextureSample11.xyz : value26;
    float3 sum6 = value31 - value15;
    float dotProduct16 = dot(lerp(value31, value15, 0.33333334), sum6);
    float dotProduct17 = dot(lerp(value31, value15, 0.6666667), sum6);
    float dotProduct18 = dot(round(value31 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float dotProduct19 = dot(round(value15 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float product1 = (dotProduct17 + dot(value15, sum6)) * 0.5;
    float product2 = (dot(value31, sum6) + dotProduct16) * 0.5;
    float product3 = (dotProduct16 + dotProduct17) * 0.5;
    float dotProduct20 = dot(sum6, srcTextureSample3.xyz);
    float dotProduct21 = dot(sum6, srcTextureSample1.xyz);
    float dotProduct22 = dot(sum6, srcTextureSample2.xyz);
    float dotProduct23 = dot(sum6, srcTextureSample4.xyz);
    bool condition28 = dotProduct20 < product3;
    bool condition29 = dotProduct21 < product3;
    bool condition30 = dotProduct22 < product3;
    bool condition31 = dotProduct23 < product3;
    float4 value32 = dotProduct18 < dotProduct19 ? float4(0.0, 2.0, 3.0, 1.0) : float4(1.0, 3.0, 2.0, 0.0);
    bool condition32 = dotProduct22 < product1;
    bool condition33 = dotProduct23 < product1;
    float value33 = dotProduct20 < product2 ? value32.z : value32.w;
    float value34 = dotProduct21 < product2 ? value32.z : value32.w;
    float value35 = dotProduct22 < product2 ? value32.z : value32.w;
    float value36 = dotProduct23 < product2 ? value32.z : value32.w;
    float value37 = dotProduct20 < product1 ? value32.x : value32.y;
    float value38 = dotProduct21 < product1 ? value32.x : value32.y;
    float dotProduct24 = dot(float4(condition28 ? value37 : value33, condition29 ? value38 : value34, condition30
        ? (condition32 ? value32.x : value32.y) : value35, condition31 ? (condition33 ? value32.x : value32.y)
        : value36), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct25 = dot(sum6, srcTextureSample5.xyz);
    float dotProduct26 = dot(sum6, srcTextureSample.xyz);
    float dotProduct27 = dot(sum6, srcTextureSample6.xyz);
    float dotProduct28 = dot(sum6, srcTextureSample7.xyz);
    bool condition34 = dotProduct25 < product3;
    bool condition35 = dotProduct26 < product3;
    bool condition36 = dotProduct27 < product3;
    bool condition37 = dotProduct28 < product3;
    bool condition38 = dotProduct28 < product1;
    float value39 = dotProduct25 < product2 ? value32.z : value32.w;
    float value40 = dotProduct26 < product2 ? value32.z : value32.w;
    float value41 = dotProduct27 < product2 ? value32.z : value32.w;
    float value42 = dotProduct28 < product2 ? value32.z : value32.w;
    float value43 = dotProduct25 < product1 ? value32.x : value32.y;
    float value44 = dotProduct26 < product1 ? value32.x : value32.y;
    float value45 = dotProduct27 < product1 ? value32.x : value32.y;
    float sum7 = dot(float4(condition34 ? value43 : value39, condition35 ? value44 : value40, condition36 ? value45
        : value41, condition37 ? (condition38 ? value32.x : value32.y) : value42),
        float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct24;
    float dotProduct29 = dot(sum6, srcTextureSample8.xyz);
    float dotProduct30 = dot(sum6, srcTextureSample9.xyz);
    float dotProduct31 = dot(sum6, srcTextureSample10.xyz);
    float dotProduct32 = dot(sum6, srcTextureSample11.xyz);
    bool condition39 = dotProduct29 < product3;
    bool condition40 = dotProduct30 < product3;
    bool condition41 = dotProduct31 < product3;
    bool condition42 = dotProduct32 < product3;
    bool condition43 = dotProduct31 < product1;
    bool condition44 = dotProduct32 < product1;
    float value46 = dotProduct29 < product2 ? value32.z : value32.w;
    float value47 = dotProduct30 < product2 ? value32.z : value32.w;
    float value48 = dotProduct31 < product2 ? value32.z : value32.w;
    float value49 = dotProduct32 < product2 ? value32.z : value32.w;
    float value50 = dotProduct29 < product1 ? value32.x : value32.y;
    float value51 = dotProduct30 < product1 ? value32.x : value32.y;
    float dotProduct33 = dot(float4(condition39 ? value50 : value46, condition40 ? value51 : value47, condition41
        ? (condition43 ? value32.x : value32.y) : value48, condition42 ? (condition44 ? value32.x : value32.y)
        : value49), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct34 = dot(sum6, srcTextureSample12.xyz);
    float dotProduct35 = dot(sum6, srcTextureSample14.xyz);
    float dotProduct36 = dot(sum6, srcTextureSample15.xyz);
    float dotProduct37 = dot(sum6, srcTextureSample13.xyz);
    bool condition45 = dotProduct37 < product3;
    float value52 = dotProduct37 < product2 ? value32.z : value32.w;
    float value53 = dotProduct37 < product1 ? value32.x : value32.y;
    float value54 = dotProduct34 < product3 ? (dotProduct34 < product1 ? value32.x : value32.y)
        : dotProduct34 < product2 ? value32.z : value32.w;
    float value55 = dotProduct35 < product3 ? (dotProduct35 < product1 ? value32.x : value32.y)
        : dotProduct35 < product2 ? value32.z : value32.w;
    float value56 = dotProduct36 < product3 ? (dotProduct36 < product1 ? value32.x : value32.y)
        : dotProduct36 < product2 ? value32.z : value32.w;
    bool condition46 = dotProduct18 != dotProduct19;

    output.sv_target0 = float4(-max(dotProduct18, dotProduct19), -min(dotProduct18, dotProduct19),
        -(condition46 ? sum7 : 0.0),
        -(condition46 ? dot(float4(value54, value55, value56, condition45 ? value53 : value52),
        float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct33 : 0.0));

    return output;
}

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float dotProduct1 = dot(srcTextureSample3.xyz, float3(0.299, 0.587, 0.114));
    float dotProduct2 = dot(srcTextureSample2.xyz, float3(0.299, 0.587, 0.114));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float dotProduct = dot(srcTextureSample1.xyz, float3(0.299, 0.587, 0.114));
    bool condition = dotProduct < dotProduct1;
    float value = condition ? dotProduct : dotProduct1;
    bool condition1 = dotProduct2 < value;
    float value1 = condition1 ? dotProduct2 : value;
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float dotProduct3 = dot(srcTextureSample4.xyz, float3(0.299, 0.587, 0.114));
    bool condition2 = dotProduct3 < value1;
    float3 value2 = condition2 ? srcTextureSample4.xyz : condition1 ? srcTextureSample2.xyz : condition
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value3 = condition2 ? dotProduct3 : value1;
    float dotProduct4 = dot(srcTextureSample5.xyz, float3(0.299, 0.587, 0.114));
    bool condition3 = dotProduct4 < value3;
    float value4 = condition3 ? dotProduct4 : value3;
    float dotProduct5 = dot(srcTextureSample.xyz, float3(0.299, 0.587, 0.114));
    bool condition4 = dotProduct5 < value4;
    float value5 = condition4 ? dotProduct5 : value4;
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float dotProduct6 = dot(srcTextureSample6.xyz, float3(0.299, 0.587, 0.114));
    bool condition5 = dotProduct6 < value5;
    float value6 = condition5 ? dotProduct6 : value5;
    float dotProduct7 = dot(srcTextureSample7.xyz, float3(0.299, 0.587, 0.114));
    bool condition6 = dotProduct7 < value6;
    float value7 = condition6 ? dotProduct7 : value6;
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float dotProduct8 = dot(srcTextureSample8.xyz, float3(0.299, 0.587, 0.114));
    bool condition7 = dotProduct8 < value7;
    float value8 = condition7 ? dotProduct8 : value7;
    float dotProduct9 = dot(srcTextureSample9.xyz, float3(0.299, 0.587, 0.114));
    bool condition8 = dotProduct9 < value8;
    float value9 = condition8 ? dotProduct9 : value8;
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float dotProduct10 = dot(srcTextureSample10.xyz, float3(0.299, 0.587, 0.114));
    bool condition9 = dotProduct10 < value9;
    float3 value10 = condition9 ? srcTextureSample10.xyz : condition8 ? srcTextureSample9.xyz : condition7
        ? srcTextureSample8.xyz : condition6 ? srcTextureSample7.xyz : condition5 ? srcTextureSample6.xyz : condition4
        ? srcTextureSample.xyz : condition3 ? srcTextureSample5.xyz : value2;
    float value11 = condition9 ? dotProduct10 : value9;
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float dotProduct11 = dot(srcTextureSample11.xyz, float3(0.299, 0.587, 0.114));
    bool condition10 = dotProduct11 < value11;
    float value12 = condition10 ? dotProduct11 : value11;
    float dotProduct12 = dot(srcTextureSample12.xyz, float3(0.299, 0.587, 0.114));
    bool condition11 = dotProduct12 < value12;
    float value13 = condition11 ? dotProduct12 : value12;
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float dotProduct13 = dot(srcTextureSample14.xyz, float3(0.299, 0.587, 0.114));
    bool condition12 = dotProduct13 < value13;
    float value14 = condition12 ? dotProduct13 : value13;
    float dotProduct14 = dot(srcTextureSample15.xyz, float3(0.299, 0.587, 0.114));
    bool condition13 = dotProduct14 < value14;
    float dotProduct15 = dot(srcTextureSample13.xyz, float3(0.299, 0.587, 0.114));
    float3 value15 = dotProduct15 < (condition13 ? dotProduct14 : value14) ? srcTextureSample13.xyz : condition13
        ? srcTextureSample15.xyz : condition12 ? srcTextureSample14.xyz : condition11 ? srcTextureSample12.xyz
        : condition10 ? srcTextureSample11.xyz : value10;
    bool condition14 = dotProduct1 < dotProduct;
    float value16 = condition14 ? dotProduct : dotProduct1;
    bool condition15 = value16 < dotProduct2;
    float value17 = condition15 ? dotProduct2 : value16;
    bool condition16 = value17 < dotProduct3;
    float3 value18 = condition16 ? srcTextureSample4.xyz : condition15 ? srcTextureSample2.xyz : condition14
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value19 = condition16 ? dotProduct3 : value17;
    bool condition17 = value19 < dotProduct4;
    float value20 = condition17 ? dotProduct4 : value19;
    bool condition18 = value20 < dotProduct5;
    float value21 = condition18 ? dotProduct5 : value20;
    bool condition19 = value21 < dotProduct6;
    float value22 = condition19 ? dotProduct6 : value21;
    bool condition20 = value22 < dotProduct7;
    float value23 = condition20 ? dotProduct7 : value22;
    bool condition21 = value23 < dotProduct8;
    float value24 = condition21 ? dotProduct8 : value23;
    bool condition22 = value24 < dotProduct9;
    float value25 = condition22 ? dotProduct9 : value24;
    bool condition23 = value25 < dotProduct10;
    float3 value26 = condition23 ? srcTextureSample10.xyz : condition22 ? srcTextureSample9.xyz : condition21
        ? srcTextureSample8.xyz : condition20 ? srcTextureSample7.xyz : condition19 ? srcTextureSample6.xyz
        : condition18 ? srcTextureSample.xyz : condition17 ? srcTextureSample5.xyz : value18;
    float value27 = condition23 ? dotProduct10 : value25;
    bool condition24 = value27 < dotProduct11;
    float value28 = condition24 ? dotProduct11 : value27;
    bool condition25 = value28 < dotProduct12;
    float value29 = condition25 ? dotProduct12 : value28;
    bool condition26 = value29 < dotProduct13;
    float value30 = condition26 ? dotProduct13 : value29;
    bool condition27 = value30 < dotProduct14;
    float3 value31 = (condition27 ? dotProduct14 : value30) < dotProduct15 ? srcTextureSample13.xyz : condition27
        ? srcTextureSample15.xyz : condition26 ? srcTextureSample14.xyz : condition25 ? srcTextureSample12.xyz
        : condition24 ? srcTextureSample11.xyz : value26;
    float3 sum6 = value31 - value15;
    float dotProduct16 = dot(lerp(value31, value15, 0.33333334), sum6);
    float dotProduct17 = dot(lerp(value31, value15, 0.6666667), sum6);
    float dotProduct18 = dot(round(value31 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float dotProduct19 = dot(round(value15 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float product1 = (dotProduct17 + dot(value15, sum6)) * 0.5;
    float product2 = (dot(value31, sum6) + dotProduct16) * 0.5;
    float product3 = (dotProduct16 + dotProduct17) * 0.5;
    float dotProduct20 = dot(sum6, srcTextureSample3.xyz);
    float dotProduct21 = dot(sum6, srcTextureSample1.xyz);
    float dotProduct22 = dot(sum6, srcTextureSample2.xyz);
    float dotProduct23 = dot(sum6, srcTextureSample4.xyz);
    bool condition28 = dotProduct20 < product3;
    bool condition29 = dotProduct21 < product3;
    bool condition30 = dotProduct22 < product3;
    bool condition31 = dotProduct23 < product3;
    float4 value32 = dotProduct18 < dotProduct19 ? float4(0.0, 2.0, 3.0, 1.0) : float4(1.0, 3.0, 2.0, 0.0);
    bool condition32 = dotProduct22 < product1;
    bool condition33 = dotProduct23 < product1;
    float value33 = dotProduct20 < product2 ? value32.z : value32.w;
    float value34 = dotProduct21 < product2 ? value32.z : value32.w;
    float value35 = dotProduct22 < product2 ? value32.z : value32.w;
    float value36 = dotProduct23 < product2 ? value32.z : value32.w;
    float value37 = dotProduct20 < product1 ? value32.x : value32.y;
    float value38 = dotProduct21 < product1 ? value32.x : value32.y;
    float dotProduct24 = dot(float4(condition28 ? value37 : value33, condition29 ? value38 : value34, condition30
        ? (condition32 ? value32.x : value32.y) : value35, condition31 ? (condition33 ? value32.x : value32.y)
        : value36), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct25 = dot(sum6, srcTextureSample5.xyz);
    float dotProduct26 = dot(sum6, srcTextureSample.xyz);
    float dotProduct27 = dot(sum6, srcTextureSample6.xyz);
    float dotProduct28 = dot(sum6, srcTextureSample7.xyz);
    bool condition34 = dotProduct25 < product3;
    bool condition35 = dotProduct26 < product3;
    bool condition36 = dotProduct27 < product3;
    bool condition37 = dotProduct28 < product3;
    float value39 = dotProduct25 < product2 ? value32.z : value32.w;
    float value40 = dotProduct26 < product2 ? value32.z : value32.w;
    float value41 = dotProduct27 < product2 ? value32.z : value32.w;
    float value42 = dotProduct28 < product2 ? value32.z : value32.w;
    float value43 = dotProduct25 < product1 ? value32.x : value32.y;
    float value44 = dotProduct26 < product1 ? value32.x : value32.y;
    float value45 = dotProduct27 < product1 ? value32.x : value32.y;
    float value46 = dotProduct28 < product1 ? value32.x : value32.y;
    float dotProduct29 = dot(sum6, srcTextureSample8.xyz);
    float dotProduct30 = dot(sum6, srcTextureSample9.xyz);
    float dotProduct31 = dot(sum6, srcTextureSample10.xyz);
    float dotProduct32 = dot(sum6, srcTextureSample11.xyz);
    bool condition38 = dotProduct29 < product3;
    bool condition39 = dotProduct30 < product3;
    bool condition40 = dotProduct31 < product3;
    bool condition41 = dotProduct32 < product3;
    bool condition42 = dotProduct31 < product1;
    bool condition43 = dotProduct32 < product1;
    float value47 = dotProduct29 < product2 ? value32.z : value32.w;
    float value48 = dotProduct30 < product2 ? value32.z : value32.w;
    float value49 = dotProduct31 < product2 ? value32.z : value32.w;
    float value50 = dotProduct32 < product2 ? value32.z : value32.w;
    float value51 = dotProduct29 < product1 ? value32.x : value32.y;
    float value52 = dotProduct30 < product1 ? value32.x : value32.y;
    float dotProduct33 = dot(float4(condition38 ? value51 : value47, condition39 ? value52 : value48, condition40
        ? (condition42 ? value32.x : value32.y) : value49, condition41 ? (condition43 ? value32.x : value32.y)
        : value50), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct34 = dot(sum6, srcTextureSample12.xyz);
    float dotProduct35 = dot(sum6, srcTextureSample14.xyz);
    float dotProduct36 = dot(sum6, srcTextureSample15.xyz);
    float dotProduct37 = dot(sum6, srcTextureSample13.xyz);
    bool condition44 = dotProduct34 < product3;
    bool condition45 = dotProduct35 < product3;
    bool condition46 = dotProduct36 < product3;
    bool condition47 = dotProduct37 < product3;
    bool condition48 = dotProduct37 < product1;
    float value53 = dotProduct34 < product2 ? value32.z : value32.w;
    float value54 = dotProduct35 < product2 ? value32.z : value32.w;
    float value55 = dotProduct36 < product2 ? value32.z : value32.w;
    float value56 = dotProduct37 < product2 ? value32.z : value32.w;
    float value57 = dotProduct34 < product1 ? value32.x : value32.y;
    float value58 = dotProduct35 < product1 ? value32.x : value32.y;
    float value59 = dotProduct36 < product1 ? value32.x : value32.y;
    float sum7 = dot(float4(condition44 ? value57 : value53, condition45 ? value58 : value54, condition46 ? value59
        : value55, condition47 ? (condition48 ? value32.x : value32.y) : value56),
        float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct33;
    bool condition49 = dotProduct18 != dotProduct19;
    float value60 = condition49
        ? dot(float4(condition34 ? value43 : value39, condition35 ? value44 : value40, condition36 ? value45 : value41,
        condition37 ? value46 : value42), float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct24 : 0.0;

    output.sv_target0 = uint4(uint(abs(max(dotProduct18, dotProduct19))), uint(abs(min(dotProduct18, dotProduct19))),
        uint(abs(value60)), uint(abs(condition49 ? sum7 : 0.0)));

    return output;
}

PS_OUTPUT_2 fxo_entry7(VS_OUTPUT input)
{
    PS_OUTPUT_2 output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float dotProduct1 = dot(srcTextureSample3.xyz, float3(0.299, 0.587, 0.114));
    float dotProduct2 = dot(srcTextureSample2.xyz, float3(0.299, 0.587, 0.114));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float dotProduct = dot(srcTextureSample1.xyz, float3(0.299, 0.587, 0.114));
    bool condition = dotProduct < dotProduct1;
    float value = condition ? dotProduct : dotProduct1;
    bool condition1 = dotProduct2 < value;
    float value1 = condition1 ? dotProduct2 : value;
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float dotProduct3 = dot(srcTextureSample4.xyz, float3(0.299, 0.587, 0.114));
    bool condition2 = dotProduct3 < value1;
    float3 value2 = condition2 ? srcTextureSample4.xyz : condition1 ? srcTextureSample2.xyz : condition
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value3 = condition2 ? dotProduct3 : value1;
    float dotProduct4 = dot(srcTextureSample5.xyz, float3(0.299, 0.587, 0.114));
    bool condition3 = dotProduct4 < value3;
    float value4 = condition3 ? dotProduct4 : value3;
    float dotProduct5 = dot(srcTextureSample.xyz, float3(0.299, 0.587, 0.114));
    bool condition4 = dotProduct5 < value4;
    float value5 = condition4 ? dotProduct5 : value4;
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float dotProduct6 = dot(srcTextureSample6.xyz, float3(0.299, 0.587, 0.114));
    bool condition5 = dotProduct6 < value5;
    float value6 = condition5 ? dotProduct6 : value5;
    float dotProduct7 = dot(srcTextureSample7.xyz, float3(0.299, 0.587, 0.114));
    bool condition6 = dotProduct7 < value6;
    float value7 = condition6 ? dotProduct7 : value6;
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float dotProduct8 = dot(srcTextureSample8.xyz, float3(0.299, 0.587, 0.114));
    bool condition7 = dotProduct8 < value7;
    float value8 = condition7 ? dotProduct8 : value7;
    float dotProduct9 = dot(srcTextureSample9.xyz, float3(0.299, 0.587, 0.114));
    bool condition8 = dotProduct9 < value8;
    float value9 = condition8 ? dotProduct9 : value8;
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float dotProduct10 = dot(srcTextureSample10.xyz, float3(0.299, 0.587, 0.114));
    bool condition9 = dotProduct10 < value9;
    float3 value10 = condition9 ? srcTextureSample10.xyz : condition8 ? srcTextureSample9.xyz : condition7
        ? srcTextureSample8.xyz : condition6 ? srcTextureSample7.xyz : condition5 ? srcTextureSample6.xyz : condition4
        ? srcTextureSample.xyz : condition3 ? srcTextureSample5.xyz : value2;
    float value11 = condition9 ? dotProduct10 : value9;
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float dotProduct11 = dot(srcTextureSample11.xyz, float3(0.299, 0.587, 0.114));
    bool condition10 = dotProduct11 < value11;
    float value12 = condition10 ? dotProduct11 : value11;
    float dotProduct12 = dot(srcTextureSample12.xyz, float3(0.299, 0.587, 0.114));
    bool condition11 = dotProduct12 < value12;
    float value13 = condition11 ? dotProduct12 : value12;
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float dotProduct13 = dot(srcTextureSample14.xyz, float3(0.299, 0.587, 0.114));
    bool condition12 = dotProduct13 < value13;
    float value14 = condition12 ? dotProduct13 : value13;
    float dotProduct14 = dot(srcTextureSample15.xyz, float3(0.299, 0.587, 0.114));
    bool condition13 = dotProduct14 < value14;
    float dotProduct15 = dot(srcTextureSample13.xyz, float3(0.299, 0.587, 0.114));
    float3 value15 = dotProduct15 < (condition13 ? dotProduct14 : value14) ? srcTextureSample13.xyz : condition13
        ? srcTextureSample15.xyz : condition12 ? srcTextureSample14.xyz : condition11 ? srcTextureSample12.xyz
        : condition10 ? srcTextureSample11.xyz : value10;
    bool condition14 = dotProduct1 < dotProduct;
    float value16 = condition14 ? dotProduct : dotProduct1;
    bool condition15 = value16 < dotProduct2;
    float value17 = condition15 ? dotProduct2 : value16;
    bool condition16 = value17 < dotProduct3;
    float3 value18 = condition16 ? srcTextureSample4.xyz : condition15 ? srcTextureSample2.xyz : condition14
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value19 = condition16 ? dotProduct3 : value17;
    bool condition17 = value19 < dotProduct4;
    float value20 = condition17 ? dotProduct4 : value19;
    bool condition18 = value20 < dotProduct5;
    float value21 = condition18 ? dotProduct5 : value20;
    bool condition19 = value21 < dotProduct6;
    float value22 = condition19 ? dotProduct6 : value21;
    bool condition20 = value22 < dotProduct7;
    float value23 = condition20 ? dotProduct7 : value22;
    bool condition21 = value23 < dotProduct8;
    float value24 = condition21 ? dotProduct8 : value23;
    bool condition22 = value24 < dotProduct9;
    float value25 = condition22 ? dotProduct9 : value24;
    bool condition23 = value25 < dotProduct10;
    float3 value26 = condition23 ? srcTextureSample10.xyz : condition22 ? srcTextureSample9.xyz : condition21
        ? srcTextureSample8.xyz : condition20 ? srcTextureSample7.xyz : condition19 ? srcTextureSample6.xyz
        : condition18 ? srcTextureSample.xyz : condition17 ? srcTextureSample5.xyz : value18;
    float value27 = condition23 ? dotProduct10 : value25;
    bool condition24 = value27 < dotProduct11;
    float value28 = condition24 ? dotProduct11 : value27;
    bool condition25 = value28 < dotProduct12;
    float value29 = condition25 ? dotProduct12 : value28;
    bool condition26 = value29 < dotProduct13;
    float value30 = condition26 ? dotProduct13 : value29;
    bool condition27 = value30 < dotProduct14;
    float3 value31 = (condition27 ? dotProduct14 : value30) < dotProduct15 ? srcTextureSample13.xyz : condition27
        ? srcTextureSample15.xyz : condition26 ? srcTextureSample14.xyz : condition25 ? srcTextureSample12.xyz
        : condition24 ? srcTextureSample11.xyz : value26;
    float3 sum6 = value31 - value15;
    float dotProduct16 = dot(lerp(value31, value15, 0.33333334), sum6);
    float dotProduct17 = dot(lerp(value31, value15, 0.6666667), sum6);
    float dotProduct18 = dot(round(value31 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float dotProduct19 = dot(round(value15 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float product1 = (dotProduct17 + dot(value15, sum6)) * 0.5;
    float product2 = (dot(value31, sum6) + dotProduct16) * 0.5;
    float product3 = (dotProduct16 + dotProduct17) * 0.5;
    float dotProduct20 = dot(sum6, srcTextureSample3.xyz);
    float dotProduct21 = dot(sum6, srcTextureSample1.xyz);
    float dotProduct22 = dot(sum6, srcTextureSample2.xyz);
    float dotProduct23 = dot(sum6, srcTextureSample4.xyz);
    bool condition28 = dotProduct20 < product3;
    bool condition29 = dotProduct21 < product3;
    bool condition30 = dotProduct22 < product3;
    bool condition31 = dotProduct23 < product3;
    float4 value32 = dotProduct18 < dotProduct19 ? float4(0.0, 2.0, 3.0, 1.0) : float4(1.0, 3.0, 2.0, 0.0);
    bool condition32 = dotProduct22 < product1;
    bool condition33 = dotProduct23 < product1;
    float value33 = dotProduct20 < product2 ? value32.z : value32.w;
    float value34 = dotProduct21 < product2 ? value32.z : value32.w;
    float value35 = dotProduct22 < product2 ? value32.z : value32.w;
    float value36 = dotProduct23 < product2 ? value32.z : value32.w;
    float value37 = dotProduct20 < product1 ? value32.x : value32.y;
    float value38 = dotProduct21 < product1 ? value32.x : value32.y;
    float dotProduct24 = dot(float4(condition28 ? value37 : value33, condition29 ? value38 : value34, condition30
        ? (condition32 ? value32.x : value32.y) : value35, condition31 ? (condition33 ? value32.x : value32.y)
        : value36), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct25 = dot(sum6, srcTextureSample5.xyz);
    float dotProduct26 = dot(sum6, srcTextureSample.xyz);
    float dotProduct27 = dot(sum6, srcTextureSample6.xyz);
    float dotProduct28 = dot(sum6, srcTextureSample7.xyz);
    bool condition34 = dotProduct25 < product3;
    bool condition35 = dotProduct26 < product3;
    bool condition36 = dotProduct27 < product3;
    bool condition37 = dotProduct28 < product3;
    bool condition38 = dotProduct28 < product1;
    float value39 = dotProduct25 < product2 ? value32.z : value32.w;
    float value40 = dotProduct26 < product2 ? value32.z : value32.w;
    float value41 = dotProduct27 < product2 ? value32.z : value32.w;
    float value42 = dotProduct28 < product2 ? value32.z : value32.w;
    float value43 = dotProduct25 < product1 ? value32.x : value32.y;
    float value44 = dotProduct26 < product1 ? value32.x : value32.y;
    float value45 = dotProduct27 < product1 ? value32.x : value32.y;
    float sum7 = dotProduct24
        + dot(float4(condition34 ? value43 : value39, condition35 ? value44 : value40, condition36 ? value45 : value41,
        condition37 ? (condition38 ? value32.x : value32.y) : value42), float4(256.0, 1024.0, 4096.0, 16384.0));
    float dotProduct29 = dot(sum6, srcTextureSample8.xyz);
    float dotProduct30 = dot(sum6, srcTextureSample9.xyz);
    float dotProduct31 = dot(sum6, srcTextureSample10.xyz);
    float dotProduct32 = dot(sum6, srcTextureSample11.xyz);
    bool condition39 = dotProduct29 < product3;
    bool condition40 = dotProduct30 < product3;
    bool condition41 = dotProduct31 < product3;
    bool condition42 = dotProduct32 < product3;
    bool condition43 = dotProduct31 < product1;
    bool condition44 = dotProduct32 < product1;
    float value46 = dotProduct29 < product2 ? value32.z : value32.w;
    float value47 = dotProduct30 < product2 ? value32.z : value32.w;
    float value48 = dotProduct31 < product2 ? value32.z : value32.w;
    float value49 = dotProduct32 < product2 ? value32.z : value32.w;
    float value50 = dotProduct29 < product1 ? value32.x : value32.y;
    float value51 = dotProduct30 < product1 ? value32.x : value32.y;
    float dotProduct33 = dot(float4(condition39 ? value50 : value46, condition40 ? value51 : value47, condition41
        ? (condition43 ? value32.x : value32.y) : value48, condition42 ? (condition44 ? value32.x : value32.y)
        : value49), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct34 = dot(sum6, srcTextureSample12.xyz);
    float dotProduct35 = dot(sum6, srcTextureSample14.xyz);
    float dotProduct36 = dot(sum6, srcTextureSample15.xyz);
    float dotProduct37 = dot(sum6, srcTextureSample13.xyz);
    bool condition45 = dotProduct37 < product3;
    float value52 = dotProduct37 < product2 ? value32.z : value32.w;
    float value53 = dotProduct37 < product1 ? value32.x : value32.y;
    float value54 = dotProduct34 < product3 ? (dotProduct34 < product1 ? value32.x : value32.y)
        : dotProduct34 < product2 ? value32.z : value32.w;
    float value55 = dotProduct35 < product3 ? (dotProduct35 < product1 ? value32.x : value32.y)
        : dotProduct35 < product2 ? value32.z : value32.w;
    float value56 = dotProduct36 < product3 ? (dotProduct36 < product1 ? value32.x : value32.y)
        : dotProduct36 < product2 ? value32.z : value32.w;
    bool condition46 = dotProduct19 != dotProduct18;
    float value57 = max(srcTextureSample1.w, srcTextureSample3.w);
    float value58 = max(srcTextureSample8.w,
        max(srcTextureSample7.w,
        max(srcTextureSample6.w,
        max(srcTextureSample.w, max(srcTextureSample5.w,
        max(srcTextureSample4.w, max(srcTextureSample2.w, value57)))))));
    float value59 = max(srcTextureSample13.w,
        max(srcTextureSample15.w,
        max(srcTextureSample14.w,
        max(srcTextureSample12.w,
        max(srcTextureSample11.w, max(srcTextureSample10.w, max(srcTextureSample9.w, value58)))))));
    float value60 = min(srcTextureSample1.w, srcTextureSample3.w);
    float value61 = min(srcTextureSample8.w,
        min(srcTextureSample7.w,
        min(srcTextureSample6.w,
        min(srcTextureSample.w, min(srcTextureSample5.w,
        min(srcTextureSample4.w, min(srcTextureSample2.w, value60)))))));
    float value62 = min(srcTextureSample13.w,
        min(srcTextureSample15.w,
        min(srcTextureSample14.w,
        min(srcTextureSample12.w,
        min(srcTextureSample11.w, min(srcTextureSample10.w, min(srcTextureSample9.w, value61)))))));
    float sum8 = value59 - value62;
    float sum9 = floor(value62 * 255.0) * 256.0 + floor(value59 * 255.0);
    float2 product4 = sum8 * float2(0.5, 4.0);
    float sum10 = value62 * 7.0 - product4.x;
    float sum11 = srcTextureSample3.w * 7.0 - sum10;
    float product5 = -sum8 * 4.0;
    bool condition47 = product4.y < sum11;
    float value63 = condition47 ? product5 + sum11 : sum11;
    float product6 = -sum8 * 2.0;
    float sum12 = sum8 * 2.0;
    bool condition48 = sum12 < value63;
    float value64 = condition48 ? (condition47 ? 6.0 : 2.0) : condition47 ? 4.0 : 0.0;
    float value65 = sum8 < (condition48 ? product6 + value63 : value63) ? value64 + 1.0 : value64;
    float value66 = 0.0 < value65 ? 8.0 - value65 : 0.0;
    float sum13 = srcTextureSample1.w * 7.0 - sum10;
    bool condition49 = product4.y < sum13;
    float value67 = condition49 ? product5 + sum13 : sum13;
    bool condition50 = sum12 < value67;
    float value68 = condition50 ? (condition49 ? 6.0 : 2.0) : condition49 ? 4.0 : 0.0;
    float value69 = sum8 < (condition50 ? product6 + value67 : value67) ? value68 + 1.0 : value68;
    float value70 = 0.0 < value69 ? 8.0 - value69 : 0.0;
    float sum14 = (value70 < 2.0 ? 1.0 - value70 : value70) * 8.0 + (value66 < 2.0 ? 1.0 - value66 : value66);
    float sum15 = srcTextureSample2.w * 7.0 - sum10;
    bool condition51 = product4.y < sum15;
    float value71 = condition51 ? product5 + sum15 : sum15;
    bool condition52 = sum12 < value71;
    float value72 = condition52 ? (condition51 ? 6.0 : 2.0) : condition51 ? 4.0 : 0.0;
    float value73 = sum8 < (condition52 ? product6 + value71 : value71) ? value72 + 1.0 : value72;
    float value74 = 0.0 < value73 ? 8.0 - value73 : 0.0;
    bool condition53 = value74 < 2.0;
    float sum16 = srcTextureSample4.w * 7.0 - sum10;
    bool condition54 = product4.y < sum16;
    float value75 = condition54 ? product5 + sum16 : sum16;
    bool condition55 = sum12 < value75;
    float value76 = condition55 ? (condition54 ? 6.0 : 2.0) : condition54 ? 4.0 : 0.0;
    float value77 = sum8 < (condition55 ? product6 + value75 : value75) ? value76 + 1.0 : value76;
    float value78 = 0.0 < value77 ? 8.0 - value77 : 0.0;
    float sum17 = (value78 < 2.0 ? 1.0 - value78 : value78) * 512.0
        + ((condition53 ? 1.0 - value74 : value74) * 64.0 + sum14);
    float sum18 = srcTextureSample5.w * 7.0 - sum10;
    bool condition56 = product4.y < sum18;
    float value79 = condition56 ? product5 + sum18 : sum18;
    bool condition57 = sum12 < value79;
    float value80 = condition57 ? (condition56 ? 6.0 : 2.0) : condition56 ? 4.0 : 0.0;
    float value81 = sum8 < (condition57 ? product6 + value79 : value79) ? value80 + 1.0 : value80;
    float value82 = 0.0 < value81 ? 8.0 - value81 : 0.0;
    bool condition58 = value82 < 2.0;
    float sum19 = srcTextureSample.w * 7.0 - sum10;
    bool condition59 = product4.y < sum19;
    float value83 = condition59 ? product5 + sum19 : sum19;
    bool condition60 = sum12 < value83;
    float value84 = condition60 ? (condition59 ? 6.0 : 2.0) : condition59 ? 4.0 : 0.0;
    float value85 = sum8 < (condition60 ? product6 + value83 : value83) ? value84 + 1.0 : value84;
    float value86 = 0.0 < value85 ? 8.0 - value85 : 0.0;
    float sum20 = (value86 < 2.0 ? 1.0 - value86 : value86) * 32768.0
        + ((condition58 ? 1.0 - value82 : value82) * 4096.0 + sum17);
    float value87 = floor(sum20 * 0.000015258789);
    float sum21 = srcTextureSample6.w * 7.0 - sum10;
    bool condition61 = product4.y < sum21;
    float value88 = condition61 ? product5 + sum21 : sum21;
    bool condition62 = sum12 < value88;
    float value89 = condition62 ? (condition61 ? 6.0 : 2.0) : condition61 ? 4.0 : 0.0;
    float value90 = sum8 < (condition62 ? product6 + value88 : value88) ? value89 + 1.0 : value89;
    float value91 = 0.0 < value90 ? 8.0 - value90 : 0.0;
    float sum22 = (value91 < 2.0 ? 1.0 - value91 : value91) * 4.0 + value87;
    float sum23 = sum20 - value87 * 65536.0;
    float sum24 = srcTextureSample7.w * 7.0 - sum10;
    bool condition63 = product4.y < sum24;
    float value92 = condition63 ? product5 + sum24 : sum24;
    bool condition64 = sum12 < value92;
    float value93 = condition64 ? (condition63 ? 6.0 : 2.0) : condition63 ? 4.0 : 0.0;
    float value94 = sum8 < (condition64 ? product6 + value92 : value92) ? value93 + 1.0 : value93;
    float value95 = 0.0 < value94 ? 8.0 - value94 : 0.0;
    bool condition65 = value95 < 2.0;
    float sum25 = srcTextureSample8.w * 7.0 - sum10;
    bool condition66 = product4.y < sum25;
    float value96 = condition66 ? product5 + sum25 : sum25;
    bool condition67 = sum12 < value96;
    float value97 = condition67 ? (condition66 ? 6.0 : 2.0) : condition66 ? 4.0 : 0.0;
    float value98 = sum8 < (condition67 ? product6 + value96 : value96) ? value97 + 1.0 : value97;
    float value99 = 0.0 < value98 ? 8.0 - value98 : 0.0;
    float sum26 = (value99 < 2.0 ? 1.0 - value99 : value99) * 256.0
        + ((condition65 ? 1.0 - value95 : value95) * 32.0 + sum22);
    float sum27 = srcTextureSample9.w * 7.0 - sum10;
    bool condition68 = product4.y < sum27;
    float value100 = condition68 ? product5 + sum27 : sum27;
    bool condition69 = sum12 < value100;
    float value101 = condition69 ? (condition68 ? 6.0 : 2.0) : condition68 ? 4.0 : 0.0;
    float value102 = sum8 < (condition69 ? product6 + value100 : value100) ? value101 + 1.0 : value101;
    float value103 = 0.0 < value102 ? 8.0 - value102 : 0.0;
    bool condition70 = value103 < 2.0;
    float sum28 = srcTextureSample10.w * 7.0 - sum10;
    bool condition71 = product4.y < sum28;
    float value104 = condition71 ? product5 + sum28 : sum28;
    bool condition72 = sum12 < value104;
    float value105 = condition72 ? (condition71 ? 6.0 : 2.0) : condition71 ? 4.0 : 0.0;
    float value106 = sum8 < (condition72 ? product6 + value104 : value104) ? value105 + 1.0 : value105;
    float value107 = 0.0 < value106 ? 8.0 - value106 : 0.0;
    float sum29 = (value107 < 2.0 ? 1.0 - value107 : value107) * 16384.0
        + ((condition70 ? 1.0 - value103 : value103) * 2048.0 + sum26);
    float value108 = floor(sum29 * 0.000015258789);
    float sum30 = srcTextureSample11.w * 7.0 - sum10;
    bool condition73 = product4.y < sum30;
    float value109 = condition73 ? product5 + sum30 : sum30;
    bool condition74 = sum12 < value109;
    float value110 = condition74 ? (condition73 ? 6.0 : 2.0) : condition73 ? 4.0 : 0.0;
    float value111 = sum8 < (condition74 ? product6 + value109 : value109) ? value110 + 1.0 : value110;
    float value112 = 0.0 < value111 ? 8.0 - value111 : 0.0;
    float sum31 = (value112 < 2.0 ? 1.0 - value112 : value112) * 2.0 + value108;
    float sum32 = sum29 - value108 * 65536.0;
    float sum33 = srcTextureSample12.w * 7.0 - sum10;
    bool condition75 = product4.y < sum33;
    float value113 = condition75 ? product5 + sum33 : sum33;
    bool condition76 = sum12 < value113;
    float value114 = condition76 ? (condition75 ? 6.0 : 2.0) : condition75 ? 4.0 : 0.0;
    float value115 = sum8 < (condition76 ? product6 + value113 : value113) ? value114 + 1.0 : value114;
    float value116 = 0.0 < value115 ? 8.0 - value115 : 0.0;
    bool condition77 = value116 < 2.0;
    float sum34 = srcTextureSample14.w * 7.0 - sum10;
    bool condition78 = product4.y < sum34;
    float value117 = condition78 ? product5 + sum34 : sum34;
    bool condition79 = sum12 < value117;
    float value118 = condition79 ? (condition78 ? 6.0 : 2.0) : condition78 ? 4.0 : 0.0;
    float value119 = sum8 < (condition79 ? product6 + value117 : value117) ? value118 + 1.0 : value118;
    float value120 = 0.0 < value119 ? 8.0 - value119 : 0.0;
    float sum35 = (value120 < 2.0 ? 1.0 - value120 : value120) * 128.0
        + ((condition77 ? 1.0 - value116 : value116) * 16.0 + sum31);
    float sum36 = srcTextureSample15.w * 7.0 - sum10;
    float sum37 = srcTextureSample13.w * 7.0 - sum10;
    bool condition80 = product4.y < sum36;
    bool condition81 = product4.y < sum37;
    float value121 = condition80 ? product5 + sum36 : sum36;
    bool condition82 = sum12 < value121;
    float value122 = condition82 ? (condition80 ? 6.0 : 2.0) : condition80 ? 4.0 : 0.0;
    float value123 = sum8 < (condition82 ? product6 + value121 : value121) ? value122 + 1.0 : value122;
    float value124 = 0.0 < value123 ? 8.0 - value123 : 0.0;
    bool condition83 = value124 < 2.0;
    float value125 = condition81 ? product5 + sum37 : sum37;
    bool condition84 = sum12 < value125;
    float value126 = condition84 ? (condition81 ? 6.0 : 2.0) : condition81 ? 4.0 : 0.0;
    float value127 = sum8 < (condition84 ? product6 + value125 : value125) ? value126 + 1.0 : value126;
    float value128 = 0.0 < value127 ? 8.0 - value127 : 0.0;
    float sum38 = (value128 < 2.0 ? 1.0 - value128 : value128) * 8192.0
        + ((condition83 ? 1.0 - value124 : value124) * 1024.0 + sum35);

    output.sv_target0 = float4(-max(dotProduct19, dotProduct18), -min(dotProduct19, dotProduct18),
        -(condition46 ? sum7 : 0.0),
        -(condition46 ? dot(float4(value54, value55, value56, condition45 ? value53 : value52),
        float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct33 : 0.0));
    output.sv_target1 = float4(-(sum9 + 0.5), -(sum23 + 0.5), -(sum32 + 0.5),
        -(sum38 - floor(sum38 * 0.000015258789) * 65536.0 + 0.5));

    return output;
}

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = (input.sv_position0.xy - 0.5) * 4.0 + 0.5;
    float2 product = sum * g_params.zw;
    float4 srcTextureSample = tex2Dlod(g_srcTexturePointSampler, float4(sum * g_params.zw + g_params.zw, 0.0, 0.0));
    float2 sum2 = g_params.zw * float2(2.0, 0.0) + product;
    float4 srcTextureSample2 = tex2Dlod(g_srcTexturePointSampler, float4(sum2, 0.0, 0.0));
    float4 srcTextureSample3 = tex2Dlod(g_srcTexturePointSampler, float4(product, 0.0, 0.0));
    float2 sum3 = g_params.z * float2(3.0, 0.0) + product.x;
    float2 sum1 = g_params.zw + product;
    float4 srcTextureSample1 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum2.y), 0.0, 0.0));
    float value = max(srcTextureSample1.w, srcTextureSample3.w);
    float4 srcTextureSample4 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum2.y), 0.0, 0.0));
    float4 srcTextureSample5 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum1.y), 0.0, 0.0));
    float4 srcTextureSample6 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum1.y), 0.0, 0.0));
    float4 srcTextureSample7 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum1.y), 0.0, 0.0));
    float sum4 = g_params.w * 2.0 + product.y;
    float4 srcTextureSample8 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum4), 0.0, 0.0));
    float4 srcTextureSample9 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum4), 0.0, 0.0));
    float value1 = max(max(srcTextureSample7.w,
        max(max(srcTextureSample.w,
        max(srcTextureSample5.w, max(max(srcTextureSample2.w, value), srcTextureSample4.w))), srcTextureSample6.w)),
        srcTextureSample8.w);
    float4 srcTextureSample10 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum4), 0.0, 0.0));
    float sum5 = g_params.w * 3.0 + product.y;
    float4 srcTextureSample11 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum4), 0.0, 0.0));
    float4 srcTextureSample12 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.y, sum5), 0.0, 0.0));
    float4 srcTextureSample13 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum3.x, sum5), 0.0, 0.0));
    float4 srcTextureSample14 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum1.x, sum5), 0.0, 0.0));
    float4 srcTextureSample15 = tex2Dlod(g_srcTexturePointSampler, float4(float2(sum2.x, sum5), 0.0, 0.0));
    float value2 = max(srcTextureSample13.w,
        max(srcTextureSample15.w,
        max(max(srcTextureSample12.w,
        max(max(max(srcTextureSample9.w, value1), srcTextureSample10.w), srcTextureSample11.w)),
        srcTextureSample14.w)));
    float value3 = min(srcTextureSample1.w, srcTextureSample3.w);
    float value4 = min(srcTextureSample8.w,
        min(srcTextureSample7.w,
        min(srcTextureSample6.w,
        min(srcTextureSample.w, min(srcTextureSample5.w,
        min(srcTextureSample4.w, min(srcTextureSample2.w, value3)))))));
    float value5 = min(srcTextureSample13.w,
        min(srcTextureSample15.w,
        min(srcTextureSample14.w,
        min(srcTextureSample12.w,
        min(srcTextureSample11.w, min(srcTextureSample10.w, min(srcTextureSample9.w, value4)))))));
    float sum6 = value2 - value5;
    float2 product1 = sum6 * float2(0.5, 4.0);
    float sum7 = value5 * 7.0 - product1.x;
    float sum8 = srcTextureSample3.w * 7.0 - sum7;
    float product2 = -sum6 * 4.0;
    bool condition = product1.y < sum8;
    float value6 = condition ? product2 + sum8 : sum8;
    float product3 = -sum6 * 2.0;
    float sum9 = sum6 * 2.0;
    bool condition1 = sum9 < value6;
    float value7 = condition1 ? (condition ? 6.0 : 2.0) : condition ? 4.0 : 0.0;
    float value8 = sum6 < (condition1 ? product3 + value6 : value6) ? value7 + 1.0 : value7;
    float value9 = 0.0 < value8 ? 8.0 - value8 : 0.0;
    float sum10 = srcTextureSample1.w * 7.0 - sum7;
    bool condition2 = product1.y < sum10;
    float value10 = condition2 ? product2 + sum10 : sum10;
    bool condition3 = sum9 < value10;
    float value11 = condition3 ? (condition2 ? 6.0 : 2.0) : condition2 ? 4.0 : 0.0;
    float value12 = sum6 < (condition3 ? product3 + value10 : value10) ? value11 + 1.0 : value11;
    float value13 = 0.0 < value12 ? 8.0 - value12 : 0.0;
    float sum11 = (value13 < 2.0 ? 1.0 - value13 : value13) * 8.0 + (value9 < 2.0 ? 1.0 - value9 : value9);
    float sum12 = srcTextureSample2.w * 7.0 - sum7;
    bool condition4 = product1.y < sum12;
    float value14 = condition4 ? product2 + sum12 : sum12;
    bool condition5 = sum9 < value14;
    float value15 = condition5 ? (condition4 ? 6.0 : 2.0) : condition4 ? 4.0 : 0.0;
    float value16 = sum6 < (condition5 ? product3 + value14 : value14) ? value15 + 1.0 : value15;
    float value17 = 0.0 < value16 ? 8.0 - value16 : 0.0;
    bool condition6 = value17 < 2.0;
    float sum13 = srcTextureSample4.w * 7.0 - sum7;
    bool condition7 = product1.y < sum13;
    float value18 = condition7 ? product2 + sum13 : sum13;
    bool condition8 = sum9 < value18;
    float value19 = condition8 ? (condition7 ? 6.0 : 2.0) : condition7 ? 4.0 : 0.0;
    float value20 = sum6 < (condition8 ? product3 + value18 : value18) ? value19 + 1.0 : value19;
    float value21 = 0.0 < value20 ? 8.0 - value20 : 0.0;
    float sum14 = (value21 < 2.0 ? 1.0 - value21 : value21) * 512.0
        + ((condition6 ? 1.0 - value17 : value17) * 64.0 + sum11);
    float sum15 = srcTextureSample5.w * 7.0 - sum7;
    bool condition9 = product1.y < sum15;
    float value22 = condition9 ? product2 + sum15 : sum15;
    bool condition10 = sum9 < value22;
    float value23 = condition10 ? (condition9 ? 6.0 : 2.0) : condition9 ? 4.0 : 0.0;
    float value24 = sum6 < (condition10 ? product3 + value22 : value22) ? value23 + 1.0 : value23;
    float value25 = 0.0 < value24 ? 8.0 - value24 : 0.0;
    bool condition11 = value25 < 2.0;
    float sum16 = srcTextureSample.w * 7.0 - sum7;
    bool condition12 = product1.y < sum16;
    float value26 = condition12 ? product2 + sum16 : sum16;
    bool condition13 = sum9 < value26;
    float value27 = condition13 ? (condition12 ? 6.0 : 2.0) : condition12 ? 4.0 : 0.0;
    float value28 = sum6 < (condition13 ? product3 + value26 : value26) ? value27 + 1.0 : value27;
    float value29 = 0.0 < value28 ? 8.0 - value28 : 0.0;
    float sum17 = (value29 < 2.0 ? 1.0 - value29 : value29) * 32768.0
        + ((condition11 ? 1.0 - value25 : value25) * 4096.0 + sum14);
    float value30 = floor(sum17 * 0.000015258789);
    float sum18 = srcTextureSample6.w * 7.0 - sum7;
    bool condition14 = product1.y < sum18;
    float value31 = condition14 ? product2 + sum18 : sum18;
    bool condition15 = sum9 < value31;
    float value32 = condition15 ? (condition14 ? 6.0 : 2.0) : condition14 ? 4.0 : 0.0;
    float value33 = sum6 < (condition15 ? product3 + value31 : value31) ? value32 + 1.0 : value32;
    float value34 = 0.0 < value33 ? 8.0 - value33 : 0.0;
    float sum19 = (value34 < 2.0 ? 1.0 - value34 : value34) * 4.0 + value30;
    float sum20 = srcTextureSample7.w * 7.0 - sum7;
    bool condition16 = product1.y < sum20;
    float value35 = condition16 ? product2 + sum20 : sum20;
    bool condition17 = sum9 < value35;
    float value36 = condition17 ? (condition16 ? 6.0 : 2.0) : condition16 ? 4.0 : 0.0;
    float value37 = sum6 < (condition17 ? product3 + value35 : value35) ? value36 + 1.0 : value36;
    float value38 = 0.0 < value37 ? 8.0 - value37 : 0.0;
    bool condition18 = value38 < 2.0;
    float sum21 = srcTextureSample8.w * 7.0 - sum7;
    bool condition19 = product1.y < sum21;
    float value39 = condition19 ? product2 + sum21 : sum21;
    bool condition20 = sum9 < value39;
    float value40 = condition20 ? (condition19 ? 6.0 : 2.0) : condition19 ? 4.0 : 0.0;
    float value41 = sum6 < (condition20 ? product3 + value39 : value39) ? value40 + 1.0 : value40;
    float value42 = 0.0 < value41 ? 8.0 - value41 : 0.0;
    float sum22 = (value42 < 2.0 ? 1.0 - value42 : value42) * 256.0
        + ((condition18 ? 1.0 - value38 : value38) * 32.0 + sum19);
    float sum23 = srcTextureSample9.w * 7.0 - sum7;
    bool condition21 = product1.y < sum23;
    float value43 = condition21 ? product2 + sum23 : sum23;
    bool condition22 = sum9 < value43;
    float value44 = condition22 ? (condition21 ? 6.0 : 2.0) : condition21 ? 4.0 : 0.0;
    float value45 = sum6 < (condition22 ? product3 + value43 : value43) ? value44 + 1.0 : value44;
    float value46 = 0.0 < value45 ? 8.0 - value45 : 0.0;
    bool condition23 = value46 < 2.0;
    float sum24 = srcTextureSample10.w * 7.0 - sum7;
    bool condition24 = product1.y < sum24;
    float value47 = condition24 ? product2 + sum24 : sum24;
    bool condition25 = sum9 < value47;
    float value48 = condition25 ? (condition24 ? 6.0 : 2.0) : condition24 ? 4.0 : 0.0;
    float value49 = sum6 < (condition25 ? product3 + value47 : value47) ? value48 + 1.0 : value48;
    float value50 = 0.0 < value49 ? 8.0 - value49 : 0.0;
    float sum25 = (value50 < 2.0 ? 1.0 - value50 : value50) * 16384.0
        + ((condition23 ? 1.0 - value46 : value46) * 2048.0 + sum22);
    float value51 = floor(sum25 * 0.000015258789);
    float sum26 = srcTextureSample11.w * 7.0 - sum7;
    bool condition26 = product1.y < sum26;
    float value52 = condition26 ? product2 + sum26 : sum26;
    bool condition27 = sum9 < value52;
    float value53 = condition27 ? (condition26 ? 6.0 : 2.0) : condition26 ? 4.0 : 0.0;
    float value54 = sum6 < (condition27 ? product3 + value52 : value52) ? value53 + 1.0 : value53;
    float value55 = 0.0 < value54 ? 8.0 - value54 : 0.0;
    float sum27 = (value55 < 2.0 ? 1.0 - value55 : value55) * 2.0 + value51;
    float sum28 = srcTextureSample12.w * 7.0 - sum7;
    bool condition28 = product1.y < sum28;
    float value56 = condition28 ? product2 + sum28 : sum28;
    bool condition29 = sum9 < value56;
    float value57 = condition29 ? (condition28 ? 6.0 : 2.0) : condition28 ? 4.0 : 0.0;
    float value58 = sum6 < (condition29 ? product3 + value56 : value56) ? value57 + 1.0 : value57;
    float value59 = 0.0 < value58 ? 8.0 - value58 : 0.0;
    bool condition30 = value59 < 2.0;
    float sum29 = srcTextureSample14.w * 7.0 - sum7;
    bool condition31 = product1.y < sum29;
    float value60 = condition31 ? product2 + sum29 : sum29;
    bool condition32 = sum9 < value60;
    float value61 = condition32 ? (condition31 ? 6.0 : 2.0) : condition31 ? 4.0 : 0.0;
    float value62 = sum6 < (condition32 ? product3 + value60 : value60) ? value61 + 1.0 : value61;
    float value63 = 0.0 < value62 ? 8.0 - value62 : 0.0;
    float sum30 = (value63 < 2.0 ? 1.0 - value63 : value63) * 128.0
        + ((condition30 ? 1.0 - value59 : value59) * 16.0 + sum27);
    float sum31 = srcTextureSample15.w * 7.0 - sum7;
    float sum32 = srcTextureSample13.w * 7.0 - sum7;
    bool condition33 = product1.y < sum31;
    bool condition34 = product1.y < sum32;
    float value64 = condition33 ? product2 + sum31 : sum31;
    bool condition35 = sum9 < value64;
    float value65 = condition35 ? (condition33 ? 6.0 : 2.0) : condition33 ? 4.0 : 0.0;
    float value66 = sum6 < (condition35 ? product3 + value64 : value64) ? value65 + 1.0 : value65;
    float value67 = 0.0 < value66 ? 8.0 - value66 : 0.0;
    bool condition36 = value67 < 2.0;
    float value68 = condition34 ? product2 + sum32 : sum32;
    bool condition37 = sum9 < value68;
    float value69 = condition37 ? (condition34 ? 6.0 : 2.0) : condition34 ? 4.0 : 0.0;
    float value70 = sum6 < (condition37 ? product3 + value68 : value68) ? value69 + 1.0 : value69;
    float value71 = 0.0 < value70 ? 8.0 - value70 : 0.0;
    float sum33 = (value71 < 2.0 ? 1.0 - value71 : value71) * 8192.0
        + ((condition36 ? 1.0 - value67 : value67) * 1024.0 + sum30);
    uint value72 = uint(abs(floor(value5 * 255.0) * 256.0 + floor(value2 * 255.0) + 0.5));
    uint value73 = uint(abs(sum25 - value51 * 65536.0 + 0.5));
    uint value74 = uint(abs(sum33 - floor(sum33 * 0.000015258789) * 65536.0 + 0.5));
    float dotProduct = dot(srcTextureSample1.xyz, float3(0.299, 0.587, 0.114));
    float dotProduct1 = dot(srcTextureSample3.xyz, float3(0.299, 0.587, 0.114));
    bool condition38 = dotProduct < dotProduct1;
    float value75 = condition38 ? dotProduct : dotProduct1;
    float dotProduct2 = dot(srcTextureSample2.xyz, float3(0.299, 0.587, 0.114));
    bool condition39 = dotProduct2 < value75;
    float value76 = condition39 ? dotProduct2 : value75;
    float dotProduct3 = dot(srcTextureSample4.xyz, float3(0.299, 0.587, 0.114));
    bool condition40 = dotProduct3 < value76;
    float3 value77 = condition40 ? srcTextureSample4.xyz : condition39 ? srcTextureSample2.xyz : condition38
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value78 = condition40 ? dotProduct3 : value76;
    float dotProduct4 = dot(srcTextureSample5.xyz, float3(0.299, 0.587, 0.114));
    bool condition41 = dotProduct4 < value78;
    float value79 = condition41 ? dotProduct4 : value78;
    float dotProduct5 = dot(srcTextureSample.xyz, float3(0.299, 0.587, 0.114));
    bool condition42 = dotProduct5 < value79;
    float value80 = condition42 ? dotProduct5 : value79;
    float dotProduct6 = dot(srcTextureSample6.xyz, float3(0.299, 0.587, 0.114));
    bool condition43 = dotProduct6 < value80;
    float value81 = condition43 ? dotProduct6 : value80;
    float dotProduct7 = dot(srcTextureSample7.xyz, float3(0.299, 0.587, 0.114));
    bool condition44 = dotProduct7 < value81;
    float value82 = condition44 ? dotProduct7 : value81;
    float dotProduct8 = dot(srcTextureSample8.xyz, float3(0.299, 0.587, 0.114));
    bool condition45 = dotProduct8 < value82;
    float value83 = condition45 ? dotProduct8 : value82;
    float dotProduct9 = dot(srcTextureSample9.xyz, float3(0.299, 0.587, 0.114));
    bool condition46 = dotProduct9 < value83;
    float value84 = condition46 ? dotProduct9 : value83;
    float dotProduct10 = dot(srcTextureSample10.xyz, float3(0.299, 0.587, 0.114));
    bool condition47 = dotProduct10 < value84;
    float3 value85 = condition47 ? srcTextureSample10.xyz : condition46 ? srcTextureSample9.xyz : condition45
        ? srcTextureSample8.xyz : condition44 ? srcTextureSample7.xyz : condition43 ? srcTextureSample6.xyz
        : condition42 ? srcTextureSample.xyz : condition41 ? srcTextureSample5.xyz : value77;
    float value86 = condition47 ? dotProduct10 : value84;
    float dotProduct11 = dot(srcTextureSample11.xyz, float3(0.299, 0.587, 0.114));
    bool condition48 = dotProduct11 < value86;
    float value87 = condition48 ? dotProduct11 : value86;
    float dotProduct12 = dot(srcTextureSample12.xyz, float3(0.299, 0.587, 0.114));
    bool condition49 = dotProduct12 < value87;
    float value88 = condition49 ? dotProduct12 : value87;
    float dotProduct13 = dot(srcTextureSample14.xyz, float3(0.299, 0.587, 0.114));
    bool condition50 = dotProduct13 < value88;
    float value89 = condition50 ? dotProduct13 : value88;
    float dotProduct14 = dot(srcTextureSample15.xyz, float3(0.299, 0.587, 0.114));
    bool condition51 = dotProduct14 < value89;
    float dotProduct15 = dot(srcTextureSample13.xyz, float3(0.299, 0.587, 0.114));
    float3 value90 = dotProduct15 < (condition51 ? dotProduct14 : value89) ? srcTextureSample13.xyz : condition51
        ? srcTextureSample15.xyz : condition50 ? srcTextureSample14.xyz : condition49 ? srcTextureSample12.xyz
        : condition48 ? srcTextureSample11.xyz : value85;
    bool condition52 = dotProduct1 < dotProduct;
    float value91 = condition52 ? dotProduct : dotProduct1;
    bool condition53 = value91 < dotProduct2;
    float value92 = condition53 ? dotProduct2 : value91;
    bool condition54 = value92 < dotProduct3;
    float3 value93 = condition54 ? srcTextureSample4.xyz : condition53 ? srcTextureSample2.xyz : condition52
        ? srcTextureSample1.xyz : srcTextureSample3.xyz;
    float value94 = condition54 ? dotProduct3 : value92;
    bool condition55 = value94 < dotProduct4;
    float value95 = condition55 ? dotProduct4 : value94;
    bool condition56 = value95 < dotProduct5;
    float value96 = condition56 ? dotProduct5 : value95;
    bool condition57 = value96 < dotProduct6;
    float value97 = condition57 ? dotProduct6 : value96;
    bool condition58 = value97 < dotProduct7;
    float value98 = condition58 ? dotProduct7 : value97;
    bool condition59 = value98 < dotProduct8;
    float value99 = condition59 ? dotProduct8 : value98;
    bool condition60 = value99 < dotProduct9;
    float value100 = condition60 ? dotProduct9 : value99;
    bool condition61 = value100 < dotProduct10;
    float3 value101 = condition61 ? srcTextureSample10.xyz : condition60 ? srcTextureSample9.xyz : condition59
        ? srcTextureSample8.xyz : condition58 ? srcTextureSample7.xyz : condition57 ? srcTextureSample6.xyz
        : condition56 ? srcTextureSample.xyz : condition55 ? srcTextureSample5.xyz : value93;
    float value102 = condition61 ? dotProduct10 : value100;
    bool condition62 = value102 < dotProduct11;
    float value103 = condition62 ? dotProduct11 : value102;
    bool condition63 = value103 < dotProduct12;
    float value104 = condition63 ? dotProduct12 : value103;
    bool condition64 = value104 < dotProduct13;
    float value105 = condition64 ? dotProduct13 : value104;
    bool condition65 = value105 < dotProduct14;
    float3 value106 = (condition65 ? dotProduct14 : value105) < dotProduct15 ? srcTextureSample13.xyz : condition65
        ? srcTextureSample15.xyz : condition64 ? srcTextureSample14.xyz : condition63 ? srcTextureSample12.xyz
        : condition62 ? srcTextureSample11.xyz : value101;
    float3 sum34 = value106 - value90;
    float dotProduct16 = dot(sum34, srcTextureSample3.xyz);
    float dotProduct17 = dot(sum34, srcTextureSample1.xyz);
    float dotProduct18 = dot(sum34, srcTextureSample2.xyz);
    float dotProduct19 = dot(sum34, srcTextureSample4.xyz);
    float dotProduct20 = dot(lerp(value106, value90, 0.6666667), sum34);
    float dotProduct21 = dot(lerp(value106, value90, 0.33333334), sum34);
    float dotProduct22 = dot(round(value106 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float dotProduct23 = dot(round(value90 * float3(31.0, 63.0, 31.0)), float3(2048.0, 32.0, 1.0));
    float product4 = (dotProduct20 + dot(value90, sum34)) * 0.5;
    float product5 = (dot(value106, sum34) + dotProduct21) * 0.5;
    float product6 = (dotProduct21 + dotProduct20) * 0.5;
    bool condition66 = dotProduct16 < product6;
    bool condition67 = dotProduct17 < product6;
    bool condition68 = dotProduct18 < product6;
    bool condition69 = dotProduct19 < product6;
    float4 value107 = dotProduct22 < dotProduct23 ? float4(0.0, 2.0, 3.0, 1.0) : float4(1.0, 3.0, 2.0, 0.0);
    bool condition70 = dotProduct18 < product4;
    bool condition71 = dotProduct19 < product4;
    float value108 = dotProduct16 < product5 ? value107.z : value107.w;
    float value109 = dotProduct17 < product5 ? value107.z : value107.w;
    float value110 = dotProduct18 < product5 ? value107.z : value107.w;
    float value111 = dotProduct19 < product5 ? value107.z : value107.w;
    float value112 = dotProduct16 < product4 ? value107.x : value107.y;
    float value113 = dotProduct17 < product4 ? value107.x : value107.y;
    float dotProduct24 = dot(float4(condition66 ? value112 : value108, condition67 ? value113 : value109, condition68
        ? (condition70 ? value107.x : value107.y) : value110, condition69 ? (condition71 ? value107.x : value107.y)
        : value111), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct25 = dot(sum34, srcTextureSample5.xyz);
    float dotProduct26 = dot(sum34, srcTextureSample.xyz);
    float dotProduct27 = dot(sum34, srcTextureSample6.xyz);
    float dotProduct28 = dot(sum34, srcTextureSample7.xyz);
    bool condition72 = dotProduct26 < product6;
    bool condition73 = dotProduct27 < product6;
    bool condition74 = dotProduct28 < product6;
    float value114 = dotProduct26 < product5 ? value107.z : value107.w;
    float value115 = dotProduct27 < product5 ? value107.z : value107.w;
    float value116 = dotProduct28 < product5 ? value107.z : value107.w;
    float value117 = dotProduct26 < product4 ? value107.x : value107.y;
    float value118 = dotProduct27 < product4 ? value107.x : value107.y;
    float value119 = dotProduct28 < product4 ? value107.x : value107.y;
    float value120 = dotProduct25 < product6 ? (dotProduct25 < product4 ? value107.x : value107.y)
        : dotProduct25 < product5 ? value107.z : value107.w;
    float dotProduct29 = dot(sum34, srcTextureSample8.xyz);
    float dotProduct30 = dot(sum34, srcTextureSample9.xyz);
    float dotProduct31 = dot(sum34, srcTextureSample10.xyz);
    float dotProduct32 = dot(sum34, srcTextureSample11.xyz);
    bool condition75 = dotProduct29 < product6;
    bool condition76 = dotProduct30 < product6;
    bool condition77 = dotProduct31 < product6;
    bool condition78 = dotProduct32 < product6;
    bool condition79 = dotProduct31 < product4;
    bool condition80 = dotProduct32 < product4;
    float value121 = dotProduct29 < product5 ? value107.z : value107.w;
    float value122 = dotProduct30 < product5 ? value107.z : value107.w;
    float value123 = dotProduct31 < product5 ? value107.z : value107.w;
    float value124 = dotProduct32 < product5 ? value107.z : value107.w;
    float value125 = dotProduct29 < product4 ? value107.x : value107.y;
    float value126 = dotProduct30 < product4 ? value107.x : value107.y;
    float dotProduct33 = dot(float4(condition75 ? value125 : value121, condition76 ? value126 : value122, condition77
        ? (condition79 ? value107.x : value107.y) : value123, condition78 ? (condition80 ? value107.x : value107.y)
        : value124), float4(1.0, 4.0, 16.0, 64.0));
    float dotProduct34 = dot(sum34, srcTextureSample12.xyz);
    float dotProduct35 = dot(sum34, srcTextureSample14.xyz);
    float dotProduct36 = dot(sum34, srcTextureSample15.xyz);
    float dotProduct37 = dot(sum34, srcTextureSample13.xyz);
    bool condition81 = dotProduct35 < product6;
    bool condition82 = dotProduct36 < product6;
    bool condition83 = dotProduct37 < product6;
    float value127 = dotProduct35 < product5 ? value107.z : value107.w;
    float value128 = dotProduct36 < product5 ? value107.z : value107.w;
    float value129 = dotProduct37 < product5 ? value107.z : value107.w;
    float value130 = dotProduct35 < product4 ? value107.x : value107.y;
    float value131 = dotProduct36 < product4 ? value107.x : value107.y;
    float value132 = dotProduct37 < product4 ? value107.x : value107.y;
    float value133 = dotProduct34 < product6 ? (dotProduct34 < product4 ? value107.x : value107.y)
        : dotProduct34 < product5 ? value107.z : value107.w;
    bool condition84 = dotProduct22 != dotProduct23;
    uint value134 = uint(abs(max(dotProduct22, dotProduct23)));
    uint value135 = uint(abs(min(dotProduct22, dotProduct23)));
    uint value136 = uint(abs(condition84
        ? dot(float4(value120, condition72 ? value117 : value114, condition73 ? value118 : value115, condition74
        ? value119 : value116), float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct24 : 0.0));
    uint value137 = uint(abs(condition84
        ? dot(float4(value133, condition81 ? value130 : value127, condition82 ? value131 : value128, condition83
        ? value132 : value129), float4(256.0, 1024.0, 4096.0, 16384.0)) + dotProduct33 : 0.0));
    uint value138 = uint(abs(sum17 - value30 * 65536.0 + 0.5)) << 16u;

    output.sv_target0 = uint4(value72 | value138, value73 | value74 << 16u, value134 | value135 << 16u, value136
        | value137 << 16u);

    return output;
}

technique CompressATI1N
{
    pass Pass_0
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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

technique CompressATI1N_uint4
{
    pass Pass_0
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique CompressATI2N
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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

technique CompressATI2N_uint4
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique CompressDXT1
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique CompressDXT1_uint4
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

technique CompressDXT5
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique CompressDXT5_uint4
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
            DepthAccess = (g_useDepthMask) ? READ : NONE;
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
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

