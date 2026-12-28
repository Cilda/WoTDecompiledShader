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
    float4 m_centerPosition;
};

struct PBRParams
{
    float mossDirectMult;
    float mossIndirectMult;
    float mossSheenFactor;
    float mossGrassSheenFactor;
    float3 mossAddColor;
    float mossAddColorTint;
    float mossIndirectBRDFFactor;
    float mossMinMaskMult;
    float mossMaxMaskMult;
    float snowDirectMult;
    float3 snowScatterColor;
    float snowScatterColorTint;
    float snowIndirectMultShittySS;
    float snowIndirectMultBase;
    float snowIndirectBRDFFactor;
    float snowMinMaskMult;
    float snowMaxMaskMult;
    int shadingModel;
    float padding0;
    float padding1;
};

struct AlbedoParams
{
    float4 baseColor;
    float4 params;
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
    float3 m_dir;
    float padding;
};

struct PSLightMult
{
    float m_PsDirLightMultDeferred;
    float m_PsIndirLightMultDeferred;
    float m_PsDirLightMultForward;
    float m_PsIndirLightMultForward;
    float m_PsIllumMultDeferred;
    float m_PsIllumMultForward;
    float m_PsRibbonMultDeferred;
    float m_PsRibbonMultForward;
};

struct AtlasDesc
{
    float4 bound;
    float4 grid;
    float4 tex;
};

struct PointLight
{
    float4 position;
    float4 colour;
    float4 areaRadius;
};

struct SpotLight
{
    float4 position;
    float4 colour;
    float4 attenuation;
    float4 orientation;
};

shared ubuffer PerFrame
{
    float g_volumetricEffectsMul : VolumetricEffectsMul;
    float g_sunVisibility : SunVisibility;
    int g_lightingQuality : LightingQuality;
    bool g_writeGBufferVelocityBranch : WriteGBufferVelocityBranch;
    float4 g_textureQuality : TextureQuality;
    float4 g_time : Time;
    float4 g_TAAParams : TAAParams;
    float4x4 g_reprojectionMat : ReprojectionMat;
    float4 g_DRRParams : DRRParams;
    FogParams g_fogParams : FogParams;
    PBRParams g_pbrParams : PBRParams;
    AlbedoParams g_albedoParams : AlbedoParams;
    WindParamsPack g_windParams : WindParams;
    float4 g_HDRParams : HDRParams = float4(0.0, 1.0, 1.0, 1.0);
    float4 g_gammaCorrection : GammaCorrection = float4(1.0, 1.0, 0.0, 0.0);
    float4 g_shadowBlendParams : ShadowBlendParams;
    float4 g_asmParams : AsmParams;
    float4 g_specularParams : SpecularParams;
    float4 g_PMREMSettings : PMREMSettings;
    float4 g_flakesParams : FlakesParams;
    float4 g_SSRparams : SSRparams;
    float4x4 g_SSAOParams : SSAOParams;
    SunLight g_sunLight : SunLight;
    PSLightMult g_PSLightMult : PSLightMult;
    float4 g_shGridSize : SHGridSize;
    float g_shGridFade : SHGridFade;
    float4 g_sh9[7] : REM_SH9;
    float4 g_remSHParams : REM_SH_PARAMS;
    float4 g_envDirtColor : DirtColor;
    float4x4 g_forceFieldMatrix : ForceFieldMatrix;
    float4x4 g_forceFieldPrevMatrix : ForceFieldPrevMatrix;
    AtlasDesc g_atlasDescHM : TerrainAtlasDescHM;
    float4 g_worldXZBounds : WorldXZBounds;
    float4 g_clusterUVSize : ClusterUVSize;
    bool g_enableEnvironmentDependentEmission : EnableEnvironmentDependentEmission;
    float g_lodLinearBias : LodLinearBias;
    float4 g_pyrometerParams : PyrometerParams;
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
    float4 g_lodCameraPos : LodCameraPos;
    float3 g_cameraDir : CameraDir;
    float4 g_farNearPlane : FarNearPlanes;
    float4 g_farPlane : FarPlane;
    float4 g_shadowAlgoParams : ShadowAlgoParams;
    float4 g_clipPlane : ClipPlane;
    bool g_clipPlaneEnable : ClipPlaneEnable;
    float4 g_viewPort : ViewPort;
};

