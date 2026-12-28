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

ubuffer Bones
{
    float4 g_world[768] : WorldPalette;
};

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
bool applyOverlay < string name = "Apply overlay material"; string groupName = "Material Settings.Params"; >;
float g_prevWorldOffset : PrevWorldOffset;
float g_edgeDrawerData < bool exposedRuntime = true; >;
float g_softFactor < bool exposed = true; string name = "Soft factor (specular)"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_gradientFactor < bool exposed = true; string name = "Gradient factor (specular)"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_visiblityFactor < bool exposed = true; string name = "Visibility factor (specular)"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_softFactorAO < bool exposed = true; string name = "Soft factor (AO)"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_gradientFactorAO < bool exposed = true; string name = "Gradient factor (AO)"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_visiblityFactorAO < bool exposed = true; string name = "Visibility factor (A0)"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_metalness < bool exposed = true; string name = "Metalness"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_gloss < bool exposed = true; string name = "Gloss"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 1.0;
float g_normalLerp < bool exposed = true; string name = "Normal Lerp"; string groupName = "Material Settings.Shading"; float4 range = {0, 1, 0.01, 4}; > = 0.5;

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
selection int g_edgeDrawerMode < bool exposedRuntime = true; > = 0 : [0, 1, 2, 4];
selection bool g_stencilUsageTerrain = true : [true, false];
selection bool g_useBias < bool exposed = true; > = false : [true, false];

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

sampler g_GBufferChannel1Sampler = sampler_state
{
    Texture = g_GBufferChannel1;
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
    float3 texcoord1 : TEXCOORD1;
    float3 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT_1
{
    float sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    float2 texcoord0 : TEXCOORD0;
};

struct VS_INPUT_1
{
    float4 position0 : POSITION0;
    float3 blendindices0 : BLENDINDICES0;
    float2 blendweight0 : BLENDWEIGHT0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float sum = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int3 value = int3(input.blendindices0 * 255.0);
    float4 world = g_world[value.y];
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float4 world1 = g_world[value1.z];
    float4 world2 = g_world[value1.w];
    float4 world3 = g_world[value.x];
    float4 world4 = g_world[value1.x];
    float4 world5 = g_world[value1.y];
    float4 world6 = g_world[value.z];
    int2 value2 = value.z + int2(1, 2);
    float4 world7 = g_world[value2.x];
    float4 world8 = g_world[value2.y];
    float sum1 = dot(world6, input.position0) * sum
        + (dot(world3, input.position0) * input.blendweight0.x + dot(world, input.position0) * input.blendweight0.y);
    float sum2 = dot(world7, input.position0) * sum
        + (dot(world4, input.position0) * input.blendweight0.x + dot(world1, input.position0) * input.blendweight0.y);
    float sum3 = dot(world8, input.position0) * sum
        + (dot(world5, input.position0) * input.blendweight0.x + dot(world2, input.position0) * input.blendweight0.y);
    float sum4 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float product = dot(world2.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float dotProduct = dot(world6.xyz, float3(sum4, sum5, sum6));
    float dotProduct1 = dot(world5.xyz, float3(sum4, sum5, sum6));
    float sum7 = dot(world3.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float sum8 = dot(world4.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.x
        + dot(world1.xyz, float3(sum4, sum5, sum6)) * input.blendweight0.y;
    float2 value3 = max(saturate((sum3 - g_fogParams.m_innerBB.yw) * g_fogParams.m_outerBB.yw),
        saturate((sum1 - g_fogParams.m_innerBB.xz) * g_fogParams.m_outerBB.xz));
    float sum9 = sum1 - g_cameraPos.x;
    float sum10 = sum2 - g_cameraPos.y;
    float sum11 = sum3 - g_cameraPos.z;
    float value4 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - sum2 * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        * max(value3.y, value3.x) : 0.0;
    float dotProduct2 = dot(float3(sum9, sum10, sum11), float3(sum9, sum10, sum11));
    float product1 = (0.001 < abs(sum10) ? sum10 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product1)) * g_fogParamsView.x / product1;
    float value5 = rsqrt(dotProduct2);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct2 * value5 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0),
        1.0, value4);
    float sum12 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product2 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = mul(float4(float3(sum1, sum2, sum3), 1.0), g_viewProjMat);
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = normalize(float3(dotProduct * sum + sum7, dot(world7.xyz, float3(sum4, sum5, sum6)) * sum
        + sum8, dot(world8.xyz, float3(sum4, sum5, sum6)) * sum + (dotProduct1 * input.blendweight0.x + product)));
    output.texcoord2 = float3(sum1, sum2, sum3);
    output.texcoord3 = float4(condition ? product2 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product2, condition ? sum12 * g_localFogForwardParams.w : sum12);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float3 blended = lerp(input.texcoord1,
        normalize(tex2Dlod(g_GBufferChannel1Sampler, float4(saturate(product) * g_DRRParams.xy, 0.0, 0.0)).xyz * 2.0
        - 1.0), g_normalLerp);
    float dotProduct = dot(blended, blended);
    float3 direction = normalize(blended);
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord2);
    float dotProduct1 = dot(-direction1, direction);
    float dotProduct2 = dot(direction1, direction);
    float factor = saturate(g_metalness * 50.0);
    float3 sum = saturate(g_gloss * 1.35)
        * (direction * -(dotProduct1 * 2.0) - direction1 - blended * rsqrt(dotProduct)) + direction;
    float value = min(abs(dotProduct2) * 2.0, 1.0);
    float sum1 = 1.0 - g_gloss * g_gloss;
    float4 pMREMSample = g_PMREM.SampleLevel(g_PMREMSml_shared, sum, (value * 0.5 + 0.5)
        * max(sum1 * sum1 * g_PMREMMipsNumber.x + g_PMREMMipsNumber.y, 0.0));
    float sum2 = 1.0 - min(g_metalness * g_metalness * 3.2, 1.0) * 0.003984034;
    float4 envBRDFLutSample = tex2Dlod(g_EnvBRDFLutSampler, float4(float2(sum1, abs(dotProduct2)), 0.0, 0.0));
    float3 product1 = exp2(pMREMSample.w * 9.0) * (pMREMSample.xyz * pMREMSample.xyz) * sum2
        * lerp(envBRDFLutSample.y, envBRDFLutSample.x, g_metalness);
    float3 direction2 = normalize(direction1 - g_sunLight.m_dir);
    float dotProduct3 = dot(-g_sunLight.m_dir, direction2);
    float factor1 = saturate(dot(direction, direction2));
    float factor2 = saturate(dot(direction, -g_sunLight.m_dir));
    float sum3 = (1.0 - g_metalness * sum2) * exp2(dotProduct3 * (dotProduct3 * -5.55473 - 6.98316)) + sum2
        * g_metalness;
    float sum4 = sum1 * sum1 + max(0.3 - abs(g_gloss) * 1.3, 0.0);
    float value1 = max(sum4, 0.01597927);
    float product2 = sum4 * sum4;
    float product3 = value1 * value1;
    float product4 = product3 * product3;
    float sum5 = (factor1 * product4 - factor1) * factor1 + 1.0;
    float product5 = sum5 * sum5;
    float product6 = product2 * 0.5;
    float sum6 = 1.0 - product2 * 0.5;
    float product7 = 0.25 / ((abs(dotProduct2) * sum6 + product6) * (factor2 * sum6 + product6) + 1.1755e-38)
        * (product4 / (product5 * 3.1415925));
    float3 sum7 = product1 * factor * 0.125 + factor2 * (sum3 * (factor * product7))
        * (g_HDRParams.y * g_sunLight.m_color.xyz);
    float sum8 = 1.0 - input.texcoord0.y;
    float factor3 = saturate((g_gradientFactor * 4.0 + 1.0) * sum8);
    float3 product8 = (1.0 - (saturate(sum8 / g_softFactor) * (factor3 - 1.0) + 1.0)) * sum7 * g_visiblityFactor;
    float product9 = (g_gradientFactorAO * 4.0 + 1.0) * sum8;

    output.sv_target0 = float4(product8, (1.0 - (saturate(sum8 / g_softFactorAO) * (saturate(product9) - 1.0) + 1.0))
        * g_visiblityFactorAO);

    return output;
}

