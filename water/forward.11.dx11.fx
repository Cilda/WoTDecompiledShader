// Decompiled by fxopack.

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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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
bool g_useTAA;
int4 g_instancingParams : InstancingParams;
float2 g_FSQuadTCAdjust;
float4 g_cloudsShadowParams < bool exposed = true; > = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0 < bool exposed = true; >;
float4x4 g_cloudsShadowProjMat1 < bool exposed = true; >;
bool g_visualizeSplits;
AFCascade g_afCascade0[3];
AFCascade g_afCascade1[3];
AFCascade g_afCascade2[3];
AFCascade g_afCascade3[3];
AFCascade g_afCascadeHistory0[3];
AFCascade g_afCascadeHistory1[3];
AFCascade g_afCascadeHistory2[3];
AFCascade g_afCascadeHistory3[3];
float g_afElementsMask[11];
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float g_roughnessScale;
float g_sunshineGlossiness;
float g_sunshineIntensity = 1.0;
float4 g_sunshineColor;
float g_baseWaterRoughness;
float g_baseWaterRoughness2;
float g_sunshineColorMode;
float4 g_heightMapDRRParams;
float4 g_flowMap0DRRParams;
float4 g_flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
float4x4 world;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float4 g_flowMapParameters;
float4 g_scaleParameters2;
float4 g_flowMapParameters2;
float4 g_scaleParameters;
float4 g_scrollParameters;
float4 g_fogColorAndInvDepth;
float4 g_textureRotation;
float4 g_forwardScrollParameters;
float g_minOpacity;
float g_simpleReflectionIntensity;
float g_rampDepth;
float g_animationInterpolator;
float g_animationInterpolator2;
float4 coastFoamMapDRRParams;
float4 g_reflectionMapDRRParams;
float4 g_rampTextureDRRParams;
float4 g_normalMap1DRRParams;
float4 g_normalMap2DRRParams;
float4 g_waveHeightMapTexture1DRRParams;
float4 g_waveHeightMapTexture2DRRParams;
float4 g_normalMap21DRRParams;
float4 g_normalMap22DRRParams;
float4 g_waveHeightMapTexture21DRRParams;
float4 g_waveHeightMapTexture22DRRParams;
float4 g_prevWaveHeightMapTexture1DRRParams;
float4 g_prevWaveHeightMapTexture2DRRParams;
float4 g_lavaWorldToUV;
float4 g_lavaGlobalTextureColorCorrection = float4(1.0, 0.0, 0.0, 0.0);
float4 g_lavaTileParams = float4(10.0, 1.0, 0.0, 0.0);
float4 g_lavaFlowmapParams = float4(1.0, 1.0, 0.0, 0.0);
float4 g_lavaNoiseParams = float4(0.3, 0.5, 0.05, 0.0);
float4 g_color;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_mipMapLodBias : MipMapLodBias = 0 : [0, 1, 2];
shared selection StateColorMask g_shadowColorWriteMask : ShadowColorWriteMask = ALL : [ALL, NONE];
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
selection bool g_wireFrame = false : [true, false];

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
Texture2D g_afAtlasTexture0;
Texture2D g_afAtlasTexture1;
Texture2D g_afAtlasTexture2;
Texture2D g_afAtlasTexture3;
Texture2D g_afAtlasTexturePrevFrame0;
Texture2D g_afAtlasTexturePrevFrame1;
Texture2D g_afAtlasTexturePrevFrame2;
Texture2D g_afAtlasTexturePrevFrame3;
Texture2D smallWavesTexture;
Texture2D g_heightMap;
Texture2D g_flowMap0;
Texture2D g_flowMap1;
Texture2D g_deformationParticles;
TextureCube g_reflectionTexture;
Texture2D coastFoamMap;
Texture2D g_reflectionMap;
Texture2D g_rampTexture;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_normalMap21;
Texture2D g_normalMap22;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D g_prevWaveHeightMapTexture1;
Texture2D g_prevWaveHeightMapTexture2;
Texture2D g_lavaColorRamp;
Texture2D g_lavaGlobalTexture;
Texture2D g_lavaTemperatureTile;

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
sampler g_lavaColorRampSampler = sampler_state
{
    Texture = g_lavaColorRamp;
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

sampler g_lavaGlobalTextureSampler = sampler_state
{
    Texture = g_lavaGlobalTexture;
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

sampler g_lavaTemperatureTileSampler = sampler_state
{
    Texture = g_lavaTemperatureTile;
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

sampler g_normalSampler1Sampler = sampler_state
{
    Texture = g_normalMap1;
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

sampler g_normalSampler2Sampler = sampler_state
{
    Texture = g_normalMap2;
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

sampler g_rampSampler = sampler_state
{
    Texture = g_rampTexture;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float texcoord3 : TEXCOORD3;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_OUTPUT_1
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float4 factor = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value.y, value.x) : 0.0;
    float3 sum = input.position0 - g_fogParams.m_centerPosition.xyz;
    float dotProduct = dot(sum, sum);
    float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);
    float3 product1 = saturate(-g_sunLight.m_dir.y) * 10.0 * g_sunLight.m_color.xyz;
    float sum1 = input.texcoord0.x * 2.0;
    float ratio1 = sum1 / g_rampDepth;
    float3 power = pow(tex2Dlod(g_rampSampler, float4(float2(saturate(ratio1), 0.5), 0.0, 0.0)).xyz, 2.2);
    float value3 = min(max(saturate(sum1 * g_fogColorAndInvDepth.w), ratio1), 1.0);
    float ratio2 = dot((1.0 / max(g_projMat[0].x, g_projMat[1].y)).xx, length(input.position0 - g_cameraPos.xyz).xx)
        / max(g_screen.y, g_screen.x);
    float factor1 = saturate(normalize(g_cameraPos.xyz - input.position0).y);
    float product2 = g_scaleParameters.z * g_scaleParameters.x * 0.001953125;
    float product3 = ratio2 * ratio2;
    float product4 = product2 * product2;

    output.sv_position0 = mul(float4(input.position0, 1.0), g_viewProjMat);
    output.texcoord0 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);
    output.texcoord1 = float4(lerp(power / max(power.z + (power.y + power.x), 1.0),
        saturate(product1 * g_fogColorAndInvDepth.xyz), value3), value3);
    output.texcoord2 = float4(input.position0, input.texcoord0.x * 2.0);
    output.texcoord3 = min(log2(max(sqrt(product3 / (factor1 * product4)), 1.0)) * 0.25, 1.0);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product = ratio.y * ratio.x;
    float product1 = g_textureRotation.y * -1.0;
    float2 product2 = g_forwardScrollParameters.xy * g_time.x;
    float sum = product2.x + product * dot(input.texcoord2.xz, g_textureRotation.xy);
    float sum1 = product2.y + product * dot(input.texcoord2.xz, float2(product1, g_textureRotation.x));
    float2 sum2 = tex2D(g_normalSampler1Sampler, float2(sum, sum1)).yw * 2.0 - 1.0;
    float2 sum3 = tex2D(g_normalSampler2Sampler, float2(sum, sum1)).yw * 2.0 - 1.0;
    float sum4 = 1.0 - dot(sum3.yx, sum3.yx);
    float factor = saturate(g_animationInterpolator);
    float3 direction = normalize(float3(lerp(sum2.yx, sum3.yx, factor),
        lerp(sqrt(1.0 - dot(sum2.yx, sum2.yx)), sqrt(sum4), factor)));
    float factor1 = saturate(g_scaleParameters.w);
    float3 blended = lerp(factor1 * 0.5
        * (normalize(float3(dot(float2(g_textureRotation.x, product1), direction.xy), direction.z,
        dot(g_textureRotation.yx, direction.xy))) + float3(-0.0, -1.0, -0.0)) + float3(0.0, 1.0, 0.0),
        float3(0.0, 1.0, 0.0), input.texcoord3);
    float3 blended1 = lerp(blended, float3(0.0, 1.0, 0.0), 0.9);
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord2.xyz);
    float dotProduct = dot(-direction1, blended1);
    float3 sum5 = blended1 * -(dotProduct * 2.0) - direction1;
    float3 gradientX = ddx(input.texcoord2.xyz);
    float3 gradientY = ddy(input.texcoord2.xyz);
    float dotProduct1 = dot(normalize(gradientX.yzx * gradientY.zxy - gradientX.zxy * gradientY.yzx), direction1);
    float sum6 = 1.0 - abs(dot(direction1, blended));
    float product3 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float ratio1 = dot((1.0 / max(g_projMat[0].x, g_projMat[1].y)).xx,
        length(input.texcoord2.xyz - g_cameraPos.xyz).xx) / max(g_screen.y, g_screen.x);
    float value = max(sqrt(ratio1 * ratio1 / (saturate(dotProduct1) * (product3 * product3))), 1.0);
    float value1 = min(max(factor1 * saturate(log2(value) * 0.2 + g_baseWaterRoughness) * g_roughnessScale, 0.001),
        0.95);
    float product4 = value1 * 1.2;
    float factor2 = saturate(sum6 * sum6 * sum6 * 0.98 + 0.02);
    float factor3 = saturate(dot(normalize(direction1 - g_sunLight.m_dir), blended));
    bool2 condition = g_sunshineColorMode == float2(1.0, 2.0);
    float3 value2 = condition.x ? g_sunshineColor.xyz : g_sunLight.m_color.xyz;
    float3 product5 = (condition.y ? value2 * g_sunshineColor.xyz : value2)
        * pow(factor3, max(g_sunshineGlossiness, 0.005) * 512.0) * g_sunshineIntensity;
    float3 product6 = product5 * 0.5;
    float value3 = max(saturate(dot(product6, product6) + factor2 + input.texcoord1.w), g_minOpacity);
    float3 sum7 = (product5 * 0.5
        + lerp(input.texcoord1.xyz, g_simpleReflectionIntensity
        * g_reflectionTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_WRAP_shared, sum5, product4).xyz, (1.0 - value1)
        * factor2)) * input.texcoord0.w + input.texcoord0.xyz;

    output.sv_target0 = float4((0.0 != g_pyrometerParams.w ? (sum7.z + (sum7.y + sum7.x)) * g_pyrometerParams.xyz
        : sum7) * value3, value3);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_color;

    return output;
}

