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

struct AFCascade
{
    float4x4 textureMatrix;
    float4x4 cullMatrix;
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

ubuffer ActionFieldConstants
{
    AFCascade g_afCascade0[3];
    AFCascade g_afCascade1[3];
    AFCascade g_afCascade2[3];
    AFCascade g_afCascade3[3];
    AFCascade g_afCascadeHistory0[3];
    AFCascade g_afCascadeHistory1[3];
    AFCascade g_afCascadeHistory2[3];
    AFCascade g_afCascadeHistory3[3];
    float g_afElementsMask[11];
};

// --- loose global constants ($Globals) ---
bool g_useTAA;
float2 g_FSQuadTCAdjust;
bool g_visualizeSplits;
float4 g_afAtlasTexture0DRRParams;
float4 g_afAtlasTexture1DRRParams;
float4 g_afAtlasTexture2DRRParams;
float4 g_afAtlasTexture3DRRParams;
float4 g_afAtlasTexturePrevFrame0DRRParams;
float4 g_afAtlasTexturePrevFrame1DRRParams;
float4 g_afAtlasTexturePrevFrame2DRRParams;
float4 g_afAtlasTexturePrevFrame3DRRParams;
float4x4 g_mainCameraViewProj;
float4 g_heightMapDRRParams;
float4 flowMap0DRRParams;
float4 flowMap1DRRParams;
float4 g_deformationParticlesDRRParams;
float4x4 worldToPlane;
float4x4 world;
float4 g_spaceBounds;
float4 g_foamScrollAndFlowParameters;
float4 g_foamContrastScale;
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
float animationInterpolator;
float animationInterpolator2;
float4 bbCopy2DRRParams;
float4 reflectionMapDRRParams;
float4 g_underWaterDRRParams;
float4 reflectionTextureDRRParams;
float4 waterDepthDRRParams;
float4 g_foamParticlesDRRParams;
float4 g_underWaterParticlesDRRParams;
float4 g_color;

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
selection bool g_wireFrame = false : [true, false];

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
Texture2D flowMap0;
Texture2D flowMap1;
Texture2D g_deformationParticles;
Texture2D bbCopy2;
Texture2D reflectionMap;
Texture2D g_underWater;
Texture2D reflectionTexture;
Texture2D coastFoamMap;
Texture2D noiseMap;
Texture2D normalMap1;
Texture2D normalMap2;
Texture2D normalMap21;
Texture2D normalMap22;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D rampTexture;
Texture2D g_foamTiled;
Texture2D g_outlandTintMap;
Texture2D waterDepth;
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
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float4 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    bool2 condition = -0.49 >= input.position0.xz;
    bool4 condition1 = 0.0 < input.texcoord5;
    bool2 condition2 = condition && condition1.yx;
    bool2 condition3 = input.position0.xz >= 0.49;
    bool2 condition4 = condition1.zw && condition3.yx;
    bool condition5 = condition4.x || condition2.y || condition2.x || condition4.y;
    bool4 condition6 = 0.0 < input.texcoord6;
    bool condition7 = condition.y && condition.x && condition6.x;
    bool2 condition8 = condition6.yw && condition && condition3.yx;
    float value = condition8.y || condition6.z && condition3.y && condition3.x || condition8.x || condition7
        || condition5 ? 1.0 : 0.0;
    float2 sum = input.texcoord0 * value + input.position0.xz;
    float4 sum1 = sum.y * input.texcoord3
        + (sum.x * input.texcoord1 + (0.0 * value + input.position0.y) * input.texcoord2) + input.texcoord4;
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
    bool condition14 = condition13.y && condition13.x && condition12.y && condition12.x;
    float2 value1 = condition11 ? transformed1 : condition14
        ? mul(float4(sum1.xyz, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value2 = condition11 ? (!condition11 ? -1 : 0) : condition14 ? 1 : !condition11 ? -1 : 0;

    if (!(condition11 || condition14))
    {
        float3 transformed3 = mul(float4(sum1.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio2 = transformed3.xy / transformed3.z;
        bool2 condition15 = ratio2 >= -1.0;
        bool2 condition16 = 1.0 >= ratio2;
        bool condition17 = condition16.y && condition16.x && condition15.y && condition15.x;

        value1 = condition17 ? mul(float4(sum1.xyz, 1.0), g_afCascade3[2].textureMatrix).xy : value1;
        value2 = condition17 ? 2 : value2;
    }

    bool condition18 = value2 >= 0;
    float afAtlasTexture3X;

    if (condition18)
    {
        afAtlasTexture3X = tex2Dlod(g_afAtlasSampler3Sampler, float4(value1, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X = 0.0;
    }

    float value3 = condition18 ? afAtlasTexture3X : 0.0;
    float3 sum2 = sum1.xyz + float3(-1.0, 0.0, 1.0);
    float3 transformed4 = mul(float4(sum2, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio3 = transformed4.xy / transformed4.z;
    bool2 condition19 = ratio3 >= -1.0;
    bool2 condition20 = 1.0 >= ratio3;
    bool condition21 = condition20.y && condition20.x && condition19.y && condition19.x;
    float2 transformed5 = mul(float4(sum2, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed6 = mul(float4(sum2, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio4 = transformed6.xy / transformed6.z;
    bool2 condition22 = ratio4 >= -1.0;
    bool2 condition23 = 1.0 >= ratio4;
    bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
    float2 value4 = condition21 ? transformed5 : condition24 ? mul(float4(sum2, 1.0), g_afCascade3[1].textureMatrix).xy
        : transformed5;
    int value5 = condition21 ? (!condition21 ? -1 : 0) : condition24 ? 1 : !condition21 ? -1 : 0;

    if (!(condition21 || condition24))
    {
        float3 transformed7 = mul(float4(sum2, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio5 = transformed7.xy / transformed7.z;
        bool2 condition25 = ratio5 >= -1.0;
        bool2 condition26 = 1.0 >= ratio5;
        bool condition27 = condition26.y && condition26.x && condition25.y && condition25.x;

        value4 = condition27 ? mul(float4(sum2, 1.0), g_afCascade3[2].textureMatrix).xy : value4;
        value5 = condition27 ? 2 : value5;
    }

    bool condition28 = value5 >= 0;
    float afAtlasTexture3X1;

    if (condition28)
    {
        afAtlasTexture3X1 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value4, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X1 = 0.0;
    }

    float value6 = condition28 ? afAtlasTexture3X1 : 0.0;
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
    float2 value7 = condition31 ? transformed9 : condition34
        ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed9;
    int value8 = condition31 ? (!condition31 ? -1 : 0) : condition34 ? 1 : !condition31 ? -1 : 0;

    if (!(condition31 || condition34))
    {
        float3 transformed11 = mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed11.xy / transformed11.z;
        bool2 condition35 = ratio8 >= -1.0;
        bool2 condition36 = 1.0 >= ratio8;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;

        value7 = condition37 ? mul(float4(float3(sum3.x, sum2.y, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy
            : value7;
        value8 = condition37 ? 2 : value8;
    }

    bool condition38 = value8 >= 0;
    float afAtlasTexture3X2;

    if (condition38)
    {
        afAtlasTexture3X2 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value7, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X2 = 0.0;
    }

    float value9 = condition38 ? afAtlasTexture3X2 : 0.0;
    float value10 = min(min(value3, value6), value9);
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
    float2 value11 = condition41 ? transformed13 : condition44
        ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[1].textureMatrix).xy : transformed13;
    int value12 = condition41 ? (!condition41 ? -1 : 0) : condition44 ? 1 : !condition41 ? -1 : 0;

    if (!(condition41 || condition44))
    {
        float3 transformed15 = mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio11 = transformed15.xy / transformed15.z;
        bool2 condition45 = ratio11 >= -1.0;
        bool2 condition46 = 1.0 >= ratio11;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;

        value11 = condition47 ? mul(float4(float3(sum3.x, sum2.yz), 1.0), g_afCascade3[2].textureMatrix).xy : value11;
        value12 = condition47 ? 2 : value12;
    }

    bool condition48 = value12 >= 0;
    float afAtlasTexture3X3;

    if (condition48)
    {
        afAtlasTexture3X3 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value11, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X3 = 0.0;
    }

    float value13 = condition48 ? afAtlasTexture3X3 : 0.0;
    float value14 = max(max(max(value3, value6), value9), value13);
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
    float2 value15 = condition51 ? transformed17 : condition54
        ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[1].textureMatrix).xy : transformed17;
    int value16 = condition51 ? (!condition51 ? -1 : 0) : condition54 ? 1 : !condition51 ? -1 : 0;

    if (!(condition51 || condition54))
    {
        float3 transformed19 = mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio14 = transformed19.xy / transformed19.z;
        bool2 condition55 = ratio14 >= -1.0;
        bool2 condition56 = 1.0 >= ratio14;
        bool condition57 = condition55.y && condition55.x && condition56.y && condition56.x;

        value15 = condition57 ? mul(float4(float3(sum2.xy, sum3.y), 1.0), g_afCascade3[2].textureMatrix).xy : value15;
        value16 = condition57 ? 2 : value16;
    }

    bool condition58 = value16 >= 0;
    float afAtlasTexture3X4;

    if (condition58)
    {
        afAtlasTexture3X4 = tex2Dlod(g_afAtlasSampler3Sampler, float4(value15, 0.0, 0.0)).x;
    }
    else
    {
        afAtlasTexture3X4 = 0.0;
    }

    float value17 = condition58 ? afAtlasTexture3X4 : 0.0;

    output.texcoord0 = sum1;
    output.texcoord1 = float4(0.0, 0.0, abs(max(value14, value17) - min(min(value10, value13), value17)),
        exp2(value * 2.0) * input.texcoord7.x);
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

