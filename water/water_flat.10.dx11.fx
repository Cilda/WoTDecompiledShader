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
selection bool g_useOutlandTintMap = false : [true, false];
selection bool g_foamEnabled = true : [true, false];
selection bool g_useWave2 = false : [true, false];
selection bool g_useFlowmap = false : [true, false];
selection bool g_useAmplitudes = false : [true, false];
selection int g_quality = 0 : [0, 1, 2, 3];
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
sampler bbCopy2LINEARSampler = sampler_state
{
    Texture = bbCopy2;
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

sampler coastFoamSampler = sampler_state
{
    Texture = coastFoamMap;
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

sampler g_flowMapDirectionsSampler = sampler_state
{
    Texture = flowMap0;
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

sampler g_flowMapAmplitudesSampler = sampler_state
{
    Texture = flowMap1;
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

sampler g_foamParticlesSampler = sampler_state
{
    Texture = g_foamParticles;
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

sampler g_outlandTintMapSampler = sampler_state
{
    Texture = g_outlandTintMap;
    SamplerState = SamplerState {
        AddressU = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressV = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        AddressW = (texAddressMode == 1) ? WRAP : (texAddressMode == 2) ? MIRROR : CLAMP;
        MinFilter = POINT;
        MagFilter = POINT;
        MipFilter = POINT;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
    };
};

sampler g_underWaterParticlesSampler = sampler_state
{
    Texture = g_underWaterParticles;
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

sampler g_normalSampler1Sampler = sampler_state
{
    Texture = normalMap1;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_normalSampler2Sampler = sampler_state
{
    Texture = normalMap2;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_normalSampler21Sampler = sampler_state
{
    Texture = normalMap21;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_normalSampler22Sampler = sampler_state
{
    Texture = normalMap22;
    SamplerState = SamplerState {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler g_rampSampler = sampler_state
{
    Texture = rampTexture;
    SamplerState = SamplerState {
        AddressU = CLAMP;
        AddressV = CLAMP;
        AddressW = CLAMP;
        MinFilter = ANISOTROPIC;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 4;
        MipLODBias = 0.0;
    };
};

sampler reflectionMapLINEARSampler = sampler_state
{
    Texture = reflectionMap;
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
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float4 texcoord1 : TEXCOORD1;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;
    float3 sum = input.position0.z * input.texcoord3.xyz
        + (input.position0.x * input.texcoord1.xyz + input.position0.y * input.texcoord2.xyz) + input.texcoord4.xyz;

    output.sv_position0 = mul(float4(sum, 1.0), g_jitteredViewProjMat);
    output.texcoord0 = sum;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool FoamEnabled, uniform int Quality, uniform bool UseAmplitudes,
    uniform bool UseFlowmap, uniform bool UseOutlandTintMap, uniform bool UseWave2)
{
    PS_OUTPUT output;
    float2 product = input.sv_position0.xy * g_screen.zw;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product1 = ratio.y * ratio.x;
    float product10 = g_textureRotation.y * -1.0;
    float2 product11 = g_scrollParameters.xy * g_time.x;
    float dotProduct6 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct7 = dot(input.texcoord0.xz, float2(product10, g_textureRotation.x));
    float sum4 = dotProduct6 * product1 + product11.x;
    float sum5 = dotProduct7 * product1 + product11.y;
    float factor1 = saturate(animationInterpolator);
    float3 sum28 = g_cameraPos.xyz - input.texcoord0;
    float3 direction6 = normalize(sum28);
    float3 gradientX2 = ddx(input.texcoord0);
    float3 gradientY2 = ddy(input.texcoord0);
    float3 direction7 = normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx);
    float value9;

    if (FoamEnabled)
    {
        value9 = dot(direction7, direction6);
    }
    else
    {
        value9 = dot(direction7.yxz, direction6.yxz);
    }

    float factor3 = saturate(value9);
    float product16 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float product17 = product16 * product16;
    float3 sum29 = input.texcoord0 - g_cameraPos.xyz;
    float dotProduct11 = dot(sum29, sum29);
    float vectorLength = length(sum29);
    float value10 = max(g_projMat[0].x, g_projMat[1].y);
    float value11 = max(g_screen.y, g_screen.x);
    float ratio1 = dot((1.0 / value10).xx, vectorLength.xx) / value11;
    float product18 = ratio1 * ratio1;
    float2 value12 = min(log2(max(sqrt(product18 / (factor3 * product17)), 1.0)) * float2(0.2, 0.25), 1.0);
    float product19 = saturate(g_scaleParameters.w) * value12.x;
    float product20 = value12.y * value12.y;
    float3 transformed = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio5 = transformed.xy / transformed.z;
    bool2 condition = ratio5 >= -1.0;
    bool2 condition1 = 1.0 >= ratio5;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio6 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio6 >= -1.0;
    bool2 condition4 = 1.0 >= ratio6;
    bool condition5 = condition4.y && condition4.x && condition3.y && condition3.x;
    bool condition6 = condition2 || condition5;
    float2 value26 = condition2 ? transformed1 : condition5
        ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value27 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value28;
    float2 value29;
    int value30;

    if (!condition6)
    {
        float3 transformed3 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio7 = transformed3.xy / transformed3.z;
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio7)))
        {
            value28 = 1.0;
        }
        else
        {
            float2 factor5 = saturate((abs(ratio7) - 0.8) * 5.263158);

            value28 = 1.0 - max(factor5.y, factor5.x);
        }

        bool2 condition7 = ratio7 >= -1.0;
        bool2 condition8 = 1.0 >= ratio7;
        bool condition9 = condition8.y && condition8.x && condition7.y && condition7.x;

        value29 = condition9 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value26;
        value30 = condition9 ? 2 : value27;
    }
    else
    {
        value28 = 1.0;
        value29 = value26;
        value30 = value27;
    }

    bool condition10 = value30 >= 0;
    float value31;

    if (condition10)
    {
        value31 = value28 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value29, 0.0, 0.0)).x;
    }
    else
    {
        value31 = 0.0;
    }

    bool condition11 = abs(condition10 ? value31 : 0.0) < 0.00001;
    float3 transformed25 = mul(float4(input.texcoord0, 1.0), g_jitteredViewProjMat).xyw;
    float2 sum55 = transformed25.xy / transformed25.z * float2(0.5, -0.5) + 0.5;
    float4 transformed26 = mul(float4(float3(product / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(product, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 ratio21 = transformed26.xyz / transformed26.w;
    float3 sum56 = input.texcoord0 - ratio21;
    float vectorLength1 = length(sum56);
    float vectorLength2 = length(sum28);
    float factor11 = saturate(vectorLength1 * (1.0 / g_softDepth));
    float product32 = factor11 * factor11 * (3.0 - factor11 * 2.0);
    float2 sum57 = 1.0 - g_DRRParams.zw;
    float2 value52;

    if (FoamEnabled || !UseAmplitudes || UseFlowmap || !UseWave2)
    {
        value52 = min(sum55, sum57);
    }
    else
    {
        value52 = min(sum57, sum55);
    }

    float2 product33 = value52 * g_DRRParams.xy;
    float4 underWaterSample = g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, product33, 0.0);
    float3 product34 = g_HDRParams.y * g_sunLight.m_color.xyz;
    float value58 = min(saturate(direction6.y) * 5.0, 1.0);
    float product39 = value58 * value58 * (3.0 - value58 * 2.0);
    float value59 = min(exp2(-(vectorLength1 + sum56.y) * g_fogColorAndInvDepth.w * 1.442695), 1.0);
    float3 sum62 = ratio21 - input.texcoord0;
    float value60 = dot(sum62, sum62) == 0.0 ? 0.0 : length(sum62);
    float2 value61 = g_DRRParams.xy < 1.0 ? (1.0 - g_DRRParams.zw * 2.0) * g_DRRParams.xy : 1.0;
    bool condition56 = 0.0 != g_fogParams.m_colorEdgeFog.w;
    float value62 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
    bool condition57 = g_volumetricFogParams.fogEnabled != 0u;
    bool condition58 = 0.0 != g_localFogForwardEnable.x;
    float dotProduct15 = dot(direction6, g_sunLight.m_dir);
    float sum63 = 0.27749997 / pow(1.7225001 - dotProduct15 * 1.7, 1.5) + (dotProduct15 * dotProduct15 + 1.0);
    float3 product41 = (underWaterSample.y * 0.75 + 0.25) * (saturate(-g_sunLight.m_dir.y) * product34);
    float sum64 = 0.5 - transformed25.y * 0.5 / transformed25.z * 0.5;
    float foamParticlesY;

    if (0.999 >= sum64)
    {
        float value63;

        if (FoamEnabled || !UseAmplitudes || UseFlowmap || !UseWave2)
        {
            value63 = min(sum57.x, sum55.x) * g_DRRParams.x;
        }
        else
        {
            value63 = product33.x;
        }

        foamParticlesY = tex2Dlod(g_foamParticlesSampler,
            float4(float2(value63, min(sum57.y, sum64) * g_DRRParams.y), 0.0, 0.0)).y;
    }
    else
    {
        foamParticlesY = 0.0;
    }

    float product42 = product39 * foamParticlesY;
    float3 direction11 = normalize(direction6 - g_sunLight.m_dir);
    float dotProduct16 = dot(-g_sunLight.m_dir, direction11);
    float sum67 = exp2(dotProduct16 * (dotProduct16 * -5.55473 - 6.98316)) * 0.9800256 + 0.0199744;
    float transformed29 = mul(float4(input.texcoord0, 1.0), g_viewMat).z;
    float value64 = min(g_projMat[0].x, g_projMat[1].y);
    float4 factor17 = saturate((input.texcoord0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value66 = max(factor17.yw, factor17.xz);
    float value67 = condition56
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.texcoord0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value66.y, value66.x) : 0.0;
    float product48 = (0.001 < abs(sum29.y) ? sum29.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio24 = (1.0 - exp2(-product48)) * g_fogParamsView.x / product48;
    float product49 = dotProduct11 * rsqrt(dotProduct11);
    float3 product50 = pow(saturate(dot(normalize(sum29), -g_sunLight.m_dir)), value62)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product51 = max(product49 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio24;
    float blended2 = lerp(1.0
        - min(exp2(-(max(product49 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio24)), 1.0), 1.0,
        value67);
    float3 product52 = (g_fogParams.m_colorEdgeFog.xyz * blended2
        + lerp(1.0 - min(exp2(-product51), 1.0), 1.0, value67) * product50) * g_fogParams.m_scatterStartEnabled.y;
    float sum70 = 1.0 - blended2 * g_fogParams.m_scatterStartEnabled.y;

    if (condition57)
    {
        float value68 = float(g_volumetricFogParams.fogTextureDepth);
        float value69 = log2(vectorLength / g_volumetricFogParams.fogDistance * value68
            / g_volumetricFogParams.curveCConst + 1.0);
        float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(saturate(sum55), saturate(value69 * g_volumetricFogParams.curvePConst * 1.0000002 / value68)), 0.0);

        product52 = product52 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
        sum70 *= volumetricFogTextureSample.w;
    }

    float3 value70 = condition58 ? product52 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product52;
    float value71 = condition58 ? sum70 * g_localFogForwardParams.w : sum70;
    float product13, product14, product15, value32;
    float2 sum10, sum9;

    if (!UseWave2)
    {
        float2 product2 = product1 * float2(0.5, 0.4);
        float2 product3 = product1 * input.texcoord0.xz;
        float4 product4 = product3.xyxy * float4(256.0, 256.0, 128.0, 128.0);
        float4 gradientX = ddx(product4);
        float4 gradientY = ddy(product4);
        float dotProduct = dot(gradientX.zw, gradientX.zw);
        float2 product5 = product3 * 102.4;
        float2 gradientX1 = ddx(product5);
        float2 gradientY1 = ddy(product5);
        float dotProduct1 = dot(gradientX1, gradientX1);

        sum9 = dotProduct6 * product2 + product11.x;
        sum10 = dotProduct7 * product2 + product11.y;
        product13 = log2(min(max(max(dot(gradientX.xy, gradientX.xy), dot(gradientY.xy, gradientY.xy)), 1.0), 65536.0))
            * 0.055555556;
        product14 = (log2(min(max(max(dot(gradientY.zw, gradientY.zw), dotProduct), 1.0), 65536.0)) * 0.5 + 1.0)
            * 0.11111111;
        product15 = (log2(min(max(max(dot(gradientY1, gradientY1), dotProduct1), 1.0), 65536.0)) * 0.5 + 2.0)
            * 0.11111111;

        if (condition11)
        {
            value32 = 0.0;
        }
        else
        {
            value32 = 1.0;
        }
    }

    float sum3, dotProduct3, dotProduct4, dotProduct5, value6, value8, value1;
    float2 sum, sum1, product6, sum14, sum21, sum22, sum26, sum27, sum15;
    float3 direction4;
    float4 flowMap1Sample;

    if (UseAmplitudes || UseFlowmap)
    {
        sum = g_spaceBounds.zw - g_spaceBounds.xy;
        sum1 = input.texcoord0.xz - (g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        product6 = sum * 0.5;

        float2 factor = saturate((g_flowMapParameters.xy * sum1 + product6) / sum);

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2D(g_flowMapAmplitudesSampler, factor);
            product19 *= flowMap1Sample.x;
        }

        if (UseFlowmap)
        {
            float2 product7 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value = frac(g_flowMapParameters.z * g_time.x);
            float2 sum2 = value + float2(0.5, -0.5);
            float2 product8 = -product7 * frac(sum2.x);
            float2 product9 = value * -product7;

            sum3 = abs(sum2.y) * 2.0;

            float dotProduct2 = dot(product8.yx, g_textureRotation.xy);

            dotProduct3 = dot(product8.yx, float2(product10, g_textureRotation.x));
            dotProduct4 = dot(product9.yx, g_textureRotation.xy);
            dotProduct5 = dot(product9.yx, float2(product10, g_textureRotation.x));

            if (!UseWave2)
            {
                sum14 = dotProduct4 * float2(0.5, 0.4) + sum9;
                sum15 = dotProduct5 * float2(0.5, 0.4) + sum10;

                float2 sum19 = dotProduct2 * float2(0.5, 0.4) + sum9;
                float2 sum20 = dotProduct3 * float2(0.5, 0.4) + sum10;

                sum21 = tex2D(g_normalSampler1Sampler, float2(sum19.x, sum20.x)).yw * 2.0 - 1.0;
                value6 = sqrt(1.0 - dot(sum21.yx, sum21.yx));
                sum22 = tex2D(g_normalSampler2Sampler, float2(sum19.x, sum20.x)).yw * 2.0 - 1.0;

                float2 sum23 = tex2D(g_normalSampler1Sampler, float2(sum14.y, sum15.y)).yw * 2.0 - 1.0;
                float sum24 = 1.0 - dot(sum23.yx, sum23.yx);
                float2 sum25 = tex2D(g_normalSampler2Sampler, float2(sum14.y, sum15.y)).yw * 2.0 - 1.0;

                direction4 = normalize(float3(lerp(sum23.yx, sum25.yx, factor1),
                    lerp(sqrt(sum24), sqrt(1.0 - dot(sum25.yx, sum25.yx)), factor1)));
                sum26 = tex2D(g_normalSampler1Sampler, float2(sum19.y, sum20.y)).yw * 2.0 - 1.0;
                value8 = sqrt(1.0 - dot(sum26.yx, sum26.yx));
                sum27 = tex2D(g_normalSampler2Sampler, float2(sum19.y, sum20.y)).yw * 2.0 - 1.0;
            }

            value1 = dotProduct2 + sum4;
        }
    }

    float value2;

    if (!UseFlowmap && !UseWave2)
    {
        value1 = sum9.x;
    }
    else if (UseFlowmap)
    {
        value2 = dotProduct3 + sum5;
    }

    if (!UseFlowmap && !UseWave2)
    {
        value2 = sum10.x;
    }

    float dotProduct10;
    float3 direction1, value7, direction5;

    if (UseFlowmap || !UseWave2)
    {
        float2 sum11 = tex2D(g_normalSampler1Sampler, float2(value1, value2)).yw * 2.0 - 1.0;
        float sum12 = 1.0 - dot(sum11.yx, sum11.yx);
        float2 sum13 = tex2D(g_normalSampler2Sampler, float2(value1, value2)).yw * 2.0 - 1.0;

        direction1 = normalize(float3(lerp(sum11.yx, sum13.yx, factor1),
            lerp(sqrt(sum12), sqrt(1.0 - dot(sum13.yx, sum13.yx)), factor1)));

        if (!UseWave2)
        {
            float value4;

            if (UseFlowmap)
            {
                value4 = sum14.x;
            }
            else
            {
                value4 = sum9.y;
            }

            float value5;

            if (UseFlowmap)
            {
                value5 = sum15.x;
            }
            else
            {
                value5 = sum10.y;
            }

            float2 sum16 = tex2D(g_normalSampler1Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float sum17 = 1.0 - dot(sum16.yx, sum16.yx);
            float2 sum18 = tex2D(g_normalSampler2Sampler, float2(value4, value5)).yw * 2.0 - 1.0;
            float3 direction3 = normalize(float3(lerp(sum16.yx, sum18.yx, factor1),
                lerp(sqrt(sum17), sqrt(1.0 - dot(sum18.yx, sum18.yx)), factor1)));

            if (UseFlowmap)
            {
                value7 = lerp(direction3,
                    normalize(float3(lerp(sum21.yx, sum22.yx, factor1),
                    lerp(value6, sqrt(1.0 - dot(sum22.yx, sum22.yx)), factor1))), sum3);
            }
            else
            {
                value7 = direction1;
            }

            dotProduct10 = dot(float2(g_textureRotation.x, product10), value7.xy);

            if (UseFlowmap)
            {
                direction3 = lerp(direction4,
                    normalize(float3(lerp(sum26.yx, sum27.yx, factor1),
                    lerp(value8, sqrt(1.0 - dot(sum27.yx, sum27.yx)), factor1))), sum3);
            }

            direction5 = normalize(float3(dot(float2(g_textureRotation.x, product10), direction3.xy), direction3.z,
                dot(g_textureRotation.yx, direction3.xy)));
        }
    }

    float factor2, product25, sum35, product28, product29, sum34;
    float2 factor4;
    float4 flowMap1Sample1;

    if (UseWave2)
    {
        float2 product12 = g_scrollParameters.zw * g_time.x;

        factor2 = saturate(animationInterpolator2);

        float2 ratio2 = 1.0 / g_scaleParameters2.xz;
        float product21 = ratio2.y * ratio2.x;

        product25 = g_textureRotation.w * -1.0;
        sum34 = dot(input.texcoord0.xz, g_textureRotation.zw) * product21 + product12.x;
        sum35 = dot(input.texcoord0.xz, float2(product25, g_textureRotation.z)) * product21 + product12.y;

        float product26 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;
        float product27 = product26 * product26;
        float2 value19 = min(log2(max(sqrt(product18 / (factor3 * product27)), 1.0)) * float2(0.2, 0.25), 1.0);

        product28 = saturate(g_scaleParameters2.w) * value19.x;
        product29 = value19.y * value19.y;

        if (UseAmplitudes || UseFlowmap)
        {
            factor4 = saturate((g_flowMapParameters2.xy * sum1 + product6) / sum);

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2D(g_flowMapAmplitudesSampler, factor4);
            }
        }
    }

    if (UseFlowmap)
    {
        sum4 += dotProduct4;
        sum5 += dotProduct5;
    }

    float2 sum6 = tex2D(g_normalSampler1Sampler, float2(sum4, sum5)).yw * 2.0 - 1.0;
    float sum7 = 1.0 - dot(sum6.yx, sum6.yx);
    float2 sum8 = tex2D(g_normalSampler2Sampler, float2(sum4, sum5)).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(lerp(sum6.yx, sum8.yx, factor1),
        lerp(sqrt(sum7), sqrt(1.0 - dot(sum8.yx, sum8.yx)), factor1)));

    if (UseFlowmap)
    {
        direction = lerp(direction, direction1, sum3);
    }

    float dotProduct8 = dot(float2(g_textureRotation.x, product10), direction.xy);
    float dotProduct9 = dot(g_textureRotation.yx, direction.xy);
    float3 direction2 = normalize(float3(dotProduct8, direction.z, dotProduct9));

    if (UseWave2)
    {
        if (UseAmplitudes)
        {
            product19 = saturate(product19 + flowMap1Sample1.y * product28);
        }
        else
        {
            product19 = min(product19 + product28, 1.0);
        }
    }

    float value51;
    float2 value50;

    if (!condition11)
    {
        float ratio8 = length(sum28) / value10 / (value11 * 0.125);
        float value33 = max(ratio8 * 2.0, 0.1);
        float sum47 = value33 + input.texcoord0.x;
        float product30 = value33 * 0.0;
        float2 sum48 = product30 + input.texcoord0.yz;
        float3 transformed5 = mul(float4(float3(sum47, sum48), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio9 = transformed5.xy / transformed5.z;
        bool2 condition12 = ratio9 >= -1.0;
        bool2 condition13 = 1.0 >= ratio9;
        bool condition14 = condition12.y && condition12.x && condition13.y && condition13.x;
        float2 transformed6 = mul(float4(float3(sum47, sum48), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum47, sum48), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio10 = transformed7.xy / transformed7.z;
        bool2 condition15 = ratio10 >= -1.0;
        bool2 condition16 = 1.0 >= ratio10;
        bool condition17 = condition15.y && condition15.x && condition16.y && condition16.x;
        float2 value34 = condition14 ? transformed6 : condition17
            ? mul(float4(float3(sum47, sum48), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value35 = condition14 ? (!condition14 ? -1 : 0) : condition17 ? 1 : !condition14 ? -1 : 0;
        float value36;

        if (!(condition14 || condition17))
        {
            float3 transformed8 = mul(float4(float3(sum47, sum48), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio11 = transformed8.xy / transformed8.z;
            float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio11)))
            {
                value36 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio11) - 0.8) * 5.263158);

                value36 = 1.0 - max(factor6.y, factor6.x);
            }

            bool2 condition18 = ratio11 >= -1.0;
            bool2 condition19 = 1.0 >= ratio11;
            bool condition20 = condition18.y && condition18.x && condition19.y && condition19.x;

            value34 = condition20 ? mul(float4(float3(sum47, sum48), 1.0), g_afCascade3[2].textureMatrix).xy : value34;
            value35 = condition20 ? 2 : value35;
        }
        else
        {
            value36 = 1.0;
        }

        bool condition21 = value35 >= 0;
        float value37;

        if (condition21)
        {
            value37 = value36 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value34, 0.0, 0.0)).x;
        }
        else
        {
            value37 = 0.0;
        }

        float product31 = value33 * -1.0;
        float sum49 = product31 + input.texcoord0.x;
        float3 transformed10 = mul(float4(float3(sum49, sum48), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio12 = transformed10.xy / transformed10.z;
        bool2 condition22 = ratio12 >= -1.0;
        bool2 condition23 = 1.0 >= ratio12;
        bool condition24 = condition22.y && condition22.x && condition23.y && condition23.x;
        float2 transformed11 = mul(float4(float3(sum49, sum48), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum49, sum48), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio13 = transformed12.xy / transformed12.z;
        bool2 condition25 = ratio13 >= -1.0;
        bool2 condition26 = 1.0 >= ratio13;
        bool condition27 = condition25.y && condition25.x && condition26.y && condition26.x;
        float2 value38 = condition24 ? transformed11 : condition27
            ? mul(float4(float3(sum49, sum48), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value39 = condition24 ? (!condition24 ? -1 : 0) : condition27 ? 1 : !condition24 ? -1 : 0;
        float value40;

        if (!(condition24 || condition27))
        {
            float3 transformed13 = mul(float4(float3(sum49, sum48), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio14 = transformed13.xy / transformed13.z;
            float3 transformed14 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed14.xy / transformed14.z), normalize(ratio14)))
            {
                value40 = 1.0;
            }
            else
            {
                float2 factor7 = saturate((abs(ratio14) - 0.8) * 5.263158);

                value40 = 1.0 - max(factor7.y, factor7.x);
            }

            bool2 condition28 = ratio14 >= -1.0;
            bool2 condition29 = 1.0 >= ratio14;
            bool condition30 = condition28.y && condition28.x && condition29.y && condition29.x;

            value38 = condition30 ? mul(float4(float3(sum49, sum48), 1.0), g_afCascade3[2].textureMatrix).xy : value38;
            value39 = condition30 ? 2 : value39;
        }
        else
        {
            value40 = 1.0;
        }

        bool condition31 = value39 >= 0;
        float value41;

        if (condition31)
        {
            value41 = value40 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value38, 0.0, 0.0)).x;
        }
        else
        {
            value41 = 0.0;
        }

        float sum50 = product30 + input.texcoord0.x;
        float sum51 = value33 + input.texcoord0.z;
        float3 transformed15 = mul(float4(float3(sum50, sum48.x, sum51), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio15 = transformed15.xy / transformed15.z;
        bool2 condition32 = ratio15 >= -1.0;
        bool2 condition33 = 1.0 >= ratio15;
        bool condition34 = condition32.y && condition32.x && condition33.y && condition33.x;
        float2 transformed16 = mul(float4(float3(sum50, sum48.x, sum51), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum50, sum48.x, sum51), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio16 = transformed17.xy / transformed17.z;
        bool2 condition35 = ratio16 >= -1.0;
        bool2 condition36 = 1.0 >= ratio16;
        bool condition37 = condition35.y && condition35.x && condition36.y && condition36.x;
        float2 value42 = condition34 ? transformed16 : condition37
            ? mul(float4(float3(sum50, sum48.x, sum51), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value43 = condition34 ? (!condition34 ? -1 : 0) : condition37 ? 1 : !condition34 ? -1 : 0;
        float value44;

        if (!(condition34 || condition37))
        {
            float3 transformed18 = mul(float4(float3(sum50, sum48.x, sum51), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio17 = transformed18.xy / transformed18.z;
            float3 transformed19 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed19.xy / transformed19.z), normalize(ratio17)))
            {
                value44 = 1.0;
            }
            else
            {
                float2 factor8 = saturate((abs(ratio17) - 0.8) * 5.263158);

                value44 = 1.0 - max(factor8.y, factor8.x);
            }

            bool2 condition38 = ratio17 >= -1.0;
            bool2 condition39 = 1.0 >= ratio17;
            bool condition40 = condition38.y && condition38.x && condition39.y && condition39.x;

            value42 = condition40 ? mul(float4(float3(sum50, sum48.x, sum51), 1.0), g_afCascade3[2].textureMatrix).xy
                : value42;
            value43 = condition40 ? 2 : value43;
        }
        else
        {
            value44 = 1.0;
        }

        bool condition41 = value43 >= 0;
        float value45;

        if (condition41)
        {
            value45 = value44 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value42, 0.0, 0.0)).x;
        }
        else
        {
            value45 = 0.0;
        }

        float sum52 = product31 + input.texcoord0.z;
        float3 transformed20 = mul(float4(float3(sum50, sum48.x, sum52), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio18 = transformed20.xy / transformed20.z;
        bool2 condition42 = ratio18 >= -1.0;
        bool2 condition43 = 1.0 >= ratio18;
        bool condition44 = condition42.y && condition42.x && condition43.y && condition43.x;
        float2 transformed21 = mul(float4(float3(sum50, sum48.x, sum52), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum50, sum48.x, sum52), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio19 = transformed22.xy / transformed22.z;
        bool2 condition45 = ratio19 >= -1.0;
        bool2 condition46 = 1.0 >= ratio19;
        bool condition47 = condition45.y && condition45.x && condition46.y && condition46.x;
        float2 value46 = condition44 ? transformed21 : condition47
            ? mul(float4(float3(sum50, sum48.x, sum52), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value47 = condition44 ? (!condition44 ? -1 : 0) : condition47 ? 1 : !condition44 ? -1 : 0;
        float value48;

        if (!(condition44 || condition47))
        {
            float3 transformed23 = mul(float4(float3(sum50, sum48.x, sum52), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio20 = transformed23.xy / transformed23.z;
            float3 transformed24 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed24.xy / transformed24.z), normalize(ratio20)))
            {
                value48 = 1.0;
            }
            else
            {
                float2 factor9 = saturate((abs(ratio20) - 0.8) * 5.263158);

                value48 = 1.0 - max(factor9.y, factor9.x);
            }

            bool2 condition48 = ratio20 >= -1.0;
            bool2 condition49 = 1.0 >= ratio20;
            bool condition50 = condition48.y && condition48.x && condition49.y && condition49.x;

            value46 = condition50 ? mul(float4(float3(sum50, sum48.x, sum52), 1.0), g_afCascade3[2].textureMatrix).xy
                : value46;
            value47 = condition50 ? 2 : value47;
        }
        else
        {
            value48 = 1.0;
        }

        bool condition51 = value47 >= 0;
        float value49;

        if (condition51)
        {
            value49 = value48 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value46, 0.0, 0.0)).x;
        }
        else
        {
            value49 = 0.0;
        }

        float sum53 = (condition21 ? value37 : 0.0) - (condition31 ? value41 : 0.0);
        float sum54 = (condition41 ? value45 : 0.0) - (condition51 ? value49 : 0.0);
        float3 direction10 = normalize(float3(0.0 * sum54 - value33 * sum53, 0.0 * sum53 - sum54 * value33, value33
            * value33 + -0.0));
        float dotProduct14 = dot(direction10.xy, direction10.xy);

        value50 = direction10.xy;
        value51 = (dotProduct14 < 0.1 ? dotProduct14 : 1.0) * direction10.z;
    }
    else
    {
        if (!UseWave2)
        {
            value32 = 0.0;
        }

        value50 = 0.0;
        value51 = 0.0;
    }

    float factor10 = saturate(product19 + 0.0);
    float power = pow(1.0 - factor10 * 0.7, 0.75);
    float sum71, sum33, value14, value15, dotProduct12, dotProduct13, sum31, sum30;
    float2 sum41, sum42;
    float3 direction8, direction9;

    if (UseWave2)
    {
        float value3 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));

        sum30 = product20 * (0.0 - dotProduct9 * value3) + direction2.z;
        sum31 = product20 * (0.0 - dotProduct8 * value3) + direction2.x;
        sum71 = product20 * (1.0 - direction.z * value3) + direction2.y;

        if (UseFlowmap)
        {
            float2 product22 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value13 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum32 = value13 + float2(0.5, -0.5);
            float2 product23 = -product22 * frac(sum32.x);
            float2 product24 = value13 * -product22;

            sum33 = abs(sum32.y) * 2.0;

            float sum39 = dot(product23.yx, g_textureRotation.zw) + sum34;
            float sum40 = dot(product23.yx, float2(product25, g_textureRotation.z)) + sum35;

            sum41 = tex2D(g_normalSampler21Sampler, float2(sum39, sum40)).yw * 2.0 - 1.0;
            value15 = sqrt(1.0 - dot(sum41.yx, sum41.yx));
            sum42 = tex2D(g_normalSampler22Sampler, float2(sum39, sum40)).yw * 2.0 - 1.0;
            sum34 += dot(product24.yx, g_textureRotation.zw);
            sum35 += dot(product24.yx, float2(product25, g_textureRotation.z));
        }

        float2 sum36 = tex2D(g_normalSampler21Sampler, float2(sum34, sum35)).yw * 2.0 - 1.0;
        float sum37 = 1.0 - dot(sum36.yx, sum36.yx);
        float2 sum38 = tex2D(g_normalSampler22Sampler, float2(sum34, sum35)).yw * 2.0 - 1.0;

        direction9 = normalize(float3(lerp(sum36.yx, sum38.yx, factor2),
            lerp(sqrt(sum37), sqrt(1.0 - dot(sum38.yx, sum38.yx)), factor2)));

        if (!UseFlowmap)
        {
            dotProduct12 = dot(float2(g_textureRotation.z, product25), direction9.xy);
            dotProduct13 = dot(g_textureRotation.wz, direction9.xy);
            value14 = rsqrt(dot(float3(dotProduct12, direction9.z, dotProduct13),
                float3(dotProduct12, direction9.z, dotProduct13)));
        }
    }
    else
    {
        direction8 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value7.z, dot(g_textureRotation.yx, value7.xy))), product13), direction5,
            product14), float3(0.0, 1.0, 0.0), product15), float3(0.0, 1.0, 0.0), product20));
    }

    float ratio4;
    float2 ratio3, sum46;

    if (UseWave2)
    {
        float value16, value17;
        float3 blended;

        if (UseFlowmap)
        {
            blended = lerp(direction9,
                normalize(float3(lerp(sum41.yx, sum42.yx, factor2),
                lerp(value15, sqrt(1.0 - dot(sum42.yx, sum42.yx)), factor2))), sum33);
            dotProduct12 = dot(float2(g_textureRotation.z, product25), blended.xy);
            dotProduct13 = dot(g_textureRotation.wz, blended.xy);
            value17 = rsqrt(dot(float3(dotProduct12, blended.z, dotProduct13),
                float3(dotProduct12, blended.z, dotProduct13)));
            value16 = blended.z;
        }
        else
        {
            value16 = direction9.z;
        }

        float2 value18;

        if (UseFlowmap)
        {
            value18 = normalize(float3(dotProduct12, blended.z, dotProduct13)).xz;
        }
        else
        {
            value18 = normalize(float3(dotProduct12, direction9.z, dotProduct13)).zx;
        }

        float value20;

        if (UseFlowmap)
        {
            value20 = -dotProduct12 * value17;
        }
        else
        {
            value20 = -dotProduct13 * value14;
        }

        float value21;

        if (UseFlowmap)
        {
            value21 = -dotProduct13 * value17;
        }
        else
        {
            value21 = -dotProduct12 * value14;
        }

        float value22;

        if (UseFlowmap)
        {
            value22 = -blended.z * value17;
        }
        else
        {
            value22 = -direction9.z * value14;
        }

        float sum43 = product29 * (value20 + 0.0) + value18.x;
        float sum44 = product29 * (value22 + 1.0) + normalize(float3(dotProduct12, value16, dotProduct13)).y;
        float sum45 = product29 * (value21 + 0.0) + value18.y;
        float value23;

        if (UseFlowmap)
        {
            value23 = sum43;
        }
        else
        {
            value23 = sum45;
        }

        float value24;

        if (UseFlowmap)
        {
            value24 = sum45;
        }
        else
        {
            value24 = sum43;
        }

        float2 value25;

        if (UseFlowmap)
        {
            value25 = normalize(float3(sum43, sum44, sum45)).xz;
        }
        else
        {
            value25 = normalize(float3(sum45, sum44, sum43)).xz;
        }

        ratio4 = normalize(float3(value23, sum44, value24)).y / max(g_scaleParameters2.w, 0.00001);
        ratio3 = value25 / 1.0;

        if (UseAmplitudes)
        {
            sum46 = flowMap1Sample1.y * (ratio3 + -0.0) + 0.0;
        }
    }

    if (FoamEnabled)
    {
        float2 sum58 = input.texcoord0.xz * g_foamContrastScale.y + g_foamScrollAndFlowParameters.xy * g_time.x;
        float2 factor14 = saturate((abs(mul(float4(input.texcoord0, 1.0), worldToPlane).xz) - 0.5) * -19.999996);
        float2 product36 = factor14 * factor14 * (3.0 - factor14 * 2.0);
        float product37 = product36.y * product36.x;
        float value55;

        if (!condition6)
        {
            float3 transformed27 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio22 = transformed27.xy / transformed27.z;
            float3 transformed28 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed28.xy / transformed28.z), normalize(ratio22)))
            {
                value55 = 1.0;
            }
            else
            {
                float2 factor15 = saturate((abs(ratio22) - 0.8) * 5.263158);

                value55 = 1.0 - max(factor15.y, factor15.x);
            }

            bool2 condition52 = ratio22 >= -1.0;
            bool2 condition53 = 1.0 >= ratio22;
            bool condition54 = condition53.y && condition53.x && condition52.y && condition52.x;

            value26 = condition54 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value26;
            value27 = condition54 ? 2 : value27;
        }
        else
        {
            value55 = 1.0;
        }

        bool condition55 = value27 >= 0;
        float value56;

        if (condition55)
        {
            value56 = value55 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value26, 0.0, 0.0)).y;
        }
        else
        {
            value56 = 0.0;
        }

        float value57 = condition55 ? value56 : 0.0;
        float factor16 = saturate(vectorLength1 * (1.0 / (g_softDepth + 0.3)));
        float product38 = factor16 * factor16 * (3.0 - factor16 * 2.0);
        float product40 = product39 * product38;
        float factor12, value53, value54, sum60, factor13;
        float2 product35;

        if (UseAmplitudes || UseFlowmap)
        {
            factor12 = saturate((sum1.x + product6.x) / sum.x);
            factor13 = saturate((product6.y - sum1.y * 1.0) / sum.y);

            if (UseFlowmap)
            {
                product35 = (tex2D(g_flowMapDirectionsSampler, float2(factor12, factor13)).yw * 2.0 - 1.0)
                    * g_foamScrollAndFlowParameters.w;
                value53 = frac(g_foamScrollAndFlowParameters.z * g_time.x);

                float2 sum59 = value53 + float2(0.5, -0.5);

                value54 = frac(sum59.x);
                sum60 = abs(sum59.y) * 2.0;
            }
        }

        float flowMap1W;

        if (!UseAmplitudes)
        {
            flowMap1W = -1.0;
        }
        else
        {
            flowMap1W = tex2D(g_flowMapAmplitudesSampler, float2(factor12, factor13)).w;
        }

        float coastFoamMapW;

        if (UseFlowmap)
        {
            coastFoamMapW = lerp(tex2D(coastFoamSampler, sum58 - product35.yx * value53).w,
                tex2D(coastFoamSampler, sum58 - product35.yx * value54).w, sum60);
        }
        else
        {
            coastFoamMapW = tex2D(coastFoamSampler, sum58).w;
        }

        float sum61 = coastFoamMapW + flowMap1W;

        if (UseAmplitudes)
        {
            sum61 -= 1.0;
        }

        product42 += saturate(product37 * saturate(sum61 * g_foamContrastScale.x) * product38 + value57 * product40);
    }

    float2 ratio23;

    if (Quality == 0)
    {
        ratio23 = vectorLength1 * g_DRRParams.xy * float2(6.0, 18.0) / length(ratio21 - g_cameraPos.xyz);
    }

    float sum65 = 1.0 - ((0.01 < product42 ? 1.0 : 0.0) * (0.1 - power * 0.75) + power * 0.75);
    float product43 = sum65 * sum65;
    float product44 = product43 * product43;
    float product45 = product44 * product44;
    float product46 = product44 * 0.5;
    float sum66 = 1.0 - product44 * 0.5;
    float blended1 = lerp(factor10, 1.0, saturate(product42 * 50.0));
    float sum68 = blended1 * 2.0;
    float value65;

    if (FoamEnabled)
    {
        value65 = -product42;
    }
    else
    {
        value65 = -product39 * foamParticlesY;
    }

    float sum69 = value65 + 1.0;
    float product47 = sum69 * sum69;
    float value73;

    if (UseWave2)
    {
        value73 = normalize(float3(sum31, sum71, sum30)).y;
    }
    else
    {
        value73 = direction8.y;
    }

    float2 value72;

    if (UseWave2)
    {
        value72 = normalize(float3(sum31, sum71, sum30)).xz;
    }
    else
    {
        value72 = direction8.zx;
    }

    float ratio26 = value73 / max(g_scaleParameters.w, 0.00001);
    float2 ratio25 = value72 / 1.0;
    float4 outlandTintMapSample;

    if (UseOutlandTintMap)
    {
        outlandTintMapSample = tex2D(g_outlandTintMapSampler, (input.texcoord0.xz + abs(g_outlandCorners.xy))
            / (g_outlandCorners.zw - g_outlandCorners.xy));
    }

    float3 value75, product53;

    if (UseAmplitudes)
    {
        float sum73 = flowMap1Sample.x * (ratio26 - 1.0) + 1.0;
        float2 sum72 = flowMap1Sample.x * (ratio25 + -0.0) + 0.0;
        float3 value74;

        if (UseWave2)
        {
            value74 = normalize(float3(sum72.x, sum73, sum72.y));
        }
        else
        {
            value74 = normalize(float3(sum72.y, sum73, sum72.x));
        }

        product53 = flowMap1Sample.x * value74;

        if (UseWave2)
        {
            value75 = product53 + normalize(float3(sum46.x, flowMap1Sample1.y * (ratio4 - 1.0) + 1.0, sum46.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value75 = normalize(float3(ratio25.x, ratio26, ratio25.y)) + normalize(float3(ratio3.x, ratio4, ratio3.y));
    }

    float2 sum75, sum74;
    float3 direction12;

    if (UseWave2)
    {
        direction12 = normalize(value75 + float3(0.0, 0.00001, 0.0));
        sum75 = direction12.xz + value50;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product53 = normalize(float3(ratio25.y, ratio26, ratio25.x));
        }

        sum74 = product53.xz + value50 * value32 + 0.0;
    }

    float3 value76;

    if (UseWave2)
    {
        value76 = normalize(float3(sum75.x, direction12.y + value51, sum75.y));
    }
    else
    {
        value76 = normalize(float3(sum74.x, product53.y + value51 * value32 + 0.00001, sum74.y));
    }

    float dotProduct17 = dot(-g_sunLight.m_dir, value76);
    float3 product54 = underWaterSample.y * (saturate((dotProduct17 + 0.3) * 0.7692308) * product34);
    float sum76 = max(dot(g_sh9[0].wyz, value76) + g_sh9[0].x, 0.0001) * value76.y + product54.x;
    float sum77 = max(dot(g_sh9[1].wyz, value76) + g_sh9[1].x, 0.0001) * value76.y + product54.y;
    float sum78 = max(dot(g_sh9[2].wyz, value76) + g_sh9[2].x, 0.0001) * value76.y + product54.z;
    float dotProduct18 = dot(direction6, value76);
    float sum79 = 1.0 - abs(dotProduct18);
    float product55 = sum79 * sum79;
    float2 sum80 = ratio21.xz - value76.xz * g_DRRParams.xy * 0.25 * value60;
    float3 transformed30 = mul(float4(float3(sum80.x, -0.0 * value60 + ratio21.y, sum80.y), 1.0),
        g_jitteredViewProjMat).xyw;
    float2 value77 = min(value61,
        max(saturate(transformed30.xy / transformed30.z * float2(0.5, -0.5) + 0.5) * g_DRRParams.xy, 0.0));
    float4 transformed31 = mul(float4(float3(value77 / g_DRRParams.xy - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value77, 0.0, 0.0)).x)), 1.0), g_worldReconstructionMat);
    float3 ratio27 = transformed31.xyz / transformed31.w;

    if (input.texcoord0.y < ratio27.y)
    {
        value77 = product;
        ratio27 = ratio21;
    }

    float factor19 = saturate(dotProduct17);
    float factor20 = saturate(dot(value76, direction11));
    float sum87 = (factor20 * product45 - factor20) * factor20 + 1.0;
    float ratio30 = product45 / (sum87 * sum87 * 3.1415925);
    float sum88 = (abs(dotProduct18) * sum66 + product46) * (factor19 * sum66 + product46) + 1.1755e-38;
    float2 ratio31 = sqrt(max(value64, 1.0)) * (value76.x * g_viewMat[0].xz + value76.z * g_viewMat[2].xz) * 10.0
        / transformed29;
    float2 value82 = min(value61, max(input.sv_position0.xy * g_screen.zw + ratio31, 0.0));
    float4 transformed34 = mul(float4(float3(value82 - g_TAAParams.xy, 1.0
        / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value82) * g_DRRParams.xy, 0.0, 0.0)).x)), 1.0),
        g_worldReconstructionMat);
    float3 reflectionMapXyz;

    if (length(g_cameraPos.xyz - transformed34.xyz / transformed34.w) < vectorLength2)
    {
        float2 value83 = min(value61, max(product - ratio31 * 0.5, 0.0));
        float4 transformed35 = mul(float4(float3(value83 - g_TAAParams.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(saturate(value83) * g_DRRParams.xy, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat);

        if (length(g_cameraPos.xyz - transformed35.xyz / transformed35.w) < vectorLength2)
        {
            reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(product, 0.0, sum68)).xyz;
        }
        else
        {
            reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(value83, 0.0, sum68)).xyz;
        }
    }
    else
    {
        reflectionMapXyz = tex2Dlod(reflectionMapLINEARSampler, float4(value82, 0.0, sum68)).xyz;
    }

    float3 product61 = underWaterSample.y
        * min(max(product34 * (factor19 * (0.25 / sum88 * ratio30 * sum67)), 0.0), 200000.0);

    if (Quality != 0)
    {
        if (!(input.texcoord0.y < ratio27.y))
        {
            product = value77;
            ratio21 = ratio27;
        }

        value77 = product;
        ratio27 = ratio21;
    }

    float4 bbCopy2Sample = tex2Dlod(bbCopy2LINEARSampler, float4(value77, 0.0, 0.0));
    float value79 = max(bbCopy2Sample.w, 0.00001);
    float ratio28 = bbCopy2Sample.x / value79;
    float4 factor18 = saturate((ratio27.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value81 = max(factor18.yw, factor18.xz);
    float sum84 = ratio27.y - g_cameraPos.y;
    float2 sum83 = ratio27.xz - g_cameraPos.xz;
    float dotProduct20 = dot(float3(sum83.x, sum84, sum83.y), float3(sum83.x, sum84, sum83.y));
    float product56 = (0.001 < abs(sum84) ? sum84 : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio29 = (1.0 - exp2(-product56)) * g_fogParamsView.x / product56;
    float product57 = dotProduct20 * rsqrt(dotProduct20);
    float3 product58 = pow(saturate(dot(normalize(float3(sum83.x, sum84, sum83.y)), -g_sunLight.m_dir)), value62)
        * g_fogParams.m_scatterColorSunExp.xyz;
    float product59 = max(product57 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio29;
    float sum86 = ratio27.y - input.texcoord0.y;
    float2 sum85 = ratio27.xz - input.texcoord0.xz;
    float4 underWaterParticlesSample = tex2Dlod(g_underWaterParticlesSampler, float4(value77, 0.0, 0.0));
    float product60 = (normalize(float3(sum85.x, sum86, sum85.y)).y - 1.0) * g_fogColorAndInvDepth.w;
    float value84 = condition56 ? max(value81.y, value81.x)
        * saturate((g_fogParams.m_scatterStartEnabled.z - ratio27.y * 0.001) * g_fogParams.m_scatterStartEnabled.w)
        : 0.0;
    float blended3 = lerp(1.0
        - min(exp2(-(ratio29 * max(product57 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0))), 1.0), 1.0,
        value84);
    float3 product62 = (g_fogParams.m_colorEdgeFog.xyz * blended3
        + lerp(1.0 - min(exp2(-product59), 1.0), 1.0, value84) * product58) * g_fogParams.m_scatterStartEnabled.y;
    float sum89 = 1.0 - blended3 * g_fogParams.m_scatterStartEnabled.y;

    if (condition57)
    {
        float value86 = float(g_volumetricFogParams.fogTextureDepth);
        float product63 = log2(length(float3(sum83.x, sum84, sum83.y)) / g_volumetricFogParams.fogDistance * value86
            / g_volumetricFogParams.curveCConst + 1.0) * g_volumetricFogParams.curvePConst;
        float2 value85;
        float3 transformed36;

        if (Quality != 0)
        {
            transformed36 = mul(float4(ratio21, 1.0), g_jitteredViewProjMat).xyw;
        }
        else
        {
            float3 transformed37 = mul(float4(ratio27, 1.0), g_jitteredViewProjMat).xyw;

            value85 = transformed37.xy / transformed37.z;
        }

        if (Quality != 0)
        {
            value85 = transformed36.xy / transformed36.z;
        }

        float4 volumetricFogTextureSample1 = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
            float3(saturate(value85 * float2(0.5, -0.5) + 0.5), saturate(product63 * 1.0000002 / value86)), 0.0);

        product62 = product62 * volumetricFogTextureSample1.w + volumetricFogTextureSample1.xyz;
        sum89 *= volumetricFogTextureSample1.w;
    }

    float3 value87 = condition58 ? product62 * g_localFogForwardParams.w + g_localFogForwardParams.xyz : product62;
    float value88 = condition58 ? sum89 * g_localFogForwardParams.w : sum89;
    bool condition59 = value88 >= 0.01;
    float sum91 = input.texcoord0.y - ratio27.y;
    float3 power1 = pow(tex2Dlod(g_rampSampler,
        float4(float2(saturate((length(float3(sum85.x, sum86, sum85.y)) + sum91) / g_rampDepth), 0.5), 0.0, 0.0)).xyz,
        2.2);
    float2 sum90 = input.texcoord0.xz - ratio27.xz;
    float vectorLength3 = length(float3(sum90.x, sum91, sum90.y));
    float value89 = min(vectorLength3, 1.0);
    float sum92 = value89 * value89 * (3.0 - value89 * 2.0)
        * (g_underWater.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, value77, 0.0).x * 12.566371 - 1.0) + 1.0;
    float product64 = vectorLength3 * product60 * 1.442695;
    float3 product65 = (exp2(product64) - 1.0) / product60 * sum63 * product41 * g_fogColorAndInvDepth.xyz
        * g_fogColorAndInvDepth.w;
    float sum93 = lerp(sum92 * (condition59 ? (ratio28 - value87.x) / value88 : ratio28) * power1.x, sum76
        * underWaterParticlesSample.x, underWaterParticlesSample.w) * value59 + product65.x;
    float value80;
    float4 bbCopy2Sample1, bbCopy2Sample2;

    if (Quality == 0)
    {
        float2 sum81 = value77 - input.sv_position0.xy * g_screen.zw;
        float dotProduct19 = dot(sum81, sum81);
        float4 value78 = min(value61.xyxy,
            max(ratio23.xxyy * (dotProduct19 == 0.0 ? 0.0 : normalize(sum81).xyxy) * g_screen.zwzw + value77.xyxy,
            0.0));
        float4 sum82 = value78 / g_DRRParams.xyxy - g_TAAParams.xyxy;
        float2 transformed32 = mul(float4(float3(sum82.xy, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value78.xy, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat).yw;
        float2 transformed33 = mul(float4(float3(sum82.zw, 1.0
            / abs(tex2Dlod(g_hierarchicalZMapSampler, float4(value78.zw, 0.0, 0.0)).x)), 1.0),
            g_worldReconstructionMat).yw;

        bbCopy2Sample1 = tex2Dlod(bbCopy2LINEARSampler,
            float4(input.texcoord0.y < transformed32.x / transformed32.y ? value77 : value78.xy, 0.0, 0.0));
        bbCopy2Sample2 = tex2Dlod(bbCopy2LINEARSampler,
            float4(input.texcoord0.y < transformed33.x / transformed33.y ? value77 : value78.zw, 0.0, 0.0));
        value79 = max(bbCopy2Sample1.w, 0.00001);
        value80 = max(bbCopy2Sample2.w, 0.00001);
    }
    else
    {
        value80 = value79;
    }

    float bbCopy2Y;

    if (Quality == 0)
    {
        bbCopy2Y = bbCopy2Sample1.y;
    }
    else
    {
        bbCopy2Y = bbCopy2Sample.y;
    }

    float ratio32 = bbCopy2Y / value79;
    float bbCopy2Z;

    if (Quality == 0)
    {
        bbCopy2Z = bbCopy2Sample2.z;
    }
    else
    {
        bbCopy2Z = bbCopy2Sample.z;
    }

    float ratio33 = bbCopy2Z / value80;
    float sum94 = lerp(sum92 * (condition59 ? (ratio32 - value87.y) / value88 : ratio32) * power1.y, sum77
        * underWaterParticlesSample.y, underWaterParticlesSample.w) * value59 + product65.y;
    float sum95 = lerp(sum92 * (condition59 ? (ratio33 - value87.z) / value88 : ratio33) * power1.z, sum78
        * underWaterParticlesSample.z, underWaterParticlesSample.w) * value59 + product65.z;
    float3 sum96 = product61
        + lerp(float3(sum93, sum94, sum95), reflectionMapXyz, (sum79 * (product55 * product55) * 0.98 + 0.02)
        * (product47 * product47));
    float value90 = min(max(lerp(sum93, lerp(sum96.x, product61.x + sum76, product42), product32) * value71
        + value70.x, 0.0), 100.0);
    float value91 = min(max(lerp(sum94, lerp(sum96.y, product61.y + sum77, product42), product32) * value71
        + value70.y, 0.0), 100.0);
    float value92 = min(max(lerp(sum95, lerp(sum96.z, product61.z + sum78, product42), product32) * value71
        + value70.z, 0.0), 100.0);

    if (UseOutlandTintMap)
    {
        output.sv_target0 = float4(lerp(float3(value90, value91, value92), outlandTintMapSample.xyz,
            outlandTintMapSample.w), 0.0);
    }
    else
    {
        output.sv_target0 = float4(value90, value91, value92, min(0.0, 100.0));
    }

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
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = REPLACE;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 15;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_foamEnabled, g_quality, g_useAmplitudes, g_useFlowmap, g_useOutlandTintMap, g_useWave2);
    }
}

