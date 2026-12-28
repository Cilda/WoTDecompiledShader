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

struct MeshParticleInstance
{
    float4 mulColor;
    float4 lightingParams;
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
float4 g_cloudsShadowParams = float4(1.0, 0.0, 0.0, 0.0);
float4x4 g_cloudsShadowProjMat0;
float4x4 g_cloudsShadowProjMat1;
float g_ditherCoeff < bool exposed = true; string Name = "Dithering coefficient"; string GroupName = "Dithering"; float4 range = {0, 100, 1, 1}; > = 100.0;
bool g_enableVisTunnel < bool exposed = false; string name = "Enable Visibility Tunnel"; string groupName = "Visibility Tunnel"; >;
float4 g_colorRTDRRParams;
float g_aspect_ratio : USER_ASPECT_RATIO = 0.75;
MeshParticleInstance g_meshParticlesInstancingStream[16];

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
selection int g_offscreenMode = 0 : [0, 1, 2];
selection int g_particleQuality = 4 : [5, 0, 1, 2, 3, 4];
selection int g_particleTransformMode = 0 : [0, 1, 2];
selection int g_particleTransparencyMode = 0 : [0, 1];
selection int g_particleDebugMode = 0 : [0, 1, 2, 3, 4];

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
Texture2D g_cloudsShadowMap0;
Texture2D g_cloudsShadowMap1;
Texture2D g_particlesScalerRT;
Texture2D g_particlesOverdrawRT;
Texture2D g_colorRT;
Texture2D diffuseMap;

sampler ColorSampler = sampler_state
{
    Texture = diffuseMap;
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

sampler g_visTunnelParticlesSampler = sampler_state
{
    Texture = g_visTunnelParticlesTex;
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
    float4 color0 : COLOR0;
    float texcoord2 : TEXCOORD2;
    nointerpolation float texcoord3 : TEXCOORD3;
    nointerpolation float texcoord4 : TEXCOORD4;
    nointerpolation float2 texcoord5 : TEXCOORD5;
};

struct PS_OUTPUT
{
    float4 sv_target0 : SV_Target0;
};

struct VS_INPUT
{
    float3 position0 : POSITION0;
    float3 texcoord0 : TEXCOORD0;
    float4 texcoord1 : TEXCOORD1;
    float4 color0 : COLOR0;
    float4 texcoord2 : TEXCOORD2;
    float4 texcoord3 : TEXCOORD3;
    float4 texcoord4 : TEXCOORD4;
    float4 texcoord5 : TEXCOORD5;
    float3 texcoord6 : TEXCOORD6;
    float4 texcoord7 : TEXCOORD7;
    float3 normal0 : NORMAL0;
    float3 binormal0 : BINORMAL0;
    float2 tangent0 : TANGENT0;
    float2 color1 : COLOR1;
};

VS_OUTPUT fxo_entry0(VS_INPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    VS_OUTPUT output;
    float2 sum = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
    float3 sum2 = input.position0 - g_cameraPos.xyz;
    float3 sum3 = normalize(sum2) * input.texcoord1.y + input.position0;
    float product9 = max(dot(g_sh9[2], float4(1.0, -g_cameraDir.yzx)), 0.0001) * input.texcoord3.x;
    float3 product10 = (input.texcoord3.z + input.texcoord3.y) * g_sunLight.m_color.xyz;
    float sum8 = product10.x + max(dot(g_sh9[0], float4(1.0, -g_cameraDir.yzx)), 0.0001) * input.texcoord3.x;
    float sum9 = product10.y + max(dot(g_sh9[1], float4(1.0, -g_cameraDir.yzx)), 0.0001) * input.texcoord3.x;
    float factor3 = saturate(input.texcoord3.w);

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.color0.xyz = float3((sum8 + factor3) * input.color0.x, (sum9 + factor3) * input.color0.y,
        (product10.z + product9 + factor3) * input.color0.z);
    output.texcoord3 = input.texcoord2.x;
    output.texcoord5 = input.texcoord1.zw;

    float product, sum1, value2;
    float2 product2, product1, product5, product6;
    float3 direction;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));
        product1 = input.texcoord0.yz * sum.y;

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product, input.texcoord0.yz));
        float2 sum5 = sum4.yz - dotProduct1 * input.texcoord0.yz;

        direction = normalize(float3(sum5.y, sum4.x - dotProduct1 * product, sum5.x));
        product5 = input.texcoord0.yz * direction.xy;
        product6 = direction.yz * input.texcoord0.yz;
    }
    else
    {
        sum1 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product2 = sum * abs(input.texcoord0.x);
            value2 = product2.x;
        }
    }

    float value3;

    if (ParticleTransformMode == 2)
    {
        value2 = (product6.y - product5.x) * sum.x + product * sum.y;
    }
    else if (ParticleTransformMode == 1)
    {
        value3 = product2.y;
    }

    float value4;

    if (ParticleTransformMode == 2)
    {
        value3 = (direction.x * product - product5.y) * sum.x + product1.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value4 = sum1 * abs(input.texcoord0.x);
    }

    if (ParticleTransformMode == 2)
    {
        value4 = (product6.x - product * direction.z) * sum.x + product1.y;
    }

    float factor1, product4;
    float2 product3;
    float4 transformed, transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed = mul(float4(float3(value2 + sum3.x, value3 + sum3.y, value4 + sum3.z), 1.0), g_viewProjMat);
    }
    else
    {
        float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;

        product3 = ratio * sum;
        product4 = ratio * sum1;
        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
        factor1 = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
    }

    bool condition1;
    float sum7;
    float3 product8;

    if (ParticleQuality != 5)
    {
        float dotProduct = dot(sum2, sum2);
        float value1 = max(dotProduct * rsqrt(dotProduct) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0);
        float product7 = (0.001 < abs(sum2.y) ? sum2.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
        float value5 = exp2(-product7);
        float sum6 = 1.0 - min(exp2(-(value1 * ((1.0 - value5) * g_fogParamsView.x / product7))), 1.0);
        float4 factor2 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
        float2 value6 = max(factor2.yw, factor2.xz);
        float value7 = max(value6.y, value6.x);
        float blended = lerp(sum6, 1.0, 0.0 != g_fogParams.m_colorEdgeFog.w
            ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
            * g_fogParams.m_scatterStartEnabled.w) * value7 : 0.0);

        sum7 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
        product8 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
        condition1 = 0.0 != g_localFogForwardEnable.x;
    }

    bool condition2;
    uint value14, value19, value20, value15;
    uint3 value17;

    if (ParticleTransparencyMode == 0)
    {
        float factor = saturate(length(sum3 - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelParticlesParams.workingDistance);
        uint value8 = asuint(factor) >> 16u & 32768u;
        int value9 = 113 - int(asuint(factor) >> 23u & 255u);
        uint3 value10 = asuint(factor) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
        uint value11 = value9 < 24 ? value10.x + 0x800000u >> uint(value9) : 0u;
        uint value12 = 0x47ffe000u < value10.y ? 31743u : value10.y < 0x38800000u ? value11 >> 13u : value10.y
            + 0xc8000000u >> 13u;
        uint value13 = (asuint(factor) | (asuint(factor) >> 13u | asuint(factor) >> 3u)) & 1023u;

        value14 = value8 + ((value10.z == 0x7f800000u ? (value10.x != 0u ? value13 + 31744u : 31744u) : value12)
            & 32767u);

        float factor4 = saturate(input.texcoord2.y);

        value15 = asuint(factor4) >> 16u & 32768u;

        int value16 = 113 - int(asuint(factor4) >> 23u & 255u);

        value17 = asuint(factor4) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);

        uint value18 = value16 < 24 ? value17.x + 0x800000u >> uint(value16) : 0u;

        value19 = 0x47ffe000u < value17.y ? 31743u : value17.y < 0x38800000u ? value18 >> 13u : value17.y
            + 0xc8000000u >> 13u;
        value20 = ((asuint(factor4) | (asuint(factor4) >> 13u | asuint(factor4) >> 3u)) & 1023u) + 31744u;
        condition2 = value17.x != 0u;
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0 = float4(product3.x * g_aspect_ratio + transformed1.x, product3.y + transformed1.y,
            product4 + transformed1.z - transformed1.w * (0.0001 >= factor1 ? 1.0 : 0.0), transformed1.w);
    }
    else
    {
        output.sv_position0 = transformed;
    }

    if (ParticleQuality == 5)
    {
        output.texcoord1 = 0.0;
    }
    else
    {
        output.texcoord1 = float4(condition1 ? product8 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
            : product8, condition1 ? sum7 * g_localFogForwardParams.w : sum7);
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor1 * input.color0.w;
    }
    else
    {
        output.color0.w = input.color0.w;
        output.texcoord2 = transformed.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.texcoord2 = transformed1.w;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.texcoord4 = asfloat((value15
            + ((value17.z == 0x7f800000u ? (condition2 ? value20 : 31744u) : value19) & 32767u) << 16u) + value14);
    }
    else
    {
        output.texcoord4 = input.texcoord2.y;
    }

    return output;
}

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int ParticleDebugMode, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float product1;

    if (ParticleTransformMode == 2)
    {
        product1 = product.w * saturate((input.texcoord2 - input.texcoord5.x)
            / (input.texcoord5.y - input.texcoord5.x));
    }
    else if (ParticleTransparencyMode == 0)
    {
        product1 = product.w;
    }

    float product2;

    if (ParticleTransparencyMode == 0)
    {
        uint value = asuint(input.texcoord4) & 65535u;
        uint value1 = asuint(input.texcoord4) >> 16u;
        uint2 value2 = asuint(input.texcoord4) & uint2(31744u, 1023u);
        uint2 value3 = value1 & uint2(31744u, 1023u);
        uint value4 = value2.y >> 8u;
        uint value5 = value3.y >> 8u;
        bool condition = value4 != 0u;
        uint value6 = condition ? value4 : value2.y;
        bool condition1 = value5 != 0u;
        uint value7 = condition1 ? value5 : value3.y;
        uint value8 = value6 >> 4u;
        uint value9 = value7 >> 4u;
        bool condition2 = value8 != 0u;
        uint value10 = condition2 ? value8 : value6;
        bool condition3 = value9 != 0u;
        uint value11 = condition3 ? value9 : value7;
        int2 value12 = condition ? int2(8, 12) : int2(0, 4);
        int2 value13 = condition1 ? int2(8, 12) : int2(0, 4);
        int value14 = condition2 ? value12.y : value12.x;
        int value15 = condition3 ? value13.y : value13.x;
        uint value16 = value10 >> 2u;
        uint value17 = value11 >> 2u;
        bool condition4 = value16 != 0u;
        bool condition5 = value17 != 0u;
        int value18 = condition4 ? value14 + 2 : value14;
        int value19 = condition5 ? value15 + 2 : value15;
        bool condition8 = value2.x == 31744u;
        bool condition9 = value3.x == 31744u;
        uint value26 = value << 13u & 0x7fe000u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value << 16u & 0x80000000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = condition8 ? value26 + 0x7f800000u : (value >> 10u << 23u & 0xf800000u) + 0x38000000u + value26;
        uint value31 = condition9 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        bool2 condition6 = value2 != 0u;
        int value20 = condition6.y ? 10 - ((condition4 ? value16 : value10) >> 1u != 0u ? value18 + 1 : value18) : 11;
        int value22 = int(value2.y) << value20;
        int value24 = 947912704 - (value20 << 23);
        bool2 condition7 = value3 != 0u;
        int value21 = condition7.y ? 10 - ((condition5 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        uint value32 = value28 + ((condition6.x ? value30
            : uint(condition6.y ? value24 + (value22 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value33 = value29 + ((condition7.x ? value31
            : uint(condition7.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value32), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product2 = product1 * max(saturate(asfloat(value32)),
            max(max(asfloat(value33), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product2 < 0.0001)
        {
            discard;
        }
    }
    else
    {
        if (ParticleTransformMode != 2)
        {
            if (product.w < input.texcoord4)
            {
                discard;
            }
        }
        else if (product1 < input.texcoord4)
        {
            discard;
        }

        output.sv_target0.xyz = product.xyz;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0.xyz = product.xyz * product2;
        output.sv_target0.w = saturate(product2 * input.texcoord3);
    }
    else if (ParticleTransformMode != 2)
    {
        output.sv_target0.w = saturate(product.w);
    }
    else
    {
        output.sv_target0.w = saturate(product1);
    }

    return output;
}

VS_OUTPUT fxo_entry2(VS_INPUT input, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    VS_OUTPUT output;
    float2 sum = input.binormal0.xy * input.color1.y + (input.normal0.xy * input.color1.x + input.texcoord6.xy);
    float3 sum2 = input.position0 - g_cameraPos.xyz;
    float dotProduct = dot(sum2, sum2);
    float3 sum3 = normalize(sum2) * input.texcoord1.y + input.position0;
    float value1 = max(dotProduct * rsqrt(dotProduct) - g_fogParams.m_densityHeightFalloffDistance.z, 0.0);
    float product7 = (0.001 < abs(sum2.y) ? sum2.y : 0.001) * g_fogParams.m_densityHeightFalloffDistance.y;
    float value5 = exp2(-product7);
    float sum6 = 1.0 - min(exp2(-(value1 * ((1.0 - value5) * g_fogParamsView.x / product7))), 1.0);
    float4 factor2 = saturate((input.position0.xzxz - g_fogParams.m_innerBB) * g_fogParams.m_outerBB);
    float2 value6 = max(factor2.yw, factor2.xz);
    float value7 = max(value6.y, value6.x);
    float blended = lerp(sum6, 1.0, 0.0 != g_fogParams.m_colorEdgeFog.w
        ? saturate((g_fogParams.m_scatterStartEnabled.z - input.position0.y * 0.001)
        * g_fogParams.m_scatterStartEnabled.w) * value7 : 0.0);
    float sum7 = 1.0 - blended * g_fogParams.m_scatterStartEnabled.y;
    float3 product8 = blended * g_fogParams.m_colorEdgeFog.xyz * g_fogParams.m_scatterStartEnabled.y;
    bool condition1 = 0.0 != g_localFogForwardEnable.x;
    float product9 = max(dot(g_sh9[2], float4(1.0, -g_cameraDir.yzx)), 0.0001) * input.texcoord3.x;
    float3 product10 = (input.texcoord3.z + input.texcoord3.y) * g_sunLight.m_color.xyz;
    float sum8 = product10.x + max(dot(g_sh9[0], float4(1.0, -g_cameraDir.yzx)), 0.0001) * input.texcoord3.x;
    float sum9 = product10.y + max(dot(g_sh9[1], float4(1.0, -g_cameraDir.yzx)), 0.0001) * input.texcoord3.x;
    float factor3 = saturate(input.texcoord3.w);

    output.texcoord0 = input.tangent0.xyxy * input.color1.xyxy + input.texcoord7;
    output.texcoord1 = float4(condition1 ? product8 * g_localFogForwardParams.w + g_localFogForwardParams.xyz
        : product8, condition1 ? sum7 * g_localFogForwardParams.w : sum7);
    output.color0.xyz = float3((factor3 + sum8) * input.color0.x, (factor3 + sum9) * input.color0.y,
        (factor3 + (product10.z + product9)) * input.color0.z);
    output.texcoord3 = input.texcoord2.x;
    output.texcoord5 = input.texcoord1.zw;

    float product, sum1, value2;
    float2 product2, product1, product5, product6;
    float3 direction;

    if (ParticleTransformMode == 2)
    {
        bool condition = input.texcoord0.x < 0.0;
        int value = 0.0 < input.texcoord0.x ? 1 : 0;

        product = sqrt(1.0 - min(dot(input.texcoord0.yz, input.texcoord0.yz), 1.0))
            * float(value + (condition ? -1 : 0));
        product1 = input.texcoord0.yz * sum.y;

        float3 sum4 = sum3 - g_cameraPos.xyz;
        float dotProduct1 = dot(sum4, float3(product, input.texcoord0.yz));
        float2 sum5 = sum4.yz - dotProduct1 * input.texcoord0.yz;

        direction = normalize(float3(sum5.y, sum4.x - dotProduct1 * product, sum5.x));
        product5 = input.texcoord0.yz * direction.xy;
        product6 = direction.yz * input.texcoord0.yz;
    }
    else
    {
        sum1 = input.binormal0.z * input.color1.y + (input.normal0.z * input.color1.x + input.texcoord6.z);

        if (ParticleTransformMode == 1)
        {
            product2 = sum * abs(input.texcoord0.x);
            value2 = product2.x;
        }
    }

    float value3;

    if (ParticleTransformMode == 2)
    {
        value2 = (product6.y - product5.x) * sum.x + product * sum.y;
    }
    else if (ParticleTransformMode == 1)
    {
        value3 = product2.y;
    }

    float value4;

    if (ParticleTransformMode == 2)
    {
        value3 = (direction.x * product - product5.y) * sum.x + product1.x;
    }
    else if (ParticleTransformMode == 1)
    {
        value4 = sum1 * abs(input.texcoord0.x);
    }

    if (ParticleTransformMode == 2)
    {
        value4 = (product6.x - product * direction.z) * sum.x + product1.y;
    }

    float factor1, product4;
    float2 product3;
    float4 transformed, transformed1;

    if (ParticleTransformMode != 0)
    {
        transformed = mul(float4(float3(value2 + sum3.x, value3 + sum3.y, value4 + sum3.z), 1.0), g_viewProjMat);
    }
    else
    {
        float ratio = abs(input.texcoord0.x) / g_lodCameraPos.w;

        product3 = ratio * sum;
        product4 = ratio * sum1;
        transformed1 = mul(float4(sum3, 1.0), g_viewProjMat);
        factor1 = saturate((transformed1.w - input.texcoord1.z) / (input.texcoord1.w - input.texcoord1.z));
    }

    bool condition2;
    uint value14, value19, value20, value15;
    uint3 value17;

    if (ParticleTransparencyMode == 0)
    {
        float factor = saturate(length(sum3 - g_lodCameraPos.xyz) * g_lodCameraPos.w
            / g_visTunnelParticlesParams.workingDistance);
        uint value8 = asuint(factor) >> 16u & 32768u;
        int value9 = 113 - int(asuint(factor) >> 23u & 255u);
        uint3 value10 = asuint(factor) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);
        uint value11 = value9 < 24 ? value10.x + 0x800000u >> uint(value9) : 0u;
        uint value12 = 0x47ffe000u < value10.y ? 31743u : value10.y < 0x38800000u ? value11 >> 13u : value10.y
            + 0xc8000000u >> 13u;
        uint value13 = (asuint(factor) | (asuint(factor) >> 13u | asuint(factor) >> 3u)) & 1023u;

        value14 = value8 + ((value10.z == 0x7f800000u ? (value10.x != 0u ? value13 + 31744u : 31744u) : value12)
            & 32767u);

        float factor4 = saturate(input.texcoord2.y);

        value15 = asuint(factor4) >> 16u & 32768u;

        int value16 = 113 - int(asuint(factor4) >> 23u & 255u);

        value17 = asuint(factor4) & uint3(0x7fffffu, 0x7fffffffu, 0x7f800000u);

        uint value18 = value16 < 24 ? value17.x + 0x800000u >> uint(value16) : 0u;

        value19 = 0x47ffe000u < value17.y ? 31743u : value17.y < 0x38800000u ? value18 >> 13u : value17.y
            + 0xc8000000u >> 13u;
        value20 = ((asuint(factor4) | (asuint(factor4) >> 13u | asuint(factor4) >> 3u)) & 1023u) + 31744u;
        condition2 = value17.x != 0u;
    }

    if (ParticleTransformMode == 0)
    {
        output.sv_position0 = float4(product3.x * g_aspect_ratio + transformed1.x, product3.y + transformed1.y,
            product4 + transformed1.z - transformed1.w * (0.0001 >= factor1 ? 1.0 : 0.0), transformed1.w);
    }
    else
    {
        output.sv_position0 = transformed;
        output.color0.w = input.color0.w;
    }

    if (ParticleTransformMode == 0)
    {
        output.color0.w = factor1 * input.color0.w;
        output.texcoord2 = transformed1.w;
    }
    else
    {
        output.texcoord2 = transformed.w;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.texcoord4 = asfloat((value15
            + ((value17.z == 0x7f800000u ? (condition2 ? value20 : 31744u) : value19) & 32767u) << 16u) + value14);
    }
    else
    {
        output.texcoord4 = input.texcoord2.y;
    }

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input, uniform int ParticleQuality, uniform int ParticleTransformMode,
    uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float product1;

    if (ParticleTransformMode == 2)
    {
        product1 = product.w * saturate((input.texcoord2 - input.texcoord5.x)
            / (input.texcoord5.y - input.texcoord5.x));
    }
    else if (ParticleTransparencyMode == 0)
    {
        product1 = product.w;
    }

    float product4;
    float3 product3;

    if (ParticleTransparencyMode == 0)
    {
        uint value = asuint(input.texcoord4) & 65535u;
        uint value1 = asuint(input.texcoord4) >> 16u;
        uint2 value2 = asuint(input.texcoord4) & uint2(31744u, 1023u);
        uint2 value3 = value1 & uint2(31744u, 1023u);
        uint value4 = value2.y >> 8u;
        uint value5 = value3.y >> 8u;
        bool condition = value4 != 0u;
        uint value6 = condition ? value4 : value2.y;
        bool condition1 = value5 != 0u;
        uint value7 = condition1 ? value5 : value3.y;
        uint value8 = value6 >> 4u;
        uint value9 = value7 >> 4u;
        bool condition2 = value8 != 0u;
        uint value10 = condition2 ? value8 : value6;
        bool condition3 = value9 != 0u;
        uint value11 = condition3 ? value9 : value7;
        int2 value12 = condition ? int2(8, 12) : int2(0, 4);
        int2 value13 = condition1 ? int2(8, 12) : int2(0, 4);
        int value14 = condition2 ? value12.y : value12.x;
        int value15 = condition3 ? value13.y : value13.x;
        uint value16 = value10 >> 2u;
        uint value17 = value11 >> 2u;
        bool condition4 = value16 != 0u;
        bool condition5 = value17 != 0u;
        int value18 = condition4 ? value14 + 2 : value14;
        int value19 = condition5 ? value15 + 2 : value15;
        bool condition8 = value2.x == 31744u;
        bool condition9 = value3.x == 31744u;
        uint value26 = value << 13u & 0x7fe000u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value << 16u & 0x80000000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = condition8 ? value26 + 0x7f800000u : (value >> 10u << 23u & 0xf800000u) + 0x38000000u + value26;
        uint value31 = condition9 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        bool2 condition6 = value2 != 0u;
        int value20 = condition6.y ? 10 - ((condition4 ? value16 : value10) >> 1u != 0u ? value18 + 1 : value18) : 11;
        int value22 = int(value2.y) << value20;
        int value24 = 947912704 - (value20 << 23);
        bool2 condition7 = value3 != 0u;
        int value21 = condition7.y ? 10 - ((condition5 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        uint value32 = value28 + ((condition6.x ? value30
            : uint(condition6.y ? value24 + (value22 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value33 = value29 + ((condition7.x ? value31
            : uint(condition7.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value32), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));
        float product2 = product1
            * max(saturate(asfloat(value32)),
            max(max(asfloat(value33), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product2 < 0.0001)
        {
            discard;
        }

        product3 = product.xyz * product2;
        product4 = product2 * input.texcoord3;
    }
    else
    {
        if (ParticleTransformMode != 2)
        {
            if (product.w < input.texcoord4)
            {
                discard;
            }
        }
        else if (product1 < input.texcoord4)
        {
            discard;
        }

        if (ParticleQuality != 5)
        {
            product3 = product.xyz;
        }
    }

    float3 value34;

    if (ParticleQuality != 5 && ParticleTransparencyMode == 0)
    {
        value34 = product4 * input.texcoord1.xyz;
    }
    else if (ParticleQuality != 5)
    {
        value34 = input.texcoord1.xyz;
    }

    if (ParticleQuality != 5)
    {
        output.sv_target0.xyz = product3 * input.texcoord1.w + value34;
    }
    else if (ParticleTransparencyMode == 0)
    {
        output.sv_target0.xyz = product3;
    }
    else
    {
        output.sv_target0.xyz = product.xyz;
    }

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0.w = saturate(product4);
    }
    else if (ParticleTransformMode != 2)
    {
        output.sv_target0.w = saturate(product.w);
    }
    else
    {
        output.sv_target0.w = saturate(product1);
    }

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform int ParticleTransformMode, uniform int ParticleTransparencyMode)
{
    PS_OUTPUT output;
    float4 product = tex2D(ColorSampler, input.texcoord0.xy) * input.color0;
    float product1;

    if (ParticleTransformMode == 2)
    {
        product1 = product.w * saturate((input.texcoord2 - input.texcoord5.x)
            / (input.texcoord5.y - input.texcoord5.x));
    }
    else if (ParticleTransparencyMode == 0)
    {
        product1 = product.w;
    }

    float product2, product3;

    if (ParticleTransparencyMode == 0)
    {
        uint value = asuint(input.texcoord4) & 65535u;
        uint value1 = asuint(input.texcoord4) >> 16u;
        uint2 value2 = asuint(input.texcoord4) & uint2(31744u, 1023u);
        uint2 value3 = value1 & uint2(31744u, 1023u);
        uint value4 = value2.y >> 8u;
        uint value5 = value3.y >> 8u;
        bool condition = value4 != 0u;
        uint value6 = condition ? value4 : value2.y;
        bool condition1 = value5 != 0u;
        uint value7 = condition1 ? value5 : value3.y;
        uint value8 = value6 >> 4u;
        uint value9 = value7 >> 4u;
        bool condition2 = value8 != 0u;
        uint value10 = condition2 ? value8 : value6;
        bool condition3 = value9 != 0u;
        uint value11 = condition3 ? value9 : value7;
        int2 value12 = condition ? int2(8, 12) : int2(0, 4);
        int2 value13 = condition1 ? int2(8, 12) : int2(0, 4);
        int value14 = condition2 ? value12.y : value12.x;
        int value15 = condition3 ? value13.y : value13.x;
        uint value16 = value10 >> 2u;
        uint value17 = value11 >> 2u;
        bool condition4 = value16 != 0u;
        bool condition5 = value17 != 0u;
        int value18 = condition4 ? value14 + 2 : value14;
        int value19 = condition5 ? value15 + 2 : value15;
        bool condition8 = value2.x == 31744u;
        bool condition9 = value3.x == 31744u;
        uint value26 = value << 13u & 0x7fe000u;
        uint value27 = value1 << 13u & 0x7fe000u;
        uint value28 = value << 16u & 0x80000000u;
        uint value29 = value1 << 16u & 0x80000000u;
        uint value30 = condition8 ? value26 + 0x7f800000u : (value >> 10u << 23u & 0xf800000u) + 0x38000000u + value26;
        uint value31 = condition9 ? value27 + 0x7f800000u : (value1 >> 10u << 23u & 0xf800000u) + 0x38000000u + value27;
        bool2 condition6 = value2 != 0u;
        int value20 = condition6.y ? 10 - ((condition4 ? value16 : value10) >> 1u != 0u ? value18 + 1 : value18) : 11;
        int value22 = int(value2.y) << value20;
        int value24 = 947912704 - (value20 << 23);
        bool2 condition7 = value3 != 0u;
        int value21 = condition7.y ? 10 - ((condition5 ? value17 : value11) >> 1u != 0u ? value19 + 1 : value19) : 11;
        int value23 = int(value3.y) << value21;
        int value25 = 947912704 - (value21 << 23);
        uint value32 = value28 + ((condition6.x ? value30
            : uint(condition6.y ? value24 + (value22 << 13 & 8380416) : 0)) & 0x7fffe000u);
        uint value33 = value29 + ((condition7.x ? value31
            : uint(condition7.y ? value25 + (value23 << 13 & 8380416) : 0)) & 0x7fffe000u);
        float2 ratio = (input.sv_position0.xy * g_screen.zw / g_DRRParams.xy - 0.5)
            / (pow(1.0 - asfloat(value32), g_visTunnelParticlesParams.opacityPower)
            * g_visTunnelParticlesParams.nearConeRadius + g_visTunnelParticlesParams.farConeRadius);
        float4 visTunnelParticlesTexSample = tex2D(g_visTunnelParticlesSampler,
            float2(min(g_screen.w * g_screen.x, g_visTunnelParticlesParams.maxAspectRatio) * ratio.x + 0.5, ratio.y
            + 0.5));

        product2 = product1 * max(saturate(asfloat(value32)),
            max(max(asfloat(value33), g_visTunnelParticlesParams.minimumFade),
            min(pow(visTunnelParticlesTexSample.w, g_visTunnelParticlesParams.screenSpaceFactor), 1.0)));

        if (product2 < 0.0001)
        {
            discard;
        }

        product3 = product2 * input.texcoord3;
    }
    else if (ParticleTransformMode != 2)
    {
        if (product.w < input.texcoord4)
        {
            discard;
        }
    }
    else if (product1 < input.texcoord4)
    {
        discard;
    }

    float3 value34;

    if (ParticleTransparencyMode == 0)
    {
        value34 = product.xyz * product2;
    }
    else
    {
        value34 = product.xyz;
    }

    float3 value35;

    if (ParticleTransparencyMode == 0)
    {
        value35 = product3 * input.texcoord1.xyz;
    }
    else
    {
        value35 = input.texcoord1.xyz;
    }

    output.sv_target0.xyz = value34 * input.texcoord1.w + value35;

    if (ParticleTransparencyMode == 0)
    {
        output.sv_target0.w = saturate(product3);
    }
    else if (ParticleTransformMode != 2)
    {
        output.sv_target0.w = saturate(product.w);
    }
    else
    {
        output.sv_target0.w = saturate(product1);
    }

    return output;
}

technique DebugInstanced
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry1(g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedUltraWithShadows
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry1(g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedUltraWithShadowsWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry1(g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique DebugInstancedWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry1(g_particleDebugMode, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderInstanced
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry3(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderInstancedUltraWithShadows
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry4(g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderInstancedUltraWithShadowsWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry2(g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry4(g_particleTransformMode, g_particleTransparencyMode);
    }
}

technique RenderInstancedWithoutClustered
{
    pass P0
    {
        RenderState = RenderState
        {
            BlendEnable = (g_particleTransparencyMode == 0) ? true : false;
            SrcBlend = ONE;
            DestBlend = INV_SRC_ALPHA;
            BlendOp = ADD;
            SrcBlendAlpha = (g_offscreenMode == 1) ? INV_DEST_ALPHA : ONE;
            DestBlendAlpha = ONE;
            BlendOpAlpha = ADD;
            DepthAccess = READ;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = NONE;
            FillMode = SOLID;
            StencilFunc = (g_offscreenMode == 2) ? EQUAL : ALWAYS;
            StencilFail = KEEP;
            StencilDepthFail = KEEP;
            StencilPass = KEEP;
            StencilRef = 1;
            StencilMask = 15;
            StencilWriteMask = 0;
            ColorWriteMask0 = (g_offscreenMode == 1) ? RED | GREEN | BLUE : ALL;
            ColorWriteMask1 = (g_offscreenMode == 1) ? ALPHA : NONE;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
        PixelShader = compile ps_4_0 fxo_entry3(g_particleQuality, g_particleTransformMode, g_particleTransparencyMode);
    }
}

