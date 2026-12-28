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
sampler g_hierarchicalZMapSampler = sampler_state
{
    Texture = g_hierarchicalZMap;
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
    float3 sum = g_startTangent.xyz * g_startTangent.w + g_startPos.xyz;
    float3 sum1 = g_endTangent.xyz * g_endTangent.w + g_endPos.xyz;
    float3 sum2 = g_startTangentSecondary.xyz * g_startTangentSecondary.w + g_startPosSecondary.xyz;
    float3 sum3 = g_endTangentSecondary.xyz * g_endTangentSecondary.w + g_endPosSecondary.xyz;
    float value1 = float(g_numSteps);
    float ratio1 = 1.0 / (value1 + 1.0);
    uint value2 = uint(input.texcoord4);
    float4 value3 = float4(value2 + uint4(0xffffffffu, 1u, 2u, 3u));
    float4 product = ratio * value3;
    float4 value4 = product >= 0.5 ? 1.0 : 0.0;
    float3 blended = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value4.x);
    float3 blended1 = lerp(sum, sum2, value4.x);
    float3 blended2 = lerp(sum1, sum3, value4.x);
    float3 blended3 = lerp(g_endPos.xyz, g_endPosSecondary.xyz, value4.x);
    float4 blended4 = lerp(product * 2.0, (value3 * ratio - 0.5) * 2.0, value4);
    float4 product1 = blended4 * blended4;
    float4 product2 = blended4 * product1;
    float dotProduct = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended4.x, product1.x, product2.x));
    float value5 = float(value2);
    float product3 = ratio * value5;
    float value6 = product3 >= 0.5 ? 1.0 : 0.0;
    float3 blended5 = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value6);
    float3 blended6 = lerp(sum, sum2, value6);
    float3 blended7 = lerp(sum1, sum3, value6);
    float3 blended8 = lerp(g_endPos.xyz, g_endPosSecondary.xyz, value6);
    float blended9 = lerp(product3 * 2.0, (value5 * ratio - 0.5) * 2.0, value6);
    float product4 = blended9 * blended9;
    float product5 = blended9 * product4;
    float3 sum4 = product5 * blended8
        + (dot(float2(product4, product5), float2(3.0, -3.0)) * blended7
        + (dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended9, product4, product5)) * blended5 + blended6
        * dot(float3(blended9, product5, product4), float3(3.0, 3.0, -6.0))));
    float3 blended10 = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value4.y);
    float3 blended11 = lerp(sum, sum2, value4.y);
    float3 blended12 = lerp(sum1, sum3, value4.y);
    float3 blended13 = lerp(g_endPos.xyz, g_endPosSecondary.xyz, value4.y);
    float3 sum5 = product2.y * blended13
        + (dot(float2(product1.y, product2.y), float2(3.0, -3.0)) * blended12
        + (dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended4.y, product1.y, product2.y)) * blended10 + blended11
        * dot(float3(blended4.y, product2.y, product1.y), float3(3.0, 3.0, -6.0))));
    float3 blended14 = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value4.z);
    float3 blended15 = lerp(sum, sum2, value4.z);
    float3 blended16 = lerp(sum1, sum3, value4.z);
    float3 blended17 = lerp(g_endPos.xyz, g_endPosSecondary.xyz, value4.z);
    float3 sum6 = product2.z * blended17
        + (dot(float2(product1.z, product2.z), float2(3.0, -3.0)) * blended16
        + (dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended4.z, product1.z, product2.z)) * blended14 + blended15
        * dot(float3(blended4.z, product2.z, product1.z), float3(3.0, 3.0, -6.0))));
    float3 blended18 = lerp(g_startPos.xyz, g_startPosSecondary.xyz, value4.w);
    float3 blended19 = lerp(sum, sum2, value4.w);
    float3 blended20 = lerp(sum1, sum3, value4.w);
    float3 blended21 = lerp(g_endPos.xyz, g_endPosSecondary.xyz, value4.w);
    float dotProduct1 = dot(float4(1.0, -3.0, 3.0, -1.0), float4(1.0, blended4.w, product1.w, product2.w));
    float dotProduct2 = dot(float3(blended4.w, product2.w, product1.w), float3(3.0, 3.0, -6.0));
    float3 sum7 = sum6 + sum5;
    float3 sum8 = sum5 - sum4;
    float3 sum9 = sum6 - sum5;
    float3 sum10 = sum4 - (product2.x * blended3
        + (dot(float2(product1.x, product2.x), float2(3.0, -3.0)) * blended2
        + (dotProduct * blended + blended1 * dot(float3(blended4.x, product2.x, product1.x), float3(3.0, 3.0, -6.0)))));
    bool condition = value.y == value2;
    bool2 condition1 = input.sv_vertexid0 == uint2(1u, 2u);
    bool condition2 = condition1.y || condition1.x;
    float3 sum11 = product2.w * blended21
        + (dot(float2(product1.w, product2.w), float2(3.0, -3.0)) * blended20
        + (dotProduct1 * blended18 + blended19 * dotProduct2)) - sum6 + sum9;
    float product6 = ratio1 * (value5 + 1.0);
    int value7 = min(int(product6 * 15.0), 14);
    int value8 = value7 + 1;
    float sum12 = product6 * 15.0 - float(value7);
    int value9 = value7 & 3;
    int value10 = value7 >> 2u;
    float sum13 = 1e-06 + g_arcLengths[3].w;
    float product7 = value1 * (lerp(dot(g_arcLengths[value10], fxo_table0_0[value9]),
        dot(g_arcLengths[value8 >> 2u], fxo_table0_0[value8 & 3]), sum12) / sum13);
    float ratio2 = 1.0 / g_customParams[4].w;
    float factor = saturate(min(value5, value1 - value5) * ratio2);
    float2 ratio3 = value1 / (g_customParams[4].xy + 1e-06);
    float product8 = sin(ratio3.x * product7 + g_customParams[4].z)
        * (factor * factor * (3.0 - factor * 2.0) * ratio3.y);
    float2 value11 = value2 != 0u ? float2(0.0, -1.0) : 1.0;
    float product9 = ratio1 * (value3.x + 1.0);
    int value12 = min(int(product9 * 15.0), 14);
    int value13 = value12 + 1;
    float sum14 = product9 * 15.0 - float(value12);
    int value14 = value12 & 3;
    int value15 = value12 >> 2u;
    float product10 = value1
        * (lerp(dot(g_arcLengths[value15], fxo_table0_0[value14]),
        dot(g_arcLengths[value13 >> 2u], fxo_table0_0[value13 & 3]), sum14) / sum13);
    float factor1 = saturate(ratio2 * min(value1 - value3.x, value3.x));
    float sum15 = 3.0 - factor1 * 2.0;
    float3 value16 = condition2 ? sum7 * 0.5 : lerp((sum4 + sum5) * 0.5, sum7 * 0.5, value11.x);
    float value17 = condition2 ? product8 : sin(ratio3.x * product10 + g_customParams[4].z)
        * (factor1 * factor1 * sum15 * ratio3.y);
    float3 direction = normalize(condition2 ? lerp(sum11.yzx, sum8.yzx * 2.0 - sum10.yzx, condition ? 1.0 : 0.0)
        : lerp(sum8.yzx + sum9.yzx, sum11.yzx, value11.x));
    float3 direction1 = normalize(g_cameraPos.xyz - value16);
    float3 direction2 = normalize(direction1.yzx * direction.yzx - direction * direction1.zxy);
    float3 product11 = (direction2 * direction1.yzx - direction1 * direction2.yzx) * g_customParams[0].z;
    float3 product12 = direction2 * g_customParams[0].z;
    float3 product13 = direction1 * g_customParams[0].z;
    float4 transformed = mul(float4(value16
        + (input.position0.z * product13
        + ((condition2 ? input.position0.x : value11.y * input.position0.x) * product11.yzx + product12
        * input.position0.y)), 1.0), g_viewMat);
    float4 sum16 = (0.0 * value17 + transformed.w) * g_projMat[3]
        + mul(float3(product11.z * value17 + transformed.x, product12.y * value17 + transformed.y, product13.y
        * value17 + transformed.z), (float3x4)g_projMat);
    float4 factor2 = saturate((sum16.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value18 = max(factor2.yw, factor2.xz);
    float value19 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum16.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value18.y, value18.x) : 0.0;
    float3 sum17 = sum16.xyz - g_cameraPos.xyz;
    float dotProduct3 = dot(sum17, sum17);
    float product14 = (0.001 < abs(sum17.y) ? sum17.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio4 = (1.0 - exp2(-product14)) * g_fogParamsView.x / product14;
    float product15 = dotProduct3 * rsqrt(dotProduct3);
    float3 product16 = pow(saturate(dot(normalize(sum17), -g_sunLight.m_dir)),
        max(g_fogParams.m_scatterColorSunExp.w, 0.0001)) * g_fogParams.m_scatterColorSunExp.xyz;
    float product17 = max(product15 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio4;
    float blended22 = lerp(1.0
        - min(exp2(-(max(product15 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio4)), 1.0), 1.0, value19);
    float3 product18 = (g_fogParams.m_colorEdgeFog.xyz * blended22
        + lerp(1.0 - min(exp2(-product17), 1.0), 1.0, value19) * product16) * g_fogParams.m_scatterStartEnabled.y;
    float sum18 = 1.0 - blended22 * g_fogParams.m_scatterStartEnabled.y;

    if (g_volumetricFogParams.fogEnabled != 0u)
    {
        float3 transformed1 = mul(float4(sum16.xyz, 1.0), g_jitteredViewProjMat).xyw;
        float2 factor3 = saturate(transformed1.xy / transformed1.z * float2(0.5, -0.5) + 0.5);
        float value20 = float(g_volumetricFogParams.fogTextureDepth);
        float sum19 = value20 * (length(sum17) / g_volumetricFogParams.fogDistance) / g_volumetricFogParams.curveCConst
            + 1.0;
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(factor3, saturate(log2(sum19) * g_volumetricFogParams.curvePConst * 1.0000002 / value20)), 0.0);

        product18 = product18 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum18 *= volumetricFogTextureSample.w;
    }

    bool condition3 = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = sum16;
    output.texcoord0 = input.texcoord0;
    output.texcoord2 = sum16.w;
    output.texcoord1 = float4(condition3 ? product18 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product18, condition3 ? sum18 * g_localFogForwardParams.w : sum18);
    output.texcoord3 = value2;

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
    float4 firstTextureSample = g_firstTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(product2.x + (sum1 * g_customParams[0].w + ratio.x), saturate(product2.y + input.texcoord0.y)));
    float4 secondTextureSample = g_secondTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(sum / float(g_numSteps), input.texcoord0.y));
    float4 fifthTextureSample = g_fifthTexture.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(sum1 / (g_customParams[2].x + 1e-06), input.texcoord0.y));
    float value = max(g_customParams[0].y, 0.0001);
    float4 hierarchicalZMapSample = tex2Dlod(g_hierarchicalZMapSampler,
        float4(input.sv_position0.xy * g_screen.zw, 0.0, 0.0));
    float3 product3 = fifthTextureSample.xyz * (secondTextureSample.xyz * firstTextureSample.xyz);
    float sixthTextureW = fifthTextureSample.w
        * (secondTextureSample.w
        * (firstTextureSample.w * saturate(1.0 / value
        * (abs(hierarchicalZMapSample.x) * g_farNearPlane.x - input.texcoord2))));

    if (g_check)
    {
        float4 sixthTextureSample = tex2D(g_sixthTextureSampler, float2(sixthTextureW, 0.5));

        sixthTextureW = sixthTextureSample.w;
        product3 *= sixthTextureSample.xyz;
    }

    output.sv_target0 = float4(sixthTextureW
        * (product3 * g_customParams[0].x * input.texcoord1.w + input.texcoord1.xyz), sixthTextureW);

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