ubuffer PerObject
{
    PointLight g_globalOmniLights[128] : GlobalOmniLights;
    SpotLight g_globalSpotLights[128] : GlobalSpotLights;
};

// --- loose global constants ($Globals) ---
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
bool dynamicObject < bool exposed = true; string name = "Dynamic Object"; string desc = "Whether this material should be treated as part of a dynamic object or not"; string groupName = "Material Settings.Params"; >;
float4x4 g_world : World;
float4x4 g_prevWorld : PrevWorld;
uint g_objectID : ObjectID;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
float4 g_selfIllumDeferredMultipliers < bool exposed = true; string xName = "Albedo Self-Illum Multiplier D"; string yName = "Plates Self-Illum Multiplier D"; string zName = "Dirt Self-Illum Multiplier D"; string xyzDesc = "Self Illumination Multipliers for Deferred Pipeline"; string xyzGroupName = "Texturing.Self Illumination.Deferred"; float4 xyzRange = {-1, 100, 0.1, 2}; >;
float4 g_selfIllumForwardMultipliers < bool exposed = true; string xName = "Albedo Self-Illum Multiplier F"; string yName = "Plates Self-Illum Multiplier F"; string zName = "Dirt Self-Illum Multiplier F"; string xyzDesc = "Self Illumination Multipliers for Forward Pipeline"; string xyzGroupName = "Texturing.Self Illumination.Forward"; float4 xyzRange = {-1, 10, 0.01, 2}; >;
float g_selfIllumEnvDependentMultiplier < bool exposed = true; string name = "Env-Dependent Self-Illum Multiplier"; string groupName = "Texturing.Self Illumination.Deferred"; float4 range = {-1, 100, 0.1, 2}; >;
float g_surfaceSpecularMultiplier < bool exposed = true; string name = "Surface specular multiplier"; string groupName = "Shading.Specular"; float4 range = {0, 10, 0.01, 2}; > = 1.0;
bool g_legacyGlass < bool exposed = true; string name = "Enable Legacy Glass Specular"; string groupName = "Shading"; string control = "Checkbox"; > = true;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
shared selection int g_shGridQuality : SHGridQuality = 3 : [0, 1, 2, 3];
shared selection bool g_useSlopeScaledDepthBias : UseSlopeScaledDepthBias = false : [true, false];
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
selection int texAddressMode < bool exposed = true; string name = "Texture Address Mode"; string desc = "D3D Texture Adress Mode"; string groupName = "Material Settings.Shading"; string control = "ComboBox"; string values = "('Wrap', 1);
('Mirror', 2);
('Clamp', 3);"; > = 1 : [1, 2, 3];
selection bool g_enablePlatesSelfIlluminationMap < bool exposed = true; string name = "Enable Plates Self Illumination Map"; string desc = "Enable Additional Plates Self Illumination Map"; string groupName = "Texturing.Self Illumination.Plates"; > = false : [true, false];

