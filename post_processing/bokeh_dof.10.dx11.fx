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
int alphaReference < bool exposed = true; string name = "Reference Value"; string desc = "The alpha value cut-off value"; string groupName = "Material Settings.Alpha Test"; float4 range = {0, 255, 1, 0}; >;
float4 g_inputTextureDRRParams;
float4 g_cocTextureDRRParams;
float4 g_cocTextureNearDRRParams;
float4 g_focusTextureDRRParams;
float4 g_dofParams;
float4 g_downsampleParams;
float g_maxBlurRadius = 0.007;
float4 g_mipSize;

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
selection bool g_dofQuality = false : [false, true];
selection bool g_useTileNearCoc = true : [false, true];
selection bool g_useAutoFocus = false : [false, true];
selection bool g_useLDR = false : [false, true];
selection bool g_useNearDOF = false : [false, true];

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
Texture2D g_inputTexture;
Texture2D g_cocTexture;
Texture2D g_cocTextureNear;
Texture2D g_focusTexture;

sampler cocTextureLINEARSampler = sampler_state
{
    Texture = g_cocTexture;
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

sampler cocTextureNearLINEARSampler = sampler_state
{
    Texture = g_cocTextureNear;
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

sampler focusTexturePOINTSampler = sampler_state
{
    Texture = g_focusTexture;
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

sampler inputTexturePOINTSampler = sampler_state
{
    Texture = g_inputTexture;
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

sampler inputTextureLINEARSampler = sampler_state
{
    Texture = g_inputTexture;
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

struct PS_OUTPUT_1
{
    float4 sv_target0 : SV_Target0;
    float4 sv_target1 : SV_Target1;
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

static const float2 fxo_table1_0[49] = {
    float2(-0.707189, -0.707025), float2(-0.866079, -0.499906), float2(-0.965952, -0.258722),
    float2(-1.0, 0.000093), float2(-0.965904, 0.258901), float2(-0.865987, 0.500067), float2(-0.707058, 0.707156),
    float2(-0.500107, -0.865964), float2(-0.471459, -0.47135), float2(-0.615946, -0.255058),
    float2(-0.666667, 0.000062), float2(-0.615899, 0.255172), float2(-0.471372, 0.471437),
    float2(-0.499947, 0.866056), float2(-0.258946, -0.965892), float2(-0.255201, -0.615887),
    float2(-0.23573, -0.235675), float2(-0.333333, 0.000031), float2(-0.235686, 0.235719),
    float2(-0.255087, 0.615934), float2(-0.258767, 0.96594), float2(-0.000139, -1.0), float2(-0.000093, -0.666667),
    float2(-0.000046, -0.333333), float2(0.0, 0.0), float2(0.000015, 0.333333), float2(0.000031, 0.666667),
    float2(0.000046, 1.0), float2(0.258678, -0.965964), float2(0.25503, -0.615958), float2(0.235664, -0.235741),
    float2(0.333333, 0.0), float2(0.235708, 0.235697), float2(0.255144, 0.615911), float2(0.258856, 0.965916),
    float2(0.499866, -0.866103), float2(0.471328, -0.471481), float2(0.615923, -0.255115), float2(0.666667, 0.0),
    float2(0.615923, 0.255115), float2(0.471415, 0.471394), float2(0.500027, 0.86601), float2(0.706992, -0.707222),
    float2(0.866033, -0.499987), float2(0.965928, -0.258812), float2(1.0, 0.0), float2(0.965928, 0.258812),
    float2(0.866033, 0.499987), float2(0.707123, 0.70709)
};
static const float2 fxo_table1_1[25] = {
    float2(-0.707107, -0.707107), float2(-0.92388, -0.382683), float2(-1.0, 0.0), float2(-0.92388, 0.382683),
    float2(-0.707107, 0.707107), float2(-0.382683, -0.92388), float2(-0.353553, -0.353553), float2(-0.5, 0.0),
    float2(-0.353553, 0.353553), float2(-0.382684, 0.92388), float2(0.0, -1.0), float2(0.0, -0.5),
    float2(0.0, 0.0), float2(0.0, 0.5), float2(0.0, 1.0), float2(0.382684, -0.923879), float2(0.353554, -0.353553),
    float2(0.5, 0.0), float2(0.353553, 0.353553), float2(0.382683, 0.92388), float2(0.707107, -0.707107),
    float2(0.92388, -0.382683), float2(1.0, 0.0), float2(0.92388, 0.382683), float2(0.707107, 0.707107)
};

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform bool DofQuality)
{
    PS_OUTPUT output;
    float4 cocTextureSample = tex2Dlod(cocTextureLINEARSampler,
        float4(min(1.0 - g_cocTextureDRRParams.zw, input.texcoord1) * g_cocTextureDRRParams.xy, 0.0, 0.0));
    float value = max(cocTextureSample.x, cocTextureSample.w);
    float product = value * value;
    float product1 = g_maxBlurRadius * product;
    float product2 = g_screen.x / g_screen.y * g_maxBlurRadius * product;
    float2 sum = 1.0 - g_inputTextureDRRParams.zw;
    float4 value1 = 0.0;
    float value2 = 0.0;
    int index = 0;

    [loop]
    while (true)
    {
        float value3 = float(index);

        if (value3 >= (DofQuality ? 25.0 : 49.0))
        {
            break;
        }

        float2 value4;

        if (!DofQuality)
        {
            value4 = fxo_table1_0[index];
        }
        else
        {
            value4 = fxo_table1_1[uint(min(value3, 24.0))];
        }

        float sum1 = product1 * value4.x + input.texcoord1.x;
        float4 inputTextureSample = tex2Dlod(inputTextureLINEARSampler,
            float4(float2(min(sum.x, sum1) * g_inputTextureDRRParams.x,
            min(sum.y, product2 * value4.y + input.texcoord1.y) * g_inputTextureDRRParams.y), 0.0, 0.0));

        value1 += inputTextureSample * inputTextureSample.w;
        value2 += inputTextureSample.w;
        index += 1;
    }

    output.sv_target0 = max(value1 / value2, 0.0);

    return output;
}

static const float2 fxo_table2_0[49] = {
    float2(-0.707189, -0.707025), float2(-0.866079, -0.499906), float2(-0.965952, -0.258722),
    float2(-1.0, 0.000093), float2(-0.965904, 0.258901), float2(-0.865987, 0.500067), float2(-0.707058, 0.707156),
    float2(-0.500107, -0.865964), float2(-0.471459, -0.47135), float2(-0.615946, -0.255058),
    float2(-0.666667, 0.000062), float2(-0.615899, 0.255172), float2(-0.471372, 0.471437),
    float2(-0.499947, 0.866056), float2(-0.258946, -0.965892), float2(-0.255201, -0.615887),
    float2(-0.23573, -0.235675), float2(-0.333333, 0.000031), float2(-0.235686, 0.235719),
    float2(-0.255087, 0.615934), float2(-0.258767, 0.96594), float2(-0.000139, -1.0), float2(-0.000093, -0.666667),
    float2(-0.000046, -0.333333), float2(0.0, 0.0), float2(0.000015, 0.333333), float2(0.000031, 0.666667),
    float2(0.000046, 1.0), float2(0.258678, -0.965964), float2(0.25503, -0.615958), float2(0.235664, -0.235741),
    float2(0.333333, 0.0), float2(0.235708, 0.235697), float2(0.255144, 0.615911), float2(0.258856, 0.965916),
    float2(0.499866, -0.866103), float2(0.471328, -0.471481), float2(0.615923, -0.255115), float2(0.666667, 0.0),
    float2(0.615923, 0.255115), float2(0.471415, 0.471394), float2(0.500027, 0.86601), float2(0.706992, -0.707222),
    float2(0.866033, -0.499987), float2(0.965928, -0.258812), float2(1.0, 0.0), float2(0.965928, 0.258812),
    float2(0.866033, 0.499987), float2(0.707123, 0.70709)
};
static const float2 fxo_table2_1[25] = {
    float2(-0.707107, -0.707107), float2(-0.92388, -0.382683), float2(-1.0, 0.0), float2(-0.92388, 0.382683),
    float2(-0.707107, 0.707107), float2(-0.382683, -0.92388), float2(-0.353553, -0.353553), float2(-0.5, 0.0),
    float2(-0.353553, 0.353553), float2(-0.382684, 0.92388), float2(0.0, -1.0), float2(0.0, -0.5),
    float2(0.0, 0.0), float2(0.0, 0.5), float2(0.0, 1.0), float2(0.382684, -0.923879), float2(0.353554, -0.353553),
    float2(0.5, 0.0), float2(0.353553, 0.353553), float2(0.382683, 0.92388), float2(0.707107, -0.707107),
    float2(0.92388, -0.382683), float2(1.0, 0.0), float2(0.92388, 0.382683), float2(0.707107, 0.707107)
};

PS_OUTPUT_1 fxo_entry2(VS_OUTPUT input, uniform bool DofQuality, uniform bool UseTileNearCoc)
{
    PS_OUTPUT_1 output;
    float2 sum = 1.0 - g_cocTextureDRRParams.zw;
    float2 product = min(sum, input.texcoord1) * g_cocTextureDRRParams.xy;
    float4 cocTextureSample = tex2Dlod(cocTextureLINEARSampler, float4(product, 0.0, 0.0));
    float cocTextureW;

    if (!UseTileNearCoc)
    {
        cocTextureW = cocTextureSample.w;
    }
    else
    {
        cocTextureW = tex2Dlod(cocTextureLINEARSampler, float4(product, 0.0, 3.0)).w;
    }

    float value = max(cocTextureSample.x, cocTextureW);
    float product1 = value * value;
    float product2 = g_maxBlurRadius * product1;
    float product3 = g_screen.x / g_screen.y * g_maxBlurRadius * product1;
    float2 sum1 = 1.0 - g_inputTextureDRRParams.zw;
    float value1 = 0.0;
    float value2 = 0.0;
    float4 value3 = 0.0;
    int index = 0;

    [loop]
    while (true)
    {
        float value4 = float(index);

        if (value4 >= (DofQuality ? 25.0 : 49.0))
        {
            break;
        }

        float2 value5;

        if (!DofQuality)
        {
            value5 = fxo_table2_0[index];
        }
        else
        {
            value5 = fxo_table2_1[uint(min(value4, 24.0))];
        }

        float sum2 = product2 * value5.x + input.texcoord1.x;
        float sum3 = product3 * value5.y + input.texcoord1.y;
        float4 inputTextureSample = tex2Dlod(inputTextureLINEARSampler,
            float4(float2(min(sum1.x, sum2) * g_inputTextureDRRParams.x, min(sum1.y, sum3)
            * g_inputTextureDRRParams.y), 0.0, 0.0));

        value1 += inputTextureSample.w;
        value2 += tex2Dlod(cocTextureLINEARSampler,
            float4(float2(min(sum.x, sum2) * g_cocTextureDRRParams.x, min(sum.y, sum3) * g_cocTextureDRRParams.y), 0.0,
            0.0)).w;
        value3 += inputTextureSample * inputTextureSample.w;
        index += 1;
    }

    output.sv_target0 = max(value3 / value1, 0.0);
    output.sv_target1 = saturate(value2 * (DofQuality ? 0.08 : 0.040816326));

    return output;
}

PS_OUTPUT fxo_entry3(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float3 product = saturate(g_downsampleParams.yzy * float3(0.5, -0.5, -0.5) + input.texcoord1.xyx)
        * g_inputTextureDRRParams.xyx;
    float4 inputTextureSample = tex2Dlod(inputTexturePOINTSampler, float4(product.xy, 0.0, g_downsampleParams.x));
    float4 inputTextureSample1 = tex2Dlod(inputTexturePOINTSampler, float4(product.zy, 0.0, g_downsampleParams.x));
    float product1 = saturate(g_downsampleParams.z * 0.5 + input.texcoord1.y) * g_inputTextureDRRParams.y;
    float2 value = max(max(tex2Dlod(inputTexturePOINTSampler,
        float4(float2(product.x, product1), 0.0, g_downsampleParams.x)).xw,
        tex2Dlod(inputTexturePOINTSampler, float4(float2(product.z, product1), 0.0, g_downsampleParams.x)).xw),
        max(inputTextureSample1.xw, inputTextureSample.xw));

    output.sv_target0 = float4(value.x, 0.0, 0.0, value.y);

    return output;
}

PS_OUTPUT fxo_entry4(VS_OUTPUT input, uniform bool UseLDR)
{
    PS_OUTPUT output;
    float4 inputTextureSample = tex2Dlod(inputTextureLINEARSampler,
        float4(min(1.0 - g_inputTextureDRRParams.zw, input.texcoord1) * g_inputTextureDRRParams.xy, 0.0, 0.0));
    float3 inputTextureXyz;

    if (!UseLDR)
    {
        inputTextureXyz = inputTextureSample.xyz;
    }
    else
    {
        inputTextureXyz = pow(inputTextureSample.xyz
            / (1.01 - dot(inputTextureSample.xyz, float3(0.2125, 0.7154, 0.0721))), 0.71428573);
    }

    float4 cocTextureSample = tex2Dlod(cocTextureLINEARSampler,
        float4(min(1.0 - g_cocTextureDRRParams.zw, input.texcoord1) * g_cocTextureDRRParams.xy, 0.0, 0.0));
    float value = max(cocTextureSample.w, cocTextureSample.x);

    output.sv_target0 = float4(value * inputTextureXyz, value);

    return output;
}

PS_OUTPUT fxo_entry5(VS_OUTPUT input, uniform bool UseLDR, uniform bool UseNearDOF)
{
    PS_OUTPUT output;
    float4 inputTextureSample = tex2Dlod(inputTextureLINEARSampler,
        float4(min(1.0 - g_inputTextureDRRParams.zw, input.texcoord1) * g_inputTextureDRRParams.xy, 0.0, 0.0));
    float3 ratio = inputTextureSample.xyz / max(inputTextureSample.w, 0.01);
    float2 product = min(1.0 - g_cocTextureDRRParams.zw, input.texcoord1) * g_cocTextureDRRParams.xy;
    float ratio1 = 1.0 / rsqrt(tex2Dlod(cocTextureLINEARSampler, float4(product, 0.0, 0.0)).x);

    if (UseLDR)
    {
        float3 power = pow(ratio, 1.4);

        ratio = power / (dot(power, float3(0.2125, 0.7154, 0.0721)) + 1.0);
    }

    if (UseNearDOF)
    {
        ratio1 = max(ratio1, pow(tex2Dlod(cocTextureNearLINEARSampler, float4(product, 0.0, 0.0)).w, 1.2));
    }

    output.sv_target0.xyz = ratio1 * ratio;
    output.sv_target0.w = ratio1;

    return output;
}

static const float2 fxo_table6_0[9] = {
    float2(-0.235702, -0.235702), float2(-0.333333, 0.0), float2(-0.235702, 0.235702), float2(0.0, -0.333333),
    float2(0.0, 0.0), float2(0.0, 0.333333), float2(0.235702, -0.235702), float2(0.333333, 0.0),
    float2(0.235702, 0.235702)
};

PS_OUTPUT fxo_entry6(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float product = g_screen.x / g_screen.y * g_screen.z;
    float sum = g_screen.z * 2.0;
    float sum1 = product * 2.0;
    float2 sum2 = 1.0 - g_inputTextureDRRParams.zw;
    float4 value = 0.0;

    [loop]
    for (int index = 0; index < 9; index++)
    {
        float2 tableValue = fxo_table6_0[index];
        float sum3 = sum * tableValue.x + input.texcoord1.x;
        float4 inputTextureSample = tex2Dlod(inputTextureLINEARSampler,
            float4(float2(min(sum2.x, sum3) * g_inputTextureDRRParams.x,
            min(sum2.y, sum1 * tableValue.y + input.texcoord1.y) * g_inputTextureDRRParams.y), 0.0, 0.0));

        value = 0.0 < inputTextureSample.w ? max(value, inputTextureSample) : value;
    }

    output.sv_target0 = value;

    return output;
}

PS_OUTPUT fxo_entry7(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float value = g_farPlane.x;

    [loop]
    for (int index = -2; 2 >= index; index++)
    {
        float value1 = float(index);

        [loop]
        for (int index1 = -2; 2 >= index1; index1++)
        {
            value = min(value, abs(tex2Dlod(g_hierarchicalZMapSampler,
                float4(float2(value1 * 0.001 + 0.5, float(index1) * 0.001 + 0.5), 0.0, 0.0)).x) * g_farPlane.x);
        }
    }

    output.sv_target0 = lerp(tex2Dlod(inputTexturePOINTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x, value, 0.05);

    return output;
}

PS_OUTPUT fxo_entry8(VS_OUTPUT input, uniform bool UseAutoFocus)
{
    PS_OUTPUT output;
    float product = abs(tex2Dlod(g_hierarchicalZMapSampler,
        float4(saturate(input.texcoord1) * g_DRRParams.xy, 0.0, 0.0)).x) * g_farPlane.x;
    float value;
    float2 product1;

    if (UseAutoFocus)
    {
        product1 = tex2Dlod(focusTexturePOINTSampler, float4(float2(0.5, 0.5), 0.0, 0.0)).x * float2(0.5, 1.5);
    }
    else
    {
        value = g_dofParams.w;
    }

    float value1;

    if (UseAutoFocus)
    {
        value = product1.y;
    }
    else
    {
        value1 = g_dofParams.z;
    }

    float value2;

    if (UseAutoFocus)
    {
        value1 = product1.y;
    }
    else
    {
        value2 = g_dofParams.y;
    }

    if (UseAutoFocus)
    {
        value2 = max(g_dofParams.x + g_dofParams.y, product1.x) - g_dofParams.x;
    }

    output.sv_target0 = float4(saturate((product - value1) / value), 0.0, 0.0, 1.0
        - saturate((product - g_dofParams.x) / value2));

    return output;
}

PS_OUTPUT fxo_entry9(VS_OUTPUT input)
{
    PS_OUTPUT output;
    float value = 0.0;

    [loop]
    for (int index = -1; 1 >= index; index++)
    {
        float value1 = float(index);

        [loop]
        for (int index1 = -1; 1 >= index1; index1++)
        {
            value = max(value, tex2Dlod(inputTexturePOINTSampler,
                float4(float2(value1 * g_downsampleParams.y + input.texcoord1.x, float(index1) * g_downsampleParams.z
                + input.texcoord1.y), 0.0, g_downsampleParams.x)).w);
        }
    }

    output.sv_target0 = value;

    return output;
}

technique CircularDOFFar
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry1(g_dofQuality);
    }
}

technique CircularDOFNearFar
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
            ColorWriteMask1 = ALL;
            ColorWriteMask2 = NONE;
            ColorWriteMask3 = NONE;
            ColorWriteMask4 = NONE;
            MultisampleEnable = false;
            AlphaToCoverage = false;
        };
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry2(g_dofQuality, g_useTileNearCoc);
    }
}

technique CocDownsample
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry3();
    }
}

technique ColorDownsample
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry4(g_useLDR);
    }
}

technique CombineDOF
{
    pass Main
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
        PixelShader = compile ps_4_0 fxo_entry5(g_useLDR, g_useNearDOF);
    }
}

technique FillBlurDOF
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry6();
    }
}

technique FocalDistance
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry7();
    }
}

technique GenerateCoc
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
        VertexShader = compile vs_4_0 fxo_entry0();
        PixelShader = compile ps_4_0 fxo_entry8(g_useAutoFocus);
    }
}

technique TileNeighborhood
{
    pass Main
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

