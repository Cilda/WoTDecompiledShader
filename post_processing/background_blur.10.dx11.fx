// Decompiled by fxopack.

struct fxo_shared_0_0_element { uint words[1]; };
groupshared fxo_shared_0_0_element fxo_shared_0_0[128];
struct fxo_shared_0_1_element { uint words[1]; };
groupshared fxo_shared_0_1_element fxo_shared_0_1[128];
struct fxo_shared_0_2_element { uint words[1]; };
groupshared fxo_shared_0_2_element fxo_shared_0_2[128];
struct fxo_shared_1_0_element { uint words[1]; };
groupshared fxo_shared_1_0_element fxo_shared_1_0[128];
struct fxo_shared_1_1_element { uint words[1]; };
groupshared fxo_shared_1_1_element fxo_shared_1_1[128];
struct fxo_shared_1_2_element { uint words[1]; };
groupshared fxo_shared_1_2_element fxo_shared_1_2[128];
struct fxo_shared_2_0_element { uint words[1]; };
groupshared fxo_shared_2_0_element fxo_shared_2_0[128];
struct fxo_shared_2_1_element { uint words[1]; };
groupshared fxo_shared_2_1_element fxo_shared_2_1[128];
struct fxo_shared_2_2_element { uint words[1]; };
groupshared fxo_shared_2_2_element fxo_shared_2_2[128];
struct fxo_shared_3_0_element { uint words[1]; };
groupshared fxo_shared_3_0_element fxo_shared_3_0[128];
struct fxo_shared_3_1_element { uint words[1]; };
groupshared fxo_shared_3_1_element fxo_shared_3_1[128];
struct fxo_shared_3_2_element { uint words[1]; };
groupshared fxo_shared_3_2_element fxo_shared_3_2[128];
struct fxo_shared_4_0_element { uint words[1]; };
groupshared fxo_shared_4_0_element fxo_shared_4_0[128];
struct fxo_shared_4_1_element { uint words[1]; };
groupshared fxo_shared_4_1_element fxo_shared_4_1[128];
struct fxo_shared_4_2_element { uint words[1]; };
groupshared fxo_shared_4_2_element fxo_shared_4_2[128];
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
float g_radialBlurRadius;
float4 g_center < bool exposed = false; string xName = "Center x coordinate"; string yName = "Center y coordinate"; string zName = "Center alpha value"; float4 xyzrange = {0, 1, 0.05, 2}; > = float4(0.5, 0.5, 0.0, 0.0);
float4 g_leftBlurParams < bool exposed = false; string xName = "Left blur start"; string yName = "Left blur end"; string zName = "Left blur start point alpha"; string wName = "Left blur end point alpha"; float4 xyzwrange = {0, 1, 0.05, 2}; > = float4(0.1, 0.2, 0.5, 1.0);
float4 g_rightBlurParams < bool exposed = false; string xName = "Right blur start"; string yName = "Right blur end"; string zName = "Right blur start point alpha"; string wName = "Right blur end point alpha"; float4 xyzwrange = {0, 1, 0.05, 2}; > = float4(0.1, 0.2, 0.5, 1.0);
float4 g_topBlurParams < bool exposed = false; string xName = "Top blur start"; string yName = "Top blur end"; string zName = "Top blur start point alpha"; string wName = "Top blur end point alpha"; float4 xyzwrange = {0, 1, 0.05, 2}; > = float4(0.1, 0.2, 0.5, 1.0);
float4 g_bottomBlurParams < bool exposed = false; string xName = "Bottom blur start"; string yName = "Bottom blur end"; string zName = "Bottom blur start point alpha"; string wName = "Bottom blur end point alpha"; float4 xyzwrange = {0, 1, 0.05, 2}; > = float4(0.1, 0.2, 0.5, 1.0);
float4 g_enabledDirections < bool exposed = false; string xName = "top"; string yName = "right"; string zName = "bottom"; string wName = "left"; > = float4(1.0, 1.0, 1.0, 1.0);
uint g_inputSizeX;
uint g_inputSizeY;
uint g_outputSizeX;
uint g_outputSizeY;
uint cacheR[128];
uint cacheG[128];
uint cacheB[128];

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
selection int g_blurIntensity = 0 : [0, 1, 2, 3, 4];
selection int g_blurAppliance = 1 : [0, 1, 2];
selection bool g_useCircleRadialBlur = false : [true, false];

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
Texture2D g_inputBuf;
Texture2D g_inputBlurred;
RWTexture2D g_outputBlurred;
RWTexture2D g_downsampledOutputTexture;
RWTexture2D g_upsampledOutputTexture;

