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
bool g_foamColored;
float4x4 g_worldToPlane;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
float g_foamSoftDepth;
float g_foamLightingType;
float4 g_flowMapParameters;
float4 g_scaleParameters2;
float4 g_flowMapParameters2;
float4 g_scaleParameters;
float4x4 g_positionToTexture;
float4 g_scrollParameters;
float4 g_fogColorAndInvDepth;
float4 g_textureRotation;
float g_rampDepth;
float g_softDepth;
float4 g_outlandCorners;
float g_simpleReflectionIntensity;
float g_animationInterpolator;
float g_animationInterpolator2;
float4 g_color;

// --- selection variables ($Selection) ---
shared selection bool g_writeGBufferVelocity : WriteGBufferVelocity = false : [true, false];
shared selection int g_maxAnisotropy : MaxAnisotropy = 1 : [16, 8, 4, 2, 1];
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
Texture2D g_refractionMap;
Texture2D g_reflectionMap;
Texture2D g_underWater;
TextureCube g_reflectionTexture;
Texture2D g_coastFoamMap;
Texture2D g_waterNoiseMap;
Texture2D g_normalMap1;
Texture2D g_normalMap2;
Texture2D g_normalMap21;
Texture2D g_normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D g_rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D g_waterDepth;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;

sampler g_afAtlasSampler3Sampler = sampler_state
{
    Texture = g_afAtlasTexture3;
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
    float4 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 sv_position0 : SV_Position0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
    uint sv_instanceid0 : SV_InstanceID0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    int value = int(input.sv_instanceid0) * g_instancingParams.x + g_instancingParams.y;
    float4 instancingStreamSample = g_instancingStream.Load(value);
    int4 value1 = value + int4(1, 2, 3, 4);
    float4 instancingStreamSample1 = g_instancingStream.Load(value1.x);
    float4 instancingStreamSample2 = g_instancingStream.Load(value1.y);
    int2 value2 = value + int2(5, 6);
    float4 instancingStreamSample3 = g_instancingStream.Load(value2.y);
    bool2 condition = -0.49 >= input.position0.xz;
    bool4 condition1 = 0.0 < g_instancingStream.Load(value1.w);
    bool2 condition2 = condition && condition1.yx;
    bool2 condition3 = input.position0.xz >= 0.49;
    bool2 condition4 = condition1.zw && condition3.yx;
    bool condition5 = condition4.x || condition2.y || condition4.y || condition2.x;
    bool4 condition6 = 0.0 < g_instancingStream.Load(value2.x);
    bool condition7 = condition.y && condition.x && condition6.x;
    bool2 condition8 = condition6.yw && condition && condition3.yx;
    float value3 = condition8.y || condition6.z && condition3.y && condition3.x || condition8.x || condition5
        || condition7 ? 1.0 : 0.0;
    float2 sum = input.texcoord0 * value3 + input.position0.xz;
    float4 sum1 = g_instancingStream.Load(value1.z)
        + (sum.y * instancingStreamSample2
        + (sum.x * instancingStreamSample + instancingStreamSample1 * (0.0 * value3 + input.position0.y)));
    float3 transformed = mul(float4(sum1.xyz, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio = transformed.xy / transformed.z;
    bool2 condition9 = ratio >= -1.0;
    bool2 condition10 = 1.0 >= ratio;
    bool condition11 = condition10.y && condition10.x && condition9.y && condition9.x;
    float2 transformed1 = mul(float4(sum1.xyz, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(sum1.xyz, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio1 = transformed2.xy / transformed2.z;
    bool2 condition12 = ratio1 >= -1.0;
    bool2 condition13 = 1.0 >= ratio1;
    bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
    float2 value4 = condition11 ? transformed1 : condition14
        ? mul(float4(sum1.xyz, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value5 = condition11 ? (!condition11 ? -1 : 0) : condition14 ? 1 : !condition11 ? -1 : 0;

    if (!(condition11 || condition14))
    {
        float3 transformed3 = mul(float4(sum1.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio2 = transformed3.xy / transformed3.z;
        bool2 condition15 = ratio2 >= -1.0;
        bool2 condition16 = 1.0 >= ratio2;
        bool condition17 = condition16.y && condition16.x && condition15.y && condition15.x;

        value4 = condition17 ? mul(float4(sum1.xyz, 1.0), g_afCascade3[2].textureMatrix).xy : value4;
        value5 = condition17 ? 2 : value5;
    }

    bool condition18 = value5 >= 0;
    float afAtlasTexture3X;

    if (condition18)
    {
        afAtlasTexture3X = tex2Dlod(g_afAtlasSampler3Sampler, float4(value4, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X = 0.0;
    }

    float value6 = condition18 ? afAtlasTexture3X : 0.0;
    float3 sum2 = sum1.xyz + float3(-1.0, 0.0, 1.0);
    float3 transformed4 = mul(float4(sum2, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio3 = transformed4.xy / transformed4.z;
    bool2 condition19 = ratio3 >= -1.0;
    bool2 condition20 = 1.0 >= ratio3;
    bool condition21 = condition19.y && condition19.x && condition20.y && condition20.x;
    float2 transformed5 = mul(float4(sum2, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed6 = mul(float4(sum2, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio4 = transformed6.xy / transformed6.z;
    bool2 condition22 = ratio4 >= -1.0;
    bool2 condition23 = 1.0 >= ratio4;
    bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
    float2 value7 = condition21 ? transformed5 : condition24 ? mul(float4(sum2, 1.0), g_afCascade3[1].textureMatrix).xy
        : transformed5;
    int value8 = condition21 ? (!condition21 ? -1 : 0) : condition24 ? 1 : !condition21 ? -1 : 0;

    if (!(condition21 || condition24))
    {
        float3 transformed7 = mul(float4(sum2, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio5 = transformed7.xy / transformed7.z;
        bool2 condition25 = ratio5 >= -1.0;
        bool2 condition26 = 1.0 >= ratio5;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;

        value7 = condition27 ? mul(float4(sum2, 1.0), g_afCascade3[2].textureMatrix).xy : value7;
        value8 = condition27 ? 2 : value8;
    }

    bool condition28 = value8 >= 0;
    float afAtlasTexture3X1;

    if (condition28)
    {
        afAtlasTexture3X1 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value7, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X1 = 0.0;
    }

    float value9 = condition28 ? afAtlasTexture3X1 : 0.0;
    float2 sum3 = sum1.xz + float2(1.0, -1.0);
    float3 transformed8 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio6 = transformed8.xy / transformed8.z;
    bool2 condition29 = ratio6 >= -1.0;
    bool2 condition30 = 1.0 >= ratio6;
    bool condition31 = condition29.y && condition29.x && condition30.y && condition30.x;
    float2 transformed9 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed10 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio7 = transformed10.xy / transformed10.z;
    bool2 condition32 = ratio7 >= -1.0;
    bool2 condition33 = 1.0 >= ratio7;
    bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
    float2 value10 = condition31 ? transformed9 : condition34
        ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed9;
    int value11 = condition31 ? (!condition31 ? -1 : 0) : condition34 ? 1 : !condition31 ? -1 : 0;

    if (!(condition31 || condition34))
    {
        float3 transformed11 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed11.xy / transformed11.z;
        bool2 condition35 = ratio8 >= -1.0;
        bool2 condition36 = 1.0 >= ratio8;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;

        value10 = condition37 ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value10;
        value11 = condition37 ? 2 : value11;
    }

    bool condition38 = value11 >= 0;
    float afAtlasTexture3X2;

    if (condition38)
    {
        afAtlasTexture3X2 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value10, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X2 = 0.0;
    }

    float value12 = condition38 ? afAtlasTexture3X2 : 0.0;
    float value13 = min(min(value6, value9), value12);
    float3 transformed12 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio9 = transformed12.xy / transformed12.z;
    bool2 condition39 = ratio9 >= -1.0;
    bool2 condition40 = 1.0 >= ratio9;
    bool condition41 = condition39.y && condition39.x && condition40.y && condition40.x;
    float2 transformed13 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed14 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio10 = transformed14.xy / transformed14.z;
    bool2 condition42 = ratio10 >= -1.0;
    bool2 condition43 = 1.0 >= ratio10;
    bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
    float2 value14 = condition41 ? transformed13 : condition44
        ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[1].textureMatrix).xy : transformed13;
    int value15 = condition41 ? (!condition41 ? -1 : 0) : condition44 ? 1 : !condition41 ? -1 : 0;

    if (!(condition41 || condition44))
    {
        float3 transformed15 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio11 = transformed15.xy / transformed15.z;
        bool2 condition45 = ratio11 >= -1.0;
        bool2 condition46 = 1.0 >= ratio11;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;

        value14 = condition47 ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].textureMatrix).xy : value14;
        value15 = condition47 ? 2 : value15;
    }

    bool condition48 = value15 >= 0;
    float afAtlasTexture3X3;

    if (condition48)
    {
        afAtlasTexture3X3 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value14, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X3 = 0.0;
    }

    float value16 = condition48 ? afAtlasTexture3X3 : 0.0;
    float value17 = max(max(max(value6, value9), value12), value16);
    float3 transformed16 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio12 = transformed16.xy / transformed16.z;
    bool2 condition49 = ratio12 >= -1.0;
    bool2 condition50 = 1.0 >= ratio12;
    bool condition51 = condition49.y && condition49.x && condition50.y && condition50.x;
    float2 transformed17 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed18 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio13 = transformed18.xy / transformed18.z;
    bool2 condition52 = ratio13 >= -1.0;
    bool2 condition53 = 1.0 >= ratio13;
    bool condition54 = condition52.y && condition52.x && condition53.y && condition53.x;
    float2 value18 = condition51 ? transformed17 : condition54
        ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed17;
    int value19 = condition51 ? (!condition51 ? -1 : 0) : condition54 ? 1 : !condition51 ? -1 : 0;

    if (!(condition51 || condition54))
    {
        float3 transformed19 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio14 = transformed19.xy / transformed19.z;
        bool2 condition55 = ratio14 >= -1.0;
        bool2 condition56 = 1.0 >= ratio14;
        bool condition57 = condition55.y && condition55.x && condition56.y && condition56.x;

        value18 = condition57 ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy : value18;
        value19 = condition57 ? 2 : value19;
    }

    bool condition58 = value19 >= 0;
    float afAtlasTexture3X4;

    if (condition58)
    {
        afAtlasTexture3X4 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value18, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X4 = 0.0;
    }

    float value20 = condition58 ? afAtlasTexture3X4 : 0.0;

    output.texcoord0 = sum1;
    output.texcoord1 = float4(0.0, 0.0, abs(max(value17, value20) - min(min(value13, value16), value20)),
        exp2(value3 * 2.0) * instancingStreamSample3.x);
    output.sv_position0 = mul(float4(sum1.xyz, 1.0), g_jitteredViewProjMat);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;

    output.sv_target0 = g_color;

    return output;
}

technique BASE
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
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