VS_OUTPUT_1 fxo_entry2(VS_INPUT_1 input)
{
    VS_OUTPUT_1 output;
    int3 value = int3(input.blendindices0 * 255.0);
    int4 value1 = value.xxyy + int4(1, 2, 1, 2);
    float sum = dot(g_world[value.x], input.position0) * input.blendweight0.x + dot(g_world[value.y], input.position0)
        * input.blendweight0.y;
    float sum1 = dot(g_world[value1.x], input.position0) * input.blendweight0.x
        + dot(g_world[value1.z], input.position0) * input.blendweight0.y;
    float sum2 = dot(g_world[value1.y], input.position0) * input.blendweight0.x
        + dot(g_world[value1.w], input.position0) * input.blendweight0.y;
    float sum3 = 1.0 - input.blendweight0.y - input.blendweight0.x;
    int2 value2 = value.z + int2(1, 2);

    output.sv_position0 = mul(float4(float3(dot(g_world[value.z], input.position0) * sum3 + sum,
        dot(g_world[value2.x], input.position0) * sum3 + sum1, dot(g_world[value2.y], input.position0) * sum3 + sum2),
        1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT_1 input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = g_edgeDrawerData;

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = true; bool instanced = false; bool dualUV = false; >
{
    pass Specular
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = SRC_ALPHA;
            DestBlendAlpha = INV_SRC_ALPHA;
            BlendOpAlpha = ADD;
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
            FillMode = (g_useWireFrame) ? WIREFRAME : SOLID;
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

technique EdgeDrawer < int renderType = 3; int channelType = 0; bool skinned = true; bool instanced = false; bool dualUV = false; >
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
            DepthAccess = (g_edgeDrawerMode == 0) ? READ_WRITE : READ;
            DepthBias = (g_useBias) ? (g_reverseDepthEnable) ? 0.002 : -0.002 : 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? GREATER : LEQUAL : (g_edgeDrawerMode == 0 || g_edgeDrawerMode == 2) ? LESS : GEQUAL;
            CullMode = CCW;
            FillMode = SOLID;
            StencilFunc = (g_edgeDrawerMode == 0) ? ALWAYS : (g_edgeDrawerMode == 1) ? NOTEQUAL : (g_edgeDrawerMode == 2) ? DISABLE : EQUAL;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = (g_edgeDrawerMode == 0) ? REPLACE : KEEP;
            StencilRef = (g_edgeDrawerMode == 4) ? 8 : 0;
            StencilMask = (g_stencilUsageTerrain) ? (g_edgeDrawerMode == 4) ? 15 : 176 : (g_edgeDrawerMode == 4) ? 15 : 160;
            StencilWriteMask = (g_edgeDrawerMode == 0) ? 255 : 0;
            ColorWriteMask0 = RED;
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

