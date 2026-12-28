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

// --- loose global constants ($Globals) ---
float2 g_FSQuadTCAdjust;
float4 g_grainParameters1;
float4 g_grainParameters2;
float4 g_HDRMapDRRParams;
float4 g_godRaysMapDRRParams;
float4 g_lensFlareMapDRRParams;
float4 g_distortionTextureDRRParams;
float4 g_bloomMapDRRParams;
float4 g_pbsBloomMapDRRParams;
float4 g_bloomParams1;
float4 g_bloomParams2;
float4 g_pbsBloomParams1;
float4 g_pbsBloomParams2;
float4 g_params;
float4 g_postParams;
float4 g_vignetteParams;
float4 g_fadeParams;
float4 g_physCameraParams;
float4 g_godRaysColor;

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
selection int g_toneMappingFilter = 0 : [0, 1, 2];
selection bool g_enableLensFlare = false : [false, true];
selection bool g_enableGodRays = false : [false, true];
selection bool g_enableColorGrading = true : [false, true];
selection bool g_enableFilmGrain = false : [false, true];
selection bool g_isLUT3D = false : [false, true];
selection bool g_enableBloom = true : [false, true];
selection bool g_enablePBSBloom = false : [false, true];
selection bool g_useNewBloom = false : [false, true];
selection int g_postSettingsQuality = 0 : [0, 1, 2, 3, 4];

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
Texture2D g_HDRMap;
Texture2D g_godRaysMap;
Texture2D g_lensFlareMap;
Texture2D g_distortionTexture;
Texture2D g_bloomMap;
Texture2D g_pbsBloomMap;
Texture2D g_avgLumMap;
Texture3D g_rgbCubeMap3D;
Texture2D g_rgbCubeMap;
Texture2D g_dirtMap;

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
sampler g_HDRMapLINEARSampler = sampler_state
{
    Texture = g_HDRMap;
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

sampler g_avgLumMapSampler = sampler_state
{
    Texture = g_avgLumMap;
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

sampler g_bloomMapLINEARSampler = sampler_state
{
    Texture = g_bloomMap;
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

sampler dirtSampler = sampler_state
{
    Texture = g_dirtMap;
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

sampler g_distortionTextureLINEARSampler = sampler_state
{
    Texture = g_distortionTexture;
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

sampler g_godRaysMapLINEARSampler = sampler_state
{
    Texture = g_godRaysMap;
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

sampler g_lensFlareMapLINEARSampler = sampler_state
{
    Texture = g_lensFlareMap;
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

sampler g_pbsBloomMapLINEARSampler = sampler_state
{
    Texture = g_pbsBloomMap;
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

sampler g_rgbCubeMapSampler = sampler_state
{
    Texture = g_rgbCubeMap;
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
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float4 position0 : POSITION0;
    float2 texcoord0 : TEXCOORD0;
};

VS_OUTPUT fxo_entry0(VS_INPUT input)
{
    VS_OUTPUT output;

    output.sv_position0 = float4(input.position0.xy, 0.0, 1.0);
    output.texcoord0 = g_cameraDirsWS[uint(input.position0.z)].xyz
        - ((g_cameraDirsWS[2].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.x
        + (g_cameraDirsWS[1].xyz - g_cameraDirsWS[0].xyz) * g_TAAParams.y);
    output.texcoord1 = input.texcoord0;

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool EnableBloom, uniform bool EnableColorGrading,
    uniform bool EnableFilmGrain, uniform bool EnableGodRays, uniform bool EnableLensFlare,
    uniform bool EnablePBSBloom, uniform bool IsLUT3D, uniform int PostSettingsQuality, uniform int ToneMappingFilter,
    uniform bool UseNewBloom)
{
    PS_OUTPUT output;
    float2 value1;

    if (PostSettingsQuality <= 1)
    {
        value1 = tex2Dlod(g_distortionTextureLINEARSampler,
            float4(min(1.0 - g_distortionTextureDRRParams.zw, input.texcoord1) * g_distortionTextureDRRParams.xy, 0.0,
            0.0)).xy + input.texcoord1;
    }
    else
    {
        value1 = input.texcoord1;
    }

    float4 hDRMapSample = tex2Dlod(g_HDRMapLINEARSampler,
        float4(min(1.0 - g_HDRMapDRRParams.zw, value1) * g_HDRMapDRRParams.xy, 0.0, 0.0));
    float2 product1 = (input.texcoord1 * float2(2.0, -2.0) + float2(-1.0, 1.0)) * g_vignetteParams.w;
    float ratio = 1.0 / (dot(product1, product1) + 1.0);
    float product2 = ratio * ratio;
    float4 avgLumMapSample = tex2D(g_avgLumMapSampler, float2(0.0, 0.0));
    float sum, sum1, sum2;
    float4 value;

    if (EnableFilmGrain)
    {
        sum = g_grainParameters2.x - input.texcoord1.y;
        value = floor(input.texcoord1.xyxy * g_screen.xyxy * float4(0.5, 0.5, 0.75, 0.75));
        sum1 = g_grainParameters1.x - value.z;
        sum2 = g_grainParameters2.x - value.w;
    }

    float2 sum3;

    if (EnableLensFlare)
    {
        sum3 = 1.0 - g_lensFlareMapDRRParams.zw;
    }

    float value4;
    float3 product, value5;

    if (EnableBloom || EnableLensFlare || EnablePBSBloom)
    {
        float4 dirtMapSample = tex2Dlod(dirtSampler, float4(input.texcoord1, 0.0, 0.0));

        if (EnableBloom || EnablePBSBloom)
        {
            float sum4 = dot(dirtMapSample.xyz, float3(0.2125, 0.7154, 0.0721)) - 1.0;
            float2 value3 = min(1.0 - (UseNewBloom ? g_pbsBloomMapDRRParams.zw : g_bloomMapDRRParams.zw),
                input.texcoord1);
            float factor, factor1;
            float4 product3, product4;

            if (UseNewBloom)
            {
                factor = saturate((g_pbsBloomParams2.z * sum4 + 1.0) * g_pbsBloomParams2.x);
                product3 = tex2Dlod(g_pbsBloomMapLINEARSampler, float4(value3 * g_pbsBloomMapDRRParams.xy, 0.0, 0.0))
                    * g_pbsBloomParams2.y;
            }
            else
            {
                factor1 = saturate((g_bloomParams2.z * sum4 + 1.0) * g_bloomParams2.x);
                product4 = tex2Dlod(g_bloomMapLINEARSampler, float4(value3 * g_bloomMapDRRParams.xy, 0.0, 0.0))
                    * g_bloomParams2.y;
                value4 = -saturate(product4.w) * factor1;
            }

            if (UseNewBloom)
            {
                value4 = -saturate(product3.w) * factor;
            }
            else
            {
                value5 = factor1 * (product4.xyz * g_bloomParams1.xyz);
            }

            if (UseNewBloom)
            {
                value5 = factor * (product3.xyz * g_pbsBloomParams1.xyz);
            }
        }

        if (EnableLensFlare)
        {
            product = (dirtMapSample.xyz * dirtMapSample.xyz + 0.05) * 20.0
                * max(tex2D(g_lensFlareMapLINEARSampler, min(sum3, input.texcoord1) * g_lensFlareMapDRRParams.xy).xyz,
                0.0);
        }
    }

    float3 value2;

    if (EnableGodRays)
    {
        value2 = max(tex2D(g_godRaysMapLINEARSampler, min(1.0 - g_godRaysMapDRRParams.zw, value1)
            * g_godRaysMapDRRParams.xy).x * g_godRaysColor.xyz, 0.0);
    }
    else if (EnableLensFlare)
    {
        value2 = product;
    }

    float ratio1;

    if (ToneMappingFilter == 0)
    {
        ratio1 = (g_params.z + 1.0) / avgLumMapSample.x;
    }

    float3 hDRMapXyz;

    if (!EnableBloom && !EnablePBSBloom)
    {
        hDRMapXyz = hDRMapSample.xyz;
    }
    else
    {
        hDRMapXyz = hDRMapSample.xyz * (value4 + 1.0) + value5;
    }

    if (EnableGodRays || EnableLensFlare)
    {
        hDRMapXyz += value2;

        if (EnableGodRays && EnableLensFlare)
        {
            hDRMapXyz += product;
        }
    }

    float value6;

    if (EnableFilmGrain)
    {
        value6 = hDRMapXyz.x * (frac(sin(dot(float2(g_grainParameters1.x + value.x, g_grainParameters2.x + value.y),
            float2(103.9184, 625.864))) * 43758.547) * g_grainParameters1.y + g_grainParameters2.y);
    }
    else
    {
        value6 = hDRMapXyz.x;
    }

    float value7;

    if (EnableFilmGrain)
    {
        value7 = hDRMapXyz.y * (frac(sin(dot(float2(sum1 + 1.0, sum2 + 1.0), float2(103.9184, 625.864))) * 43758.547)
            * g_grainParameters1.z + g_grainParameters2.z);
    }
    else
    {
        value7 = hDRMapXyz.y;
    }

    float value8;

    if (EnableFilmGrain)
    {
        value8 = hDRMapXyz.z * (frac(sin(dot(float2(input.texcoord1.x + g_grainParameters1.x, sum + 1.0),
            float2(103.9184, 625.864))) * 43758.547) * g_grainParameters1.w + g_grainParameters2.w);
    }
    else
    {
        value8 = hDRMapXyz.z;
    }

    float blended = lerp(g_vignetteParams.x, value6, product2);
    float blended1 = lerp(g_vignetteParams.y, value7, product2);
    float blended2 = lerp(g_vignetteParams.z, value8, product2);
    float ratio4, product7, ratio2, ratio3, product5, product6;

    if (ToneMappingFilter != 0)
    {
        ratio2 = blended / avgLumMapSample.x;
        ratio3 = blended1 / avgLumMapSample.x;
        ratio4 = blended2 / avgLumMapSample.x;
    }
    else
    {
        product5 = ratio1 * blended;
        product6 = ratio1 * blended1;
        product7 = ratio1 * blended2;
    }

    float value9;

    if (ToneMappingFilter == 1)
    {
        value9 = saturate(ratio3 * (ratio3 * 2.51 + 0.03) / (ratio3 * (ratio3 * 2.43 + 0.59) + 0.14));
    }
    else if (ToneMappingFilter == 0)
    {
        value9 = saturate((exp2(-1.0 / (max(product7, 0.0) * 2.0 + g_params.z)) - g_params.w) * g_params.x);
    }
    else
    {
        value9 = 1.0 - exp2(pow(ratio4, g_params.z) * -3.0);
    }

    float value10;

    if (ToneMappingFilter == 1)
    {
        value10 = saturate(ratio2 * (ratio2 * 2.51 + 0.03) / (ratio2 * (ratio2 * 2.43 + 0.59) + 0.14));
    }
    else if (ToneMappingFilter == 2)
    {
        value10 = 1.0 - exp2(pow(ratio2, g_params.z) * -3.0);
    }
    else
    {
        value10 = saturate((exp2(-1.0 / (max(product6, 0.0) * 2.0 + g_params.z)) - g_params.w) * g_params.x);
    }

    float value11;

    if (ToneMappingFilter == 1)
    {
        value11 = saturate(ratio4 * (ratio4 * 2.51 + 0.03) / (ratio4 * (ratio4 * 2.43 + 0.59) + 0.14));
    }
    else if (ToneMappingFilter == 0)
    {
        value11 = saturate((exp2(-1.0 / (max(product5, 0.0) * 2.0 + g_params.z)) - g_params.w) * g_params.x);
    }
    else
    {
        value11 = 1.0 - exp2(pow(ratio3, g_params.z) * -3.0);
    }

    float rgbCubeMap3DY = pow(value10, g_gammaCorrection.w);
    float rgbCubeMap3DZ = pow(value9, g_gammaCorrection.w);
    float power = pow(value11, g_gammaCorrection.w);
    float rgbCubeMap3DX;
    float3 blended3;
    float4 rgbCubeMap3DSample;

    if (EnableColorGrading && !IsLUT3D)
    {
        float product8 = min(rgbCubeMap3DZ, 1.0) * 0.9375;
        float product9 = min(power, 1.0) * 0.9375;
        float value12;

        if (ToneMappingFilter == 1)
        {
            value12 = product8;
        }
        else
        {
            value12 = product9;
            product9 = product8;
        }

        float sum5 = value12 + 0.03125;
        float sum6 = product9 + 0.0;
        float sum7 = min(rgbCubeMap3DY, 1.0) * 0.9375 + 0.03125;
        float value13;

        if (ToneMappingFilter != 0)
        {
            value13 = sum5;
        }
        else
        {
            value13 = sum7;
            sum7 = sum5;
        }

        float value14 = frac(sum6 * 16.0);
        float product10 = (sum6 * 16.0 - value14 + sum7) * 0.0625;

        blended3 = lerp(tex2Dlod(g_rgbCubeMapSampler, float4(float2(product10, value13), 0.0, 0.0)).xyz,
            tex2Dlod(g_rgbCubeMapSampler, float4(float2(product10 + 0.0625, value13 + 0.0), 0.0, 0.0)).xyz, value14);
    }
    else
    {
        if (ToneMappingFilter == 0)
        {
            rgbCubeMap3DX = power;
        }
        else
        {
            rgbCubeMap3DX = rgbCubeMap3DY;

            if (ToneMappingFilter == 1)
            {
                rgbCubeMap3DY = rgbCubeMap3DZ;
            }
            else
            {
                rgbCubeMap3DY = power;
            }

            if (ToneMappingFilter == 1)
            {
                rgbCubeMap3DZ = power;
            }
        }

        if (EnableColorGrading)
        {
            rgbCubeMap3DSample = g_rgbCubeMap3D.Sample(SS_FILTER_LINEAR_ADDRESS_CLAMP_shared,
                float3(rgbCubeMap3DX, rgbCubeMap3DY, rgbCubeMap3DZ));
        }
    }

    if (EnableColorGrading)
    {
        if (!IsLUT3D)
        {
            rgbCubeMap3DX = blended3.x;
        }
        else
        {
            rgbCubeMap3DX = rgbCubeMap3DSample.x;
        }

        if (!IsLUT3D)
        {
            rgbCubeMap3DY = blended3.y;
        }
        else
        {
            rgbCubeMap3DY = rgbCubeMap3DSample.y;
        }

        if (!IsLUT3D)
        {
            rgbCubeMap3DZ = blended3.z;
        }
        else
        {
            rgbCubeMap3DZ = rgbCubeMap3DSample.z;
        }
    }

    output.sv_target0 = float4(lerp(float3(rgbCubeMap3DX, rgbCubeMap3DY, rgbCubeMap3DZ), g_fadeParams.xyz,
        g_fadeParams.w), 0.0);

    return output;
}

technique CombinedHDRResolve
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
            DepthAccess = NONE;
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
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_enableBloom, g_enableColorGrading, g_enableFilmGrain, g_enableGodRays, g_enableLensFlare, g_enablePBSBloom, g_isLUT3D, g_postSettingsQuality, g_toneMappingFilter, g_useNewBloom);
    }
}

