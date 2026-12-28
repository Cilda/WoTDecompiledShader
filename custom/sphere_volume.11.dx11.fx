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
float3 PYROMETER_TANK_COLOR = float3(0.91411763, 0.48496732, 0.35686275);
float g_baseRadius < bool exposed = true; string name = "Model Radius"; float4 range = {0, 100, 0.1, 2}; > = 0.5;
float g_fadeMinMultiplier < bool exposed = true; string name = "Fade Start Multiplier"; float4 range = {-10, 0.99, 0.01, 2}; >;
float4 g_maskColor < bool exposed = true; string name = "Mask Color"; string control = "ColorPicker"; > = float4(0.0, 0.0, 0.0, 1.0);
float4 g_intersectionVolumetricParam < bool exposed = true; string xyName = "Intersection + Volumetric"; string zName = "Density"; string wName = "Density Fade"; float4 xyrange = {0, 2, 0.01, 2}; float4 zrange = {1, 5, 0.01, 2}; float4 wrange = {-10, 0.99, 0.01, 2}; > = float4(0.25, 0.75, 1.5, 0.0);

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
selection int g_textureMode < bool exposed = true; string name = "Texture Usage Mode"; string control = "ComboBox"; string values = "('None',0);
('Alpha Mask', 1);
('Texture Mask', 2); "; > = 0 : [0, 1, 2];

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
Texture2D g_maskTexture < bool exposed = true; string name = "Mask Map"; >;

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

