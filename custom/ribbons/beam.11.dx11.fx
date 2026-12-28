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
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
float4 g_startPos;
float4 g_endPos;
float4 g_startTangent;
float4 g_endTangent;
float4 g_startPosSecondary;
float4 g_endPosSecondary;
float4 g_startTangentSecondary;
float4 g_endTangentSecondary;
float4x4 g_arcLengths;
float g_step;
uint g_numSteps;
bool g_check;
float4 g_customParams[7];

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
Texture2D g_firstTexture;
Texture2D g_secondTexture;
Texture2D g_thirdTexture;
Texture2D g_fourthTexture;
Texture2D g_fifthTexture;
Texture2D g_sixthTexture;

SamplerState SS_FILTER_AUTO_ADDRESS_AUTO_shared {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = g_minMagFilter;
        MagFilter = LINEAR;
        MipFilter = g_mipFilter;
        MaxAnisotropy = g_maxAnisotropy;
        MipLODBias = 0.0;
};
sampler g_sixthTextureSampler = sampler_state
{
    Texture = g_sixthTexture;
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
    float2 texcoord0 : TEXCOORD0;
    float texcoord2 : TEXCOORD2;
    float4 texcoord1 : TEXCOORD1;
    uint texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    float texcoord4 : TEXCOORD4;
    uint sv_vertexid0 : SV_VertexID0;
};