sampler g_inputBlurredSampler = sampler_state
{
    Texture = g_inputBlurred;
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

sampler g_inputBufSampler = sampler_state
{
    Texture = g_inputBuf;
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

struct fxo_shared_0_1x128_element { uint words[1]; };
groupshared fxo_shared_0_1x128_element fxo_shared_0_1x128[128];

struct fxo_shared_1_1x128_element { uint words[1]; };
groupshared fxo_shared_1_1x128_element fxo_shared_1_1x128[128];

struct fxo_shared_2_1x128_element { uint words[1]; };
groupshared fxo_shared_2_1x128_element fxo_shared_2_1x128[128];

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

PS_OUTPUT fxo_entry1(VS_OUTPUT input, uniform int BlurAppliance)
{
    PS_OUTPUT output;

    output.sv_target0.xyz = tex2Dlod(g_inputBlurredSampler, float4(input.texcoord1, 0.0, 0.0)).xyz;

    if (BlurAppliance == 1)
    {
        float2 sum = g_center.xy - input.texcoord1;
        float blended = lerp(g_center.z, g_leftBlurParams.z, saturate(sum.x / max(g_leftBlurParams.x, 0.00001)));
        float2 value = 0.00001 < sum ? 1.0 : 0.0;
        float product = blended * value.x;
        float sum1 = saturate((sum.x - g_leftBlurParams.x) / max(g_leftBlurParams.y - g_leftBlurParams.x, 0.00001))
            * (g_leftBlurParams.w - value.x * blended) + product;
        float blended1 = lerp(g_center.z, g_rightBlurParams.z, saturate(-sum.x / max(g_rightBlurParams.x, 0.00001)));
        float2 value1 = sum < 0.00001 ? 1.0 : 0.0;
        float product1 = blended1 * value1.x;
        float sum2 = g_rightBlurParams.w - value1.x * blended1;
        float sum3 = g_rightBlurParams.y - g_rightBlurParams.x;
        float4 value2 = 0.00001 < g_enabledDirections ? 1.0 : 0.0;
        float sum4 = value2.w * sum1
            + (saturate((-sum.x - g_rightBlurParams.x) / max(sum3, 0.00001)) * sum2 + product1) * value2.y;
        float blended2 = lerp(g_center.z, g_topBlurParams.z, saturate(sum.y / max(g_topBlurParams.x, 0.00001)));
        float product2 = blended2 * value.y;
        float sum5 = saturate((sum.y - g_topBlurParams.x) / max(g_topBlurParams.y - g_topBlurParams.x, 0.00001))
            * (g_topBlurParams.w - value.y * blended2) + product2;
        float ratio = (-sum.y - g_bottomBlurParams.x) / max(g_bottomBlurParams.y - g_bottomBlurParams.x, 0.00001);
        float blended3 = lerp(g_center.z, g_bottomBlurParams.z, saturate(-sum.y / max(g_bottomBlurParams.x, 0.00001)));

        output.sv_target0.w = max(value2.x * sum5
            + (saturate(ratio) * (g_bottomBlurParams.w - value1.y * blended3) + blended3 * value1.y) * value2.z, sum4);
    }
    else if (BlurAppliance == 0)
    {
        output.sv_target0.w = 1.0;
    }
    else
    {
        output.sv_target0.w = 1.0 - (g_radialBlurRadius - length(input.texcoord1 - g_center.xy)) / g_radialBlurRadius;
    }

    return output;
}

[numthreads(8, 8, 1)]
void fxo_entry2(uint3 dispatchThreadID : SV_DispatchThreadID, uint3 groupID : SV_GroupID, uint3 groupThreadID
    : SV_GroupThreadID, uniform int BlurIntensity)
{
    uint2 value = groupThreadID.xy << 1u;
    uint value1 = groupThreadID.y * 16u;
    uint value2 = value1 + value.x;
    int2 value3 = max(int2((groupID.xy << 3u) + 0xfffffffcu + value), 0);
    uint value4 = g_inputSizeX + 0xffffffffu;
    uint value5 = g_inputSizeY + 0xffffffffu;
    int value6 = min(value3.x, int(value4));
    int value7 = min(value3.y, int(value5));
    int2 value8 = min(int(value4), max(value6 + int2(1, 0), 0));
    int2 value9 = min(int(value5), max(value7 + int2(0, 1), 0));
    float4 inputBufSample = g_inputBuf.Load(int3(value8.x, value9.x, 0));
    uint3 value10 = f32tof16(inputBufSample.xyz) * 0x10000u + f32tof16(g_inputBuf.Load(int3(value6, value7, 0)).xyz);
    uint value11 = value1 + groupThreadID.x;
    uint value12 = groupThreadID.y * 8u + groupThreadID.x;

    fxo_shared_0_1x128[value11].words[0] = value10.x;
    fxo_shared_1_1x128[value11].words[0] = value10.y;
    fxo_shared_2_1x128[value11].words[0] = value10.z;

    float4 inputBufSample1 = g_inputBuf.Load(int3(value8.y, value9.y, 0));
    uint3 value13 = f32tof16(g_inputBuf.Load(int3(value8.x, value9.y, 0)).xyz) * 0x10000u
        + f32tof16(inputBufSample1.xyz);
    uint value14 = value11 + 8u;

    fxo_shared_0_1x128[value14].words[0] = value13.x;
    fxo_shared_1_1x128[value14].words[0] = value13.y;
    fxo_shared_2_1x128[value14].words[0] = value13.z;
    GroupMemoryBarrierWithGroupSync();

    uint value15 = (groupThreadID.x & 4u) + value11;
    uint fxo_shared_0_1x128Value = fxo_shared_0_1x128[value15].words[0];
    uint fxo_shared_1_1x128Value = fxo_shared_1_1x128[value15].words[0];
    uint fxo_shared_2_1x128Value = fxo_shared_2_1x128[value15].words[0];
    uint4 value16 = value15 + uint4(1u, 2u, 3u, 4u);
    uint fxo_shared_0_1x128Value1 = fxo_shared_0_1x128[value16.x].words[0];
    uint fxo_shared_1_1x128Value1 = fxo_shared_1_1x128[value16.x].words[0];
    uint fxo_shared_2_1x128Value1 = fxo_shared_2_1x128[value16.x].words[0];
    uint fxo_shared_0_1x128Value2 = fxo_shared_0_1x128[value16.y].words[0];
    uint fxo_shared_1_1x128Value2 = fxo_shared_1_1x128[value16.y].words[0];
    uint fxo_shared_2_1x128Value2 = fxo_shared_2_1x128[value16.y].words[0];
    uint fxo_shared_0_1x128Value3 = fxo_shared_0_1x128[value16.z].words[0];
    uint fxo_shared_0_1x128Value4 = fxo_shared_0_1x128[value16.w].words[0];
    uint fxo_shared_1_1x128Value3 = fxo_shared_1_1x128[value16.z].words[0];
    uint fxo_shared_1_1x128Value4 = fxo_shared_1_1x128[value16.w].words[0];
    uint fxo_shared_2_1x128Value3 = fxo_shared_2_1x128[value16.z].words[0];
    uint fxo_shared_2_1x128Value4 = fxo_shared_2_1x128[value16.w].words[0];
    float value17 = f16tof32(fxo_shared_0_1x128Value2);
    float value18 = f16tof32(fxo_shared_0_1x128Value2 >> 16u);
    float value19 = f16tof32(fxo_shared_1_1x128Value2 >> 16u);
    float value20 = f16tof32(fxo_shared_1_1x128Value2);
    float value21 = f16tof32(fxo_shared_2_1x128Value2);
    float value22 = f16tof32(fxo_shared_2_1x128Value2 >> 16u);
    float value23 = f16tof32(fxo_shared_0_1x128Value1);
    float value24 = f16tof32(fxo_shared_0_1x128Value1 >> 16u);
    float value25 = f16tof32(fxo_shared_1_1x128Value1 >> 16u);
    float value26 = f16tof32(fxo_shared_1_1x128Value1);
    float value27 = f16tof32(fxo_shared_2_1x128Value1);
    float value28 = f16tof32(fxo_shared_2_1x128Value1 >> 16u);
    float sum = value17 * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (value18 + value24)
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1);
    float sum1 = value20 * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (value19 + value25)
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1);
    float sum2 = value21 * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (value22 + value28)
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1);
    float value29 = f16tof32(fxo_shared_0_1x128Value3);
    float value30 = f16tof32(fxo_shared_0_1x128Value3 >> 16u);
    float value31 = f16tof32(fxo_shared_1_1x128Value3 >> 16u);
    float value32 = f16tof32(fxo_shared_1_1x128Value3);
    float value33 = f16tof32(fxo_shared_2_1x128Value3);
    float value34 = f16tof32(fxo_shared_2_1x128Value3 >> 16u);
    float sum3 = value18 * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (value17 + value29)
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1);
    float sum4 = value19 * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (value20 + value32)
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1);
    float sum5 = value22 * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (value21 + value33)
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1);
    float value35 = f16tof32(fxo_shared_0_1x128Value >> 16u);
    float value36 = f16tof32(fxo_shared_1_1x128Value >> 16u);
    float value37 = f16tof32(fxo_shared_2_1x128Value >> 16u);
    float sum6 = value24 + value30;
    float sum7 = value25 + value31;
    float sum8 = value28 + value34;
    float value38 = f16tof32(fxo_shared_0_1x128Value4);
    float value39 = f16tof32(fxo_shared_2_1x128Value4);
    float value40 = f16tof32(fxo_shared_1_1x128Value4);

    fxo_shared_0_1x128[value2].words[0] = asuint((value38 + f16tof32(fxo_shared_0_1x128Value))
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((value30 + value35) * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4
        ? 0.1 : 0.05) + ((value23 + value29) * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1)
        + sum)));
    fxo_shared_1_1x128[value2].words[0] = asuint((value40 + f16tof32(fxo_shared_1_1x128Value))
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((value31 + value36) * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4
        ? 0.1 : 0.05) + ((value26 + value32) * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1)
        + sum1)));
    fxo_shared_2_1x128[value2].words[0] = asuint((value39 + f16tof32(fxo_shared_2_1x128Value))
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((value34 + value37) * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4
        ? 0.1 : 0.05) + ((value27 + value33) * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1)
        + sum2)));

    uint value41 = value2 + 1u;

    fxo_shared_0_1x128[value41].words[0] = asuint((f16tof32(fxo_shared_0_1x128Value4 >> 16u) + value35)
        * (BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((value38 + value23) * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4
        ? 0.1 : 0.05) + (sum6 * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1) + sum3)));
    fxo_shared_1_1x128[value41].words[0] = asuint((f16tof32(fxo_shared_1_1x128Value4 >> 16u) + value36)
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((value40 + value26) * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4
        ? 0.1 : 0.05) + (sum7 * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1) + sum4)));
    fxo_shared_2_1x128[value41].words[0] = asuint((f16tof32(fxo_shared_2_1x128Value4 >> 16u) + value37)
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((value39 + value27) * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4
        ? 0.1 : 0.05) + (sum8 * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1) + sum5)));
    GroupMemoryBarrierWithGroupSync();

    uint4 value42 = value12 + uint4(8u, 16u, 24u, 32u);
    uint fxo_shared_0_1x128Value5 = fxo_shared_0_1x128[value42.w].words[0];
    uint fxo_shared_1_1x128Value5 = fxo_shared_1_1x128[value42.w].words[0];
    uint fxo_shared_2_1x128Value5 = fxo_shared_2_1x128[value42.w].words[0];
    uint3 value43 = value12 + uint3(40u, 48u, 56u);
    uint fxo_shared_0_1x128Value6 = fxo_shared_0_1x128[value43.x].words[0];
    uint fxo_shared_1_1x128Value6 = fxo_shared_1_1x128[value43.x].words[0];
    uint fxo_shared_2_1x128Value6 = fxo_shared_2_1x128[value43.x].words[0];
    uint fxo_shared_0_1x128Value7 = fxo_shared_0_1x128[value42.z].words[0];
    uint fxo_shared_1_1x128Value7 = fxo_shared_1_1x128[value42.z].words[0];
    uint fxo_shared_2_1x128Value7 = fxo_shared_2_1x128[value42.z].words[0];
    uint fxo_shared_0_1x128Value8 = fxo_shared_0_1x128[value42.y].words[0];
    uint fxo_shared_1_1x128Value8 = fxo_shared_1_1x128[value42.y].words[0];
    uint fxo_shared_2_1x128Value8 = fxo_shared_2_1x128[value42.y].words[0];
    uint fxo_shared_0_1x128Value9 = fxo_shared_0_1x128[value43.y].words[0];
    uint fxo_shared_1_1x128Value9 = fxo_shared_1_1x128[value43.y].words[0];
    uint fxo_shared_2_1x128Value9 = fxo_shared_2_1x128[value43.y].words[0];
    float sum9 = (asfloat(fxo_shared_2_1x128Value8) + asfloat(fxo_shared_2_1x128Value9))
        * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1)
        + (asfloat(fxo_shared_2_1x128Value5)
        * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (asfloat(fxo_shared_2_1x128Value6) + asfloat(fxo_shared_2_1x128Value7))
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1));
    uint fxo_shared_0_1x128Value10 = fxo_shared_0_1x128[value42.x].words[0];
    uint fxo_shared_1_1x128Value10 = fxo_shared_1_1x128[value42.x].words[0];
    uint fxo_shared_2_1x128Value10 = fxo_shared_2_1x128[value42.x].words[0];
    uint fxo_shared_0_1x128Value11 = fxo_shared_0_1x128[value43.z].words[0];
    uint fxo_shared_1_1x128Value11 = fxo_shared_1_1x128[value43.z].words[0];
    uint fxo_shared_2_1x128Value11 = fxo_shared_2_1x128[value43.z].words[0];
    float sum10 = asfloat(fxo_shared_2_1x128Value10) + asfloat(fxo_shared_2_1x128Value11);
    float sum11 = (asfloat(fxo_shared_0_1x128Value10) + asfloat(fxo_shared_0_1x128Value11))
        * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((asfloat(fxo_shared_0_1x128Value8) + asfloat(fxo_shared_0_1x128Value9))
        * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1)
        + (asfloat(fxo_shared_0_1x128Value5)
        * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (asfloat(fxo_shared_0_1x128Value6) + asfloat(fxo_shared_0_1x128Value7))
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1)));
    float sum12 = (asfloat(fxo_shared_1_1x128Value10) + asfloat(fxo_shared_1_1x128Value11))
        * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + ((asfloat(fxo_shared_1_1x128Value8) + asfloat(fxo_shared_1_1x128Value9))
        * (BlurIntensity == 0 ? 0.109375 : BlurIntensity == 1 ? 0.12890625 : 0.1)
        + (asfloat(fxo_shared_1_1x128Value5)
        * (BlurIntensity == 0 ? 0.2734375 : BlurIntensity == 1 ? 0.1953125 : BlurIntensity == 2 ? 0.3
        : BlurIntensity == 3 ? 0.25 : 0.2) + (asfloat(fxo_shared_1_1x128Value6) + asfloat(fxo_shared_1_1x128Value7))
        * (BlurIntensity == 0 ? 0.21875 : BlurIntensity == 1 ? 0.1796875 : BlurIntensity == 2 ? 0.15
        : BlurIntensity == 3 ? 0.2 : 0.1)));
    uint fxo_shared_0_1x128Value12 = fxo_shared_0_1x128[value12].words[0];
    uint fxo_shared_1_1x128Value12 = fxo_shared_1_1x128[value12].words[0];
    uint fxo_shared_2_1x128Value12 = fxo_shared_2_1x128[value12].words[0];
    uint value44 = value12 + 64u;
    uint fxo_shared_0_1x128Value13 = fxo_shared_0_1x128[value44].words[0];
    uint fxo_shared_1_1x128Value13 = fxo_shared_1_1x128[value44].words[0];
    uint fxo_shared_2_1x128Value13 = fxo_shared_2_1x128[value44].words[0];

    g_outputBlurred[dispatchThreadID.xy] = float4((asfloat(fxo_shared_0_1x128Value12)
        + asfloat(fxo_shared_0_1x128Value13))
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05) + sum11,
        (asfloat(fxo_shared_1_1x128Value12) + asfloat(fxo_shared_1_1x128Value13))
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05) + sum12,
        (asfloat(fxo_shared_2_1x128Value12) + asfloat(fxo_shared_2_1x128Value13))
        * ((BlurIntensity == 2 || BlurIntensity == 4)
        ? (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        : BlurIntensity == 0 ? 0.00390625 : BlurIntensity == 1 ? 0.0234375 : BlurIntensity == 3 ? 0.025
        : BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + (sum10 * (BlurIntensity == 0 ? 0.03125 : BlurIntensity == 1 ? 0.0703125 : BlurIntensity == 4 ? 0.1 : 0.05)
        + sum9), 1.0);
}

