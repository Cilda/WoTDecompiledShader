// Decompiled by fxopack.

struct fxo_geometry_input_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; };
struct fxo_geometry_output_1 { float4 field0 : SV_Position0; float2 field1 : TEXCOORD0; float2 field2 : TEXCOORD1; float2 field3 : TEXCOORD2; float3 field4 : TEXCOORD3; float3 field5 : TEXCOORD4; float3 field6 : TEXCOORD5; float4 field7 : TEXCOORD6; float4 field8 : TEXCOORD7; float4 field9 : TEXCOORD8; float4 field10 : TEXCOORD9; };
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
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
float4x4 g_instancingStream[16] : InstancingStream;
float4 g_selfIllumDeferredMultipliers < bool exposed = true; string xName = "Albedo Self-Illum Multiplier D"; string yName = "Plates Self-Illum Multiplier D"; string zName = "Dirt Self-Illum Multiplier D"; string xyzDesc = "Self Illumination Multipliers for Deferred Pipeline"; string xyzGroupName = "Texturing.Self Illumination.Deferred"; float4 xyzRange = {-1, 50, 0.1, 2}; >;
float4 g_selfIllumForwardMultipliers < bool exposed = true; string xName = "Albedo Self-Illum Multiplier F"; string yName = "Plates Self-Illum Multiplier F"; string zName = "Dirt Self-Illum Multiplier F"; string xyzDesc = "Self Illumination Multipliers for Forward Pipeline"; string xyzGroupName = "Texturing.Self Illumination.Forward"; float4 xyzRange = {-1, 10, 0.01, 2}; >;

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
selection bool g_enablePlatesSelfIlluminationMap < bool exposed = true; string name = "Enable Plates Self Illumination Map"; string desc = "Enable Additional Plates Self Illumination Map"; string groupName = "Texturing.Self Illumination.Plates"; > = false : [true, false];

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
Texture2D g_albedoMap < bool exposed = true; string groupName = "Texturing"; string name = "Albedo Map"; >;
Texture2D g_platesMap < bool exposed = true; string groupName = "Texturing"; string name = "Plates Albedo Map"; >;
Texture2D g_dirtMap < bool exposed = true; string groupName = "Texturing"; string name = "Dirt Albedo Map"; >;
Texture2D g_platesSelfIlluminationMap < bool exposed = true; string groupName = "Texturing.Self Illumination.Plates"; string name = "Plates Self Illumination Map"; >;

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
struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float2 texcoord2 : TEXCOORD2;
    float3 texcoord3 : TEXCOORD3;
    float3 texcoord4 : TEXCOORD4;
    float3 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float4 texcoord8 : TEXCOORD8;
    float4 texcoord9 : TEXCOORD9;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    uint normal0 : NORMAL0;
    uint binormal0 : BINORMAL0;
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(input.position0.xyz, (float3x3)g_world);
    float3 sum = normalize(transformed) * length(transformed) + g_world[3].xyz;
    float4 transformed1 = mul(float4(sum, 1.0), g_viewProjMat);
    float value = float(input.normal0 >> 8u & 255u);
    float value1 = float(input.normal0 >> 16u & 255u);
    float value2 = float(input.tangent0 >> 8u & 255u);
    float value3 = float(input.tangent0 >> 16u & 255u);
    float value4 = float(input.binormal0 >> 8u & 255u);
    float value5 = float(input.binormal0 >> 16u & 255u);
    float4 factor = saturate((sum.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor.yw, factor.xz);
    float3 sum1 = sum - g_cameraPos.xyz;
    float value7 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value6.y, value6.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - sum.y * 0.001) * g_fogParams.m_scatterStartEnabled.w) : 0.0;
    float dotProduct = dot(sum1, sum1);
    float product = (0.001 < abs(sum1.y) ? sum1.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value8 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value8 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value7);
    float sum2 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product1 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;

    output.sv_position0 = transformed1;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = input.texcoord1;
    output.texcoord2 = 0.0;
    output.texcoord3 = normalize(mul(float3(float(input.normal0 & 255u) * 0.007874016 - 1.0, value * 0.007874016 - 1.0,
        value1 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(float(input.tangent0 & 255u) * 0.007874016 - 1.0, value2 * 0.007874016
        - 1.0, value3 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord5 = normalize(mul(float3(float(input.binormal0 & 255u) * 0.007874016 - 1.0, value4 * 0.007874016
        - 1.0, value5 * 0.007874016 - 1.0), (float3x3)g_world));
    output.texcoord6 = float4(sum, transformed1.w);
    output.texcoord7 = 0.0;
    output.texcoord8 = 0.0;
    output.texcoord9 = float4(condition ? product1 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product1, condition ? sum2 * g_localFogForwardParams.w : sum2);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnablePlatesSelfIlluminationMap, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float3 direction = normalize(input.texcoord6.xyz - g_cameraPos.xyz);
    float dotProduct = dot(input.texcoord5, direction);
    bool condition = dot(input.texcoord5, -direction) >= 0.0;
    float2 sum = input.texcoord8.yw - input.texcoord8.xz;
    float value = min(dot(input.texcoord5 * lerp(input.texcoord8.w, input.texcoord8.z, condition ? 1.0 : 0.0)
        + input.texcoord7.xyz - input.texcoord6.xyz, input.texcoord5) / dotProduct, 3.40282e+38);
    float dotProduct1 = dot(input.texcoord4, direction);
    bool condition1 = dot(input.texcoord4, -direction) >= 0.0;
    float value1 = min(value,
        dot(input.texcoord4 * lerp(input.texcoord8.y, input.texcoord8.x, condition1 ? 1.0 : 0.0) + input.texcoord7.xyz
        - input.texcoord6.xyz, input.texcoord4) / dotProduct1);
    float dotProduct2 = dot(-input.texcoord3, direction);
    float sum1 = 1.0 - input.texcoord7.w * 2.0;
    float product = (3.0 / sum1 - 3.0) * sum.y;
    float3 sum2 = min(value1,
        dot(input.texcoord7.xyz - input.texcoord3 * product - input.texcoord6.xyz, -input.texcoord3) / dotProduct2)
        * direction + (input.texcoord6.xyz - input.texcoord7.xyz);
    float dotProduct3 = dot(sum2, input.texcoord4);
    float sum3 = dotProduct3 - input.texcoord8.x;
    float dotProduct4 = dot(sum2, input.texcoord3);
    float dotProduct5 = dot(sum2, input.texcoord5);
    float sum4 = 1.0 - (1.0 - sum.y * 3.0 / (sum.y * 3.0 - dotProduct4)) * 0.5;
    float sum5 = 1.0 - sum4;
    float ratio = sum3 / sum.x;
    float sum6 = sum3 * sum1 / sum.x + input.texcoord7.w;
    float ratio1 = sum5 / input.texcoord7.w;
    float value2 = -(dotProduct4 / product) >= 0.9999 ? 1.0 : 0.0;
    float sum7 = dotProduct5 - input.texcoord8.z;
    float ratio2 = sum7 * sum1 / sum.y;
    float sum8 = 1.0 - sum7 / sum.y;
    float2 sum9 = input.texcoord8.zw + float2(0.0001, -0.0001);
    float sum10 = (sum9.x >= dotProduct5 ? 1.0 : 0.0) + (dotProduct5 >= sum9.y ? 1.0 : 0.0);
    float blended = lerp(lerp(sum5, sum4, dotProduct3 >= 0.0 ? 1.0 : 0.0),
        lerp(ratio, ratio * sum1 + input.texcoord7.w, ratio1), sum10);
    float blended1 = lerp(lerp(sum8, sum8 * sum1 + input.texcoord7.w, ratio1),
        lerp(sum4, sum5, dotProduct5 >= 0.0 ? 1.0 : 0.0), sum10);
    float sum11 = 1.0 - input.texcoord7.w;
    float4 albedoMapSample = g_albedoMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared,
        float2(lerp(input.texcoord0.x, input.texcoord1.x, lerp(blended, sum6, value2)),
        lerp(input.texcoord0.y, input.texcoord1.y, lerp(blended1, sum11 - ratio2, value2))));
    float4 dirtMapSample = g_dirtMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, input.texcoord2);
    float sum12 = 1.0 - dirtMapSample.w;
    float4 platesMapSample = g_platesMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, input.texcoord2);
    float product1 = sum12 * (1.0 - platesMapSample.w);
    float product2 = (sum12 * 0.65999997 + 0.04) * g_specularParams.x;
    float product3 = product1 * (exp2(albedoMapSample.w * product1 * 6.0) - 1.0);
    float sum13 = g_selfIllumForwardMultipliers.x + 1.0;
    float sum15 = dirtMapSample.w * (g_selfIllumForwardMultipliers.z - product3 * sum13) + product3 * sum13;
    float3 power = pow(lerp(lerp(albedoMapSample.xyz, platesMapSample.xyz, platesMapSample.w), dirtMapSample.xyz,
        dirtMapSample.w), g_gammaCorrection.x);
    float3 direction1 = normalize(input.texcoord3);
    float dotProduct6 = dot(-g_sunLight.m_dir.yzx, direction1.yzx);
    float factor = saturate(dotProduct6);
    float value4 = 0.0 < dotProduct6 ? 1.0 : 0.0;
    float factor1 = saturate(dot(direction1,
        normalize(normalize(g_cameraPos.xyz - input.texcoord6.xyz) - g_sunLight.m_dir)));
    float value5 = max(dot(g_sh9[2], float4(1.0, direction1.yzx)), 0.0001);
    float product4 = power.x * max(dot(g_sh9[0], float4(1.0, direction1.yzx)), 0.0001);
    float product5 = power.y * max(dot(g_sh9[1], float4(1.0, direction1.yzx)), 0.0001);
    float value3;

    if (EnablePlatesSelfIlluminationMap)
    {
        float sum14 = g_selfIllumForwardMultipliers.y + 1.0;

        value3 = platesMapSample.w
            * (exp2(platesMapSample.w
            * g_platesSelfIlluminationMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, input.texcoord2).x * 6.0) - 1.0)
            * sum14;
    }
    else
    {
        value3 = g_selfIllumForwardMultipliers.y;
    }

    float3 product6 = (product2 * (value4 * pow(factor1, g_specularParams.y))
        + (power * factor + min(lerp(sum15, value3, platesMapSample.w) * power, 2.0))) * g_sunLight.m_color.xyz;

    output.sv_target0 = float4((product6.x + product4) * input.texcoord9.w + input.texcoord9.x, (product6.y + product5)
        * input.texcoord9.w + input.texcoord9.y, (product6.z + power.z * value5) * input.texcoord9.w
        + input.texcoord9.z, 1.0);

    return output;
}


