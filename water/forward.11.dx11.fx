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
float4 g_fowardScrollParameters;
float4 g_reflectionIntensityMinOpacity;
float g_rampDepth;
float animationInterpolator;
float animationInterpolator2;
float4 coastFoamMapDRRParams;
float4 bbCopyDRRParams;
float4 bbCopy2DRRParams;
float4 reflectionMapDRRParams;
float4 g_underWaterDRRParams;
float4 g_foamParticlesDRRParams;
float4 g_underWaterParticlesDRRParams;
float4 rampTextureDRRParams;
float4 normalMap1DRRParams;
float4 normalMap2DRRParams;
float4 g_waveHeightMapTexture1DRRParams;
float4 g_waveHeightMapTexture2DRRParams;
float4 normalMap21DRRParams;
float4 normalMap22DRRParams;
float4 g_waveHeightMapTexture21DRRParams;
float4 g_waveHeightMapTexture22DRRParams;
float4 g_prevWaveHeightMapTexture1DRRParams;
float4 g_prevWaveHeightMapTexture2DRRParams;
float4 reflectionTextureDRRParams;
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
selection bool g_simplifiedDeferred = false : [false, true];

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
Texture2D coastFoamMap;
Texture2D bbCopy;
Texture2D bbCopy2;
Texture2D reflectionMap;
Texture2D g_underWater;
Texture2D g_foamParticles;
Texture2D g_underWaterParticles;
Texture2D rampTexture;
Texture2D normalMap1;
Texture2D normalMap2;
Texture2D g_waveHeightMapTexture1;
Texture2D g_waveHeightMapTexture2;
Texture2D normalMap21;
Texture2D normalMap22;
Texture2D g_waveHeightMapTexture21;
Texture2D g_waveHeightMapTexture22;
Texture2D g_prevWaveHeightMapTexture1;
Texture2D g_prevWaveHeightMapTexture2;
TextureCube reflectionTexture;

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
SamplerState g_reflectionTextureSampler_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_normalSampler1Sampler = sampler_state
{
    Texture = normalMap1;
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
    Texture = normalMap2;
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
    Texture = rampTexture;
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

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform bool SimplifiedDeferred)
{
    VS_OUTPUT output;
    float4 factor = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value = max(factor.yw, factor.xz);
    float value1 = 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * max(value.y, value.x) : 0.0;
    float3 sum = input.position0 - g_cameraPos.xyz;
    float dotProduct = dot(sum, sum);
    float product = (0.001 < abs(sum.y) ? sum.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float ratio = (1.0 - exp2(-product)) * g_fogParamsView.x / product;
    float product1 = dotProduct * rsqrt(dotProduct);
    float blended1 = lerp(1.0
        - min(exp2(-(max(product1 - g_fogParams.m_densityHeightFalloffDistance.z, 0.0) * ratio)), 1.0), 1.0, value1);
    float3 product2 = blended1 * g_fogParams.m_colorEdgeFog.xyz;
    float sum1 = 1.0 - blended1 * g_fogParams.m_scatterStartEnabled.y;
    bool condition = 0.0 != g_localFogForwardEnable.x;
    float3 product4 = saturate(-g_sunLight.m_dir.y) * 10.0 * g_sunLight.m_color.xyz;
    float sum3 = input.texcoord0.x * 2.0;
    float ratio1 = sum3 / g_rampDepth;
    float3 power = pow(tex2Dlod(g_rampSampler, float4(float2(saturate(ratio1), 0.5), 0.0, 0.0)).xyz, 2.2);
    float value4 = min(max(saturate(sum3 * g_fogColorAndInvDepth.w), ratio1), 1.0);
    float ratio2 = dot((1.0 / max(g_projMat[0].x, g_projMat[1].y)).xx, length(sum).xx) / max(g_screen.y, g_screen.x);
    float factor2 = saturate(normalize(g_cameraPos.xyz - input.position0).y);
    float product5 = g_scaleParameters.z * g_scaleParameters.x * 0.001953125;
    float product6 = ratio2 * ratio2;
    float product7 = product5 * product5;

    if (!SimplifiedDeferred)
    {
        output.sv_position0 = mul(float4(input.position0, 1.0), g_viewProjMat);
    }
    else
    {
        output.sv_position0 = mul(float4(input.position0, 1.0), g_jitteredViewProjMat);
    }

    output.texcoord1 = float4(lerp(power / max(power.z + (power.y + power.x), 1.0),
        saturate(product4 * g_fogColorAndInvDepth.xyz), value4), value4);
    output.texcoord2 = float4(input.position0, input.texcoord0.x * 2.0);
    output.texcoord3 = min(log2(max(sqrt(product6 / (factor2 * product7)), 1.0)) * 0.25, 1.0);

    float3 product3;

    if (SimplifiedDeferred)
    {
        float value2 = max(g_fogParams.m_scatterColorSunExp.w, 0.0001);
        float3 direction = normalize(sum);
        float blended = lerp(1.0 - min(exp2(-(max(product1 - g_fogParams.m_scatterStartEnabled.x, 0.0) * ratio)), 1.0),
            1.0, value1);

        product3 = (product2 + blended
            * (pow(saturate(dot(direction, -g_sunLight.m_dir)), value2) * g_fogParams.m_scatterColorSunExp.xyz))
            * g_fogParams.m_scatterStartEnabled.y;

        if (g_volumetricFogParams.fogEnabled != 0u)
        {
            float3 transformed = mul(float4(input.position0, 1.0), g_jitteredViewProjMat).xyw;
            float2 factor1 = saturate(transformed.xy / transformed.z * float2(0.5, -0.5) + 0.5);
            float value3 = float(g_volumetricFogParams.fogTextureDepth);
            float sum2 = value3 * (length(sum) / g_volumetricFogParams.fogDistance) / g_volumetricFogParams.curveCConst
                + 1.0;
            float4 volumetricFogTextureSample = g_volumetricFogTexture.SampleLevel(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared, float3(factor1, saturate(log2(sum2) * g_volumetricFogParams.curvePConst * 1.0000002 / value3)), 0.0);

            product3 = product3 * volumetricFogTextureSample.w + volumetricFogTextureSample.xyz;
            sum1 *= volumetricFogTextureSample.w;
        }
    }
    else
    {
        product3 = product2 * g_fogParams.m_scatterStartEnabled.y;
    }

    output.texcoord0 = float4(condition ? product3 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product3, condition ? sum1 * g_localFogForwardParams.w : sum1);

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool SimplifiedDeferred)
{
    PS_OUTPUT output;
    float2 ratio = 1.0 / g_scaleParameters.xz;
    float product = ratio.y * ratio.x;
    float product1 = g_textureRotation.y * -1.0;
    float2 product2 = g_fowardScrollParameters.xy * g_time.x;
    float sum = product2.x + product * dot(input.texcoord2.xz, g_textureRotation.xy);
    float sum1 = product2.y + product * dot(input.texcoord2.xz, float2(product1, g_textureRotation.x));
    float2 sum2 = tex2D(g_normalSampler1Sampler, float2(sum, sum1)).yw * 2.0 - 1.0;
    float2 sum3 = tex2D(g_normalSampler2Sampler, float2(sum, sum1)).yw * 2.0 - 1.0;
    float sum4 = 1.0 - dot(sum3.yx, sum3.yx);
    float factor = saturate(animationInterpolator);
    float3 direction = normalize(float3(lerp(sum2.yx, sum3.yx, factor),
        lerp(sqrt(1.0 - dot(sum2.yx, sum2.yx)), sqrt(sum4), factor)));
    float dotProduct = dot(float2(g_textureRotation.x, product1), direction.xy);
    float3 blended = lerp(saturate(g_scaleParameters.w) * 0.5
        * (normalize(float3(dotProduct, direction.z, dot(g_textureRotation.yx, direction.xy)))
        + float3(-0.0, -1.0, -0.0)) + float3(0.0, 1.0, 0.0), float3(0.0, 1.0, 0.0), input.texcoord3);
    float3 blended1 = lerp(blended, float3(0.0, 1.0, 0.0), 0.9);
    float3 direction1 = normalize(g_cameraPos.xyz - input.texcoord2.xyz);
    float dotProduct1 = dot(-direction1, blended1);
    float sum5 = 1.0 - abs(dot(direction1, blended));
    float value;

    if (!SimplifiedDeferred)
    {
        value = g_reflectionIntensityMinOpacity.x;
    }
    else
    {
        value = g_reflectionIntensityMinOpacity.x * g_simplifiedDeferredParams.waterReflectionAttenuation;
    }

    float factor1 = saturate(sum5 * (sum5 * sum5) * 0.98 + 0.02);
    float3 product3 = pow(saturate(dot(normalize(direction1 - g_sunLight.m_dir), blended)), 512.0)
        * g_sunLight.m_color.xyz;
    float3 sum6 = product3 * 0.5
        + lerp(input.texcoord1.xyz, value
        * reflectionTexture.Sample(g_reflectionTextureSampler_shared, blended1 * -(dotProduct1 * 2.0)
        - direction1).xyz, factor1);
    float3 product4 = product3 * 0.5;
    float value1 = max(saturate(dot(product4, product4) + factor1 + input.texcoord1.w),
        g_reflectionIntensityMinOpacity.y);

    output.sv_target0 = float4((sum6 / max(1.0 - sum6, 0.0001) * input.texcoord0.w + input.texcoord0.xyz) * value1,
        value1);

    return output;
}

PS_OUTPUT fxo_entry2(VS_OUTPUT input)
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
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = (g_wireFrame) ? WIREFRAME : SOLID;
            StencilFunc = DISABLE;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 0;
            StencilMask = 0;
            StencilWriteMask = 0;
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = ALL;
            ColorWriteMask3 = ALL;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_simplifiedDeferred);
        PixelShader = compile ps_4_0 fxo_entry1(g_simplifiedDeferred);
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
        VertexShader = compile vs_4_0 fxo_entry0(g_simplifiedDeferred);
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

