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
int waterID;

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
selection bool g_useWave2 = false : [true, false];
selection bool g_useFlowmap = false : [true, false];
selection bool g_useAmplitudes = false : [true, false];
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

sampler g_waveHeightTextureSampler1Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture1;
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

sampler g_waveHeightTextureSampler2Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture2;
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

sampler g_waveHeightTextureSampler21Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture21;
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

sampler g_waveHeightTextureSampler22Sampler = sampler_state
{
    Texture = g_waveHeightMapTexture22;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
    float4 sv_target2 : SV_Target2;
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool UseAmplitudes, uniform bool UseFlowmap, uniform bool UseWave2)
{
    PS_OUTPUT output;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product = ratio.y * ratio.x;
    float product9 = g_textureRotation.y * -1.0;
    float2 product10 = g_scrollParameters.xy * g_time.x;
    float dotProduct6 = dot(input.texcoord0.xz, g_textureRotation.xy);
    float dotProduct7 = dot(input.texcoord0.xz, float2(product9, g_textureRotation.x));
    float sum4 = dotProduct6 * product + product10.x;
    float sum5 = dotProduct7 * product + product10.y;
    float factor1 = saturate(animationInterpolator);
    float product15 = g_scaleParameters.z * g_scaleParameters.x * 0.00390625;
    float value8 = max(log2(0.31622776 / abs(product15)), 0.0);
    float3 sum34 = g_cameraPos.xyz - input.texcoord0;
    float3 gradientX2 = ddx(input.texcoord0);
    float3 gradientY2 = ddy(input.texcoord0);
    float factor3 = saturate(dot(normalize(gradientX2.yzx * gradientY2.zxy - gradientX2.zxy * gradientY2.yzx),
        normalize(sum34)));
    float product16 = product15 * product15;
    float value11 = max(g_projMat[0].x, g_projMat[1].y);
    float value12 = max(g_screen.y, g_screen.x);
    float ratio2 = dot((1.0 / value11).xx, length(input.texcoord0 - g_cameraPos.xyz).xx) / value12;
    float product17 = ratio2 * ratio2;
    float value13 = min(log2(max(sqrt(product17 / (factor3 * product16)), 1.0)) * 0.25, 1.0);
    float product18 = value13 * value13;
    float3 transformed = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].cullMatrix).xyw;
    float2 ratio6 = transformed.xy / transformed.z;
    bool2 condition = ratio6 >= -1.0;
    bool2 condition1 = 1.0 >= ratio6;
    bool condition2 = condition1.y && condition1.x && condition.y && condition.x;
    float2 transformed1 = mul(float4(input.texcoord0, 1.0), g_afCascade3[0].textureMatrix).xy;
    float3 transformed2 = mul(float4(input.texcoord0, 1.0), g_afCascade3[1].cullMatrix).xyw;
    float2 ratio7 = transformed2.xy / transformed2.z;
    bool2 condition3 = ratio7 >= -1.0;
    bool2 condition4 = 1.0 >= ratio7;
    bool condition5 = condition3.y && condition3.x && condition4.y && condition4.x;
    float2 value30 = condition2 ? transformed1 : condition5
        ? mul(float4(input.texcoord0, 1.0), g_afCascade3[1].textureMatrix).xy : transformed1;
    int value31 = condition2 ? (!condition2 ? -1 : 0) : condition5 ? 1 : !condition2 ? -1 : 0;
    float value32;

    if (!(condition2 || condition5))
    {
        float3 transformed3 = mul(float4(input.texcoord0, 1.0), g_afCascade3[2].cullMatrix).xyw;
        float2 ratio8 = transformed3.xy / transformed3.z;
        float3 transformed4 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

        if (0.0 < dot(normalize(transformed4.xy / transformed4.z), normalize(ratio8)))
        {
            value32 = 1.0;
        }
        else
        {
            float2 factor5 = saturate((abs(ratio8) - 0.8) * 5.263158);

            value32 = 1.0 - max(factor5.y, factor5.x);
        }

        bool2 condition6 = ratio8 >= -1.0;
        bool2 condition7 = 1.0 >= ratio8;
        bool condition8 = condition7.y && condition7.x && condition6.y && condition6.x;

        value30 = condition8 ? mul(float4(input.texcoord0, 1.0), g_afCascade3[2].textureMatrix).xy : value30;
        value31 = condition8 ? 2 : value31;
    }
    else
    {
        value32 = 1.0;
    }

    bool condition9 = value31 >= 0;
    float value33;

    if (condition9)
    {
        value33 = value32 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value30, 0.0, 0.0)).x;
    }
    else
    {
        value33 = 0.0;
    }

    float value34 = condition9 ? value33 : 0.0;
    bool condition10 = abs(value34) < 0.00001;

    output.sv_target1.w = 0.0;
    output.sv_target2 = float(waterID) * 0.003921569;

    float product12, product13, product14, value35;
    float2 sum14, sum13;

    if (!UseWave2)
    {
        float2 product1 = product * float2(0.5, 0.4);
        float2 product2 = product * input.texcoord0.xz;
        float4 product3 = product2.xyxy * float4(256.0, 256.0, 128.0, 128.0);
        float4 gradientX = ddx(product3);
        float4 gradientY = ddy(product3);
        float dotProduct = dot(gradientX.zw, gradientX.zw);
        float2 product4 = product2 * 102.4;
        float2 gradientX1 = ddx(product4);
        float2 gradientY1 = ddy(product4);
        float dotProduct1 = dot(gradientX1, gradientX1);

        sum13 = dotProduct6 * product1 + product10.x;
        sum14 = dotProduct7 * product1 + product10.y;
        product12 = log2(min(max(max(dot(gradientY.xy, gradientY.xy), dot(gradientX.xy, gradientX.xy)), 1.0), 65536.0))
            * 0.055555556;
        product13 = (log2(min(max(max(dotProduct, dot(gradientY.zw, gradientY.zw)), 1.0), 65536.0)) * 0.5 + 1.0)
            * 0.11111111;
        product14 = (log2(min(max(max(dot(gradientY1, gradientY1), dotProduct1), 1.0), 65536.0)) * 0.5 + 2.0)
            * 0.11111111;

        if (condition10)
        {
            value35 = 0.0;
        }
        else
        {
            value35 = 1.0;
        }
    }

    float sum3, sum6, sum12, value5, value7, sum32, sum33, sum7, sum11;
    float2 sum, sum1, product5, sum18, sum23, sum25, sum26, sum30, sum31, sum19, sum24;
    float3 direction4;
    float4 flowMap1Sample, waveHeightMapTexture1Sample, waveHeightMapTexture1Sample1;

    if (UseAmplitudes || UseFlowmap)
    {
        sum = g_spaceBounds.zw - g_spaceBounds.xy;
        sum1 = input.texcoord0.xz - (g_spaceBounds.xy + g_spaceBounds.zw) * 0.5;
        product5 = sum * 0.5;

        float2 factor = saturate((g_flowMapParameters.xy * sum1 + product5) / sum);

        if (UseAmplitudes)
        {
            flowMap1Sample = tex2D(g_flowMapAmplitudesSampler, factor);
        }

        if (UseFlowmap)
        {
            float2 product6 = (tex2D(g_flowMapDirectionsSampler, factor).yw * 2.0 - 1.0) * g_flowMapParameters.w;
            float value = frac(g_flowMapParameters.z * g_time.x);
            float2 sum2 = value + float2(0.5, -0.5);
            float2 product7 = frac(sum2.x) * -product6;
            float2 product8 = value * -product6;

            sum3 = abs(sum2.y) * 2.0;

            float dotProduct2 = dot(product7.yx, g_textureRotation.xy);
            float dotProduct3 = dot(product7.yx, float2(product9, g_textureRotation.x));
            float dotProduct4 = dot(product8.yx, g_textureRotation.xy);
            float dotProduct5 = dot(product8.yx, float2(product9, g_textureRotation.x));

            sum6 = dotProduct4 + sum4;
            sum7 = dotProduct5 + sum5;
            sum11 = dotProduct2 + sum4;
            sum12 = dotProduct3 + sum5;

            if (!UseWave2)
            {
                sum18 = dotProduct4 * float2(0.5, 0.4) + sum13;
                sum19 = dotProduct5 * float2(0.5, 0.4) + sum14;
                sum23 = dotProduct2 * float2(0.5, 0.4) + sum13;
                sum24 = dotProduct3 * float2(0.5, 0.4) + sum14;
                sum25 = tex2D(g_normalSampler1Sampler, float2(sum23.x, sum24.x)).yw * 2.0 - 1.0;
                value5 = sqrt(1.0 - dot(sum25.yx, sum25.yx));
                sum26 = tex2D(g_normalSampler2Sampler, float2(sum23.x, sum24.x)).yw * 2.0 - 1.0;

                float2 sum27 = tex2D(g_normalSampler1Sampler, float2(sum18.y, sum19.y)).yw * 2.0 - 1.0;
                float sum28 = 1.0 - dot(sum27.yx, sum27.yx);
                float2 sum29 = tex2D(g_normalSampler2Sampler, float2(sum18.y, sum19.y)).yw * 2.0 - 1.0;

                direction4 = normalize(float3(lerp(sum27.yx, sum29.yx, factor1),
                    lerp(sqrt(sum28), sqrt(1.0 - dot(sum29.yx, sum29.yx)), factor1)));
                sum30 = tex2D(g_normalSampler1Sampler, float2(sum23.y, sum24.y)).yw * 2.0 - 1.0;
                value7 = sqrt(1.0 - dot(sum30.yx, sum30.yx));
                sum31 = tex2D(g_normalSampler2Sampler, float2(sum23.y, sum24.y)).yw * 2.0 - 1.0;
                waveHeightMapTexture1Sample = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                    float4(float2(sum23.x, sum24.x), 0.0, value8));
                sum32 = tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum18.y, sum19.y), 0.0, value8)).w
                    * 2.0 - 1.0;
                sum33 = tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum18.y, sum19.y), 0.0, value8)).w
                    * 2.0 - 1.0;
                waveHeightMapTexture1Sample1 = tex2Dlod(g_waveHeightTextureSampler1Sampler,
                    float4(float2(sum23.y, sum24.y), 0.0, value8));
            }
        }
    }

    if (!UseFlowmap && !UseWave2)
    {
        sum11 = sum13.x;
        sum6 = sum13.x;
        sum12 = sum14.x;
        sum7 = sum14.x;
    }

    float dotProduct10, blended, blended2, value9;
    float3 direction1, value6, direction5;

    if (UseFlowmap || !UseWave2)
    {
        float2 sum15 = tex2D(g_normalSampler1Sampler, float2(sum11, sum12)).yw * 2.0 - 1.0;
        float sum16 = 1.0 - dot(sum15.yx, sum15.yx);
        float2 sum17 = tex2D(g_normalSampler2Sampler, float2(sum11, sum12)).yw * 2.0 - 1.0;

        direction1 = normalize(float3(lerp(sum15.yx, sum17.yx, factor1),
            lerp(sqrt(sum16), sqrt(1.0 - dot(sum17.yx, sum17.yx)), factor1)));

        if (!UseFlowmap)
        {
            sum11 = sum13.y;
            sum12 = sum14.y;
        }

        blended = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum11, sum12), 0.0, value8)).w * 2.0
            - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum11, sum12), 0.0, value8)).w * 2.0
            - 1.0, animationInterpolator);
        blended2 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum6, sum7), 0.0, value8)).w * 2.0
            - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum6, sum7), 0.0, value8)).w * 2.0 - 1.0,
            animationInterpolator);

        if (!UseWave2)
        {
            float value3;

            if (UseFlowmap)
            {
                value3 = sum18.x;
            }
            else
            {
                value3 = sum13.y;
            }

            float value4;

            if (UseFlowmap)
            {
                value4 = sum19.x;
            }
            else
            {
                value4 = sum14.y;
            }

            float2 sum20 = tex2D(g_normalSampler1Sampler, float2(value3, value4)).yw * 2.0 - 1.0;
            float sum21 = 1.0 - dot(sum20.yx, sum20.yx);
            float2 sum22 = tex2D(g_normalSampler2Sampler, float2(value3, value4)).yw * 2.0 - 1.0;
            float3 direction3 = normalize(float3(lerp(sum20.yx, sum22.yx, factor1),
                lerp(sqrt(sum21), sqrt(1.0 - dot(sum22.yx, sum22.yx)), factor1)));

            if (UseFlowmap)
            {
                value6 = lerp(direction3,
                    normalize(float3(lerp(sum25.yx, sum26.yx, factor1),
                    lerp(value5, sqrt(1.0 - dot(sum26.yx, sum26.yx)), factor1))), sum3);
            }
            else
            {
                value6 = direction1;
            }

            dotProduct10 = dot(float2(g_textureRotation.x, product9), value6.xy);

            if (UseFlowmap)
            {
                direction3 = lerp(direction4,
                    normalize(float3(lerp(sum30.yx, sum31.yx, factor1),
                    lerp(value7, sqrt(1.0 - dot(sum31.yx, sum31.yx)), factor1))), sum3);
            }

            direction5 = normalize(float3(dot(float2(g_textureRotation.x, product9), direction3.xy), direction3.z,
                dot(g_textureRotation.yx, direction3.xy)));

            if (UseFlowmap)
            {
                value9 = lerp(lerp(sum32, sum33, animationInterpolator),
                    lerp(waveHeightMapTexture1Sample1.w * 2.0 - 1.0,
                    tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum23.y, sum24.y), 0.0, value8)).w * 2.0
                    - 1.0, animationInterpolator), sum3);
            }
            else
            {
                value9 = blended;
            }

            if (UseFlowmap)
            {
                sum4 = sum18.x;
                sum5 = sum19.x;
            }
        }
    }

    float blended1;

    if (!UseFlowmap || !UseWave2)
    {
        blended1 = lerp(tex2Dlod(g_waveHeightTextureSampler1Sampler, float4(float2(sum4, sum5), 0.0, value8)).w * 2.0
            - 1.0, tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum4, sum5), 0.0, value8)).w * 2.0 - 1.0,
            animationInterpolator);
    }

    float value1;

    if (UseAmplitudes)
    {
        value1 = flowMap1Sample.x * g_scaleParameters.w;
    }
    else
    {
        value1 = g_scaleParameters.w;
    }

    if (!UseFlowmap)
    {
        sum6 = sum4;
        sum7 = sum5;
    }

    float2 sum8 = tex2D(g_normalSampler1Sampler, float2(sum6, sum7)).yw * 2.0 - 1.0;
    float sum9 = 1.0 - dot(sum8.yx, sum8.yx);
    float2 sum10 = tex2D(g_normalSampler2Sampler, float2(sum6, sum7)).yw * 2.0 - 1.0;
    float3 direction = normalize(float3(lerp(sum8.yx, sum10.yx, factor1),
        lerp(sqrt(sum9), sqrt(1.0 - dot(sum10.yx, sum10.yx)), factor1)));

    if (UseFlowmap)
    {
        direction = lerp(direction, direction1, sum3);
    }

    float dotProduct8 = dot(float2(g_textureRotation.x, product9), direction.xy);
    float dotProduct9 = dot(g_textureRotation.yx, direction.xy);
    float3 direction2 = normalize(float3(dotProduct8, direction.z, dotProduct9));
    float ratio1 = value1 * g_scaleParameters.y / ratio.y;
    float value54;
    float2 value53;

    if (!condition10)
    {
        float ratio9 = length(sum34) / value11 / (value12 * 0.125);
        float value36 = max(ratio9 * 2.0, 0.1);
        float sum52 = value36 + input.texcoord0.x;
        float product27 = value36 * 0.0;
        float2 sum53 = product27 + input.texcoord0.yz;
        float3 transformed5 = mul(float4(float3(sum52, sum53), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio10 = transformed5.xy / transformed5.z;
        bool2 condition11 = ratio10 >= -1.0;
        bool2 condition12 = 1.0 >= ratio10;
        bool condition13 = condition11.y && condition11.x && condition12.y && condition12.x;
        float2 transformed6 = mul(float4(float3(sum52, sum53), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed7 = mul(float4(float3(sum52, sum53), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio11 = transformed7.xy / transformed7.z;
        bool2 condition14 = ratio11 >= -1.0;
        bool2 condition15 = 1.0 >= ratio11;
        bool condition16 = condition14.y && condition14.x && condition15.y && condition15.x;
        float2 value37 = condition13 ? transformed6 : condition16
            ? mul(float4(float3(sum52, sum53), 1.0), g_afCascade3[1].textureMatrix).xy : transformed6;
        int value38 = condition13 ? (!condition13 ? -1 : 0) : condition16 ? 1 : !condition13 ? -1 : 0;
        float value39;

        if (!(condition13 || condition16))
        {
            float3 transformed8 = mul(float4(float3(sum52, sum53), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio12 = transformed8.xy / transformed8.z;
            float3 transformed9 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed9.xy / transformed9.z), normalize(ratio12)))
            {
                value39 = 1.0;
            }
            else
            {
                float2 factor6 = saturate((abs(ratio12) - 0.8) * 5.263158);

                value39 = 1.0 - max(factor6.y, factor6.x);
            }

            bool2 condition17 = ratio12 >= -1.0;
            bool2 condition18 = 1.0 >= ratio12;
            bool condition19 = condition17.y && condition17.x && condition18.y && condition18.x;

            value37 = condition19 ? mul(float4(float3(sum52, sum53), 1.0), g_afCascade3[2].textureMatrix).xy : value37;
            value38 = condition19 ? 2 : value38;
        }
        else
        {
            value39 = 1.0;
        }

        bool condition20 = value38 >= 0;
        float value40;

        if (condition20)
        {
            value40 = value39 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value37, 0.0, 0.0)).x;
        }
        else
        {
            value40 = 0.0;
        }

        float product28 = value36 * -1.0;
        float sum54 = product28 + input.texcoord0.x;
        float3 transformed10 = mul(float4(float3(sum54, sum53), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio13 = transformed10.xy / transformed10.z;
        bool2 condition21 = ratio13 >= -1.0;
        bool2 condition22 = 1.0 >= ratio13;
        bool condition23 = condition21.y && condition21.x && condition22.y && condition22.x;
        float2 transformed11 = mul(float4(float3(sum54, sum53), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed12 = mul(float4(float3(sum54, sum53), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio14 = transformed12.xy / transformed12.z;
        bool2 condition24 = ratio14 >= -1.0;
        bool2 condition25 = 1.0 >= ratio14;
        bool condition26 = condition24.y && condition24.x && condition25.y && condition25.x;
        float2 value41 = condition23 ? transformed11 : condition26
            ? mul(float4(float3(sum54, sum53), 1.0), g_afCascade3[1].textureMatrix).xy : transformed11;
        int value42 = condition23 ? (!condition23 ? -1 : 0) : condition26 ? 1 : !condition23 ? -1 : 0;
        float value43;

        if (!(condition23 || condition26))
        {
            float3 transformed13 = mul(float4(float3(sum54, sum53), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio15 = transformed13.xy / transformed13.z;
            float3 transformed14 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed14.xy / transformed14.z), normalize(ratio15)))
            {
                value43 = 1.0;
            }
            else
            {
                float2 factor7 = saturate((abs(ratio15) - 0.8) * 5.263158);

                value43 = 1.0 - max(factor7.y, factor7.x);
            }

            bool2 condition27 = ratio15 >= -1.0;
            bool2 condition28 = 1.0 >= ratio15;
            bool condition29 = condition27.y && condition27.x && condition28.y && condition28.x;

            value41 = condition29 ? mul(float4(float3(sum54, sum53), 1.0), g_afCascade3[2].textureMatrix).xy : value41;
            value42 = condition29 ? 2 : value42;
        }
        else
        {
            value43 = 1.0;
        }

        bool condition30 = value42 >= 0;
        float value44;

        if (condition30)
        {
            value44 = value43 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value41, 0.0, 0.0)).x;
        }
        else
        {
            value44 = 0.0;
        }

        float sum55 = product27 + input.texcoord0.x;
        float sum56 = value36 + input.texcoord0.z;
        float3 transformed15 = mul(float4(float3(sum55, sum53.x, sum56), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio16 = transformed15.xy / transformed15.z;
        bool2 condition31 = ratio16 >= -1.0;
        bool2 condition32 = 1.0 >= ratio16;
        bool condition33 = condition32.y && condition32.x && condition31.y && condition31.x;
        float2 transformed16 = mul(float4(float3(sum55, sum53.x, sum56), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed17 = mul(float4(float3(sum55, sum53.x, sum56), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio17 = transformed17.xy / transformed17.z;
        bool2 condition34 = ratio17 >= -1.0;
        bool2 condition35 = 1.0 >= ratio17;
        bool condition36 = condition35.y && condition35.x && condition34.y && condition34.x;
        float2 value45 = condition33 ? transformed16 : condition36
            ? mul(float4(float3(sum55, sum53.x, sum56), 1.0), g_afCascade3[1].textureMatrix).xy : transformed16;
        int value46 = condition33 ? (!condition33 ? -1 : 0) : condition36 ? 1 : !condition33 ? -1 : 0;
        float value47;

        if (!(condition33 || condition36))
        {
            float3 transformed18 = mul(float4(float3(sum55, sum53.x, sum56), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio18 = transformed18.xy / transformed18.z;
            float3 transformed19 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed19.xy / transformed19.z), normalize(ratio18)))
            {
                value47 = 1.0;
            }
            else
            {
                float2 factor8 = saturate((abs(ratio18) - 0.8) * 5.263158);

                value47 = 1.0 - max(factor8.y, factor8.x);
            }

            bool2 condition37 = ratio18 >= -1.0;
            bool2 condition38 = 1.0 >= ratio18;
            bool condition39 = condition38.y && condition38.x && condition37.y && condition37.x;

            value46 = condition39 ? 2 : value46;
            value45 = condition39 ? mul(float4(float3(sum55, sum53.x, sum56), 1.0), g_afCascade3[2].textureMatrix).xy
                : value45;
        }
        else
        {
            value47 = 1.0;
        }

        bool condition40 = value46 >= 0;
        float value48;

        if (condition40)
        {
            value48 = value47 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value45, 0.0, 0.0)).x;
        }
        else
        {
            value48 = 0.0;
        }

        float sum57 = product28 + input.texcoord0.z;
        float3 transformed20 = mul(float4(float3(sum55, sum53.x, sum57), 1.0), g_afCascade3[0].cullMatrix).xyw;
        float2 ratio19 = transformed20.xy / transformed20.z;
        bool2 condition41 = ratio19 >= -1.0;
        bool2 condition42 = 1.0 >= ratio19;
        bool condition43 = condition42.y && condition42.x && condition41.y && condition41.x;
        float2 transformed21 = mul(float4(float3(sum55, sum53.x, sum57), 1.0), g_afCascade3[0].textureMatrix).xy;
        float3 transformed22 = mul(float4(float3(sum55, sum53.x, sum57), 1.0), g_afCascade3[1].cullMatrix).xyw;
        float2 ratio20 = transformed22.xy / transformed22.z;
        bool2 condition44 = ratio20 >= -1.0;
        bool2 condition45 = 1.0 >= ratio20;
        bool condition46 = condition44.y && condition44.x && condition45.y && condition45.x;
        float2 value49 = condition43 ? transformed21 : condition46
            ? mul(float4(float3(sum55, sum53.x, sum57), 1.0), g_afCascade3[1].textureMatrix).xy : transformed21;
        int value50 = condition43 ? (!condition43 ? -1 : 0) : condition46 ? 1 : !condition43 ? -1 : 0;
        float value51;

        if (!(condition43 || condition46))
        {
            float3 transformed23 = mul(float4(float3(sum55, sum53.x, sum57), 1.0), g_afCascade3[2].cullMatrix).xyw;
            float2 ratio21 = transformed23.xy / transformed23.z;
            float3 transformed24 = mul(float4(g_cameraPos.xyz, 1.0), g_afCascade3[2].cullMatrix).xyw;

            if (0.0 < dot(normalize(transformed24.xy / transformed24.z), normalize(ratio21)))
            {
                value51 = 1.0;
            }
            else
            {
                float2 factor9 = saturate((abs(ratio21) - 0.8) * 5.263158);

                value51 = 1.0 - max(factor9.y, factor9.x);
            }

            bool2 condition47 = ratio21 >= -1.0;
            bool2 condition48 = 1.0 >= ratio21;
            bool condition49 = condition48.y && condition48.x && condition47.y && condition47.x;

            value49 = condition49 ? mul(float4(float3(sum55, sum53.x, sum57), 1.0), g_afCascade3[2].textureMatrix).xy
                : value49;
            value50 = condition49 ? 2 : value50;
        }
        else
        {
            value51 = 1.0;
        }

        bool condition50 = value50 >= 0;
        float value52;

        if (condition50)
        {
            value52 = value51 * tex2Dlod(g_afAtlasSampler3Sampler, float4(value49, 0.0, 0.0)).x;
        }
        else
        {
            value52 = 0.0;
        }

        float sum58 = (condition20 ? value40 : 0.0) - (condition30 ? value44 : 0.0);
        float sum59 = (condition40 ? value48 : 0.0) - (condition50 ? value52 : 0.0);
        float3 direction8 = normalize(float3(0.0 * sum59 - value36 * sum58, 0.0 * sum58 - sum59 * value36, value36
            * value36 + -0.0));
        float dotProduct13 = dot(direction8.xy, direction8.xy);

        value53 = direction8.xy;
        value54 = (dotProduct13 < 0.1 ? dotProduct13 : 1.0) * direction8.z;
    }
    else
    {
        if (!UseWave2)
        {
            value35 = 0.0;
        }

        value53 = 0.0;
        value54 = 0.0;
    }

    float factor2, sum60, sum38, product23, value15, sum41, sum39, value17, value21, product26, sum42, sum40, sum36,
        sum35;
    float2 ratio3, sum46, sum47;
    float4 flowMap1Sample1, waveHeightMapTexture21Sample;

    if (UseWave2)
    {
        float2 product11 = g_scrollParameters.zw * g_time.x;

        factor2 = saturate(animationInterpolator2);

        float value2 = rsqrt(dot(float3(dotProduct8, direction.z, dotProduct9),
            float3(dotProduct8, direction.z, dotProduct9)));

        sum35 = product18 * (0.0 - dotProduct9 * value2) + direction2.z;
        sum36 = product18 * (0.0 - dotProduct8 * value2) + direction2.x;
        ratio3 = 1.0 / g_scaleParameters2.xz;

        float product19 = ratio3.y * ratio3.x;

        product23 = g_textureRotation.w * -1.0;
        sum39 = dot(input.texcoord0.xz, g_textureRotation.zw) * product19 + product11.x;
        sum40 = dot(input.texcoord0.xz, float2(product23, g_textureRotation.z)) * product19 + product11.y;

        float product24 = g_scaleParameters2.z * g_scaleParameters2.x * 0.00390625;

        value21 = max(log2(0.31622776 / abs(product24)), 0.0);

        float product25 = product24 * product24;
        float value22 = min(log2(max(sqrt(product17 / (factor3 * product25)), 1.0)) * 0.25, 1.0);

        product26 = value22 * value22;
        sum60 = product18 * (1.0 - direction.z * value2) + direction2.y;

        float2 factor4;

        if (UseAmplitudes || UseFlowmap)
        {
            factor4 = saturate((g_flowMapParameters2.xy * sum1 + product5) / sum);

            if (UseAmplitudes)
            {
                flowMap1Sample1 = tex2D(g_flowMapAmplitudesSampler, factor4);
                value15 = flowMap1Sample1.y * g_scaleParameters2.w;
            }
        }

        if (!UseAmplitudes)
        {
            value15 = g_scaleParameters2.w;
        }

        if (UseFlowmap)
        {
            float2 product20 = (tex2D(g_flowMapDirectionsSampler, factor4).yw * 2.0 - 1.0) * g_flowMapParameters2.w;
            float value14 = frac(g_flowMapParameters2.z * g_time.x);
            float2 sum37 = value14 + float2(0.5, -0.5);
            float2 product21 = -product20 * frac(sum37.x);
            float2 product22 = -product20 * value14;

            sum38 = abs(sum37.y) * 2.0;
            sum41 = dot(product22.yx, g_textureRotation.zw) + sum39;
            sum42 = dot(product22.yx, float2(product23, g_textureRotation.z)) + sum40;
            sum39 += dot(product21.yx, g_textureRotation.zw);
            sum40 += dot(product21.yx, float2(product23, g_textureRotation.z));
            sum46 = tex2D(g_normalSampler21Sampler, float2(sum39, sum40)).yw * 2.0 - 1.0;
            value17 = sqrt(1.0 - dot(sum46.yx, sum46.yx));
            sum47 = tex2D(g_normalSampler22Sampler, float2(sum39, sum40)).yw * 2.0 - 1.0;
            waveHeightMapTexture21Sample = tex2Dlod(g_waveHeightTextureSampler21Sampler,
                float4(float2(sum41, sum42), 0.0, value21));
        }
    }

    float blended3;

    if (UseFlowmap)
    {
        blended3 = lerp(blended2, blended, sum3);
    }
    else if (UseWave2)
    {
        blended3 = blended1;
        sum41 = sum39;
        sum42 = sum40;
    }

    float blended4, value16, blended6, dotProduct11, dotProduct12;
    float3 direction6, direction7;

    if (UseWave2)
    {
        float2 sum43 = tex2D(g_normalSampler21Sampler, float2(sum41, sum42)).yw * 2.0 - 1.0;
        float sum44 = 1.0 - dot(sum43.yx, sum43.yx);
        float2 sum45 = tex2D(g_normalSampler22Sampler, float2(sum41, sum42)).yw * 2.0 - 1.0;

        direction7 = normalize(float3(lerp(sum43.yx, sum45.yx, factor2),
            lerp(sqrt(sum44), sqrt(1.0 - dot(sum45.yx, sum45.yx)), factor2)));
        blended6 = lerp(tex2Dlod(g_waveHeightTextureSampler21Sampler, float4(float2(sum39, sum40), 0.0, value21)).w
            * 2.0 - 1.0, tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum39, sum40), 0.0, value21)).w
            * 2.0 - 1.0, animationInterpolator2);

        if (UseFlowmap)
        {
            blended6 = lerp(lerp(waveHeightMapTexture21Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler22Sampler, float4(float2(sum41, sum42), 0.0, value21)).w * 2.0
                - 1.0, animationInterpolator2), blended6, sum38);
        }
        else
        {
            dotProduct11 = dot(float2(g_textureRotation.z, product23), direction7.xy);
            dotProduct12 = dot(g_textureRotation.wz, direction7.xy);
            value16 = rsqrt(dot(float3(dotProduct11, direction7.z, dotProduct12),
                float3(dotProduct11, direction7.z, dotProduct12)));
        }
    }
    else
    {
        float value10;

        if (UseFlowmap)
        {
            value10 = lerp(blended3,
                lerp(blended1, lerp(waveHeightMapTexture1Sample.w * 2.0 - 1.0,
                tex2Dlod(g_waveHeightTextureSampler2Sampler, float4(float2(sum23.x, sum24.x), 0.0, value8)).w * 2.0
                - 1.0, animationInterpolator), sum3), product12);
        }
        else
        {
            value10 = lerp(blended1, blended2, product12);
        }

        blended4 = lerp(value10, value9, product13);
        direction6 = normalize(lerp(lerp(lerp(lerp(direction2,
            normalize(float3(dotProduct10, value6.z, dot(g_textureRotation.yx, value6.xy))), product12), direction5,
            product13), float3(0.0, 1.0, 0.0), product14), float3(0.0, 1.0, 0.0), product18));
    }

    float value29, ratio5;
    float2 ratio4, sum51;

    if (UseWave2)
    {
        float value18, value19;
        float3 blended5;

        if (UseFlowmap)
        {
            blended5 = lerp(direction7,
                normalize(float3(lerp(sum46.yx, sum47.yx, factor2),
                lerp(value17, sqrt(1.0 - dot(sum47.yx, sum47.yx)), factor2))), sum38);
            dotProduct11 = dot(float2(g_textureRotation.z, product23), blended5.xy);
            dotProduct12 = dot(g_textureRotation.wz, blended5.xy);
            value19 = rsqrt(dot(float3(dotProduct11, blended5.z, dotProduct12),
                float3(dotProduct11, blended5.z, dotProduct12)));
            value18 = blended5.z;
        }
        else
        {
            value18 = direction7.z;
        }

        float2 value20;

        if (UseFlowmap)
        {
            value20 = normalize(float3(dotProduct11, blended5.z, dotProduct12)).xz;
        }
        else
        {
            value20 = normalize(float3(dotProduct11, direction7.z, dotProduct12)).zx;
        }

        float value23;

        if (UseFlowmap)
        {
            value23 = -dotProduct11 * value19;
        }
        else
        {
            value23 = -dotProduct12 * value16;
        }

        float value24;

        if (UseFlowmap)
        {
            value24 = -dotProduct12 * value19;
        }
        else
        {
            value24 = -dotProduct11 * value16;
        }

        float value25;

        if (UseFlowmap)
        {
            value25 = -blended5.z * value19;
        }
        else
        {
            value25 = -direction7.z * value16;
        }

        float sum48 = product26 * (value23 + 0.0) + value20.x;
        float sum49 = product26 * (value25 + 1.0) + normalize(float3(dotProduct11, value18, dotProduct12)).y;
        float sum50 = product26 * (value24 + 0.0) + value20.y;
        float value26;

        if (UseFlowmap)
        {
            value26 = sum48;
        }
        else
        {
            value26 = sum50;
        }

        float value27;

        if (UseFlowmap)
        {
            value27 = sum50;
        }
        else
        {
            value27 = sum48;
        }

        float2 value28;

        if (UseFlowmap)
        {
            value28 = normalize(float3(sum48, sum49, sum50)).xz;
        }
        else
        {
            value28 = normalize(float3(sum50, sum49, sum48)).xz;
        }

        ratio5 = normalize(float3(value26, sum49, value27)).y / max(g_scaleParameters2.w, 0.00001);
        ratio4 = value28 / 1.0;

        if (UseAmplitudes)
        {
            sum51 = flowMap1Sample1.y * (ratio4 + -0.0) + 0.0;
        }

        value29 = ratio1 * blended3 + blended6 * (value15 * g_scaleParameters2.y / ratio3.y);
    }
    else
    {
        value29 = ratio1 * (blended4 - product14 * blended4);
    }

    output.sv_target0 = float4(mul(float4(input.texcoord0, 1.0), g_viewMat).xyz, value29 + value34);

    float value56;

    if (UseWave2)
    {
        value56 = normalize(float3(sum36, sum60, sum35)).y;
    }
    else
    {
        value56 = direction6.y;
    }

    float2 value55;

    if (UseWave2)
    {
        value55 = normalize(float3(sum36, sum60, sum35)).xz;
    }
    else
    {
        value55 = direction6.zx;
    }

    float ratio23 = value56 / max(g_scaleParameters.w, 0.00001);
    float2 ratio22 = value55 / 1.0;
    float3 value58, product29;

    if (UseAmplitudes)
    {
        float sum62 = flowMap1Sample.x * (ratio23 - 1.0) + 1.0;
        float2 sum61 = flowMap1Sample.x * (ratio22 + -0.0) + 0.0;
        float3 value57;

        if (!UseWave2)
        {
            value57 = normalize(float3(sum61.y, sum62, sum61.x));
        }
        else
        {
            value57 = normalize(float3(sum61.x, sum62, sum61.y));
        }

        product29 = flowMap1Sample.x * value57;

        if (UseWave2)
        {
            value58 = product29 + normalize(float3(sum51.x, flowMap1Sample1.y * (ratio5 - 1.0) + 1.0, sum51.y))
                * flowMap1Sample1.y;
        }
    }
    else if (UseWave2)
    {
        value58 = normalize(float3(ratio22.x, ratio23, ratio22.y)) + normalize(float3(ratio4.x, ratio5, ratio4.y));
    }

    float2 sum64;
    float3 direction9;

    if (UseWave2)
    {
        direction9 = normalize(value58 + float3(0.0, 0.00001, 0.0));
        sum64 = direction9.xz + value53;
    }
    else
    {
        if (!UseAmplitudes)
        {
            product29 = normalize(float3(ratio22.y, ratio23, ratio22.x));
        }

        float2 sum63 = product29.xz + value53 * value35 + 0.0;

        output.sv_target1.xyz = normalize(float3(sum63.x, product29.y + value54 * value35 + 0.00001, sum63.y));
    }

    if (UseWave2)
    {
        output.sv_target1.xyz = normalize(float3(sum64.x, direction9.y + value54, sum64.y));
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
            ColorWriteMask2 = ALPHA;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_useAmplitudes, g_useFlowmap, g_useWave2);
    }
}