shared Texture2D g_GBufferChannel0 : GBufferChannel0;
shared Texture2D g_GBufferChannel1 : GBufferChannel1;
shared Texture2D g_GBufferChannel2 : GBufferChannel2;
shared Texture2D g_GBufferChannel3 : GBufferChannel3;
shared Texture2D g_PMREM : PMREM;
shared Texture2D g_EnvBRDFLut : EnvBRDFLut;
shared Texture2D g_normalsGGXRough : NormalsGGXRough;
shared Texture2D g_hierarchicalZMap : HierarchicalZMap;
shared Texture2D g_staticDirtNormalMap : StaticDirtNormal;
shared Texture2D g_hammersleyLUT : HammersleyLUT;
shared Texture2D g_noiseMap : NoiseMap;
shared Texture2D g_blueNoiseMap : BlueNoiseMap;
shared Texture2D g_ditherMap : DitherMap;
shared Texture2D g_bitwiseLUTMap : BitwiseLUTMap;
shared Texture2D g_speedTreeMaterialsMap : SpeedTreeMaterials;
shared Texture2D g_speedTreePropertyAtlas : SpeedTreeProperties;
shared Texture2D g_ssShadowMap : ShadowScreenSpaceMap;
shared Texture2D g_depthBasedEffectsTexture : DepthBasedEffectsTexture;
shared Texture2D g_SSRMap : SSRmap;
shared Texture2D g_SSRSourceMap : SSRSourcemap;
shared Texture2D g_asmIndexTexture : AsmIndexTexture;
shared Texture2D g_asmDistantIndexTexture : AsmDistantIndexTexture;
shared Texture2D g_asmDemTexture : AsmDemTexture;
shared Texture2D g_asmDepthAtlasTexture : AsmDepthAtlasTexture;
shared Texture2D g_vsmDepthAtlasTexture : VsmDepthAtlasTexture;
shared Texture3D g_shGrid3D : SHGrid;
shared Texture3D g_localLightsFrustum : LocalLightsFrustum;
StructuredBuffer g_lightIndexList : LightIndexList;
Buffer g_instancingStream : InstancingStream;
shared Texture2D g_forceFieldTexture : ForceFieldTexture;
shared Texture2D g_forceFieldPrevTexture : ForceFieldPrevTexture;
shared Texture2D g_atlasTilesHM : TerrainAtlasHM;
shared Texture2D g_atlasIndirectHM : TerrainAtlasIndirectHM;
shared Texture2D g_lastFrameAvgLumMap : LastFrameAvgLumMap;
shared Texture2D g_avgLumTex : AvgLumMap;
Texture2D g_cloudsShadowMap0 < bool exposed = true; >;
Texture2D g_cloudsShadowMap1 < bool exposed = true; >;
Texture2D g_albedoMap < bool exposed = true; string groupName = "Texturing"; string name = "Albedo Map"; >;
Texture2D g_platesMap < bool exposed = true; string groupName = "Texturing"; string name = "Plates Albedo Map"; >;
Texture2D g_dirtMap < bool exposed = true; string groupName = "Texturing"; string name = "Dirt Albedo Map"; >;
Texture2D g_LumMap < bool exposed = true; string groupName = "Texturing"; string name = "Lum Map"; >;
Texture2D g_platesSelfIlluminationMap < bool exposed = true; string groupName = "Texturing.Self Illumination.Plates"; string name = "Plates Self Illumination Map"; >;