[numthreads(8, 8, 1)]
void fxo_entry3(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (!(dispatchThreadID.y >= g_outputSizeY || dispatchThreadID.x >= g_outputSizeX))
    {
        uint4 value = dispatchThreadID.xyxy * 2u + uint4(0u, 1u, 1u, 0u);
        float4 sum = g_inputBuf.Load(int3(int2(dispatchThreadID.xy << 1u), 0)) * 0.078799516
            + g_inputBuf.Load(int3(int2(value.zw), 0)) * 0.07958948;

        g_downsampledOutputTexture[dispatchThreadID.xy] = (g_inputBuf.Load(int3(int2(value.zy), 0)) * 0.077243045
            + (g_inputBuf.Load(int3(int2(value.xy), 0)) * 0.078799516 + sum)) * 3.1803424;
    }
}

[numthreads(8, 8, 1)]
void fxo_entry4(uint3 dispatchThreadID : SV_DispatchThreadID, uniform bool UseCircleRadialBlur)
{
    if (!(dispatchThreadID.y >= g_inputSizeY || dispatchThreadID.x >= g_inputSizeX))
    {
        float4 inputBufSample = g_inputBuf.Load(int3(int2(dispatchThreadID.xy), 0));
        float2 value = float2(dispatchThreadID.xy);
        float ratio = value.x / float(g_inputSizeX);
        float ratio1 = value.y / float(g_inputSizeY);
        float2 value4, factor4, factor5;
        float4 factor, factor1, factor2, factor3;

        if (UseCircleRadialBlur)
        {
            float sum = ratio1 - g_center.y;
            float sum1 = ratio - g_center.x;
            float product = 1.0 / max(abs(sum1), abs(sum)) * min(abs(sum1), abs(sum));
            float product1 = product * product;
            float sum2 = product1 * (product1 * (product1 * (product1 * 0.0208351 - 0.085133) + 0.180141) - 0.3302995)
                + 0.999866;
            float product2 = sum2 * product;
            float sum3 = (sum1 < -sum1 ? -3.1415927 : 0.0)
                + (product * sum2 + (abs(sum1) < abs(sum) ? 1.5707964 - product2 * 2.0 : 0.0));
            float value1 = min(sum1, sum);
            float value2 = max(sum1, sum);
            float value3 = value2 >= -value2 && value1 < -value1 ? -sum3 : sum3;
            float vectorLength = length(float2(g_center.x - ratio, g_center.y - ratio1));
            float4 sum4 = value3 + float4(0.01, 0.02, 0.03, 0.04);

            factor = saturate(vectorLength * cos(sum4) + g_center.x);
            factor1 = saturate(vectorLength * sin(sum4) + g_center.y);

            float4 sum6 = value3 + float4(0.049999997, 0.06, 0.07, 0.08);

            factor2 = saturate(vectorLength * cos(sum6) + g_center.x);
            factor3 = saturate(vectorLength * sin(sum6) + g_center.y);

            float2 sum8 = value3 + float2(0.089999996, 0.099999994);

            factor4 = saturate(vectorLength * cos(sum8) + g_center.x);
            factor5 = saturate(vectorLength * sin(sum8) + g_center.y);
            value4 = factor.xy;
        }
        else
        {
            value4 = lerp(g_center.x, ratio, float2(1.0111111, 1.0222223));
        }

        float2 value5;

        if (UseCircleRadialBlur)
        {
            value5 = factor1.xy;
        }
        else
        {
            value5 = lerp(g_center.y, ratio1, float2(1.0111111, 1.0222223));
        }

        float4 sum5 = inputBufSample + tex2Dlod(g_inputBufSampler, float4(float2(value4.x, value5.x), 0.0, 0.0))
            + tex2Dlod(g_inputBufSampler, float4(float2(value4.y, value5.y), 0.0, 0.0));
        float2 value6;

        if (UseCircleRadialBlur)
        {
            value6 = factor.zw;
        }
        else
        {
            value6 = lerp(g_center.x, ratio, float2(1.0333333, 1.0444444));
        }

        float2 value7;

        if (UseCircleRadialBlur)
        {
            value7 = factor1.zw;
        }
        else
        {
            value7 = lerp(g_center.y, ratio1, float2(1.0333333, 1.0444444));
        }

        float4 inputBufSample1 = tex2Dlod(g_inputBufSampler, float4(float2(value6.x, value7.x), 0.0, 0.0));
        float2 value8;

        if (UseCircleRadialBlur)
        {
            value8 = factor2.xz;
        }
        else
        {
            value8 = lerp(g_center.x, ratio, float2(1.0555556, 1.0666667));
        }

        float2 value9;

        if (UseCircleRadialBlur)
        {
            value9 = factor3.xz;
        }
        else
        {
            value9 = lerp(g_center.y, ratio1, float2(1.0555556, 1.0666667));
        }

        float4 sum7 = sum5 + inputBufSample1
            + tex2Dlod(g_inputBufSampler, float4(float2(value6.y, value7.y), 0.0, 0.0))
            + tex2Dlod(g_inputBufSampler, float4(float2(value8.x, value9.x), 0.0, 0.0));

        if (UseCircleRadialBlur)
        {
            sum7 += tex2Dlod(g_inputBufSampler, float4(float2(factor2.y, factor3.y), 0.0, 0.0));
        }

        float4 inputBufSample2 = tex2Dlod(g_inputBufSampler, float4(float2(value8.y, value9.y), 0.0, 0.0));
        float value14;

        if (UseCircleRadialBlur)
        {
            value14 = factor4.y;
        }
        else
        {
            value14 = lerp(g_center.x, ratio, 1.1);
        }

        float value15;
        float2 blended, blended1;

        if (UseCircleRadialBlur)
        {
            value15 = factor5.y;
        }
        else
        {
            value15 = lerp(g_center.y, ratio1, 1.1);
            blended = lerp(g_center.x, ratio, float2(1.0777777, 1.0888889));
            blended1 = lerp(g_center.y, ratio1, float2(1.0777777, 1.0888889));
        }

        float value10;

        if (UseCircleRadialBlur)
        {
            value10 = factor2.w;
        }
        else
        {
            value10 = blended.x;
        }

        float value11;

        if (UseCircleRadialBlur)
        {
            value11 = factor3.w;
        }
        else
        {
            value11 = blended1.x;
        }

        float4 inputBufSample3 = tex2Dlod(g_inputBufSampler, float4(float2(value10, value11), 0.0, 0.0));
        float value12;

        if (UseCircleRadialBlur)
        {
            value12 = factor4.x;
        }
        else
        {
            value12 = blended.y;
        }

        float value13;

        if (UseCircleRadialBlur)
        {
            value13 = factor5.x;
        }
        else
        {
            value13 = blended1.y;
        }

        float4 inputBufSample4 = tex2Dlod(g_inputBufSampler, float4(float2(value12, value13), 0.0, 0.0));

        g_outputBlurred[dispatchThreadID.xy] = (sum7 + inputBufSample2 + inputBufSample3 + inputBufSample4
            + tex2Dlod(g_inputBufSampler, float4(float2(value14, value15), 0.0, 0.0)))
            * (UseCircleRadialBlur ? 0.09090909 : 0.1);
    }
}