static const float4 fxo_table0_0[4] = {
    float4(1.0, 0.0, 0.0, 0.0), float4(0.0, 1.0, 0.0, 0.0), float4(0.0, 0.0, 1.0, 0.0), float4(0.0, 0.0, 0.0, 1.0)
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    uint2 value = g_numSteps + uint2(1u, 0xffffffffu);
    float ratio = 1.0 / float(value.x);
    uint value1 = uint(input.texcoord4);
    float4 value2 = float4(value1 + uint4(0xffffffffu, 1u, 2u, 3u));
    float4 product = ratio * value2;
    float4 value3 = product >= 0.5 ? 1.0 : 0.0;
    float4 blended = lerp(product * 2.0, (value2 * ratio - 0.5) * 2.0, value3);
    float4 product1 = blended * blended;
    float4 product2 = blended * product1;
    float3 sum = g_startTangentSecondary.xyz * g_startTangentSecondary.w + g_startPosSecondary.xyz;
    float3 sum1 = g_startTangent.xyz * g_startTangent.w + g_startPos.xyz;
    float3 product3 = dot(float3(blended.w, product2.w, product1.w), float3(3.0, 3.0, -6.0))
        * lerp(sum1, sum, value3.w);
    float dotProduct = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended.w, product1.w, product2.w));
    float dotProduct1 = dot(float2(product1.w, product2.w), float2(3.0, -3.0));
    float3 blended1 = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value3.w);
    float3 sum2 = g_endTangentSecondary.xyz * g_endTangentSecondary.w + g_endPosSecondary.xyz;
    float3 sum3 = g_endTangent.xyz * g_endTangent.w + g_endPos.xyz;
    float3 product4 = dot(float3(blended.z, product2.z, product1.z), float3(3.0, 3.0, -6.0))
        * lerp(sum1, sum, value3.z);
    float dotProduct2 = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended.z, product1.z, product2.z));
    float3 sum4 = product2.z * lerp(g_endPos.xyz, g_endPosSecondary.xyz, value3.z)
        + (dot(float2(product1.z, product2.z), float2(3.0, -3.0)) * lerp(sum3, sum2, value3.z)
        + (dotProduct2 * lerp(g_startPos.xyz, g_startPosSecondary.xyz, value3.z) + product4));
    float3 product5 = dot(float3(blended.y, product2.y, product1.y), float3(3.0, 3.0, -6.0))
        * lerp(sum1, sum, value3.y);
    float dotProduct3 = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended.y, product1.y, product2.y));
    float3 sum5 = product2.y * lerp(g_endPos.xyz, g_endPosSecondary.xyz, value3.y)
        + (dot(float2(product1.y, product2.y), float2(3.0, -3.0)) * lerp(sum3, sum2, value3.y)
        + (dotProduct3 * lerp(g_startPos.xyz, g_startPosSecondary.xyz, value3.y) + product5));
    float3 sum6 = sum4 - sum5;
    float3 sum7 = sum4 + sum5;
    float3 sum8 = product2.w * lerp(g_endPos.xyz, g_endPosSecondary.xyz, value3.w)
        + (dotProduct1 * lerp(sum3, sum2, value3.w) + (dotProduct * blended1 + product3)) - sum4 + sum6;
    float3 product6 = dot(float3(blended.x, product2.x, product1.x), float3(3.0, 3.0, -6.0))
        * lerp(sum1, sum, value3.x);
    float dotProduct4 = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended.x, product1.x, product2.x));
    float dotProduct5 = dot(float2(product1.x, product2.x), float2(3.0, -3.0));
    float3 blended2 = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value3.x);
    float value4 = float(value1);
    float product7 = ratio * value4;
    float value5 = product7 >= 0.5 ? 1.0 : 0.0;
    float blended3 = lerp(product7 * 2.0, (value4 * ratio - 0.5) * 2.0, value5);
    float product8 = blended3 * blended3;
    float product9 = blended3 * product8;
    float3 product10 = lerp(sum1, sum, value5) * dot(float3(blended3, product9, product8), float3(3.0, 3.0, -6.0));
    float dotProduct6 = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended3, product8, product9));
    float3 sum9 = product9 * lerp(g_endPos.xyz, g_endPosSecondary.xyz, value5)
        + (dot(float2(product8, product9), float2(3.0, -3.0)) * lerp(sum3, sum2, value5)
        + (dotProduct6 * lerp(g_startPos.xyz, g_startPosSecondary.xyz, value5) + product10));
    float3 sum10 = sum5 - sum9;
    float3 sum11 = sum10 * 2.0
        - (sum9 - (product2.x * lerp(g_endPos.xyz, g_endPosSecondary.xyz, value3.x)
        + (dotProduct5 * lerp(sum3, sum2, value3.x) + (dotProduct4 * blended2 + product6))));
    float2 value6 = value1 != 0u ? float2(0.0, -1.0) : 1.0;
    bool2 condition = input.sv_vertexid0 == uint2(1u, 2u);
    bool condition1 = condition.y || condition.x;
    float3 direction = normalize(condition1 ? lerp(sum8.yzx, sum11.yzx, value.y == value1 ? 1.0 : 0.0)
        : lerp(sum6.yzx + sum10.yzx, sum8.yzx, value6.x));
    float3 value7 = condition1 ? sum7 * 0.5 : lerp((sum5 + sum9) * 0.5, sum7 * 0.5, value6.x);
    float3 direction1 = normalize(g_cameraPos.xyz - value7);
    float3 direction2 = normalize(direction1.yzx * direction.yzx - direction * direction1.zxy);
    float3 product11 = direction2 * g_customParams[0].z;
    float3 product12 = direction1 * g_customParams[0].z;
    float3 product13 = (direction2 * direction1.yzx - direction1 * direction2.yzx) * g_customParams[0].z;
    float value8 = float(g_numSteps);
    float ratio1 = 1.0 / (value8 + 1.0);
    float product14 = (value2.x + 1.0) * ratio1;
    int value9 = min(int(product14 * 15.0), 14);
    int value10 = value9 + 1;
    float dotProduct7 = dot(g_arcLengths[value10 >> 2u], fxo_table0_0[value10 & 3]);
    int value11 = value9 & 3;
    float sum12 = 1e-06 + g_arcLengths[3].w;
    float product15 = value8
        * (lerp(dot(g_arcLengths[value9 >> 2u], fxo_table0_0[value11]), dotProduct7, product14 * 15.0 - float(value9))
        / sum12);
    float2 ratio2 = value8 / (g_customParams[4].xy + 1e-06);
    float ratio3 = 1.0 / g_customParams[4].w;
    float factor = saturate(min(value2.x, value8 - value2.x) * ratio3);
    float product16 = sin(ratio2.x * product15 + g_customParams[4].z)
        * (factor * factor * (3.0 - factor * 2.0) * ratio2.y);
    float product17 = ratio1 * (value4 + 1.0);
    float factor1 = saturate(ratio3 * min(value4, value8 - value4));
    float product18 = factor1 * factor1 * (3.0 - factor1 * 2.0) * ratio2.y;
    int value12 = min(int(product17 * 15.0), 14);
    int value13 = value12 + 1;
    float dotProduct8 = dot(g_arcLengths[value13 >> 2u], fxo_table0_0[value13 & 3]);
    float sum13 = product17 * 15.0 - float(value12);
    float dotProduct9 = dot(g_arcLengths[value12 >> 2u], fxo_table0_0[value12 & 3]);
    float value14 = condition1
        ? sin(ratio2.x * (value8 * (lerp(dotProduct9, dotProduct8, sum13) / sum12)) + g_customParams[4].z) * product18
        : product16;
    float4 transformed = mul(float4(value7
        + (input.position0.z * product12
        + ((condition1 ? input.position0.x : value6.y * input.position0.x) * product13.yzx + product11
        * input.position0.y)), 1.0), g_viewMat);
    float4 sum14 = (0.0 * value14 + transformed.w) * g_projMat[3]
        + mul(float3(product13.z * value14 + transformed.x, product11.y * value14 + transformed.y, product12.y
        * value14 + transformed.z), (float3x4)g_projMat);
    float4 factor2 = saturate((sum14.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value15 = max(factor2.yw, factor2.xz);
    float3 sum15 = sum14.xyz - g_cameraPos.xyz;
    float value16 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value15.y, value15.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum14.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct10 = dot(sum15, sum15);
    float product19 = (0.001 < abs(sum15.y) ? sum15.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio4 = (1.0 - exp2(-product19)) * g_fogParamsView.x / product19;
    float value17 = rsqrt(dotProduct10);
    float blended4 = lerp(1.0
        - min(exp2(-(max(dotProduct10 * value17 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio4)), 1.0),
        1.0, value16);
    float sum16 = 1.0 - blended4 * g_fogParams.m_scatterStartEnabled.y;
    float3 product20 = blended4 * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition2 = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = sum14;
    output.texcoord0 = input.texcoord0;
    output.texcoord2 = sum14.w;
    output.texcoord1 = float4(condition2 ? product20 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product20, condition2 ? sum16 * g_localFogForwardParams.w : sum16);
    output.texcoord3 = value1;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float sum = float(input.texcoord3) + input.texcoord0.x;
    float sum1 = g_customParams[2].w - g_customParams[2].z;
    float2 sum2 = g_customParams[1].xy + 1e-06;
    float2 ratio = sum / sum2;
    float2 product = sum1 * g_customParams[3].xy;
    float sum3 = product.x + ratio.x;
    float sum4 = product.y + input.texcoord0.y;
    float product1 = (g_thirdTexture.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
        float2(ratio.y, input.texcoord0.y / sum2.y)).x - 0.5) * 2.0;
    float sum5 = g_customParams[3].z + 1e-06;
    float2 product2 = (g_fourthTexture.Sample(SS_FILTER_AUTO_ADDRESS_AUTO_shared,
        float2((product1 + sum3) / sum5, (product1 + sum4) / sum5)).xy - 0.5) * g_customParams[3].w;
    float ratio1 = sum / float(g_numSteps);
    float sum6 = g_customParams[2].x + 1e-06;
    float4 firstTextureSample = g_firstTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(product2.x + (sum1 * g_customParams[0].w + ratio.x), saturate(product2.y + input.texcoord0.y)));
    float4 product3 = g_fifthTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2(sum1 / sum6, input.texcoord0.y))
        * (firstTextureSample * g_secondTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(ratio1, input.texcoord0.y)));

    if (g_check)
    {
        float4 sixthTextureSample = tex2D(g_sixthTextureSampler, float2(product3.w, 0.5));

        product3 = float4(product3.xyz * sixthTextureSample.xyz, sixthTextureSample.w);
    }

    output.sv_target0 = float4(product3.w
        * (product3.xyz * g_customParams[6].x * input.texcoord1.w + input.texcoord1.xyz), product3.w);

    return output;
}

technique Main
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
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
            ColorWriteMask0 = RED | GREEN | BLUE;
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