[maxvertexcount(3)]
void fxo_entry2(triangle fxo_geometry_input_1 vertices[3], inout TriangleStream<fxo_geometry_output_1> geometryStream)
{
    float4 v0[3];
    float4 v1[3];
    float4 v2[3];
    float4 v3[3];
    float4 v4[3];
    float4 v5[3];
    float4 v6[3];
    float4 v7[3];
    float4 v8[3];
    float4 v9[3];
    float4 o0 = 0;
    float4 o1 = 0;
    float4 o2 = 0;
    float4 o3 = 0;
    float4 o4 = 0;
    float4 o5 = 0;
    float4 o6 = 0;
    float4 o7 = 0;
    float4 o8 = 0;
    float4 o9 = 0;
    fxo_geometry_output_1 stageVertex;
    uint4 r0 = 0u;
    uint4 r1 = 0u;
    uint4 r2 = 0u;
    uint4 r3 = 0u;
    uint4 r4 = 0u;
    uint4 r5 = 0u;
    uint4 r6 = 0u;

    v0[0].xyzw = vertices[0].field0;
    v0[1].xyzw = vertices[1].field0;
    v0[2].xyzw = vertices[2].field0;
    v1[0].xy = vertices[0].field1;
    v1[1].xy = vertices[1].field1;
    v1[2].xy = vertices[2].field1;
    v1[0].zw = vertices[0].field2;
    v1[1].zw = vertices[1].field2;
    v1[2].zw = vertices[2].field2;
    v2[0].xy = vertices[0].field3;
    v2[1].xy = vertices[1].field3;
    v2[2].xy = vertices[2].field3;
    v3[0].xyz = vertices[0].field4;
    v3[1].xyz = vertices[1].field4;
    v3[2].xyz = vertices[2].field4;
    v4[0].xyz = vertices[0].field5;
    v4[1].xyz = vertices[1].field5;
    v4[2].xyz = vertices[2].field5;
    v5[0].xyz = vertices[0].field6;
    v5[1].xyz = vertices[1].field6;
    v5[2].xyz = vertices[2].field6;
    v6[0].xyzw = vertices[0].field7;
    v6[1].xyzw = vertices[1].field7;
    v6[2].xyzw = vertices[2].field7;
    v7[0].xyzw = vertices[0].field8;
    v7[1].xyzw = vertices[1].field8;
    v7[2].xyzw = vertices[2].field8;
    v8[0].xyzw = vertices[0].field9;
    v8[1].xyzw = vertices[1].field9;
    v8[2].xyzw = vertices[2].field9;
    v9[0].xyzw = vertices[0].field10;
    v9[1].xyzw = vertices[1].field10;
    v9[2].xyzw = vertices[2].field10;

    o0.xyzw = (v0[0]).xyzw;

    uint4 fxo_tmp_ssa_s1 = asuint((min(v1[1].zwxy, v1[0].zwxy)));
    uint4 fxo_tmp_ssa_s2 = asuint((min(asfloat(fxo_tmp_ssa_s1), v1[2].zwxy)));

    r0.xyzw = fxo_tmp_ssa_s2.xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;

    uint4 fxo_tmp_ssa_s3 = asuint((max(v1[1].zwxy, v1[0].zwxy)));
    uint4 fxo_tmp_ssa_s4 = asuint((max(asfloat(fxo_tmp_ssa_s3), v1[2].zwxy)));

    r1.xyzw = fxo_tmp_ssa_s4.xyzw;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v1[0].xyxx).xy;
    o3.xyz = (v3[0].xyzx).xyz;
    o4.xyz = (v4[0].xyzx).xyz;
    o5.xyz = (v5[0].xyzx).xyz;
    o6.xyzw = (v6[0]).xyzw;

    precise float4 fxo_tmp_precise_s5 = ((-v1[2].xyxx) + v1[1].xyxx);
    uint4 fxo_tmp_ssa_s6 = asuint((fxo_tmp_precise_s5));
    uint4 fxo_tmp_expr_s7 = asuint(fxo_tmp_ssa_s6);
    uint fxo_tmp_expr_s8 = fxo_tmp_expr_s7.x;
    uint4 fxo_tmp_expr_s9 = uint4(fxo_tmp_expr_s8, fxo_tmp_expr_s7.y, fxo_tmp_expr_s8, fxo_tmp_expr_s8);
    float4 fxo_tmp_expr_s10 = asfloat(fxo_tmp_expr_s9);
    bool4 fxo_tmp_expr_s11 = (float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(fxo_tmp_expr_s10));
    float4 fxo_tmp_expr_s12 = asfloat((fxo_tmp_expr_s11) ? 0xffffffffu : 0u);
    uint4 fxo_tmp_expr_s13 = asuint(fxo_tmp_expr_s12);
    uint4 fxo_tmp_expr_s14 = uint4(fxo_tmp_expr_s13.y, fxo_tmp_expr_s13.y, fxo_tmp_expr_s13.y, fxo_tmp_expr_s13.y);
    uint4 fxo_tmp_expr_s15 = uint4(fxo_tmp_expr_s13.x, fxo_tmp_expr_s13.x, fxo_tmp_expr_s13.x, fxo_tmp_expr_s13.x);
    uint4 fxo_tmp_expr_s16 = (fxo_tmp_expr_s14 & fxo_tmp_expr_s15);
    precise float4 fxo_tmp_precise_s17 = ((-v1[2].xyxx) + v1[0].xyxx);
    uint4 fxo_tmp_ssa_s18 = asuint((fxo_tmp_precise_s17));
    uint4 fxo_tmp_ssa_s19 = asuint((asfloat(((float4(0.001f, 0.001f, 0.0f, 0.0f) < abs(asfloat(uint4(asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).y, asuint(fxo_tmp_ssa_s18).x, asuint(fxo_tmp_ssa_s18).x))))) ? 0xffffffffu : 0u)));
    uint fxo_tmp_expr_s20 = fxo_tmp_ssa_s19.y;
    uint4 fxo_tmp_expr_s21 = uint4(fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20, fxo_tmp_expr_s20);
    uint fxo_tmp_expr_s22 = fxo_tmp_ssa_s19.x;
    uint4 fxo_tmp_expr_s23 = uint4(fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22, fxo_tmp_expr_s22);
    uint4 fxo_tmp_expr_s24 = (fxo_tmp_expr_s21 & fxo_tmp_expr_s23);
    uint4 fxo_tmp_expr_s25 = uint4(fxo_tmp_expr_s16.x, fxo_tmp_expr_s16.x, fxo_tmp_expr_s16.x, fxo_tmp_expr_s16.x);
    float4 fxo_tmp_expr_s26 = (asuint(asfloat(fxo_tmp_expr_s25)) != 0u ? float4(asfloat(1u), asfloat(2u), 0.0f, 0.0f) : float4(0.0f, asfloat(1u), asfloat(2u), 0.0f));
    uint4 fxo_tmp_ssa_s27 = asuint((asuint(asfloat(uint4(fxo_tmp_expr_s24.w, fxo_tmp_expr_s24.w, fxo_tmp_expr_s24.w, fxo_tmp_expr_s24.w))) != 0u ? float4(0.0f, asfloat(2u), asfloat(1u), 0.0f) : asfloat(uint4(asuint(fxo_tmp_expr_s26).x, asuint(fxo_tmp_expr_s26).y, asuint(fxo_tmp_expr_s26).z, asuint(fxo_tmp_expr_s26).x))));
    precise float4 fxo_tmp_precise_s28 = (v6[asuint((asfloat(uint4(fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.y, fxo_tmp_ssa_s27.y))).x)].xyzx + v6[asuint((asfloat(uint4(fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x, fxo_tmp_ssa_s27.x))).x)].xyzx);
    uint4 fxo_tmp_ssa_s29 = asuint((fxo_tmp_precise_s28));
    precise float4 fxo_tmp_precise_s30 = (asfloat(uint4(asuint(fxo_tmp_ssa_s29).x, asuint(fxo_tmp_ssa_s29).y, asuint(fxo_tmp_ssa_s29).z, asuint(fxo_tmp_ssa_s29).x)) * float4(0.5f, 0.5f, 0.5f, 0.0f));
    uint4 fxo_tmp_ssa_s31 = asuint((fxo_tmp_precise_s30));

    r2.xyz = fxo_tmp_ssa_s27.xyz;
    r2.w = (uint4(fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.y, fxo_tmp_ssa_s19.y) & uint4(fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x, fxo_tmp_ssa_s19.x)).w;
    r3.xyz = asuint(fxo_tmp_ssa_s31).xyz;
    o7.xyz = (asfloat(r3.xyzx)).xyz;

    precise float4 fxo_tmp_precise_s32 = ((-v1[asuint((asfloat(r2.zzzz)).x)].wwww) + v1[asuint((asfloat(r2.xxxx)).x)].wwww);
    uint4 fxo_tmp_ssa_s33 = asuint((fxo_tmp_precise_s32));
    precise float4 fxo_tmp_precise_s34 = ((-v1[asuint((asfloat(uint4(r2.z, r2.z, r2.z, r2.z))).x)].wwww) + v1[asuint((asfloat(uint4(r2.y, r2.y, r2.y, r2.y))).x)].wwww);
    uint4 fxo_tmp_ssa_s35 = asuint((fxo_tmp_precise_s34));
    precise float4 fxo_tmp_precise_s36 = ((-v6[asuint((asfloat(uint4(r2.y, r2.y, r2.y, r2.y))).x)].xyzx) + v6[asuint((asfloat(uint4(r2.x, r2.x, r2.x, r2.x))).x)].xyzx);
    uint4 fxo_tmp_ssa_s37 = asuint((fxo_tmp_precise_s36));
    uint4 fxo_tmp_ssa_s38 = asuint((min(abs(asfloat(uint4(asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).z, asuint(fxo_tmp_ssa_s35).z))), abs(asfloat(uint4(asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w, asuint(fxo_tmp_ssa_s33).w))))));
    precise float4 fxo_tmp_precise_s39 = ((-asfloat(r0)) + asfloat(r1));
    precise float4 fxo_tmp_precise_s40 = (asfloat(uint4(fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x, fxo_tmp_ssa_s38.x)) / fxo_tmp_precise_s39.yyyy);
    uint4 fxo_tmp_ssa_s41 = asuint((fxo_tmp_precise_s40));

    r2.x = asuint(fxo_tmp_ssa_s41).x;
    r2.z = asuint(fxo_tmp_ssa_s35).z;
    r2.w = asuint(fxo_tmp_ssa_s33).w;
    r4.xyz = asuint(fxo_tmp_ssa_s37).xyz;
    r5.xyzw = asuint(fxo_tmp_precise_s39).xyzw;
    o7.w = (asfloat(r2.xxxx)).w;

    uint4 fxo_tmp_ssa_s42 = asuint((dot(v4[0].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx));
    uint4 fxo_tmp_ssa_s43 = asuint((dot(v5[0].xyzx.xyz, asfloat(r4.xyzx).xyz).xxxx));

    r2.y = fxo_tmp_ssa_s42.y;
    r2.z = fxo_tmp_ssa_s43.z;
    r4.xyzw = asuint((abs(asfloat(r2.yyzz)))).xyzw;

    precise float4 fxo_tmp_precise_s44 = (asfloat(r5.xxyy) * asfloat(r4));
    precise float4 fxo_tmp_precise_s45 = (fxo_tmp_precise_s44 / asfloat(r5.zzww));
    precise float4 fxo_tmp_precise_s46 = (asfloat(r0.zzww) + asfloat(r1.zzww));
    precise float4 fxo_tmp_precise_s47 = mad(fxo_tmp_precise_s46, float4(0.5f, 0.5f, 0.5f, 0.5f), (-asfloat(r0.xxyy)));
    precise float4 fxo_tmp_precise_s48 = (fxo_tmp_precise_s47 / asfloat(r5.xxyy));
    precise float4 fxo_tmp_precise_s49 = mad(fxo_tmp_precise_s48, float4(-1.0f, -1.0f, 1.0f, 1.0f), float4(0.0f, 1.0f, -1.0f, 0.0f));
    precise float4 fxo_tmp_precise_s50 = (fxo_tmp_precise_s45 * fxo_tmp_precise_s49);

    r4.xyzw = asuint(fxo_tmp_precise_s50).xyzw;
    r5.xyzw = asuint(fxo_tmp_precise_s49).xyzw;
    r6.xyzw = asuint(fxo_tmp_precise_s47).xyzw;
    o8.xyzw = (asfloat(r4)).xyzw;
    o9.xyzw = (v9[0]).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[1]).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v1[1].xyxx).xy;
    o3.xyz = (v3[1].xyzx).xyz;
    o4.xyz = (v4[1].xyzx).xyz;
    o5.xyz = (v5[1].xyzx).xyz;
    o6.xyzw = (v6[1]).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r2.xxxx)).w;
    o8.xyzw = (asfloat(r4)).xyzw;
    o9.xyzw = (v9[1]).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    geometryStream.Append(stageVertex);
    o0.xyzw = (v0[2]).xyzw;
    o1.xy = (asfloat(r0.xyxx)).xy;
    o1.zw = (asfloat(r1.xxxy)).zw;
    o2.xy = (v1[2].xyxx).xy;
    o3.xyz = (v3[2].xyzx).xyz;
    o4.xyz = (v4[2].xyzx).xyz;
    o5.xyz = (v5[2].xyzx).xyz;
    o6.xyzw = (v6[2]).xyzw;
    o7.xyz = (asfloat(r3.xyzx)).xyz;
    o7.w = (asfloat(r2.xxxx)).w;
    o8.xyzw = (asfloat(r4)).xyzw;
    o9.xyzw = (v9[2]).xyzw;
    stageVertex.field0 = o0.xyzw;
    stageVertex.field1 = o1.xy;
    stageVertex.field2 = o1.zw;
    stageVertex.field3 = o2.xy;
    stageVertex.field4 = o3.xyz;
    stageVertex.field5 = o4.xyz;
    stageVertex.field6 = o5.xyz;
    stageVertex.field7 = o6.xyzw;
    stageVertex.field8 = o7.xyzw;
    stageVertex.field9 = o8.xyzw;
    stageVertex.field10 = o9.xyzw;
    geometryStream.Append(stageVertex);
    geometryStream.RestartStrip();

    return;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = true; >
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
            DepthAccess = READ;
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_enablePlatesSelfIlluminationMap, g_shGridQuality);
        GeometryShader = compile gs_5_0 fxo_entry2();
    }
}