sampler g_maskTextureSampler = sampler_state
{
    Texture = g_maskTexture;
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
    float4 texcoord1 : TEXCOORD1;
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
    float4 color0 : COLOR0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 transformed = mul(float4(input.position0.xyz, 1.0), g_world).xyz;
    float4 factor = saturate((transformed.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float3 sum = transformed - g_fogParams.m_centerPosition.xyz;
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w ? max(value.y, value.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - transformed.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float dotProduct = dot(sum, sum);
    float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float value2 = rsqrt(dotProduct);
    float blended = lerp(1.0
        - min(exp2(-(max(dotProduct * value2 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0,
        value1);

    output.sv_position0 = mul(float4(transformed, 1.0), g_viewProjMat);
    output.texcoord0 = float3(length(g_world[0].xyz), length(g_world[1].xyz), length(g_world[2].xyz));
    output.texcoord1 = float4(blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y, 1.0
        - blended * g_fogParams.m_scatterStartEnabled.y);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int TextureMode)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float4 transformed = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x), 1.0), g_worldReconstructionMat);
    float product1 = input.texcoord0.x * g_baseRadius;
    float product2 = product1 * product1;
    float3 sum = transformed.xyz / transformed.w - g_cameraPos.xyz;
    float3 direction = normalize(sum);
    float3 sum1 = g_cameraPos.xyz - g_world[3].xyz;
    float dotProduct = dot(sum1, direction);
    float sum2 = dotProduct * 2.0;
    float sum3 = sum2 * sum2 - (dot(sum1, sum1) - product1 * product1) * 4.0;
    bool condition = 0.0 < sum3;
    float value26, power, value23;
    float2 power1;

    if (TextureMode != 0)
    {
        float value25;
        float3 value24;

        if (condition)
        {
            float value = sqrt(sum3);
            float product3 = -dotProduct * 2.0;
            float value1 = max((product3 - value) * 0.5, 0.0);
            float value2 = min((product3 + value) * 0.5, length(sum));
            float3 sum4 = direction * lerp(value1, value2, 0.5) + g_cameraPos.xyz - g_world[3].xyz;
            float factor = saturate(1.0 / (product1 * product1 - product2 * g_intersectionVolumetricParam.w)
                * (dot(sum4, sum4) - g_intersectionVolumetricParam.w * product2));
            float3 sum5 = direction * value1 + g_cameraPos.xyz;
            float vectorLength = length(direction * value2 + g_cameraPos.xyz - sum5);
            float4 product4 = vectorLength * float4(0.025, 0.075, 0.125, 0.175);
            float3 sum6 = direction * product4.x + sum5 - g_world[3].xyz;
            float dotProduct1 = dot(g_world[2].xyz, sum6);
            float3 product5 = input.texcoord0 * input.texcoord0 * g_baseRadius;
            float ratio = dot(g_world[0].xyz, sum6) / product5.x;
            float ratio1 = dot(g_world[1].xyz, sum6) / product5.y;
            float value3 = sqrt(1.0 - ratio1 * ratio1);
            float4 maskTextureSample = tex2D(g_maskTextureSampler,
                float2(ratio / value3 * 0.5 + 0.5, 0.5 - dotProduct1 / product5.z / value3 * 0.5));
            float3 sum7 = direction * product4.y + sum5 - g_world[3].xyz;
            float dotProduct2 = dot(g_world[2].xyz, sum7);
            float ratio2 = dot(g_world[0].xyz, sum7) / product5.x;
            float ratio3 = dot(g_world[1].xyz, sum7) / product5.y;
            float value4 = sqrt(1.0 - ratio3 * ratio3);
            float4 maskTextureSample1 = tex2D(g_maskTextureSampler,
                float2(ratio2 / value4 * 0.5 + 0.5, 0.5 - dotProduct2 / product5.z / value4 * 0.5));
            float3 sum8 = direction * product4.z + sum5 - g_world[3].xyz;
            float dotProduct3 = dot(g_world[2].xyz, sum8);
            float ratio4 = dot(g_world[0].xyz, sum8) / product5.x;
            float ratio5 = dot(g_world[1].xyz, sum8) / product5.y;
            float value5 = sqrt(1.0 - ratio5 * ratio5);
            float4 maskTextureSample2 = tex2D(g_maskTextureSampler,
                float2(ratio4 / value5 * 0.5 + 0.5, 0.5 - dotProduct3 / product5.z / value5 * 0.5));
            float3 sum9 = direction * product4.w + sum5 - g_world[3].xyz;
            float dotProduct4 = dot(g_world[2].xyz, sum9);
            float ratio6 = dot(g_world[0].xyz, sum9) / product5.x;
            float ratio7 = dot(g_world[1].xyz, sum9) / product5.y;
            float value6 = sqrt(1.0 - ratio7 * ratio7);
            float4 maskTextureSample3 = tex2D(g_maskTextureSampler,
                float2(ratio6 / value6 * 0.5 + 0.5, 0.5 - dotProduct4 / product5.z / value6 * 0.5));
            float4 product6 = vectorLength * float4(0.22500001, 0.275, 0.32500002, 0.375);
            float3 sum10 = direction * product6.x + sum5 - g_world[3].xyz;
            float dotProduct5 = dot(g_world[2].xyz, sum10);
            float ratio8 = dot(g_world[0].xyz, sum10) / product5.x;
            float ratio9 = dot(g_world[1].xyz, sum10) / product5.y;
            float value7 = sqrt(1.0 - ratio9 * ratio9);
            float4 maskTextureSample4 = tex2D(g_maskTextureSampler,
                float2(ratio8 / value7 * 0.5 + 0.5, 0.5 - dotProduct5 / product5.z / value7 * 0.5));
            float3 sum11 = direction * product6.y + sum5 - g_world[3].xyz;
            float dotProduct6 = dot(g_world[2].xyz, sum11);
            float ratio10 = dot(g_world[0].xyz, sum11) / product5.x;
            float ratio11 = dot(g_world[1].xyz, sum11) / product5.y;
            float value8 = sqrt(1.0 - ratio11 * ratio11);
            float4 maskTextureSample5 = tex2D(g_maskTextureSampler,
                float2(ratio10 / value8 * 0.5 + 0.5, 0.5 - dotProduct6 / product5.z / value8 * 0.5));
            float3 sum12 = direction * product6.z + sum5 - g_world[3].xyz;
            float dotProduct7 = dot(g_world[2].xyz, sum12);
            float ratio12 = dot(g_world[0].xyz, sum12) / product5.x;
            float ratio13 = dot(g_world[1].xyz, sum12) / product5.y;
            float value9 = sqrt(1.0 - ratio13 * ratio13);
            float4 maskTextureSample6 = tex2D(g_maskTextureSampler,
                float2(ratio12 / value9 * 0.5 + 0.5, 0.5 - dotProduct7 / product5.z / value9 * 0.5));
            float sum13 = maskTextureSample.x + maskTextureSample1.x + maskTextureSample2.x + maskTextureSample3.x
                + maskTextureSample4.x + maskTextureSample5.x + maskTextureSample6.x;
            float3 sum15 = direction * product6.w + sum5 - g_world[3].xyz;
            float dotProduct8 = dot(g_world[2].xyz, sum15);
            float ratio14 = dot(g_world[0].xyz, sum15) / product5.x;
            float ratio15 = dot(g_world[1].xyz, sum15) / product5.y;
            float value10 = sqrt(1.0 - ratio15 * ratio15);
            float4 maskTextureSample7 = tex2D(g_maskTextureSampler,
                float2(ratio14 / value10 * 0.5 + 0.5, 0.5 - dotProduct8 / product5.z / value10 * 0.5));
            float4 product7 = vectorLength * float4(0.425, 0.475, 0.52500004, 0.575);
            float3 sum16 = direction * product7.x + sum5 - g_world[3].xyz;
            float dotProduct9 = dot(g_world[2].xyz, sum16);
            float ratio16 = dot(g_world[0].xyz, sum16) / product5.x;
            float ratio17 = dot(g_world[1].xyz, sum16) / product5.y;
            float value11 = sqrt(1.0 - ratio17 * ratio17);
            float4 maskTextureSample8 = tex2D(g_maskTextureSampler,
                float2(ratio16 / value11 * 0.5 + 0.5, 0.5 - dotProduct9 / product5.z / value11 * 0.5));
            float3 sum17 = direction * product7.y + sum5 - g_world[3].xyz;
            float dotProduct10 = dot(g_world[2].xyz, sum17);
            float ratio18 = dot(g_world[0].xyz, sum17) / product5.x;
            float ratio19 = dot(g_world[1].xyz, sum17) / product5.y;
            float value12 = sqrt(1.0 - ratio19 * ratio19);
            float4 maskTextureSample9 = tex2D(g_maskTextureSampler,
                float2(ratio18 / value12 * 0.5 + 0.5, 0.5 - dotProduct10 / product5.z / value12 * 0.5));
            float3 sum18 = direction * product7.z + sum5 - g_world[3].xyz;
            float dotProduct11 = dot(g_world[2].xyz, sum18);
            float ratio20 = dot(g_world[0].xyz, sum18) / product5.x;
            float ratio21 = dot(g_world[1].xyz, sum18) / product5.y;
            float value13 = sqrt(1.0 - ratio21 * ratio21);
            float4 maskTextureSample10 = tex2D(g_maskTextureSampler,
                float2(ratio20 / value13 * 0.5 + 0.5, 0.5 - dotProduct11 / product5.z / value13 * 0.5));
            float3 sum19 = direction * product7.w + sum5 - g_world[3].xyz;
            float dotProduct12 = dot(g_world[2].xyz, sum19);
            float ratio22 = dot(g_world[0].xyz, sum19) / product5.x;
            float ratio23 = dot(g_world[1].xyz, sum19) / product5.y;
            float value14 = sqrt(1.0 - ratio23 * ratio23);
            float4 maskTextureSample11 = tex2D(g_maskTextureSampler,
                float2(ratio22 / value14 * 0.5 + 0.5, 0.5 - dotProduct12 / product5.z / value14 * 0.5));
            float4 product8 = vectorLength * float4(0.625, 0.675, 0.725, 0.77500004);
            float3 sum20 = direction * product8.x + sum5 - g_world[3].xyz;
            float dotProduct13 = dot(g_world[2].xyz, sum20);
            float ratio24 = dot(g_world[0].xyz, sum20) / product5.x;
            float ratio25 = dot(g_world[1].xyz, sum20) / product5.y;
            float value15 = sqrt(1.0 - ratio25 * ratio25);
            float4 maskTextureSample12 = tex2D(g_maskTextureSampler,
                float2(ratio24 / value15 * 0.5 + 0.5, 0.5 - dotProduct13 / product5.z / value15 * 0.5));
            float3 sum21 = direction * product8.y + sum5 - g_world[3].xyz;
            float dotProduct14 = dot(g_world[2].xyz, sum21);
            float ratio26 = dot(g_world[0].xyz, sum21) / product5.x;
            float ratio27 = dot(g_world[1].xyz, sum21) / product5.y;
            float value16 = sqrt(1.0 - ratio27 * ratio27);
            float4 maskTextureSample13 = tex2D(g_maskTextureSampler,
                float2(ratio26 / value16 * 0.5 + 0.5, 0.5 - dotProduct14 / product5.z / value16 * 0.5));
            float sum22 = sum13 + maskTextureSample7.x + maskTextureSample8.x + maskTextureSample9.x
                + maskTextureSample10.x + maskTextureSample11.x + maskTextureSample12.x + maskTextureSample13.x;
            float3 sum24 = direction * product8.z + sum5 - g_world[3].xyz;
            float dotProduct15 = dot(g_world[2].xyz, sum24);
            float ratio28 = dot(g_world[0].xyz, sum24) / product5.x;
            float ratio29 = dot(g_world[1].xyz, sum24) / product5.y;
            float value17 = sqrt(1.0 - ratio29 * ratio29);
            float4 maskTextureSample14 = tex2D(g_maskTextureSampler,
                float2(ratio28 / value17 * 0.5 + 0.5, 0.5 - dotProduct15 / product5.z / value17 * 0.5));
            float3 sum25 = direction * product8.w + sum5 - g_world[3].xyz;
            float dotProduct16 = dot(g_world[2].xyz, sum25);
            float ratio30 = dot(g_world[0].xyz, sum25) / product5.x;
            float ratio31 = dot(g_world[1].xyz, sum25) / product5.y;
            float value18 = sqrt(1.0 - ratio31 * ratio31);
            float4 maskTextureSample15 = tex2D(g_maskTextureSampler,
                float2(ratio30 / value18 * 0.5 + 0.5, 0.5 - dotProduct16 / product5.z / value18 * 0.5));
            float4 product9 = vectorLength * float4(0.825, 0.875, 0.925, 0.975);
            float3 sum26 = direction * product9.x + sum5 - g_world[3].xyz;
            float dotProduct17 = dot(g_world[2].xyz, sum26);
            float ratio32 = dot(g_world[0].xyz, sum26) / product5.x;
            float ratio33 = dot(g_world[1].xyz, sum26) / product5.y;
            float value19 = sqrt(1.0 - ratio33 * ratio33);
            float4 maskTextureSample16 = tex2D(g_maskTextureSampler,
                float2(ratio32 / value19 * 0.5 + 0.5, 0.5 - dotProduct17 / product5.z / value19 * 0.5));
            float3 sum27 = direction * product9.y + sum5 - g_world[3].xyz;
            float dotProduct18 = dot(g_world[2].xyz, sum27);
            float ratio34 = dot(g_world[0].xyz, sum27) / product5.x;
            float ratio35 = dot(g_world[1].xyz, sum27) / product5.y;
            float value20 = sqrt(1.0 - ratio35 * ratio35);
            float4 maskTextureSample17 = tex2D(g_maskTextureSampler,
                float2(ratio34 / value20 * 0.5 + 0.5, 0.5 - dotProduct18 / product5.z / value20 * 0.5));
            float3 sum28 = direction * product9.z + sum5 - g_world[3].xyz;
            float dotProduct19 = dot(g_world[2].xyz, sum28);
            float ratio36 = dot(g_world[0].xyz, sum28) / product5.x;
            float ratio37 = dot(g_world[1].xyz, sum28) / product5.y;
            float value21 = sqrt(1.0 - ratio37 * ratio37);
            float4 maskTextureSample18 = tex2D(g_maskTextureSampler,
                float2(ratio36 / value21 * 0.5 + 0.5, 0.5 - dotProduct19 / product5.z / value21 * 0.5));
            float3 sum29 = direction * product9.w + sum5 - g_world[3].xyz;
            float dotProduct20 = dot(g_world[2].xyz, sum29);
            float ratio38 = dot(g_world[0].xyz, sum29) / product5.x;
            float ratio39 = dot(g_world[1].xyz, sum29) / product5.y;
            float value22 = sqrt(1.0 - ratio39 * ratio39);
            float4 maskTextureSample19 = tex2D(g_maskTextureSampler,
                float2(ratio38 / value22 * 0.5 + 0.5, 0.5 - dotProduct20 / product5.z / value22 * 0.5));
            float3 sum23;

            if (TextureMode == 2)
            {
                float3 sum14 = maskTextureSample3.yzw
                    + (maskTextureSample.yzw + maskTextureSample1.yzw + maskTextureSample2.yzw)
                    + maskTextureSample4.yzw + maskTextureSample5.yzw + maskTextureSample6.yzw;

                sum23 = sum14 + maskTextureSample7.yzw + maskTextureSample8.yzw + maskTextureSample9.yzw
                    + maskTextureSample10.yzw + maskTextureSample11.yzw + maskTextureSample12.yzw
                    + maskTextureSample13.yzw;
            }

            value25 = (sum22 + maskTextureSample14.x + maskTextureSample15.x + maskTextureSample16.x
                + maskTextureSample17.x + maskTextureSample18.x + maskTextureSample19.x) * 0.05;

            if (TextureMode == 2)
            {
                value24 = (maskTextureSample19.yzw
                    + (sum23 + maskTextureSample14.yzw + maskTextureSample15.yzw + maskTextureSample16.yzw
                    + maskTextureSample17.yzw + maskTextureSample18.yzw)) * 0.05;
            }

            value23 = (g_intersectionVolumetricParam.z - (3.0 - factor * 2.0) * (factor * factor)) * (value2 - value1)
                / (product1 * 2.0);
        }
        else
        {
            if (TextureMode == 1)
            {
                value25 = 1.0;
            }
            else
            {
                value25 = g_maskColor.x;
                value24 = float3(g_maskColor.yz, 1.0);
            }

            value23 = 0.0;
        }

        if (TextureMode == 1)
        {
            value26 = value25;
        }
        else
        {
            value26 = value24.z;

            float product10 = value23 * value24.z;

            power = pow(value25 * product10, g_gammaCorrection.x);
            power1 = pow(value24.xy * product10, g_gammaCorrection.x);
        }
    }

    if (TextureMode != 2)
    {
        power = g_maskColor.x;
        power1 = g_maskColor.yz;
    }

    if (0.0 < g_albedoParams.baseColor.w)
    {
        float sum33 = power - 0.5;
        float2 sum34 = power1 - 0.5;

        power = lerp(g_albedoParams.baseColor.x,
            lerp(g_albedoParams.params.y * sum33 + 0.5, power, min(abs(sum33 * 2.0), 1.0)), g_albedoParams.params.x);
        power1 = lerp(g_albedoParams.baseColor.yz,
            lerp(g_albedoParams.params.y * sum34 + 0.5, power1, min(abs(sum34 * 2.0), 1.0)), g_albedoParams.params.x);
    }
    else if (TextureMode != 2)
    {
        power = g_maskColor.x;
        power1 = g_maskColor.yz;
    }

    float sum35 = power * input.texcoord1.w + input.texcoord1.x;
    float2 sum36 = power1 * input.texcoord1.w + input.texcoord1.yz;
    float value30;

    if (TextureMode == 0)
    {
        float value27 = sqrt(sum3);
        float product11 = -dotProduct * 2.0;
        float value28 = max((product11 - value27) * 0.5, 0.0);
        float value29 = min((product11 + value27) * 0.5, length(sum));
        float sum30 = value29 - value28;
        float3 sum31 = direction * lerp(value28, value29, 0.5) + g_cameraPos.xyz - g_world[3].xyz;
        float factor1 = saturate(1.0 / (product1 * product1 - product2 * g_intersectionVolumetricParam.w)
            * (dot(sum31, sum31) - g_intersectionVolumetricParam.w * product2));
        float sum32 = 3.0 - factor1 * 2.0;

        value30 = (condition ? (g_intersectionVolumetricParam.z - sum32 * (factor1 * factor1)) * sum30
            / (product1 * 2.0) : 0.0) * g_intersectionVolumetricParam.y;
    }
    else
    {
        value30 = value23 * (value26 * g_intersectionVolumetricParam.y);
    }

    output.sv_target0 = float4(0.0 != g_pyrometerParams.w ? (sum36.y + (sum36.x + sum35)) * g_pyrometerParams.xyz
        : float3(sum35, sum36), saturate(value30 * g_maskColor.w));

    return output;
}

technique ColorTransparent < int renderType = 0; int channelType = 1; bool skinned = false; bool instanced = false; bool dualUV = false; >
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
            DepthFunc = GEQUAL;
            CullMode = CW;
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
        PixelShader = compile ps_4_0 fxo_entry1(g_textureMode);
    }
}