[numthreads(8, 8, 1)]
void fxo_entry5(uint3 dispatchThreadID : SV_DispatchThreadID)
{
    if (!(dispatchThreadID.y >= g_outputSizeY || dispatchThreadID.x >= g_outputSizeX))
    {
        uint2 value = dispatchThreadID.xy >> 1u;
        uint4 value1 = value.xyyx + uint4(0xffffffffu, 0xffffffffu, 0u, 0u);
        int2 value2 = max(int2(value1.xy), 0);
        uint value3 = (g_outputSizeX >> 1u) + 0xffffffffu;
        uint value4 = (g_outputSizeY >> 1u) + 0xffffffffu;
        uint value5 = min(value4, value1.z);
        uint value6 = min(value3, value1.w);
        uint value7 = min(value4, uint(value2.y));
        uint value8 = min(value3, value.x);
        uint value9 = min(value4, value.y);
        uint2 value10 = value + 1u;
        uint value11 = min(value4, value10.y);
        uint value12 = min(value3, value10.x);
        float4 inputBufSample = g_inputBuf.Load(int3(int(min(value3, uint(value2.x))), int(value5), 0));
        float4 sum = g_inputBuf.Load(int3(int(value8), int(value9), 0)) * 0.07958948
            + (inputBufSample * 0.078799516 + g_inputBuf.Load(int3(int(value6), int(value7), 0)) * 0.07958948);

        g_upsampledOutputTexture[dispatchThreadID.xy] = (g_inputBuf.Load(int3(int(value6), int(value11), 0))
            * 0.077243045 + (g_inputBuf.Load(int3(int(value12), int(value5), 0)) * 0.078799516 + sum)) * 2.5379355;
    }
}

technique ApplyBlurFilter
{
    pass Main
    {
        RenderState = RenderState
        {
            BlendEnable = true;
            SrcBlend = SRC_ALPHA;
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
        VertexShader = compile vs_5 fxo_entry0();
        PixelShader = compile ps_5 fxo_entry1(g_blurAppliance);
    }
}

technique BackgroundBlurCS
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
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
        ComputeShader = compile cs_5_0 fxo_entry2(g_blurIntensity);
    }
}

technique DownsampleCS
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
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
        ComputeShader = compile cs_5_0 fxo_entry3();
    }
}

technique RadialBlurCS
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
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
        ComputeShader = compile cs_5_0 fxo_entry4(g_useCircleRadialBlur);
    }
}

technique UpsampleCS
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
            DepthAccess = READ_WRITE;
            DepthBias = 0.0;
            SlopeScaledDepthBias = 0.0;
            DepthFunc = (g_reverseDepthEnable) ? GEQUAL : LEQUAL;
            CullMode = CCW;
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
        ComputeShader = compile cs_5_0 fxo_entry5();
    }
}

