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
float4 g_importanceSamplerDiffuseResultMapDRRParams;
float4 g_importanceSamplerSpecularResultMapDRRParams;
float4x4 g_probeInvertedViewMatrix;
float g_importanceSampleIterationCount;
float g_importanceSampleIterationIndex;
float g_multiplier;
float g_currentRoughness;
float g_currentSpecPower;
int g_type;
int g_readMipLevel;
int g_faceIndex;
int g_currentMip;
int g_totalMips;
float g_faceSize;
int g_numSkippedLastMips;
int g_shSetIndex;
bool g_useSolidAngle;
bool g_isSkyVisibility;
float g_probeHalfBound;
int g_currentCoefficientIndex;
float4 g_cubemapFaceTextureDRRParams;
float4 g_prevSHAccumulationTextureDRRParams;
float g_SHr[9];
float g_SHg[9];
float g_SHb[9];
float4 g_faceTexturePXDRRParams;
float4 g_faceTextureNXDRRParams;
float4 g_faceTexturePYDRRParams;
float4 g_faceTextureNYDRRParams;
float4 g_faceTexturePZDRRParams;
float4 g_faceTextureNZDRRParams;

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
Texture2D g_importanceSamplerDiffuseResultMap;
Texture2D g_importanceSamplerSpecularResultMap;
TextureCube g_baseCubeMap;
Texture2D g_colorTexture;
Texture2D g_weightsTexture;
Texture2D g_cubemapFaceTexture;
Texture2D g_prevSHAccumulationTexture;
Texture2D g_faceTexturePX;
Texture2D g_faceTextureNX;
Texture2D g_faceTexturePY;
Texture2D g_faceTextureNY;
Texture2D g_faceTexturePZ;
Texture2D g_faceTextureNZ;