VS_OUTPUT_1 fxo_entry3(VS_INPUT input)
{
    VS_OUTPUT_1 output;
    float sum = g_time.x * g_lavaNoiseParams.y + (input.position0.z + input.position0.x) * g_lavaNoiseParams.z;
    float4 factor = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value.y, value.x) : 0.0;
    float3 sum1 = input.position0 - g_fogParams.m_centerPosition.xyz;
    float dotProduct = dot(sum1, sum1);
    float product = (0.001 < abs(sum1.y) ? sum1.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);

    output.sv_position0 = mul(float4(input.position0, 1.0), g_viewProjMat);
    output.texcoord0 = input.position0;
    output.texcoord1 = sin(sum * 0.79 + 0.13287) * sin(sum * 1.7) * g_lavaNoiseParams.x + 1.0;
    output.texcoord2 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT_1 input)
{
    PS_OUTPUT output;
    float sum = (tex2D(g_lavaGlobalTextureSampler, input.texcoord0.xz * g_lavaWorldToUV.xy + g_lavaWorldToUV.zw).z
        - 0.5) * g_lavaGlobalTextureColorCorrection.x + g_lavaGlobalTextureColorCorrection.y;
    float sum1 = (tex2D(g_lavaTemperatureTileSampler, input.texcoord0.xz / g_lavaTileParams.x).x - 0.5)
        * g_lavaTileParams.y + g_lavaTileParams.z;
    float3 sum2 = tex2D(g_lavaColorRampSampler, float2((sum1 + 0.5) * (sum + 0.5) * input.texcoord1, 0.5)).xyz
        * input.texcoord2.w + input.texcoord2.xyz;

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum2.z + (sum2.y + sum2.x)) * g_pyrometerParams.xyz
        : sum2, 1.0);

    return output;
}

technique BASE
{
    pass pass0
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 8;
            StencilMask = 0;
            StencilWriteMask = 8;
            ColorWriteMask0 = RED | GREEN | BLUE;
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

technique COLORED
{
    pass pass0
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
            DepthFunc = GEQUAL;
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
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique LAVA
{
    pass pass0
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
            DepthFunc = GEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 8;
            StencilMask = 0;
            StencilWriteMask = 8;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry3();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