SamplerState SS_FILTER_AUTO_ADDRESS_WRAP_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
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
    uint tangent0 : TANGENT0;
    float2 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 transformed1 = mul(float4(transformed, 1.0), g_viewProjMat);
    float sum = float(input.normal0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum1 = float(input.normal0 & 255u) * 0.007874016 - 1.0;
    float sum2 = float(input.normal0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum3 = float(input.tangent0 & 255u) * 0.007874016 - 1.0;
    float sum4 = float(input.tangent0 >> 8u & 255u) * 0.007874016 - 1.0;
    float sum5 = float(input.tangent0 >> 16u & 255u) * 0.007874016 - 1.0;
    float sum6 = float(input.tangent0 >> 24u) * 0.007874016 - 1.0;
    float product = sum1 * sum5;
    float product1 = sum2 * sum3;
    float sum7 = sum2 * sum5 - sum * sum4;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum8 = transformed - g_fogParams.m_centerPosition.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float dotProduct = dot(sum8, sum8);
    float product2 = (0.001 < abs(sum8.y) ? sum8.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product2)) * g_fogParamsView.x / product2;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);

    output.sv_position0 = transformed1;
    output.texcoord0 = input.texcoord0;
    output.texcoord1 = input.texcoord1;
    output.texcoord2 = 0.0;
    output.texcoord3 = normalize(mul(float3(sum1, sum2, sum), (float3x3)g_world));
    output.texcoord4 = normalize(mul(float3(sum3, sum4, sum5), (float3x3)g_world));
    output.texcoord5 = normalize(mul(float3(sum6 * sum7, sum6 * (sum * sum3 - product), sum6
        * (sum1 * sum4 - product1)), (float3x3)g_world));
    output.texcoord6 = float4(transformed, transformed1.w);
    output.texcoord7 = 0.0;
    output.texcoord8 = 0.0;
    output.texcoord9 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnablePlatesSelfIlluminationMap, uniform int ShGridQuality)
{
    PS_OUTPUT output;
    float2 sum = input.texcoord8.yw - input.texcoord8.xz;
    float sum1 = 1.0 - input.texcoord7.w * 2.0;
    float product = sum.y * (3.0 / sum1 - 3.0);
    float3 direction = normalize(input.texcoord6.xyz - g_cameraPos.xyz);
    float value = dot(input.texcoord5, -direction) >= 0.0 ? 1.0 : 0.0;
    float value1 = dot(input.texcoord4, -direction) >= 0.0 ? 1.0 : 0.0;
    float value2 = min(dot(input.texcoord5 * lerp(input.texcoord8.w, input.texcoord8.z, value) + input.texcoord7.xyz
        - input.texcoord6.xyz, input.texcoord5) / dot(input.texcoord5, direction), 3.40282e+38);
    float value3 = min(dot(input.texcoord4 * lerp(input.texcoord8.y, input.texcoord8.x, value1) + input.texcoord7.xyz
        - input.texcoord6.xyz, input.texcoord4) / dot(input.texcoord4, direction), value2);
    float3 sum2 = input.texcoord7.xyz - input.texcoord3 * product;
    float3 sum3 = min(dot(sum2 - input.texcoord6.xyz, -input.texcoord3) / dot(-input.texcoord3, direction), value3)
        * direction + (input.texcoord6.xyz - input.texcoord7.xyz);
    float dotProduct = dot(sum3, input.texcoord4);
    float dotProduct1 = dot(sum3, input.texcoord5);
    float dotProduct2 = dot(sum3, input.texcoord3);
    float sum4 = 1.0 - (1.0 - sum.y * 3.0 / (sum.y * 3.0 - dotProduct2)) * 0.5;
    float sum5 = 1.0 - sum4;
    float ratio = sum5 / input.texcoord7.w;
    float blended = lerp(sum5, sum4, dotProduct >= 0.0 ? 1.0 : 0.0);
    float sum6 = dotProduct1 - input.texcoord8.z;
    float sum7 = 1.0 - sum6 / sum.y;
    float blended1 = lerp(sum7, sum7 * sum1 + input.texcoord7.w, ratio);
    float sum8 = dotProduct - input.texcoord8.x;
    float ratio1 = sum8 / sum.x;
    float sum9 = ratio1 * sum1 + input.texcoord7.w;
    float blended2 = lerp(sum4, sum5, dotProduct1 >= 0.0 ? 1.0 : 0.0);
    float2 sum10 = input.texcoord8.zw + float2(0.0001, -0.0001);
    float sum11 = (sum10.x >= dotProduct1 ? 1.0 : 0.0) + (dotProduct1 >= sum10.y ? 1.0 : 0.0);
    float value4 = -(dotProduct2 / product) >= 0.9999 ? 1.0 : 0.0;
    float blended3 = lerp(input.texcoord0.x, input.texcoord1.x,
        lerp(lerp(blended, lerp(ratio1, sum9, ratio), sum11), sum8 * sum1 / sum.x + input.texcoord7.w, value4));
    float blended4 = lerp(input.texcoord0.y, input.texcoord1.y,
        lerp(lerp(blended1, blended2, sum11), 1.0 - input.texcoord7.w - sum1 * sum6 / sum.y, value4));
    float4 albedoMapSample = g_albedoMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2(blended3, blended4));
    float4 platesMapSample = g_platesMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, input.texcoord2);
    float4 dirtMapSample = g_dirtMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, input.texcoord2);
    float4 lumMapSample = g_LumMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, float2(blended3, blended4));
    float sum12 = 1.0 - dirtMapSample.w;
    float product1 = sum12 * (1.0 - platesMapSample.w);
    float3 power = pow(lerp(lerp(albedoMapSample.xyz, platesMapSample.xyz, platesMapSample.w), dirtMapSample.xyz,
        dirtMapSample.w), g_gammaCorrection.x);

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float3 sum13 = power - 0.5;

        power = lerp(g_albedoParams.baseColor.xyz,
            lerp(g_albedoParams.params.y * sum13 + 0.5, power, min(abs(sum13 * 2.0), 1.0)), g_albedoParams.params.x);
    }

    float product2 = product1 * (exp2(product1 * albedoMapSample.w * 6.0) - 1.0);
    float sum14 = g_selfIllumForwardMultipliers.x + 1.0;
    float sum16 = dirtMapSample.w * (g_selfIllumForwardMultipliers.z - product2 * sum14) + product2 * sum14;
    float product3 = lumMapSample.x * g_selfIllumEnvDependentMultiplier
        * (g_enableEnvironmentDependentEmission ? 1.0 : 0.0);
    bool condition = 1.0 >= lumMapSample.y;
    float3 direction1 = normalize(input.texcoord3);
    float dotProduct3 = dot(-g_sunLight.m_dir.yzx, direction1.yzx);
    float factor = saturate(dotProduct3);
    float product4 = (sum12 * 0.65999997 + 0.04) * g_specularParams.x * g_surfaceSpecularMultiplier;
    float value6 = 0.0 < dotProduct3 ? 1.0 : 0.0;
    float3 sum17 = normalize(g_cameraPos.xyz - input.texcoord6.xyz) - g_sunLight.m_dir;
    float3 product5 = (power * factor + value6 * pow(saturate(dot(direction1, normalize(sum17))), g_specularParams.y)
        * product4) * g_sunLight.m_color.xyz;
    float value5;

    if (EnablePlatesSelfIlluminationMap)
    {
        float sum15 = g_selfIllumForwardMultipliers.y + 1.0;

        value5 = platesMapSample.w
            * (exp2(platesMapSample.w
            * g_platesSelfIlluminationMap.Sample(SS_FILTER_AUTO_ADDRESS_WRAP_shared, input.texcoord2).x * 6.0) - 1.0)
            * sum15;
    }
    else
    {
        value5 = g_selfIllumForwardMultipliers.y;
    }

    float3 value7 = min(max((condition ? 1.0 : 0.0) * product3, 1.0) * lerp(sum16, value5, platesMapSample.w) * power,
        2.0);
    float sum18 = (product5.x + power.x * max(dot(g_sh9[0], float4(1.0, direction1.yzx)), 0.0001) + value7.x)
        * input.texcoord9.w + input.texcoord9.x;
    float sum19 = (product5.y + power.y * max(dot(g_sh9[1], float4(1.0, direction1.yzx)), 0.0001) + value7.y)
        * input.texcoord9.w + input.texcoord9.y;
    float sum20 = (product5.z + power.z * max(dot(g_sh9[2], float4(1.0, direction1.yzx)), 0.0001) + value7.z)
        * input.texcoord9.w + input.texcoord9.z;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum20 + (sum19 + sum18)) * g_pyrometerParams.xyz
        : float3(sum18, sum19, sum20), 1.0);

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
            DepthFunc = GEQUAL;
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