SamplerState g_baseCubeMapSampler_shared {
        AddressU = WRAP;
        AddressV = WRAP;
        AddressW = WRAP;
        MinFilter = LINEAR;
        MagFilter = LINEAR;
        MipFilter = LINEAR;
        MaxAnisotropy = 1;
        MipLODBias = 0.0;
};
sampler g_colorTexturePOINTSampler = sampler_state
{
    Texture = g_colorTexture;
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

sampler g_faceTextureNXPOINTSampler = sampler_state
{
    Texture = g_faceTextureNX;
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

sampler g_faceTextureNYPOINTSampler = sampler_state
{
    Texture = g_faceTextureNY;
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

sampler g_faceTextureNZPOINTSampler = sampler_state
{
    Texture = g_faceTextureNZ;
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

sampler g_faceTexturePXPOINTSampler = sampler_state
{
    Texture = g_faceTexturePX;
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

sampler g_faceTexturePYPOINTSampler = sampler_state
{
    Texture = g_faceTexturePY;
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

sampler g_faceTexturePZPOINTSampler = sampler_state
{
    Texture = g_faceTexturePZ;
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

sampler g_hammersleyLUTPOINTSampler = sampler_state
{
    Texture = g_hammersleyLUT;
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

sampler g_prevSHAccumulationTexturePOINTSampler = sampler_state
{
    Texture = g_prevSHAccumulationTexture;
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

sampler g_weightsTexturePOINTSampler = sampler_state
{
    Texture = g_weightsTexture;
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

struct VS_OUTPUT
{
    float4 sv_position0 : SV_Position0;
    float3 texcoord0 : TEXCOORD0;
    float2 texcoord1 : TEXCOORD1;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
};

struct PS_OUTPUT_1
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

PS_OUTPUT fxo_entry1(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float2 sum = input.texcoord1 * 2.0 - 1.0;
    float3 direction = normalize(sum.x * g_probeInvertedViewMatrix[0].xyz - sum.y * 1.0
        * g_probeInvertedViewMatrix[1].xyz + g_probeInvertedViewMatrix[2].xyz);
    float product = g_importanceSampleIterationCount * 32.0;
    float value = frac(sin(dot(input.texcoord1, float2(25.9796, 156.466))) * 43758.547);
    float value1 = frac(sin(dot(1.0 - input.texcoord1.yx, float2(25.9796, 156.466))) * 43758.547);
    float product1 = g_currentRoughness * g_currentRoughness;
    float product2 = product1 * product1;
    float3 value2 = 0.999 < abs(direction.y) ? float3(0.0, 1.0, 0.0) : float3(0.0, 0.0, 1.0);
    float3 direction1 = normalize(value2.zxy * direction.zxy - direction.yzx * value2);
    float3 sum1 = direction * direction1.yzx - direction.yzx * direction1;
    bool condition = g_type == 1;
    float ratio = 1.0 / (g_currentSpecPower + 1.0);
    float ratio1 = 1.0 / exp2(float(g_numSkippedLastMips + g_totalMips - 1));
    float2 sum2 = sum - ratio1;
    float2 sum3 = ratio1 + sum;
    float3 product3 = sum2.yxy * sum2.xxy;
    float value3 = sqrt(product3.z + product3.y + 1.0);
    float product4 = min(value3, abs(product3.x)) * (1.0 / max(value3, abs(product3.x)));
    float product5 = product4 * product4;
    float sum4 = product5 * (product5 * (product5 * (product5 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
        + 0.999866;
    float sum5 = product4 * sum4 + (value3 < abs(product3.x) ? 1.5707964 - product4 * sum4 * 2.0 : 0.0);
    float value4 = min(value3, product3.x);
    float value5 = max(value3, product3.x);
    float2 product6 = sum3 * sum2.yx;
    float3 product7 = sum3.yxy * sum3.yxx;
    float2 value6 = sqrt(sum2 * sum2 + product7.xy + 1.0);
    float2 product8 = 1.0 / max(value6, abs(product6.yx)) * min(value6, abs(product6.yx));
    float2 product9 = product8 * product8;
    float2 sum6 = product9 * (product9 * (product9 * (product9 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
        + 0.999866;
    float2 sum7 = product8 * sum6 + (value6 < abs(product6.yx) ? 1.5707964 - sum6 * product8 * 2.0 : 0.0);
    float2 value7 = min(value6, product6.yx);
    float2 value8 = max(value6, product6.yx);
    float2 value9 = value8 >= -value8 && value7 < -value7 ? -sum7 : sum7;
    float sum8 = (value5 >= -value5 && value4 < -value4 ? -sum5 : sum5) - value9.x;
    float value10 = sqrt(product7.x + product7.y + 1.0);
    float product10 = min(value10, abs(product7.z)) * (1.0 / max(value10, abs(product7.z)));
    float product11 = product10 * product10;
    float sum9 = product11 * (product11 * (product11 * (product11 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
        + 0.999866;
    float sum10 = product10 * sum9 + (value10 < abs(product7.z) ? 1.5707964 - product10 * sum9 * 2.0 : 0.0);
    float value11 = min(value10, product7.z);
    float value12 = max(value10, product7.z);
    float value13 = g_useSolidAngle ? (value12 >= -value12 && value11 < -value11 ? -sum10 : sum10) + (sum8 - value9.y)
        : 1.0;
    float value14 = 0.0;
    int index = 0;
    float4 value15 = 0.0;

    [loop]
    while (index < 32)
    {
        float sum11 = g_importanceSampleIterationIndex * 32.0 + float(index);
        float value16 = frac(value + sum11 / product);
        int value17 = int(value1 * 8192.0 + sum11);
        float value18 = float(max(-value17, value17));
        float4 hammersleyLUTSample = tex2Dlod(g_hammersleyLUTPOINTSampler,
            float4(float2(frac(value18 * 0.0078125), value18 * 0.000061035156), 0.0, 0.0));
        float3 value23;

        if (g_type == 0)
        {
            float product12 = value16 * 6.283185;
            float value19 = sqrt((1.0 - hammersleyLUTSample.x)
                / (product2 * hammersleyLUTSample.x - hammersleyLUTSample.x + 1.0));
            float value20 = sqrt(1.0 - value19 * value19);

            value23 = value19 * direction
                + (value20 * cos(product12) * direction1 + sum1.yzx * (value20 * sin(product12)));
        }
        else
        {
            float product13 = value16 * 6.283185;
            float power = pow(hammersleyLUTSample.x, ratio);
            float value21 = sqrt(1.0 - power * power);
            float value22 = sin(product13);

            value23 = condition ? power * direction
                + (value21 * cos(product13) * direction1 + sum1.yzx * (value21 * value22)) : 0.0;
        }

        float dotProduct = dot(-direction, value23);
        float3 sum12 = value23 * -(dotProduct * 2.0) - direction;
        float factor = saturate(dot(direction, sum12));

        value14 += value13 * factor;
        index += 1;
        value15 += g_baseCubeMap.SampleLevel(g_baseCubeMapSampler_shared, sum12, 0.0) * (factor * value13);
    }

    output.sv_target0 = value15;
    output.sv_target1 = value14;

    return output;
}

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = input.texcoord1 * 2.0 - 1.0;
    float3 direction = normalize(sum.x * g_probeInvertedViewMatrix[0].xyz - sum.y * 1.0
        * g_probeInvertedViewMatrix[1].xyz + g_probeInvertedViewMatrix[2].xyz);
    float value;

    if (g_currentCoefficientIndex == 0)
    {
        value = 0.2820948;
    }
    else if (g_currentCoefficientIndex == 1)
    {
        value = direction.y * -0.48860252;
    }
    else if (g_currentCoefficientIndex == 2)
    {
        value = direction.z * 0.48860252;
    }
    else
    {
        float product = direction.x * -0.48860252;
        float3 product1 = direction * direction.yyz;
        bool4 condition = g_currentCoefficientIndex == int4(3, 4, 5, 6);
        float2 product2 = direction.xy * direction.z * -1.0925485;
        bool2 condition1 = g_currentCoefficientIndex == int2(7, 8);
        float product3 = (direction.x * direction.x - product1.y) * 0.54627424;
        float product4 = (product1.z * 3.0 - 1.0) * 0.31539157;

        value = condition.x ? product : condition.y ? product1.x * 1.0925485 : condition.z ? product2.y : condition.w
            ? product4 : condition1.x ? product2.x : condition1.y ? product3 : 0.0;
    }

    float ratio = 1.0 / exp2(float(g_totalMips - 1));
    float2 sum1 = sum - ratio;
    float2 sum2 = sum + ratio;
    float3 product5 = sum1.yxy * sum1.xxy;
    float value1 = sqrt(product5.z + product5.y + 1.0);
    float product6 = 1.0 / max(value1, abs(product5.x)) * min(value1, abs(product5.x));
    float product7 = product6 * product6;
    float sum3 = product7 * (product7 * (product7 * (product7 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
        + 0.999866;
    float sum4 = product6 * sum3 + (value1 < abs(product5.x) ? 1.5707964 - sum3 * product6 * 2.0 : 0.0);
    float value2 = min(value1, product5.x);
    float value3 = max(value1, product5.x);
    float2 product8 = sum2 * sum1.yx;
    float3 product9 = sum2.yxy * sum2.yxx;
    float2 value4 = sqrt(sum1 * sum1 + product9.xy + 1.0);
    float2 product10 = 1.0 / max(value4, abs(product8.yx)) * min(value4, abs(product8.yx));
    float2 product11 = product10 * product10;
    float2 sum5 = product11 * (product11 * (product11 * (product11 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
        + 0.999866;
    float2 sum6 = product10 * sum5 + (value4 < abs(product8.yx) ? 1.5707964 - sum5 * product10 * 2.0 : 0.0);
    float2 value5 = min(value4, product8.yx);
    float2 value6 = max(value4, product8.yx);
    float2 value7 = value6 >= -value6 && value5 < -value5 ? -sum6 : sum6;
    float sum7 = (value3 >= -value3 && value2 < -value2 ? -sum4 : sum4) - value7.x;
    float value8 = sqrt(product9.x + product9.y + 1.0);
    float product12 = min(value8, abs(product9.z)) * (1.0 / max(value8, abs(product9.z)));
    float product13 = product12 * product12;
    float sum8 = product13 * (product13 * (product13 * (product13 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
        + 0.999866;
    float sum9 = product12 * sum8 + (value8 < abs(product9.z) ? 1.5707964 - product12 * sum8 * 2.0 : 0.0);
    float value9 = min(value8, product9.z);
    float value10 = max(value8, product9.z);
    float value11 = g_useSolidAngle ? (value10 >= -value10 && value9 < -value9 ? -sum9 : sum9) + (sum7 - value7.y)
        : 1.0;
    float4 baseCubeMapSample = g_baseCubeMap.SampleLevel(g_baseCubeMapSampler_shared, direction, 0.0);
    bool condition2 = g_shSetIndex == 1;
    float value12 = baseCubeMapSample.w < g_farPlane.x * 0.99 ? 0.0 : 1.0;

    output.sv_target0 = float4(value11
        * (value * (condition2 ? (g_isSkyVisibility ? value12 : baseCubeMapSample.xyz * 2.0
        / (baseCubeMapSample.xyz * 2.0 + 1.0)) : baseCubeMapSample.xyz)), value11);

    return output;
}

PS_OUTPUT_1 fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = tex2D(g_prevSHAccumulationTexturePOINTSampler, float2(0.5, 0.5));

    return output;
}

PS_OUTPUT_1 fxo_entry4(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;

    output.sv_target0 = float4(tex2Dlod(g_colorTexturePOINTSampler,
        float4(input.texcoord1, 0.0, float(g_readMipLevel))).w < g_probeHalfBound ? 1.0 : 0.0, 0.0, 0.0, 0.0);

    return output;
}

PS_OUTPUT_1 fxo_entry5(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = input.texcoord1 * 2.0 - 1.0;
    float3 direction = normalize(sum.x * g_probeInvertedViewMatrix[0].xyz - sum.y * 1.0
        * g_probeInvertedViewMatrix[1].xyz + g_probeInvertedViewMatrix[2].xyz);
    float3 product = direction * float3(-0.48860252, -0.48860252, 0.48860252);
    float sum1 = product.x * g_SHr[3] * 0.6666667
        + (product.z * g_SHr[2] * 0.6666667 + (product.y * g_SHr[1] * 0.6666667 + g_SHr[0] * 0.2820948));
    float sum2 = product.x * g_SHg[3] * 0.6666667
        + (product.z * g_SHg[2] * 0.6666667 + (product.y * g_SHg[1] * 0.6666667 + g_SHg[0] * 0.2820948));
    float sum3 = product.x * g_SHb[3] * 0.6666667
        + (product.z * g_SHb[2] * 0.6666667 + (product.y * g_SHb[1] * 0.6666667 + g_SHb[0] * 0.2820948));
    float4 product1 = direction.xyzx * direction.yzzz;
    float3 product2 = product1.xyw * float3(1.0925485, -1.0925485, -1.0925485);
    float product3 = (product1.z * 3.0 - 1.0) * 0.31539157;
    float product4 = product2.x * g_SHr[4];
    float product5 = product2.x * g_SHg[4];
    float product6 = product2.x * g_SHb[4];
    float sum4 = product2.z * g_SHr[7] * 0.25
        + (product3 * g_SHr[6] * 0.25 + (product2.y * g_SHr[5] * 0.25 + (product4 * 0.25 + sum1)));
    float sum5 = product2.z * g_SHg[7] * 0.25
        + (product3 * g_SHg[6] * 0.25 + (product2.y * g_SHg[5] * 0.25 + (product5 * 0.25 + sum2)));
    float sum6 = product2.z * g_SHb[7] * 0.25
        + (product3 * g_SHb[6] * 0.25 + (product2.y * g_SHb[5] * 0.25 + (product6 * 0.25 + sum3)));
    float product7 = (direction.x * direction.x - direction.y * direction.y) * 0.54627424;

    output.sv_target0 = float4(direction,
        dot(float3(0.2125, 0.7154, 0.0721),
        float3(product7 * g_SHr[8] * 0.25 + sum4, product7 * g_SHg[8] * 0.25 + sum5, product7 * g_SHb[8] * 0.25
        + sum6)));

    return output;
}

PS_OUTPUT_1 fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    int value = g_totalMips - 1;
    float2 ratio = float2(0.5, -0.5) / (exp2(float(value)) / exp2(float(g_currentMip - 1)));
    float3 sum = ratio.yyx + input.texcoord1.xyx;
    float sum1 = ratio.x + input.texcoord1.y;
    float4 prevSHAccumulationTextureSample = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler,
        float4(sum.xy, 0.0, 0.0));
    float4 prevSHAccumulationTextureSample1 = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler,
        float4(sum.zy, 0.0, 0.0));

    output.sv_target0 = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler, float4(float2(sum.x, sum1), 0.0, 0.0))
        + (prevSHAccumulationTextureSample1 + prevSHAccumulationTextureSample
        + tex2Dlod(g_prevSHAccumulationTexturePOINTSampler, float4(float2(sum.z, sum1), 0.0, 0.0)));

    return output;
}

PS_OUTPUT_1 fxo_entry7(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float2 sum = 1.0 - input.texcoord1;
    int value = max(-g_faceIndex, g_faceIndex);
    float value3;
    float3 faceTexturePZXyz;

    if (value == 0)
    {
        float value1 = trunc(input.texcoord1.x * g_faceSize);

        if (value1 == 0.0)
        {
            value3 = 0.5;
            faceTexturePZXyz = tex2Dlod(g_faceTexturePZPOINTSampler,
                float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
        }
        else
        {
            float sum1 = g_faceSize - 1.0;

            if (sum1 == value1)
            {
                value3 = 0.5;
                faceTexturePZXyz = tex2Dlod(g_faceTextureNZPOINTSampler,
                    float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
            }
            else
            {
                float value2 = trunc(input.texcoord1.y * g_faceSize);

                if (sum1 == value2)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTextureNYPOINTSampler,
                        float4(input.texcoord1.yx, 0.0, float(g_readMipLevel))).xyz;
                }
                else if (value2 == 0.0)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTexturePYPOINTSampler,
                        float4(sum.yx, 0.0, float(g_readMipLevel))).xyz;
                }
                else
                {
                    value3 = 0.0;
                    faceTexturePZXyz = 0.0;
                }
            }
        }
    }
    else if (value == 1)
    {
        float value4 = trunc(input.texcoord1.x * g_faceSize);

        if (value4 == 0.0)
        {
            value3 = 0.5;
            faceTexturePZXyz = tex2Dlod(g_faceTextureNZPOINTSampler,
                float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
        }
        else
        {
            float sum2 = g_faceSize - 1.0;

            if (sum2 == value4)
            {
                value3 = 0.5;
                faceTexturePZXyz = tex2Dlod(g_faceTexturePZPOINTSampler,
                    float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
            }
            else
            {
                float value5 = trunc(input.texcoord1.y * g_faceSize);

                if (sum2 == value5)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTextureNYPOINTSampler,
                        float4(sum.yx, 0.0, float(g_readMipLevel))).xyz;
                }
                else if (value5 == 0.0)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTexturePYPOINTSampler,
                        float4(input.texcoord1.yx, 0.0, float(g_readMipLevel))).xyz;
                }
                else
                {
                    value3 = 0.0;
                    faceTexturePZXyz = 0.0;
                }
            }
        }
    }
    else if (value == 2)
    {
        float value6 = trunc(input.texcoord1.x * g_faceSize);

        if (value6 == 0.0)
        {
            value3 = 1.0;
            faceTexturePZXyz = tex2Dlod(g_faceTextureNXPOINTSampler,
                float4(input.texcoord1.yx, 0.0, float(g_readMipLevel))).xyz;
        }
        else
        {
            float sum3 = g_faceSize - 1.0;

            if (sum3 == value6)
            {
                value3 = 1.0;
                faceTexturePZXyz = tex2Dlod(g_faceTexturePXPOINTSampler,
                    float4(sum.yx, 0.0, float(g_readMipLevel))).xyz;
            }
            else
            {
                float value7 = trunc(input.texcoord1.y * g_faceSize);

                if (sum3 == value7)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTexturePZPOINTSampler,
                        float4(input.texcoord1 * float2(1.0, -1.0) + float2(0.0, 1.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else if (value7 == 0.0)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTextureNZPOINTSampler,
                        float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else
                {
                    value3 = 0.0;
                    faceTexturePZXyz = 0.0;
                }
            }
        }
    }
    else if (value == 3)
    {
        float value8 = trunc(input.texcoord1.x * g_faceSize);

        if (value8 == 0.0)
        {
            value3 = 1.0;
            faceTexturePZXyz = tex2Dlod(g_faceTextureNXPOINTSampler, float4(sum.yx, 0.0, float(g_readMipLevel))).xyz;
        }
        else
        {
            float sum4 = g_faceSize - 1.0;

            if (sum4 == value8)
            {
                value3 = 1.0;
                faceTexturePZXyz = tex2Dlod(g_faceTexturePXPOINTSampler,
                    float4(input.texcoord1.yx, 0.0, float(g_readMipLevel))).xyz;
            }
            else
            {
                float value9 = trunc(input.texcoord1.y * g_faceSize);

                if (sum4 == value9)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTextureNZPOINTSampler,
                        float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else if (value9 == 0.0)
                {
                    value3 = 0.5;
                    faceTexturePZXyz = tex2Dlod(g_faceTexturePZPOINTSampler,
                        float4(input.texcoord1 * float2(1.0, -1.0) + float2(0.0, 1.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else
                {
                    value3 = 0.0;
                    faceTexturePZXyz = 0.0;
                }
            }
        }
    }
    else if (value == 4)
    {
        float value10 = trunc(input.texcoord1.x * g_faceSize);

        if (value10 == 0.0)
        {
            value3 = 1.0;
            faceTexturePZXyz = tex2Dlod(g_faceTextureNXPOINTSampler,
                float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
        }
        else
        {
            float sum5 = g_faceSize - 1.0;

            if (sum5 == value10)
            {
                value3 = 1.0;
                faceTexturePZXyz = tex2Dlod(g_faceTexturePXPOINTSampler,
                    float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
            }
            else
            {
                float value11 = trunc(input.texcoord1.y * g_faceSize);

                if (sum5 == value11)
                {
                    value3 = 1.0;
                    faceTexturePZXyz = tex2Dlod(g_faceTextureNYPOINTSampler,
                        float4(input.texcoord1 * float2(1.0, -1.0) + float2(0.0, 1.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else if (value11 == 0.0)
                {
                    value3 = 1.0;
                    faceTexturePZXyz = tex2Dlod(g_faceTexturePYPOINTSampler,
                        float4(input.texcoord1 * float2(1.0, -1.0) + float2(0.0, 1.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else
                {
                    value3 = 0.0;
                    faceTexturePZXyz = 0.0;
                }
            }
        }
    }
    else if (value == 5)
    {
        float value12 = trunc(input.texcoord1.x * g_faceSize);

        if (value12 == 0.0)
        {
            value3 = 1.0;
            faceTexturePZXyz = tex2Dlod(g_faceTexturePXPOINTSampler,
                float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
        }
        else
        {
            float sum6 = g_faceSize - 1.0;

            if (sum6 == value12)
            {
                value3 = 1.0;
                faceTexturePZXyz = tex2Dlod(g_faceTextureNXPOINTSampler,
                    float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
            }
            else
            {
                float value13 = trunc(input.texcoord1.y * g_faceSize);

                if (sum6 == value13)
                {
                    value3 = 1.0;
                    faceTexturePZXyz = tex2Dlod(g_faceTextureNYPOINTSampler,
                        float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else if (value13 == 0.0)
                {
                    value3 = 1.0;
                    faceTexturePZXyz = tex2Dlod(g_faceTexturePYPOINTSampler,
                        float4(input.texcoord1 * float2(-1.0, 1.0) + float2(1.0, 0.0), 0.0, float(g_readMipLevel))).xyz;
                }
                else
                {
                    value3 = 0.0;
                    faceTexturePZXyz = 0.0;
                }
            }
        }
    }
    else
    {
        if (-1 != 0)
        {
            discard;
        }

        value3 = 0.0;
        faceTexturePZXyz = 0.0;
    }

    output.sv_target0 = float4(faceTexturePZXyz, value3);

    return output;
}

PS_OUTPUT_1 fxo_entry8(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    float value = float(g_readMipLevel);

    output.sv_target0 = tex2Dlod(g_colorTexturePOINTSampler, float4(input.texcoord1, 0.0, value)) * g_multiplier
        / max(tex2Dlod(g_weightsTexturePOINTSampler, float4(input.texcoord1, 0.0, value)).x, 0.00001);

    return output;
}

PS_OUTPUT_1 fxo_entry9(VS_OUTPUT input)
{
    PS_OUTPUT_1 output;
    int value = g_totalMips - 1;
    float2 ratio = float2(0.5, -0.5) / (exp2(float(value)) / exp2(float(g_currentMip - 1)));
    float3 sum = ratio.yyx + input.texcoord1.xyx;
    float4 prevSHAccumulationTextureSample = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler,
        float4(sum.xy, 0.0, 0.0));
    float4 prevSHAccumulationTextureSample1 = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler,
        float4(sum.zy, 0.0, 0.0));
    float sum1 = ratio.x + input.texcoord1.y;
    float4 prevSHAccumulationTextureSample2 = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler,
        float4(float2(sum.z, sum1), 0.0, 0.0));
    float4 prevSHAccumulationTextureSample3 = tex2Dlod(g_prevSHAccumulationTexturePOINTSampler,
        float4(float2(sum.x, sum1), 0.0, 0.0));
    float value1 = max(max(prevSHAccumulationTextureSample3.w, prevSHAccumulationTextureSample2.w),
        max(prevSHAccumulationTextureSample1.w, prevSHAccumulationTextureSample.w));
    float4 prevSHAccumulationTextureXyzw;

    if (prevSHAccumulationTextureSample.w == value1)
    {
        prevSHAccumulationTextureXyzw = prevSHAccumulationTextureSample;
    }
    else if (prevSHAccumulationTextureSample1.w == value1)
    {
        prevSHAccumulationTextureXyzw = prevSHAccumulationTextureSample1;
    }
    else if (prevSHAccumulationTextureSample2.w == value1)
    {
        prevSHAccumulationTextureXyzw = prevSHAccumulationTextureSample2;
    }
    else
    {
        prevSHAccumulationTextureXyzw = prevSHAccumulationTextureSample3;
    }

    output.sv_target0 = prevSHAccumulationTextureXyzw;

    return output;
}

technique ACCUMULATE
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1();
    }
}

technique ACCUMULATE_SH
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2();
    }
}

technique AccumulateSHCoefficient
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique DEPTH_MASK
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4();
    }
}

technique DOMINANT_DIRECTION_SH
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry5();
    }
}

technique DOWNSCALE_SH
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

technique FIXUP_EDGES
{
    pass P0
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
            ColorWriteMask0 = RED | GREEN | BLUE;
            ColorWriteMask1 = NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique RESOLVE
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry8();
    }
}

technique RESOLVE_DOMINANT_DIRECTION_SH
{
    pass P0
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry9();
    }
}

